import Std
namespace GeodesicSpectral91
set_option warningAsError true
set_option maxRecDepth 4096

def Special (a b : Nat) : Prop := (a=3 ∨ a=4) ∧ (b=3 ∨ b=4)

def Bound (a b : Nat) : Prop := (a*b-1)*5^(a+b) <= 7^(a+b)

theorem bound_symm (a b : Nat) : Bound a b ↔ Bound b a := by
  simp [Bound, Nat.mul_comm a b, Nat.add_comm a b]

theorem bound_step (a b : Nat) (ha : 5 <= a) (hb : 0 < b) (h : Bound a b) : Bound (a+1) b := by
  have h1 := Nat.mul_le_mul_right b ha
  have hs : 5*((a+1)*b-1) <= 7*(a*b-1) := by
    simp only [Nat.add_mul, Nat.one_mul]
    omega
  unfold Bound at h ⊢
  rw [show a+1+b=(a+b)+1 by omega, Nat.pow_succ,Nat.pow_succ]
  calc
    ((a+1)*b-1)*(5^(a+b)*5) = (5*((a+1)*b-1))*5^(a+b) := by ac_rfl
    _ <= (7*(a*b-1))*5^(a+b) := Nat.mul_le_mul_right _ hs
    _ = 7*((a*b-1)*5^(a+b)) := by ac_rfl
    _ <= 7*7^(a+b) := Nat.mul_le_mul_left 7 h
    _ = 7^(a+b)*7 := by ac_rfl

theorem bound_small (a b : Nat) (ha : 0 < a) (ha' : a<=5) (hb : 0<b) (hb' : b<=5) (hs : ¬ Special a b) : Bound a b := by
  have ea : a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 := by omega
  have eb : b=1 ∨ b=2 ∨ b=3 ∨ b=4 ∨ b=5 := by omega
  rcases ea with rfl|rfl|rfl|rfl|rfl <;> rcases eb with rfl|rfl|rfl|rfl|rfl <;> first | (unfold Bound; decide) | simp [Special] at hs

