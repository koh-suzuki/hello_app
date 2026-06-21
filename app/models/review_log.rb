class ReviewLog < ApplicationRecord
  belongs_to :note

  validates :reviewed_at, presence: true

  before_validation :set_reviewed_at

  private

  def set_reviewed_at
    self.reviewed_at ||= Time.current
  end
end
