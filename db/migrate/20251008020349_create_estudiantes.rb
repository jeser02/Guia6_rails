class CreateEstudiantes < ActiveRecord::Migration[8.0]
  def change
    create_table :estudiantes do |t|
      t.string :nombres
      t.string :apellidos
      t.string :string
      t.string :carrera
      t.string :carnet
      t.date :fecha_nacimiento
      t.integer :edad
      t.string :celular

      t.timestamps
    end
  end
end
