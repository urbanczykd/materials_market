class ContactDetail < ApplicationRecord
  belongs_to :contactable, polymorphic: true

  validates :name, :address, :phone, presence: true
  validates :phone, format: { with: /\A[\d\s\+\-\(\)]+\z/, message: "only allows digits, spaces, and +-()" }
end
