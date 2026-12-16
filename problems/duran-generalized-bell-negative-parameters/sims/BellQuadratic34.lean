import Std
set_option maxHeartbeats 0
namespace BellQuadratic34

-- The scaled logarithmic-derivative mass at an intervening Bell zero.
def mass (r : Rat) : List Rat → Rat
  | [] => 0
  | z::zs => (r/(r-z))^2 + mass r zs

theorem near_term (r z : Rat) (hr : r < 0) (hz : r < z) (h0 : z ≤ 0) :
    1 ≤ (r/(r-z))^2 := by
  have hd : r-z < 0 := by grind
  have hn : r-z ≠ 0 := by grind
  have hmul := Rat.div_mul_cancel (a := r) hn
  have hq : 1 ≤ r/(r-z) := by
    by_cases h : 1 ≤ r/(r-z)
    · exact h
    · have hl : r/(r-z) < 1 := by grind
      have hp := Rat.mul_lt_mul_of_pos_right hl (show 0 < -(r-z) by grind)
      have he : (r/(r-z))*(-(r-z)) = -r := by grind
      rw [he] at hp
      grind
  have hh := Rat.mul_nonneg (show 0 ≤ r/(r-z)-1 by grind) (show 0 ≤ r/(r-z)+1 by grind)
  have he : (r/(r-z)-1)*(r/(r-z)+1) = (r/(r-z))^2-1 := by
    simp only [Rat.pow_succ, Rat.pow_zero, Rat.one_mul]; grind
  rw [he] at hh
  grind

theorem mass_nonneg (r : Rat) (zs : List Rat) : 0 ≤ mass r zs := by
  induction zs with
  | nil => simp [mass]
  | cons z zs ih =>
    rw [mass]
    have h : 0 ≤ (r/(r-z))^2 := by
      by_cases hh : 0 ≤ r/(r-z)
      · exact Rat.pow_nonneg hh
      · have ht : 0 ≤ -(r/(r-z)) := by grind
        have hsq := Rat.pow_nonneg (n := 2) ht
        have he : (-(r/(r-z)))^2 = (r/(r-z))^2 := by simp only [Rat.pow_succ, Rat.pow_zero, Rat.one_mul]; grind
        rw [he] at hsq
        exact hsq
    grind

theorem near_mass (r : Rat) (hr : r < 0) (zs : List Rat)
    (h : ∀ z ∈ zs, r < z ∧ z ≤ 0) : (zs.length : Rat) ≤ mass r zs := by
  induction zs with
  | nil => simp [mass]
  | cons z zs ih =>
    have hz := h z (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    have ht := near_term r z hr hz.1 hz.2
    simp only [List.length_cons, Rat.natCast_add, Rat.natCast_ofNat, mass]
    grind

theorem mass_append (r : Rat) (xs ys : List Rat) : mass r (xs++ys)=mass r xs+mass r ys := by
  induction xs with
  | nil => simp [mass] <;> grind
  | cons x xs ih => simp only [List.cons_append,mass,ih]; grind

theorem bulk_gate (r c : Rat) (hr : r < 0) (near far : List Rat)
    (h : ∀ z ∈ near, r < z ∧ z ≤ 0) (hc : c < (near.length : Rat)) :
    c - mass r (near++far) < 0 := by
  have h1 := near_mass r hr near h
  have h2 := mass_nonneg r far
  rw [mass_append]
  grind

-- At a zero of B_(m+1)=r(B+B'), the second Bell recurrence and
-- logarithmic derivative identity give H=(c-r^2*S)B.
theorem bulk_identity (r B Bp Bpp S c u next H : Rat)
    (hr : r ≠ 0) (hb : B ≠ 0) (hnext : next=r*(B+Bp)) (hz : next=0)
    (hlog : Bpp*B-Bp*Bp = -(B*B)*S)
    (hH : H = r*(r*(B+Bp)+(B+Bp)+r*(Bp+Bpp))-2*u*next+c*B) :
    H=(c-r*r*S)*B := by
  have hp : Bp = -B := by grind
  have hpp : Bpp = B-B*S := by grind
  rw [hp,hpp,hz] at hH
  grind

-- Unique integer maximum of k*t^k follows from adjacent comparisons.
theorem ratio_up (t : Rat) (j k : Nat) (hj : 0 < j) (hk : k < j)
    (ht : (j-1 : Nat) < (j : Rat)*t) (ht1 : t < 1) :
    (k : Rat) < ((k+1 : Nat) : Rat)*t := by
  have he : (j-1 : Nat)+1=j := by omega
  have hke : k ≤ j-1 := by omega
  have he' : ((j-1 : Nat) : Rat)+1=(j : Rat) := by exact_mod_cast he
  have hk' : (k : Rat) ≤ ((j-1 : Nat) : Rat) := by exact_mod_cast hke
  have hprod := Rat.mul_nonneg (show 0 ≤ ((j-1 : Nat) : Rat)-(k : Rat) by grind) (show 0 ≤ 1-t by grind)
  rw [Rat.natCast_add]
  have hd : ((k : Rat)+1)*t-(k : Rat) = (j : Rat)*t-((j-1 : Nat) : Rat)+(((j-1 : Nat) : Rat)-(k : Rat))*(1-t) := by grind
  have hp : 0 < ((k : Rat)+1)*t-(k : Rat) := by rw [hd]; grind
  grind

theorem ratio_down (t : Rat) (j k : Nat) (hj : 0 < j) (hk : j ≤ k)
    (ht : ((j+1 : Nat) : Rat)*t < (j : Rat)) (ht1 : t < 1) :
    ((k+1 : Nat) : Rat)*t < (k : Rat) := by
  have hk' : (j : Rat) ≤ (k : Rat) := by exact_mod_cast hk
  have hprod := Rat.mul_nonneg (show 0 ≤ (k : Rat)-(j : Rat) by grind) (show 0 ≤ 1-t by grind)
  simp only [Rat.natCast_add, Rat.natCast_ofNat] at *
  have hd : (k : Rat)-((k : Rat)+1)*t = (j : Rat)-((j : Rat)+1)*t+((k : Rat)-(j : Rat))*(1-t) := by grind
  have hp : 0 < (k : Rat)-((k : Rat)+1)*t := by rw [hd]; grind
  grind

theorem root_budget (m J : Nat) (h : J ≤ m) : J+(m-J)+1+1=m+2 := by omega

#print axioms near_term
#print axioms near_mass
#print axioms bulk_gate
#print axioms bulk_identity
#print axioms ratio_up
#print axioms ratio_down
#print axioms root_budget
end BellQuadratic34
