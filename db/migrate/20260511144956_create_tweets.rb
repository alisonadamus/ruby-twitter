class CreateTweets < ActiveRecord::Migration[8.1]
  def change
    create_table :tweets do |t|
      t.text :content
      t.references :user, null: false, foreign_key: true
      t.integer :parent_id

      t.timestamps
    end
    add_index :tweets, :parent_id

    add_foreign_key :tweets, :tweets, column: :parent_id
  end
end
