import Std

/-! Finite algebraic core of the continuum realization theorem.
The measure, concentration, spectral gap and Kahn arguments are analytic. -/
namespace IRDCSMeasure16

def Full (n a d k : Int) : Prop :=
  1 ≤ a ∧ a ≤ d ∧ 1 < d ∧ 1 ≤ k ∧
  a+(k-1)*d ≤ n ∧ n < a+k*d

-- The literal midpoint row domain, cleared of denominator 2*n.
def Midpoint (n a d k : Int) : Prop :=
  0 < 2*a-1 ∧ 2*a-1 < 2*d ∧ 1 < d ∧ 1 ≤ k ∧
  (2*a-1)+2*((k-1)*d) < 2*n ∧ 2*n < (2*a-1)+2*(k*d)

theorem midpoint_iff_full (n a d k : Int) : Midpoint n a d k ↔ Full n a d k := by
  unfold Midpoint Full
  omega

theorem modulus_bounds {n a d k : Int} (h : Full n a d k) :
    n < (k+1)*d ∧ (k-1)*d < n := by
  rcases h with ⟨ha,had,hd,hk,hl,hu⟩
  have he : (k+1)*d = k*d+d := by rw [Int.add_mul,Int.one_mul]
  omega

theorem indices_difference {a d k i j x y : Int}
    (hd : 0 < d) (hi : 0 ≤ i) (hj : j < k)
    (hx : x = a+i*d) (hy : y = a+j*d) (hxy : x < y) :
    ∃ q : Int, 1 ≤ q ∧ q < k ∧ y-x = q*d := by
  have hij : i < j := by
    apply Classical.byContradiction
    intro hn
    have hh := Int.mul_le_mul_of_nonneg_right (show j ≤ i by omega) (show 0 ≤ d by omega)
    omega
  refine ⟨j-i,by omega,by omega,?_⟩
  rw [Int.sub_mul]
  omega

theorem fixed_quotient_unique_modulus {q d e : Int} (hq : 0 < q)
    (h : q*d = q*e) : d=e := by
  have cases : d < e ∨ d=e ∨ e<d := by omega
  rcases cases with hlt | heq | hgt
  · have hh := Int.mul_lt_mul_of_pos_left hlt hq
    omega
  · exact heq
  · have hh := Int.mul_lt_mul_of_pos_left hgt hq
    omega

theorem fixed_modulus_unique_phase {a b d i j x : Int}
    (ha : 1 ≤ a) (had : a ≤ d) (hb : 1 ≤ b) (hbd : b ≤ d)
    (hx : x = a+i*d) (hy : x = b+j*d) : a=b := by
  have hd : 0 < d := by omega
  have cases : i<j ∨ i=j ∨ j<i := by omega
  rcases cases with hij | hij | hij
  · have hm := Int.mul_le_mul_of_nonneg_right (show i+1 ≤ j by omega) (show 0 ≤ d by omega)
    rw [Int.add_mul,Int.one_mul] at hm
    omega
  · subst j; omega
  · have hm := Int.mul_le_mul_of_nonneg_right (show j+1 ≤ i by omega) (show 0 ≤ d by omega)
    rw [Int.add_mul,Int.one_mul] at hm
    omega

-- Affine expansion preserves the two excluded-neighbour inequalities.
-- Integers represent rational coordinates after clearing positive denominators.
theorem expanded_previous {A B u t : Int} (hA : 0 ≤ A) (hB : B < 0)
    (hu : u ≤ t) : A*u+B < A*t := by
  have hh := Int.mul_le_mul_of_nonneg_left hu hA
  omega

theorem expanded_next {A B n u t k target : Int}
    (hA : 0 ≤ A) (h : n ≤ u+k*t) (hmargin : target < A*n+B) :
    target < A*(u+k*t)+B := by
  have hh := Int.mul_le_mul_of_nonneg_left h hA
  omega

structure Row where
  pts : List Nat
  weight : Int
  ref : Int

def correction (z : Nat → Int) (r : Row) : Int := r.ref * (r.pts.map z).sum

def incident (i : Nat) (r : Row) (w : Int) : Int := if i ∈ r.pts then w else 0

def degree (rs : List Row) (i : Nat) : Int :=
  (rs.map fun r => incident i r r.weight).sum

def gramAction (rs : List Row) (z : Nat → Int) (i : Nat) : Int :=
  (rs.map fun r => incident i r (correction z r)).sum

def adjusted (rs : List Row) (z : Nat → Int) (i : Nat) : Int :=
  (rs.map fun r => incident i r (r.weight+correction z r)).sum

theorem adjusted_degree (rs : List Row) (z : Nat → Int) (i : Nat) :
    adjusted rs z i = degree rs i + gramAction rs z i := by
  induction rs with
  | nil => simp [adjusted,degree,gramAction]
  | cons r rs ih =>
    simp only [adjusted,degree,gramAction,List.map_cons,List.sum_cons,incident] at *
    by_cases h : i ∈ r.pts <;> simp [h] <;> omega

theorem exact_reference_repair (rs : List Row) (z : Nat → Int) (i : Nat) (g : Int)
    (h : gramAction rs z i = g - degree rs i) : adjusted rs z i = g := by
  rw [adjusted_degree,h]
  omega

theorem sum_lower (zs : List Int) (e : Int) (h : ∀ x ∈ zs, -e ≤ x) :
    -(Int.ofNat zs.length * e) ≤ zs.sum := by
  induction zs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.length_cons,List.sum_cons]
    have hlen : Int.ofNat (xs.length+1) = Int.ofNat xs.length+1 := by
      rw [Int.ofNat_eq_natCast, Int.natCast_add, Int.natCast_one]
      rfl
    rw [hlen,Int.add_mul,Int.one_mul]
    omega

theorem reference_nonnegative (r : Row) (z : Nat → Int) (e lam : Int)
    (href : 0 ≤ r.ref) (hbase : lam*r.ref ≤ r.weight)
    (hbudget : Int.ofNat r.pts.length * e ≤ lam)
    (hz : ∀ i ∈ r.pts, -e ≤ z i) : 0 ≤ r.weight+correction z r := by
  have hh : ∀ x ∈ r.pts.map z, -e ≤ x := by
    intro x hx
    rcases List.mem_map.mp hx with ⟨i,hi,he⟩
    subst x
    exact hz i hi
  have hsum := sum_lower (r.pts.map z) e hh
  simp only [List.length_map] at hsum
  have hsum' : -lam ≤ (r.pts.map z).sum := by omega
  have hp := Int.mul_le_mul_of_nonneg_left hsum' href
  rw [Int.mul_neg,Int.mul_comm r.ref lam] at hp
  unfold correction
  omega

-- All reserve inequalities have generous strict slack even with linear holes.
theorem absorption_budget (holes reserve cap : Nat)
    (hholes : 1000*holes < cap) (hreserve : 10000*reserve < cap) :
    20*(holes+12*reserve) < cap := by omega

#print axioms midpoint_iff_full
#print axioms modulus_bounds
#print axioms indices_difference
#print axioms fixed_quotient_unique_modulus
#print axioms fixed_modulus_unique_phase
#print axioms expanded_previous
#print axioms expanded_next
#print axioms adjusted_degree
#print axioms exact_reference_repair
#print axioms sum_lower
#print axioms reference_nonnegative
#print axioms absorption_budget
end IRDCSMeasure16
