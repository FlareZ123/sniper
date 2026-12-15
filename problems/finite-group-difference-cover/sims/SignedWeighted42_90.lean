import Std

/-- The nonprincipal Walsh polynomial vanishes for signed factors of mass
    1 mod 4 when their product has magnitude at most thirteen. -/
theorem signed_weighted_polynomial : ∀ u v : Fin 27,
    let x : Int := (u.val : Int) - 13
    let y : Int := (v.val : Int) - 13
    x % 4 = 1 → y % 4 = 1 → -13 <= x*y → x*y <= 13 →
    (x*y)^2-x^2-y^2+4*x+4*y-4*x*y-3 = 0 := by decide

theorem signed_weighted_principal :
    (13 : Int)^2-21^2-25^2+4*21+4*25-4*13-3 = -768 := by decide

/-- Squared energies reduce modulo four to the counts of odd entries. -/
theorem square_mod_four : ∀ t : Fin 4,
    t.val^2 % 4 = t.val % 2 := by decide

/-- Switching collisions is even; this local relation links collisions
    to the loss when counting only odd representations. -/
theorem collision_floor_mod_two : ∀ r : Fin 26,
    (r.val*(r.val-1)/2)%2 = (r.val/2)%2 := by decide

/-- m,n,h are the mod-four residues of the three odd-support sizes;
    h = m*n modulo four by the collision switching argument. -/
theorem odd_support_energy_residue : ∀ m n h : Fin 4,
    m.val%2=1 → n.val%2=1 → h.val=(m.val*n.val)%4 →
    ((h.val : Int)-(m.val : Int)-(n.val : Int)-3)%4=0 := by decide

theorem signed_quotient128 (c : Int) (hc : c%4=0) (he : 128*c = -768) : False := by omega
theorem signed_quotient256 (c : Int) (hc : c%4=0) (he : 256*c = -768) : False := by omega
theorem signed_quotient512 (c : Int) (he : 512*c = -768) : False := by omega

#print axioms signed_weighted_polynomial
#print axioms signed_weighted_principal
#print axioms square_mod_four
#print axioms collision_floor_mod_two
#print axioms odd_support_energy_residue
#print axioms signed_quotient128
#print axioms signed_quotient256
#print axioms signed_quotient512
