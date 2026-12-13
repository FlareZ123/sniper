import Std

/-! Algebraic certificate for the exact anchored cluster construction.
The real analytic proof (Beta moments, monotonicity, root continuity, and
Jacobi insertion) is given separately. Here the polynomial identities are
checked over Rat with unbounded symbolic parameters. -/
namespace DPVCluster142

def mult : List Nat → Nat → Nat
  | [], _ => 1
  | a::as, j => (j+a)*mult as j

theorem multiplier_shift (as : List Nat) (j : Nat) :
    mult (as.map (·+1)) j = mult as (j+1) := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    simp only [List.map_cons, mult, ih]
    rw [show j+(a+1) = j+1+a by omega]

theorem multiplier_selected (as : List Nat) (j : Nat) :
    mult (1::as.map (·+1)) j = (j+1)*mult as (j+1) := by
  simp only [mult, multiplier_shift]

theorem coalesced_anchor_cancel (k : Nat) (A B beta : Rat) :
    A^(k+1)*beta - (A+(k:Rat)*B)*A^k*beta + (k:Rat)*A^k*B*beta = 0 := by
  rw [Rat.pow_succ]
  grind

theorem anchor_expectation (b0 b1 v u : Rat) (h : b1 = v*b0) :
    b1-u*v*b0+(u-1)*b1 = 0 := by
  rw [h]
  grind

-- Let k=n+1. The left side is the termwise formal derivative of
-- (z-t)^k * (t+k*z-alpha). This factors into the two critical factors.
theorem coalesced_derivative_factor (n : Nat) (z t alpha : Rat) :
    ((n+1:Nat):Rat)*(z-t)^n*(t+((n+1:Nat):Rat)*z-alpha) +
      ((n+1:Nat):Rat)*(z-t)^(n+1) =
    ((n+1:Nat):Rat)*(z-t)^n*(((n+2:Nat):Rat)*z-alpha) := by
  rw [Rat.pow_succ]
  push_cast
  grind

def expect (atoms : List (Rat × Rat)) (f : Rat → Rat) : Rat :=
  match atoms with
  | [] => 0
  | (t,w)::rest => w*f t + expect rest f

theorem expect_factor (atoms : List (Rat × Rat)) (f : Rat → Rat) (a : Rat) :
    expect atoms (fun t => a*f t) = a*expect atoms f := by
  induction atoms with
  | nil => simp [expect]
  | cons v rest ih =>
    rcases v with ⟨t,w⟩
    simp only [expect, ih]
    grind

theorem expect_congr (atoms : List (Rat × Rat)) (f g : Rat → Rat)
    (h : ∀ t, f t = g t) : expect atoms f = expect atoms g := by
  induction atoms with
  | nil => rfl
  | cons v rest ih =>
    rcases v with ⟨t,w⟩
    simp only [expect, h, ih]

theorem coalesced_expectation_derivative (atoms : List (Rat × Rat))
    (n : Nat) (z alpha : Rat) :
    expect atoms (fun t => ((n+1:Nat):Rat)*(z-t)^n*
        (t+((n+1:Nat):Rat)*z-alpha) + ((n+1:Nat):Rat)*(z-t)^(n+1)) =
    (((n+1:Nat):Rat)*(((n+2:Nat):Rat)*z-alpha))*
      expect atoms (fun t => (z-t)^n) := by
  rw [← expect_factor]
  apply expect_congr
  intro t
  rw [coalesced_derivative_factor]
  grind

theorem uncoalesced_anchor (k : Nat) (s beta : Rat) :
    (s^k)*beta - s^k*beta = 0 := by grind

-- Combinatorial interval and cardinality bookkeeping.
theorem simple_interval_step (E j : Nat) (h : j ≤ E+1) :
    j ≤ E ∨ (∃ i, i ≤ E ∧ j = i+1) := by
  by_cases hh : j ≤ E
  · exact Or.inl hh
  · exact Or.inr ⟨E, Nat.le_refl E, by omega⟩

theorem alternating_interval_lower (m E : Nat) (h : m/2 ≤ E) :
    m ≤ 2*E+1 := by omega

def sumN (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_mono (f g : Nat → Nat) (n : Nat) (h : ∀ i, i<n → f i ≤ g i) :
    sumN f n ≤ sumN g n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    rw [sumN, sumN]
    exact Nat.add_le_add (ih (fun i hi => h i (by omega))) (h n (by omega))

theorem sumN_const (q n : Nat) : sumN (fun _ => q) n = n*q := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => rw [sumN, ih, Nat.succ_mul]

-- If q vanishing orders cross the jet cutoff k, each of the q final
-- deficits is >=q. The sum of those deficits is >=q^2.
theorem nullity_order_bound (q : Nat) (d : Nat → Nat) (h : ∀ i, i<q → q ≤ d i) :
    q*q ≤ sumN d q := by
  rw [← sumN_const q q]
  exact sumN_mono (fun _ => q) d q h

theorem double_root_nullity_one (q : Nat) (hq : 0<q) (h : q*q ≤ 2) : q=1 := by
  by_cases hn : q = 1
  · exact hn
  · have h2 : 2 ≤ q := by omega
    have h4 : 4 ≤ q*q := Nat.mul_le_mul h2 h2
    omega

#print axioms multiplier_shift
#print axioms multiplier_selected
#print axioms coalesced_anchor_cancel
#print axioms anchor_expectation
#print axioms coalesced_derivative_factor
#print axioms expect_factor
#print axioms expect_congr
#print axioms coalesced_expectation_derivative
#print axioms uncoalesced_anchor
#print axioms simple_interval_step
#print axioms alternating_interval_lower
#print axioms sumN_mono
#print axioms sumN_const
#print axioms nullity_order_bound
#print axioms double_root_nullity_one
end DPVCluster142
