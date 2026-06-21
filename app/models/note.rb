class Note < ApplicationRecord
  belongs_to :book
  has_many :review_logs, dependent: :destroy

  NOTE_TYPES = %w[quote insight summary action].freeze

  validates :content, presence: true
  validates :note_type, inclusion: { in: NOTE_TYPES }, allow_nil: true

  def last_reviewed_at
    review_logs.maximum(:reviewed_at)
  end

  def review_count
    review_logs.count
  end

  def self.due_for_review
    # Notes not reviewed in 3+ days, or never reviewed, prioritized
    left_joins(:review_logs)
      .group(:id)
      .order(Arel.sql("MAX(review_logs.reviewed_at) ASC NULLS FIRST"))
  end
end
