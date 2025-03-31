class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.string :name
      t.integer :author_id
      t.datetime :date
      t.string :location

      t.timestamps
    end
  end
end
