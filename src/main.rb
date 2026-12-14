# frozen_string_literal: true

require_relative 'conducteur'
require_relative 'vehicule'
require_relative 'entreprise'

class Main
  def self.main
    conducteurs = [
      Conducteur.new("test.test@gmail.com"),
      Conducteur.new("pedro.silva@gmail.com")]

    vehicules = [
      Vehicule.new("12345678"),
      Vehicule.new("63849104")]

    entreprise = Entreprise.new(conducteurs, vehicules)

    entreprise.attribuerVehiculeAuConducteur("63849104", "pedro.silva@gmail.com")
  end
end

Main.main