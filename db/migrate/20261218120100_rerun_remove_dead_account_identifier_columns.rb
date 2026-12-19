# FORK: prod recorded version 20260929120000 for the fork's inventory migration,
# so upstream's RemoveDeadAccountIdentifierColumns (same version) never ran there.
# Apply it again, guarded; on a fresh database upstream's copy already did this.
class RerunRemoveDeadAccountIdentifierColumns < ActiveRecord::Migration[8.1]
  COLUMNS = {
    questrade_accounts: %i[account_number],
    redbark_accounts: %i[account_number],
    monobank_accounts: %i[iban masked_pan]
  }.freeze

  def up
    COLUMNS.each do |table, columns|
      next unless table_exists?(table)

      columns.each { |column| remove_column table, column if column_exists?(table, column) }
    end
  end

  def down
    # Upstream's own migration restores these columns on rollback.
  end
end
