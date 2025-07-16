class CreateErrorReports < ActiveRecord::Migration[8.0]
  def change
    create_table :error_reports do |t|
      t.string :project
      t.string :error_code
      t.string :title
      t.string :solution
      t.string :submitted_by

      t.timestamps
    end
  end
end
