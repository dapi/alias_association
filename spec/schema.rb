# frozen_string_literal: true

ActiveRecord::Schema.define do
  create_table :users, force: true do |t|
    t.string :name
    t.timestamps null: false
  end

  create_table :orders, force: true do |t|
    t.belongs_to :user
    t.belongs_to :income_payment_system
    t.belongs_to :outcome_payment_system
    t.timestamps null: false
  end

  create_table :payment_systems, force: true do |t|
    t.string :name
    t.timestamps null: false
  end
end