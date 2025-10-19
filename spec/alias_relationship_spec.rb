# frozen_string_literal: true

RSpec.describe AliasRelationship do
  let(:test_model_class) do
    Class.new(ActiveRecord::Base) do
      self.table_name = "orders"
      include AliasRelationship

      belongs_to :user
      belongs_to :income_payment_system, class_name: "PaymentSystem"
      belongs_to :outcome_payment_system, class_name: "PaymentSystem"
    end
  end

  describe ".alias_association" do
    it "creates alias methods for getter" do
      test_model_class.alias_association :owner, :user

      expect(test_model_class.new).to respond_to(:owner)
    end

    it "creates alias methods for setter" do
      test_model_class.alias_association :owner, :user

      expect(test_model_class.new).to respond_to(:owner=)
    end

    it "raises ArgumentError when original association doesn't exist" do
      expect {
        test_model_class.alias_association :fake_alias, :nonexistent_association
      }.to raise_error(ArgumentError, "Association :nonexistent_association not found")
    end
  end

  describe ".association_aliases" do
    it "returns hash of defined aliases" do
      test_model_class.alias_association :owner, :user
      test_model_class.alias_association :payment_from, :income_payment_system

      aliases = test_model_class.association_aliases
      expect(aliases).to eq({
        owner: :user,
        payment_from: :income_payment_system
      })
    end

    it "returns empty hash when no aliases defined" do
      expect(test_model_class.association_aliases).to eq({})
    end
  end

  describe "alias functionality" do
    let(:user) { User.create!(name: "Test User") }
    let(:payment_system) { PaymentSystem.create!(name: "Test Payment System") }
    let(:order) { test_model_class.new }

    before do
      test_model_class.alias_association :owner, :user
      test_model_class.alias_association :payment_from, :income_payment_system
    end

    it "allows setting via alias setter" do
      order.owner = user
      expect(order.user).to eq(user)
    end

    it "allows getting via alias getter" do
      order.user = user
      expect(order.owner).to eq(user)
    end

    it "works with complex associations" do
      order.payment_from = payment_system
      expect(order.income_payment_system).to eq(payment_system)
      expect(order.payment_from).to eq(payment_system)
    end
  end
end