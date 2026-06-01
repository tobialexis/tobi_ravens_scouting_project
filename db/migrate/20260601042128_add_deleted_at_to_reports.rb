class AddDeletedAtToReports < ActiveRecord::Migration[8.1]
  def change
    add_column :reports, :deleted_at, :datetime
  end
end
