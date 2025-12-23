class AddEventTypeToEvents < ActiveRecord::Migration[8.1]
  def change
    add_column :events, :visibility, :integer, default: 0
  end
end
