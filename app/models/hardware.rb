class Hardware < ApplicationRecord
  belongs_to :user, optional: true
  has_one :contact_detail, as: :contactable, dependent: :destroy
  has_many :bids, dependent: :destroy

  accepts_nested_attributes_for :contact_detail

  enum :status, { open: "open", closed: "closed" }, default: "open"

  validates :title, :body, :quantity, :quantity_unit, presence: true
  validates :quantity, numericality: { greater_than: 0, only_integer: true }

  def recalculate_lowest_bid!
    min = bids.minimum(:price)
    update_column(:lowest_bid, min)
  end
end
