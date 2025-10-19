# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-10-19

### Added
- Initial extraction of `AliasRelationship` concern from main Rails application
- `alias_association` class method to create aliases for ActiveRecord associations
- Automatic creation of both getter and setter methods for aliased associations
- Error handling for invalid association references
- `association_aliases` method for debugging and introspection
- Comprehensive test suite
- Detailed documentation and usage examples in README
- Ruby 3.0+ and Rails 6.0+ compatibility