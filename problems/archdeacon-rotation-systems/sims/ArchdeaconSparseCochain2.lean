import Std

namespace ArchdeaconSparseCochain2

/-- The factor 2 times the expected extra cost of a path under a random
    within-layer order, with the two Boolean layers ordered. -/
def layerCost (x v y : Bool) : Int :=
  if x == v && v == y then 2 else if x == y then 0 else 3

def diff (x y : Bool) : Int := if x == y then 0 else 1

theorem layer_identity : ∀ x v y : Bool,
    layerCost x v y = 2 + 2 * diff x y - diff v x - diff v y := by decide

/-- Count all incidences and overlaps of selected triples in a quartet. -/
theorem incidence (a f1 f2 f3 f4 : Int)
    (h : a = f1 + 2*f2 + 3*f3 + 4*f4) :
    3*(f1+f3) + 2*f2 = 2*(f1+f3) + a - 2*f3 - 4*f4 := by omega

theorem bonferroni : ∀ r : Fin 5,
    (r.val : Int) - (r.val : Int)*((r.val : Int)-1) ≤ (r.val % 2 : Nat) := by decide

/-- Combine graph link expansion and the possible missing cochain faces. -/
theorem vertex_degree (a d o m : Int) (h : a ≤ 3*(o+m-d)) :
    a+3*d ≤ 3*(o+m) := by omega

/-- The common-pair bound before dividing by the positive denominator. -/
theorem pair_degree (n d s q : Int) (h : (n-2)*d-d*d ≤ q+s-2*d) :
    n*d-d*d ≤ q+s := by
  have h' : (n-2)*d = n*d-2*d := by simp [Int.sub_mul]
  omega

/-- Cut minimality gives w+t+m ≤ b. -/
theorem star_incidence (a m b w t : Int)
    (h : a = b+2*w+2*t) (hmin : a+2*m ≤ 3*b) :
    w+t+m ≤ b := by omega

/-- Numeric constants in the low-density alternative. -/
theorem density_gate : (75 : Nat)*49^2 > 2*298^2 := by decide

theorem star_gain_gate : (4 : Nat)*99^2*180 > 3*225*100^2 := by decide

/-- If the wedge bound fails, the gain from the pivot orientation suffices. -/
theorem star_linear_gate (b w t g : Int)
    (hwt : w+t ≤ b) (ht : 180*t ≤ b) (hg : 180*g ≥ 3*b) :
    180*(w-g+3*t) ≤ 179*b := by omega

/-- Fixed heavy threshold yields low-degree coefficient strictly > n/3. -/
theorem diffuse_threshold : (9 : Nat)*2*7^2 < 1000 := by decide

#print axioms layer_identity
#print axioms incidence
#print axioms bonferroni
#print axioms vertex_degree
#print axioms pair_degree
#print axioms star_incidence
#print axioms density_gate
#print axioms star_gain_gate
#print axioms star_linear_gate
#print axioms diffuse_threshold

end ArchdeaconSparseCochain2
