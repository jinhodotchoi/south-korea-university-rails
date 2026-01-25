class CreatePosts < ActiveRecord::Migration[7.2]
  def change
    create_table :posts do |t|
      t.string :title, null: false
      t.text :content, null: false
      t.references :author, null: false, foreign_key: { to_table: :users, on_delete: :cascade }
      t.references :university, foreign_key: { on_delete: :nullify }

      t.timestamps
    end

    add_index :posts, :created_at
  end
end
