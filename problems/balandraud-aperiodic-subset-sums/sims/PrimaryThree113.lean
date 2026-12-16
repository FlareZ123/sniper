import Std

set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

namespace PrimaryThree113

def F (m : Nat) : Nat := 1 + (m+1)^2/4

theorem literal_threshold (m n : Nat) : F m ≤ n ↔ m*(m+2)+4 ≤ 4*n := by
  have hsq : (m+1)^2 = m*(m+2)+1 := by grind
  have hr : (m*(m+2))%4 = 0 ∨ (m*(m+2))%4 = 3 := by
    have hc : m%4=0 ∨ m%4=1 ∨ m%4=2 ∨ m%4=3 := by omega
    rw [Nat.mul_mod, Nat.add_mod]
    rcases hc with h|h|h|h <;> simp [h]
  rw [F, hsq]
  omega

/-- Unreduced positive rational arithmetic for small kernel-checked constants.
All divisions have positive denominators and all subtractions below have
nonnegative rational results. No native arithmetic oracle is used. -/
structure Q where
  num : Nat
  den : Nat

instance (n : Nat) : OfNat Q n := ⟨⟨n,1⟩⟩
instance : Add Q := ⟨fun a b => ⟨a.num*b.den+b.num*a.den,a.den*b.den⟩⟩
instance : Mul Q := ⟨fun a b => ⟨a.num*b.num,a.den*b.den⟩⟩
instance : Div Q := ⟨fun a b => ⟨a.num*b.den,a.den*b.num⟩⟩
instance : Sub Q := ⟨fun a b => ⟨a.num*b.den-b.num*a.den,a.den*b.den⟩⟩
instance : Pow Q Nat := ⟨fun a n => ⟨a.num^n,a.den^n⟩⟩
instance : LT Q := ⟨fun a b => a.num*b.den < b.num*a.den⟩
instance (a b : Q) : Decidable (a < b) := inferInstanceAs (Decidable (a.num*b.den < b.num*a.den))
def Q.eqv (a b : Q) : Prop := a.num*b.den = b.num*a.den
instance (a b : Q) : Decidable (Q.eqv a b) := inferInstanceAs (Decidable (a.num*b.den = b.num*a.den))

def g9 (a : Nat) : Nat := max (9-F a) 3
def g27 (a : Nat) : Nat := max (27-F a) 9

theorem nine_caps : (List.range 5).all (fun a => decide
    (a+2*g9 a <= 64 ∧ (a-1)+g9 a-1 <= 7)) = true := by decide

theorem twentyseven_caps : (List.range 10).all (fun a => decide
    (a+2*g27 a <= 64 ∧ (a-1)+g27 a-1 <= 25)) = true := by decide

theorem nine_each (a : Nat) (ha : a <= 4) :
    a+2*g9 a <= 64 ∧ (a-1)+g9 a-1 <= 7 := by
  have h := List.all_eq_true.mp nine_caps a (List.mem_range.mpr (by omega))
  exact of_decide_eq_true h

theorem twentyseven_each (a : Nat) (ha : a <= 9) :
    a+2*g27 a <= 64 ∧ (a-1)+g27 a-1 <= 25 := by
  have h := List.all_eq_true.mp twentyseven_caps a (List.mem_range.mpr (by omega))
  exact of_decide_eq_true h

/-- The selected one-element slices pay the entire quotient under any proper
    period, even after losing B distinct images to its duplicate excess. -/
theorem lift_payment (n f r b g : Nat) (hr : 0 < r)
    (hf : f <= n) (hg : n-f <= g) (hq : n/r-1+b <= g)
    (hdiv : r <= n) : f+g >= n ∧ 1+(g-b) >= n/r := by
  have hpos : 1 <= n/r := Nat.le_div_iff_mul_le hr |>.mpr (by simpa using hdiv)
  omega

/-- The actual deficit of a projected antisymmetric half, not an assumed
    boundary bound. The input q >= (c+1)^2/3 comes from s <= sqrt(M). -/
