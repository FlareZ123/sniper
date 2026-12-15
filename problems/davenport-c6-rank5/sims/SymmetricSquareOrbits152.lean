import Std
set_option maxHeartbeats 0

namespace SymmetricSquareOrbits152

abbrev F3 := Fin 3
abbrev V2 := F3 × F3
abbrev V3 := F3 × F3 × F3
abbrev Mat2 := (F3 × F3) × (F3 × F3)

def nonzero : Finset V2 := Finset.univ.filter (fun v => v != (0, 0))
def pairQ (a b : V2) : V3 :=
  (a.1 * b.1, a.2 * b.2, a.1 * b.2 + a.2 * b.1)
def qset : Finset V3 := (nonzero.product nonzero).image (fun p => pairQ p.1 p.2)
def det2 (g : Mat2) : F3 := g.1.1 * g.2.2 - g.1.2 * g.2.1
def gl2 : Finset Mat2 := Finset.univ.filter (fun g => det2 g != 0)
def act (g : Mat2) (q : V3) : V3 :=
  let a := g.1.1; let b := g.1.2; let c := g.2.1; let d := g.2.2
  let x := q.1; let y := q.2.1; let z := q.2.2
  (a*a*x + b*b*y + a*b*z,
   c*c*x + d*d*y + c*d*z,
   2*a*c*x + 2*b*d*y + (a*d+b*c)*z)
def orbit (q : V3) : Finset V3 := gl2.image (fun g => act g q)
def act2 (g : Mat2) (v : V2) : V2 :=
  (g.1.1 * v.1 + g.1.2 * v.2, g.2.1 * v.1 + g.2.2 * v.2)
def pairing (u v : V3) : F3 := u.1 * v.2.1 + u.2.1 * v.1 + u.2.2 * v.2.2
def zero3 : V3 := (0, 0, 0)
def norm (q : V3) : F3 := pairing q q
def nonzeroNormNotTwo : Finset V3 :=
  Finset.univ.filter (fun q => q != zero3 && norm q != 2)

def qIndependent : V3 := (0, 0, 1)
def qEqual : V3 := (1, 0, 0)
def qOpposite : V3 := (2, 0, 0)

theorem pairQ_equivariant :
    ∀ g : Mat2, ∀ a b : V2,
      act g (pairQ a b) = pairQ (act2 g a) (act2 g b) := by decide

theorem pairing_determinant_covariance :
    ∀ g : Mat2, ∀ u v : V3,
      pairing (act g u) (act g v) = det2 g * det2 g * pairing u v := by decide

theorem gl2_determinant_square_one :
    ∀ g : Mat2, g ∈ gl2 -> det2 g * det2 g = 1 := by decide

theorem pairing_gl2_invariant :
    ∀ g : Mat2, g ∈ gl2 -> ∀ u v : V3,
      pairing (act g u) (act g v) = pairing u v := by decide

theorem qset_eq_nonzero_norm_not_two : qset = nonzeroNormNotTwo := by decide
theorem norm_zero_count : (Finset.univ.filter (fun q : V3 => norm q = 0)).card = 8 := by decide
theorem norm_one_count : (Finset.univ.filter (fun q : V3 => norm q = 1)).card = 12 := by decide
theorem norm_two_count : (Finset.univ.filter (fun q : V3 => norm q = 2)).card = 6 := by decide

theorem pairing_zero_edge_count : pairingZeroPairs.card = 72 := by decide
theorem pairing_one_edge_count : pairingOnePairs.card = 72 := by decide
theorem pairing_two_edge_count : pairingTwoPairs.card = 66 := by decide

theorem qset_card : qset.card = 20 := by decide
theorem independent_orbit_card : (orbit qIndependent).card = 12 := by decide
theorem equal_orbit_card : (orbit qEqual).card = 4 := by decide
theorem opposite_orbit_card : (orbit qOpposite).card = 4 := by decide
theorem qset_is_three_orbits :
    qset = orbit qIndependent ∪ orbit qEqual ∪ orbit qOpposite := by decide

theorem equal_and_opposite_orbits_disjoint :
    Disjoint (orbit qEqual) (orbit qOpposite) := by decide

theorem independent_and_equal_orbits_disjoint :
    Disjoint (orbit qIndependent) (orbit qEqual) := by decide

theorem independent_and_opposite_orbits_disjoint :
    Disjoint (orbit qIndependent) (orbit qOpposite) := by decide

end SymmetricSquareOrbits152
