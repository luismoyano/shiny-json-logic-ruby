# frozen_string_literal: true

require "shiny_json_logic/truthy"
require "shiny_json_logic/operations/base"
require "shiny_json_logic/utils/hash_fetch"

module ShinyJsonLogic
  module Operations
    class Missing < Base
      def self.execute(rules, scope_stack)
        wrapped = Utils::Array.wrap_nil(rules)
        keys = []
        i = 0
        n = wrapped.size
        while i < n
          evaluated = evaluate(wrapped[i], scope_stack)
          if evaluated.is_a?(Array)
            j = 0
            m = evaluated.size
            while j < m
              keys << evaluated[j].to_s
              j += 1
            end
          else
            keys << evaluated.to_s
          end
          i += 1
        end

        current_data = scope_stack.last
        return keys unless current_data.is_a?(Hash)

        result = []
        i = 0
        n = keys.size
        while i < n
          result << keys[i] unless Utils::HashFetch.present?(current_data, keys[i])
          i += 1
        end
        result
      end
    end
  end
end
