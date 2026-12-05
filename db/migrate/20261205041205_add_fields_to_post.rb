class AddFieldsToPost < ActiveRecord::Migration[8.1]
  def change
    add_column :posts, :thumbnail, :string
    add_reference :posts, :user, null: false, foreign_key: true
  end
end