theorem bound_small_left (a b : Nat) (ha : 0 < a) (ha' : a<=5) (hb : 0<b) (hs : ¬ Special a b) : Bound a b := by
  induction b with
  | zero => omega
  | succ b ih =>
    by_cases h : b+1<=5
    · exact bound_small a (b+1) ha ha' hb h hs
    · have h5 : 5<=b := by omega
      have hn : ¬ Special a b := by intro hh; rcases hh.2 with hh|hh <;> omega
      have hprev := ih (by omega) hn
      exact (bound_symm a (b+1)).mpr (bound_step b a h5 ha ((bound_symm a b).mp hprev))

theorem frobenius_bound (a b : Nat) (ha : 0<a) (hb : 0<b) (hs : ¬ Special a b) : Bound a b := by
  induction a with
  | zero => omega
  | succ a ih =>
    by_cases h : a+1<=5
    · exact bound_small_left (a+1) b ha h hb hs
    · have h5 : 5<=a := by omega
      have hn : ¬ Special a b := by intro hh; rcases hh.1 with hh|hh <;> omega
      exact bound_step a b h5 hb (ih (by omega) hn)

-- If a,b are both 3 or 4, the squared norm of J-E is bounded by
-- 15/2, 21/2, 29/2 respectively, by its quadratic characteristic equation.
theorem special33 : 48 < 7^2 ∧ 15*5^6 < 2*7^6 := by decide
theorem special34 : 97 < 10^2 ∧ 21*5^7 < 2*7^7 := by decide
theorem special44 : 189 < 14^2 ∧ 29*5^8 < 2*7^8 := by decide

theorem large_width (w : Nat) (hw : 5<=w) : w*5^w <= 7^w := by
  induction w with
  | zero => omega
  | succ w ih =>
    by_cases h : w=4
    · subst w; decide
    · have h5 : 5<=w := by omega
      have hprev := ih h5
      have hstep : 5*(w+1) <= 7*w := by omega
      rw [Nat.pow_succ,Nat.pow_succ]
      calc
        (w+1)*(5^w*5) = (5*(w+1))*5^w := by ac_rfl
        _ <= (7*w)*5^w := Nat.mul_le_mul_right _ hstep
        _ = 7*(w*5^w) := by ac_rfl
        _ <= 7*7^w := Nat.mul_le_mul_left _ hprev
        _ = 7^w*7 := by ac_rfl

theorem integer_break (w : Nat) (hw : 0<w) : w^3 <= 3^w := by
  induction w with
  | zero => omega
  | succ w ih =>
    by_cases hs : w<=2
    · have e : w=0 ∨ w=1 ∨ w=2 := by omega
      rcases e with rfl|rfl|rfl <;> decide
    · have hw3 : 3<=w := by omega
      have h1 : 3*(w+1)<=4*w := by omega
      have hp := Nat.pow_le_pow_left h1 3
      rw [Nat.mul_pow,Nat.mul_pow] at hp
      have hstep : (w+1)^3 <= 3*w^3 := by omega
      rw [Nat.pow_succ 3 w]
      exact Nat.le_trans hstep (by simpa [Nat.mul_comm] using Nat.mul_le_mul_left 3 (ih (by omega)))

-- For n>=240, (rho/(7/5))^(n-64) > 7*n/10.
-- Cubing removes every irrational constant: (375/343)^(n-64) > (7*n/10)^3.
theorem growth_step (n : Nat) (hn : 100<=n) : (7*(n+1))^3*343 <= (7*n)^3*375 := by
  have h : 100*(n+1)<=101*n := by omega
  have hp := Nat.pow_le_pow_left h 3
  rw [Nat.mul_pow,Nat.mul_pow] at hp
  have hs : (n+1)^3*343<=n^3*375 := by omega
  rw [Nat.mul_pow,Nat.mul_pow]
  simpa only [Nat.mul_assoc] using Nat.mul_le_mul_left (7^3) hs

theorem cutoff_step (n x y : Nat) (hn : 100<=n) (ih : (7*n)^3*x < 1000*y) :
    (7*(n+1))^3*(x*343) < 1000*(y*375) := by
  have hs := growth_step n hn
  calc
    (7*(n+1))^3*(x*343) = ((7*(n+1))^3*343)*x := by ac_rfl
    _ <= ((7*n)^3*375)*x := Nat.mul_le_mul_right _ hs
    _ = ((7*n)^3*x)*375 := by ac_rfl
    _ < (1000*y)*375 := Nat.mul_lt_mul_of_pos_right ih (by decide)
    _ = 1000*(y*375) := by ac_rfl

theorem cutoff (k : Nat) : (7*(240+k))^3*343^(176+k) < 1000*375^(176+k) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show 240+(k+1)=(240+k)+1 by omega,show 176+(k+1)=(176+k)+1 by omega,Nat.pow_succ 343 (176+k),Nat.pow_succ 375 (176+k)]
    exact cutoff_step (240+k) (343^(176+k)) (375^(176+k)) (by omega) ih

theorem cutoff_all (n : Nat) (hn : 240<=n) : (7*n)^3*343^(n-64) < 1000*375^(n-64) := by
  have e : n=240+(n-240) := by omega
  have h := cutoff (n-240)
  rw [← e] at h
  have e' : 176+(n-240)=n-64 := by omega
  rw [e'] at h
  exact h

-- All three residue comparisons exceed 1/140, and the same-side error
-- 50*rho^(-22) is <3/140 (the latter uses rho>7/5).
theorem residue_gap : 140*8 > 1089 ∧ 140*12 > 529 ∧ 140*68 > 2277 := by decide
theorem side_error : 50*140*5 < 3*7*3^7 := by decide

#print axioms frobenius_bound
#print axioms special33
#print axioms special34
#print axioms special44
#print axioms large_width
#print axioms integer_break
#print axioms cutoff_all
#print axioms residue_gap
#print axioms side_error
end GeodesicSpectral91
