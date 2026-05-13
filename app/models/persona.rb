
class Persona < ApplicationRecord
  
  validates :nombre, presence: true
  validates :apellido, presence: true
  validates :fecha_nacimiento, presence: true
  validates :dni, presence: true, numericality: { only_integer: true }, length: { maximum: 11 }
  validate :fecha_no_futura   

  def edad
    hoy = Date.today
    edad = hoy.year - fecha_nacimiento.year

    if hoy.yday < fecha_nacimiento.yday
      edad -= 1
    end

    edad
  end

  def self.promedio_edad
    return 0 if count == 0

    total = all.sum(&:edad)
    (total.to_f / count).round(2)
  end

  def self.ordenadas_por_mes
    all.sort_by { |p| p.fecha_nacimiento.month }
  end

  private  
  def fecha_no_futura
    return if fecha_nacimiento.blank?

    if fecha_nacimiento > Date.today
      errors.add(:fecha_nacimiento, "no puede ser una fecha futura")
    end
  end

end
