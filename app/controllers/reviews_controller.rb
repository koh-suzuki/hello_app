class ReviewsController < ApplicationController
  def index
    @notes = Note.due_for_review.limit(10).includes(:book, :review_logs)
  end

  def show
    @note = Note.find(params[:id])
    remembered = params[:remembered] == "true"
    @note.review_logs.create!(remembered: remembered)
    redirect_to reviews_path, notice: remembered ? "覚えていました！" : "次回また復習しましょう。"
  end
end
