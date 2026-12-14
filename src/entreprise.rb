# frozen_string_literal: true

class Entreprise
  def initialize(conducteurs, vehicules)
    @conducteurs = conducteurs
    @vehicules = vehicules
  end


  def attribuerVehiculeAuConducteur(numeroChassis, email)

    conducteur = chercherConducteurParEmail(email)
    voiture = chercherVehiculeParChassis(numeroChassis)

    conducteur.prendreVehicule(voiture)

  end


  private

  def chercherConducteurParEmail(email)
    @conducteurs.each do |conducteur|
      if (conducteur.email == email)
        return conducteur
      end
    end

    raise StandardError, "Conducteur introuvable"
  end

  def chercherVehiculeParChassis(numeroChassis)

    @vehicules.each do |vehicule|
      if (vehicule.numeroChassis == numeroChassis)
        return vehicule
      end
    end

    raise StandardError, "Vehicule introuvable"
  end

end
