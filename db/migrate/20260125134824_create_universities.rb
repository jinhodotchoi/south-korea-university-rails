class CreateUniversities < ActiveRecord::Migration[7.2]
  def change
    create_table :universities do |t|
      t.string :name, null: false
      t.string :name_en
      t.string :region, null: false
      t.string :address, null: false
      t.decimal :latitude, precision: 10, scale: 8
      t.decimal :longitude, precision: 11, scale: 8
      t.string :website
      t.text :description
      t.string :university_type, null: false
      t.integer :established
      t.integer :student_count
      t.string :image_url

      t.timestamps
    end

    add_index :universities, :name
    add_index :universities, :region
    add_index :universities, :university_type
  end
end
