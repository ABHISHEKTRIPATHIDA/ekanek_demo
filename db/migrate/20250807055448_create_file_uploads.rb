class CreateFileUploads < ActiveRecord::Migration[8.0]
  def change
    create_table :file_uploads do |t|
      t.string :title
      t.text :description
      t.string :file_type
      t.string :tiny_url
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
