class CreateReviewLogs < ActiveRecord::Migration[7.0]
  def change
    create_table :review_logs do |t|
      t.references :note, null: false, foreign_key: true
      t.datetime :reviewed_at
      t.boolean :remembered

      t.timestamps
    end
  end
end
