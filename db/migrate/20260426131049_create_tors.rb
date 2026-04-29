class CreateTors < ActiveRecord::Migration[8.0]
  def change
    create_table :tors do |t|
      t.string :title

      t.timestamps
    end
  end
end