theorem quotient_boundary_gap (c q z : Nat) (hc : 55 <= c)
    (hq : (c+1)^2 <= 3*q) (hz : 4*z < (c+1)*(c+2)+2)
    (hF : F c <= z) : c*c <= 13*min z (q-z) ∧ z-F (c-1) < c-13 := by
  have h1 : (c+1)^2 = c*c+2*c+1 := by grind
  have h2 : (c+1)*(c+2)+2 = c*c+3*c+4 := by grind
  have hc2 : c*c >= 55*c := Nat.mul_le_mul_right c hc
  have hs : (c-1+1)^2 = c*c := by
    have he : c-1+1 = c := by omega
    rw [he, Nat.pow_two]
  rw [h1] at hq
  rw [h2] at hz
  unfold F at hF
  rw [h1] at hF
  clear h1 h2
  constructor
  · simp only [Nat.min_def]
    split <;> omega
  · unfold F
    rw [hs]
    clear hs
    omega

/-- The forbidden odd prime-power endpoints for the prime 3 need no
    Diophantine black box. -/
theorem no_square_plus_one (k : Nat) : (k*k+1)%3 ≠ 0 := by
  have h : k%3=0 ∨ k%3=1 ∨ k%3=2 := by omega
  rw [Nat.add_mod, Nat.mul_mod]
  rcases h with h|h|h <;> simp [h]

theorem no_repunit_mod9 (k : Nat) : (k*k+k+1)%9 ≠ 0 := by
  have h : k%9=0 ∨ k%9=1 ∨ k%9=2 ∨ k%9=3 ∨ k%9=4 ∨ k%9=5 ∨ k%9=6 ∨ k%9=7 ∨ k%9=8 := by omega
  rw [Nat.add_mod (k*k+k) 1 9, Nat.add_mod (k*k) k 9, Nat.mul_mod k k 9]
  rcases h with h|h|h|h|h|h|h|h|h <;> simp [h]

/-- A split with discrepancy m/20 before correction needs at most m/40+1
    single-item flips to reach a target within one of half. The final inequality
    holds for an arbitrary subgroup's red count, regardless of which items flip. -/
theorem balance_correction (m r t a u v f : Nat)
    (hr1 : 40*r <= 21*m) (hr2 : 19*m <= 40*r)
    (ht1 : 2*t <= m+2) (ht2 : m <= 2*t+2)
    (hf : f = max (r-t) (t-r))
    (hu1 : 40*u <= 20*a+m) (hu2 : 20*a <= 40*u+m)
    (hv1 : v <= u+f) (hv2 : u <= v+f) :
    40*f <= m+40 ∧ 20*v <= 10*a+m+20 ∧ 10*a <= 20*v+m+20 := by
  rw [Nat.max_def] at hf
  split at hf <;> omega

/-- Constants in the manuscript: sqrt(3)>433/250, sqrt(X)>=300,
    X>=100000. Rational arithmetic is exact, with no floating oracle. -/
theorem scalar_constants :
    (433/250 : Q)^2 < 3 ∧
    (707/500 : Q)^2 < 2 ∧
    (707/500+1/100000 : Q)^2 < 2 ∧
    (707/500 : Q)*(1-250/433)-66/100000 > (250/433 : Q) ∧
    (4 : Q) < 3*(707/500-1/4-1/150-64/100000)^2 ∧
    (250/433 : Q)/2+1/20+2/141400 < (35/100 : Q) ∧
    (1+2/141400 : Q)/3+9/141400 < 1/2 ∧
    (1+2/141400 : Q)/200+(5/7)*(250/433) < 1/2 ∧
    (2/300+7/100000 : Q) < (1/10)*(7/10-2/100000) ∧
    (2/300+9/100000 : Q) < 1/10 ∧
    (8 : Q) < 9*(9/10 : Q)^2*2 ∧
    (1/6+1/100000^2 : Q) < (1-3/100000 : Q)^2/4 := by decide

theorem concentration_constant : 2160*100000^2 < 175^6 := by decide

#print axioms literal_threshold
#print axioms nine_caps
#print axioms twentyseven_caps
#print axioms nine_each
#print axioms twentyseven_each
#print axioms lift_payment
#print axioms quotient_boundary_gap
#print axioms no_square_plus_one
#print axioms no_repunit_mod9
#print axioms balance_correction
#print axioms scalar_constants
#print axioms concentration_constant
end PrimaryThree113
