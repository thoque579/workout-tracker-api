class ChangeNameToNotNullOnMigration < ActiveRecord::Migration[7.2]
  def change
    change_column_null :muscle_groups, :name, false
  end
end
