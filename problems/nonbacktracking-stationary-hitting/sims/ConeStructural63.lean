import Std.Tactic

namespace ConeStructural63

-- All weights can be cleared to integers because the finite graph Green
-- matrix and the degree-profile scalars are rational. The graph-to-form
-- correspondence is proved in the manuscript, not assumed formalized here.

theorem square_nonnegative (x : Int) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by omega
    have h := Int.mul_nonneg hn hn
    grind

def weightedEnergy : List (Int × Int) → Int
  | [] => 0
  | (w,d) :: es => w*(d*d) + weightedEnergy es

def ordinaryEnergy : List (Int × Int) → Int
  | [] => 0
  | (_,d) :: es => d*d + ordinaryEnergy es

theorem signed_energy_transfer (s : Int) (es : List (Int × Int))
    (hcap : ∀ p ∈ es, p.1 ≤ s) :
    weightedEnergy es ≤ s * ordinaryEnergy es := by
  induction es with
  | nil => simp [weightedEnergy, ordinaryEnergy]
  | cons p ps ih =>
    have hp : p.1 ≤ s := hcap p (by simp)
    have hps : ∀ q ∈ ps, q.1 ≤ s := by
      intro q hq
      exact hcap q (by simp [hq])
    have hh := ih hps
    have hprod := Int.mul_nonneg (show 0 ≤ s-p.1 by omega)
      (square_nonnegative p.2)
    rcases p with ⟨w,d⟩
    simp only [weightedEnergy, ordinaryEnergy] at *
    grind

theorem centered_edge_cap (X s w gap : Int)
    (h : 0 ≤ X*(2*s-2*w)-gap*(2*X-4)) :
    X*w ≤ X*s-(X-2)*gap := by
  grind

theorem consecutive_product_nonnegative (k q : Int) :
    0 ≤ (k-q)*(k-q-1) := by
  by_cases h : k ≤ q
  · have h1 : 0 ≤ q-k := by omega
    have h2 : 0 ≤ q+1-k := by omega
    have hp := Int.mul_nonneg h1 h2
    grind
  · have h1 : 0 ≤ k-q := by omega
    have h2 : 0 ≤ k-q-1 := by omega
    exact Int.mul_nonneg h1 h2

def firstMoment : List Int → Int
  | [] => 0
  | k :: ks => k + firstMoment ks

def secondMoment : List Int → Int
  | [] => 0
  | k :: ks => k*k + secondMoment ks

theorem integer_floor_moment (ks : List Int) (q : Int) :
    0 ≤ secondMoment ks - (2*q+1)*firstMoment ks
      + (ks.length : Int)*(q*q+q) := by
  induction ks with
  | nil => simp [firstMoment, secondMoment]
  | cons k ks ih =>
    have hp := consecutive_product_nonnegative k q
    simp [firstMoment, secondMoment] at *
    grind

theorem variance_algebra (M S q r : Int) :
    M*(S-(2*q+1)*(M*q+r)+M*(q*q+q)) =
      M*S-(M*q+r)*(M*q+r)-r*(M-r) := by
  grind

theorem integer_variance (ks : List Int) (q r : Int)
    (h : firstMoment ks = (ks.length : Int)*q+r) :
    r*((ks.length : Int)-r) ≤
      (ks.length : Int)*secondMoment ks - firstMoment ks*firstMoment ks := by
  have hm := integer_floor_moment ks q
  have hn : (0 : Int) ≤ (ks.length : Int) := by omega
  have hp := Int.mul_nonneg hn hm
  rw [h, variance_algebra] at hp
  rw [h]
  omega

theorem private_constant_identity (X b f : Int) :
    let m := X-b-f
    2*X*(X-1-f)-X*(b+1)*m-2*b*(b+1)
      = X*(2-m)*(b-1)-2*b*(b+1) := by
  simp
  grind

theorem exceptional_ray_denominator (A B n : Int) :
    (B*n)*(A*n)-B*n-A*n = n*(A*B*n-A-B) := by
  grind

theorem bounded_ray_one (n : Int) (hn : 1 ≤ n)
    (h : 35*39*n-35-39 ≤ 2048) : n=1 := by omega

theorem bounded_ray_two (n : Int) (hn : 1 ≤ n)
    (h : 35*38*n-35-38 ≤ 1536) : n=1 := by omega

theorem exceptional_ray_one_rejected : ¬ (1291 : Nat) ∣ 2048 := by decide
theorem exceptional_ray_two_rejected : ¬ (1257 : Nat) ∣ 1536 := by decide

theorem square_root_lower : (140 : Nat)^2 < 2*99^2 := by decide

theorem radial_nineteen_sums :
    ((List.range 19).map (fun i => ((i+1)*(19-i))^2)).sum = 106666 ∧
    ((List.range 18).map (fun i =>
       ((i+1)*(19-i))*((i+2)*(18-i)))).sum = 105336 := by decide

theorem cubic_ball_nineteen : 1+3*((2 : Nat)^19-1)=1572862 := by decide

theorem radial_quotient : (2 : Nat)*105336*401=792*106666 := by decide
theorem rational_cover_bound : (792 : Nat)*140=1120*99 := by decide
theorem radial_margin : (3 : Int)*401-14*83=41 := by decide
theorem cover_cutoff (z : Int) (hz : 923002 ≤ z) :
    1892152986 < 41*(50*z+4) := by omega

#print axioms signed_energy_transfer
#print axioms centered_edge_cap
#print axioms consecutive_product_nonnegative
#print axioms integer_floor_moment
#print axioms variance_algebra
#print axioms integer_variance
#print axioms private_constant_identity
#print axioms exceptional_ray_denominator
#print axioms bounded_ray_one
#print axioms bounded_ray_two
#print axioms exceptional_ray_one_rejected
#print axioms exceptional_ray_two_rejected
#print axioms square_root_lower
#print axioms radial_nineteen_sums
#print axioms cubic_ball_nineteen
#print axioms radial_quotient
#print axioms rational_cover_bound
#print axioms radial_margin
#print axioms cover_cutoff

end ConeStructural63
