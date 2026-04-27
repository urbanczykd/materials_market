class Bid < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :hardware
  has_one :contact_detail, as: :contactable, dependent: :destroy

  accepts_nested_attributes_for :contact_detail

  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :contact_detail, presence: true

  after_create :update_hardware_lowest_bid

  private

  def update_hardware_lowest_bid
    hardware.recalculate_lowest_bid!
  end
end
