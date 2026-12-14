# frozen_string_literal: true
require_relative 'personne'
class Conducteur < Personne
  def prendreVehicule(vehicule)
    puts "[Conducteur]: #{email}"
    puts "[Véhicule]: #{vehicule.numeroChassis}"
  end
end
