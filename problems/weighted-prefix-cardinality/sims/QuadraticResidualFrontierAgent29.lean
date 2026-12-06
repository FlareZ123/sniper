import Std

namespace QuadraticResidualFrontierAgent29

def Mono (k : Nat → Nat) : Prop := ∀ a b, a ≤ b → k a ≤ k b

-- A charge with source leading run i and index u lands at an active row
-- with leading run I <= i+u. If its missing cell is outside that row's
-- admissible interval, the u+1 residual thresholds k_i,...,k_(i+u)
-- all lie in the same window of width 2p-2 behind x.
theorem outside_typeA_window (k : Nat → Nat) (hk : Mono k)
    (p i j u I J b x s h r v w : Nat)
    (hiu : i+u < p) (hI : I ≤ i+u)
    (hx : i+j+k (i+u) ≤ x)
    (hr : x = k I+r) (hrp : r < p) (hJ : k r ≤ J)
    (hs : s ≤ k i+p-1) (hv : s = J+v)
    (hvout : b ≤ v) (hh : h=s+u)
    (hbad : J+v+k v > h)
    (hw : s=k i+w) (hwj : k w ≤ j) :
    ∀ a, i ≤ a → a ≤ i+u → k a ≤ x ∧ x ≤ k a+2*p-2 := by
  have hki := hk I (i+u) hI
  have hri : i+j ≤ r := by omega
  have hkr := hk i r (by omega)
  have hvw : v ≤ w := by omega
  have hkvw := hk v w hvw
  have hju : u < j := by omega
  have hcur : i+u+1 ≤ r := by omega
  have hkr2 := hk (i+u) r (by omega)
  intro a ha hb
  have hlow := hk i a ha
  have hhigh := hk a (i+u) hb
  constructor <;> omega

-- Type B uses a consecutive block of admissible residual indices from the
-- smallest leading index among its sources to the target boundary count.
theorem typeB_window (k : Nat → Nat) (hk : Mono k)
    (p i b j u I s h : Nat)
    (hiu : i+u < p) (hiI : i+u < I) (hIb : I ≤ u+b)
    (hs : s ≤ k i+p-1) (hh : h=s+u)
    (hb : ∀ a, a < b → j+a+k a ≤ h) :
    i < b ∧ (∀ a, i ≤ a → a < b → k a ≤ h ∧ h ≤ k a+2*p-2) := by
  have hib : i < b := by omega
  refine ⟨hib, ?_⟩
  intro a ha hab
  have hka := hk i a ha
  have hbound := hb a hab
  constructor <;> omega

-- If the active target has I<b and receives any type-A charge, the entire
-- extra boundary block I,...,b-1 is in a window of width 3p-3 behind h.
theorem extra_boundary_window (k : Nat → Nat) (hk : Mono k)
    (p i u I b J s h x : Nat)
    (hiu : i+u < p) (hI : I ≤ i+u) (hIb : I < b)
    (hx : k (i+u) ≤ x) (hxs : x ≤ k I+p-1)
    (hs : s ≤ k i+p-1) (hh : h=s+u)
    (hb : ∀ a, a < b → J+a+k a ≤ h) :
    ∀ a, I ≤ a → a < b → k a ≤ h ∧ h ≤ k a+3*p-3 := by
  have hki := hk i (i+u) (by omega)
  intro a ha hab
  have hka := hk I a ha
  have hbound := hb a hab
  constructor <;> omega

-- Allowed missing cells reduce the row's possible triple count by ma.
theorem loss_bound (I J b ma mo n : Nat)
    (hn : n+ma ≤ J+b) :
    ma+mo - ((I+J)-n) ≤ mo+(b-I) := by omega

theorem paid_outside (I J b ma mo good n : Nat)
    (hIb : b ≤ I) (hn : n+ma ≤ J+b)
    (hgood : good ≤ I-b) (hg : good ≤ mo) :
    ma+mo-((I+J)-n) ≤ mo-good := by omega

-- When h>=t, h=s+u with s<t,u<p localizes these target rows to p-1.
theorem long_budget_window (t p s u h : Nat)
    (hs : s < t) (hu : u < p) (hh : h=s+u) (ht : t ≤ h) :
    h-t < p-1 := by omega

-- Each threshold contributes at most 2p-1 and 3p-2 positions respectively.
-- The high and long-budget classes contribute at most 2p^2 and p(p-1).
theorem quadratic_budget (p X Y L Q : Nat) (hp : 0 < p)
    (hX : X ≤ p*(2*p-1)) (hY : Y ≤ p*(3*p-2))
    (hL : L ≤ p*(p-1)) (hQ : Q ≤ 2*p*p) :
    X+Y+L+Q ≤ 8*p*p-4*p := by
  have h1 : p*(2*p-1) = 2*p*p-p := by
    rw [Nat.mul_sub_left_distrib]
    simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  have h2 : p*(3*p-2) = 3*p*p-2*p := by
    rw [Nat.mul_sub_left_distrib]
    simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  have h3 : p*(p-1) = p*p-p := by
    rw [Nat.mul_sub_left_distrib, Nat.mul_one]
  have hbase : p ≤ p*p := by
    simpa using Nat.mul_le_mul_right p (show 1 ≤ p by omega)
  have e2 : 2*p*p = 2*(p*p) := by ac_rfl
  have e3 : 3*p*p = 3*(p*p) := by ac_rfl
  have e8 : 8*p*p = 8*(p*p) := by ac_rfl
  omega

#print axioms outside_typeA_window
#print axioms typeB_window
#print axioms extra_boundary_window
#print axioms loss_bound
#print axioms paid_outside
#print axioms long_budget_window
#print axioms quadratic_budget
end QuadraticResidualFrontierAgent29
