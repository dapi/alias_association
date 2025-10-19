# frozen_string_literal: true

require_relative "lib/alias_association/alias_association_version"

Gem::Specification.new do |spec|
  spec.name = "alias_association"
  spec.version = AliasAssociation::VERSION
  spec.authors = ["Danil Pismenny"]
  spec.email = ["danil@brandymint.ru"]

  spec.summary = "ActiveRecord concern for creating aliases for associations"
  spec.description = "A Ruby on Rails concern that provides a simple way to create aliases for ActiveRecord associations, including both getter and setter methods."
  spec.homepage = "https://github.com/dapi/alias_association"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.0.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.md"

  # Specify which files should be added to the gem when it is released.
  spec.files = Dir.chdir(__dir__) do
    `git ls-files -z`.split("\x0").reject do |f|
      (f == __FILE__) || f.match(%r{\A(?:(?:bin|test|spec|features)/|\.(?:git|travis|circleci)|appveyor)})
    end
  end

  spec.require_paths = ["lib"]

  # Runtime dependencies
  spec.add_dependency "activerecord", ">= 6.0"
  spec.add_dependency "activesupport", ">= 6.0"

  # Development dependencies
  spec.add_development_dependency "rspec", "~> 3.0"
  spec.add_development_dependency "sqlite3", "~> 1.4"
  spec.add_development_dependency "rake", "~> 13.0"
end