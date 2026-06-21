class CreateBooks < ActiveRecord::Migration[7.0]
  def change
    create_table :books do |t|
      t.string :title
      t.string :author
      t.date :read_at
      t.integer :rating
      t.text :memo

      t.timestamps
    end
  end
end
