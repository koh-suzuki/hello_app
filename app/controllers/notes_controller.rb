class NotesController < ApplicationController
  before_action :set_book

  def create
    @note = @book.notes.new(note_params)
    if @note.save
      redirect_to @book, notice: "メモを追加しました。"
    else
      @notes = @book.notes.order(created_at: :desc)
      @new_note = @note
      render "books/show", status: :unprocessable_entity
    end
  end

  def destroy
    @note = @book.notes.find(params[:id])
    @note.destroy
    redirect_to @book, notice: "メモを削除しました。"
  end

  private

  def set_book
    @book = Book.find(params[:book_id])
  end

  def note_params
    params.require(:note).permit(:content, :note_type, :page_number)
  end
end
