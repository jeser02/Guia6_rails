class Estudiante < ApplicationRecord
  # Todos los campos son obligatorios
  validates :nombres, :apellidos, :carrera, :carnet, :fecha_nacimiento, :edad, :celular, presence: true

  # Celular solo puede contener números
  validates :celular, numericality: { only_integer: true }
end
