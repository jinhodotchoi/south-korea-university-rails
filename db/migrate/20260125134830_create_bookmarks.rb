class CreateBookmarks < ActiveRecord::Migration[7.2]
  def change
    create_table :bookmarks do |t|
      t.references :user, null: false, foreign_key: { on_delete: :cascade }
      t.references :university, null: false, foreign_key: { on_delete: :cascade }

      t.timestamps
    end

    add_index :bookmarks, [:user_id, :university_id], unique: true
  end
end
