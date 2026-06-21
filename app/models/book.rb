class Book < ApplicationRecord
  has_many :notes, dependent: :destroy

  validates :title, presence: true
  validates :rating, numericality: { only_integer: true, in: 1..5 }, allow_nil: true

  def rating_stars
    return "" unless rating
    "★" * rating + "☆" * (5 - rating)
  end
end
