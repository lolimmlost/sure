# FORK: originally 20260929120000, which collides with upstream's
# RemoveDeadAccountIdentifierColumns. Renamed so both run; guarded because prod
# already has these columns from the original version.
class AddExpiresOnAndLocationToInventoryItems < ActiveRecord::Migration[7.2]
  def change
    add_column :inventory_items, :expires_on, :date unless column_exists?(:inventory_items, :expires_on)
    add_column :inventory_items, :location, :string unless column_exists?(:inventory_items, :location)
  end
end
