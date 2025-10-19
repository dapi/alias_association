# frozen_string_literal: true

require_relative "alias_association/alias_association_version"
require "active_support/concern"

# This module provides functionality to create aliases for ActiveRecord associations
module AliasAssociation
  extend ActiveSupport::Concern

  class_methods do
    # Создает алиас для association, включая геттер и сеттер
    #
    # @param new_name [Symbol] новое имя ассоциации
    # @param original_name [Symbol] оригинальное имя ассоциации
    #
    # @example
    #   belongs_to :user
    #   alias_association :owner, :user
    #   # Создаст методы owner и owner=
    #
    def alias_association(new_name, original_name)
      # Проверяем существование оригинальной ассоциации
      unless reflect_on_association(original_name)
        raise ArgumentError, "Association #{original_name.inspect} not found"
      end

      # Создаем alias для геттера
      alias_method new_name, original_name

      # Создаем alias для сеттера
      setter_name = "#{new_name}="
      original_setter_name = "#{original_name}="

      if method_defined?(original_setter_name)
        alias_method setter_name, original_setter_name
      end

      # Добавляем информацию об алиасе для возможной отладки
      @association_aliases ||= {}
      @association_aliases[new_name] = original_name
    end

    # Возвращает хэш с информацией об алиасах ассоциаций
    def association_aliases
      @association_aliases || {}
    end
  end
end