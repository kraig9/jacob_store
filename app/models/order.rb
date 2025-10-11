class Order < ApplicationRecord
  belongs_to :user

  validates :product_name, presence: true
  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }

  before_create :set_default_status

  def total
    (price || 0) * (quantity || 0)
  end

  private

  def set_default_status
    self.status ||= "pending"
  end
end
