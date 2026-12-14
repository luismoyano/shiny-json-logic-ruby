# frozen_string_literal: true

module ShinyJsonLogic
  module Utils
    module HashFetch
      module_function

      # Fetches a value from a Hash or Array using a string key, with symbol fallback.
      #
      # For Hash: tries string key first, then symbol key. Uses key? to correctly
      # distinguish "key missing" from "key present with nil value".
      # For Array: converts key to integer index.
      #
      # This allows callers to skip deep_stringify_keys upfront while still
      # supporting Ruby data hashes with symbol keys (the common real-world case).
      def fetch(obj, key_s)
        if obj.is_a?(::Hash)
          if obj.key?(key_s)
            obj[key_s]
          else
            sym = key_s.to_sym
            obj.key?(sym) ? obj[sym] : nil
          end
        elsif obj.is_a?(::Array)
          obj[key_s.to_i]
        end
      end

      # Tells whether a dotted path ("user.address.city", "items.0") exists in a
      # Hash or Array, whatever its value. Unlike fetch, it can tell a missing
      # key from a key whose value is nil.
      #
      # For Hash: tries the string key, then the symbol key, then the integer key
      # when the segment is a canonical integer ("1" or "-1", not "01").
      # For Array: takes only canonical, non-negative indexes ("0", "12", not
      # "01", "-1" or "x").
      #
      # Scans the path with index instead of split, like Var.fetch_value.
      def present?(obj, path)
        current = obj
        start = 0
        len = path.length
        while start <= len
          dot_idx = path.index(".", start) || len
          segment = path[start, dot_idx - start]
          if current.is_a?(::Hash)
            if current.key?(segment)
              current = current[segment]
            else
              sym = segment.to_sym
              if current.key?(sym)
                current = current[sym]
              else
                return false unless integer_key?(segment)

                idx = segment.to_i
                return false unless current.key?(idx)

                current = current[idx]
              end
            end
          elsif current.is_a?(::Array)
            return false unless array_index?(segment)

            idx = segment.to_i
            return false unless idx < current.size

            current = current[idx]
          else
            return false
          end
          start = dot_idx + 1
        end
        true
      end

      # "0" and "12" are array indexes; "", "01", "-1", "+1" and "1x" are not.
      # Reads the bytes, so it allocates nothing.
      def array_index?(segment)
        n = segment.bytesize
        return false if n == 0 || (n > 1 && segment.getbyte(0) == 48)

        i = 0
        while i < n
          b = segment.getbyte(i)
          return false if b < 48 || b > 57

          i += 1
        end
        true
      end

      # Like array_index?, but also takes a negative integer ("-1", not "-0").
      def integer_key?(segment)
        if segment.getbyte(0) == 45
          rest = segment.byteslice(1, segment.bytesize - 1)
          rest != "0" && array_index?(rest)
        else
          array_index?(segment)
        end
      end
    end
  end
end
