class CreateAttendances < ActiveRecord::Migration[8.0]
  def change
    create_table :attendances do |t|
      t.integer :event_attended_id
      t.integer :event_attendee_id

      t.timestamps
    end
  end
end
