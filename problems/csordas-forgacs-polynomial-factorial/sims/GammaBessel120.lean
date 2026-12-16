import Std

namespace GammaBessel120

/-- Coefficients in z of A_j,C_j, where D^j B_nu=A_j B_nu+C_j D B_nu.
    Integer-indexed coefficients vanish at negative indices. -/
def pair (nu : Rat) : Nat → Int → Rat × Rat
  | 0, k => (if k = 0 then 1 else 0, 0)
  | j+1, k =>
    let p := pair nu j k
    ((k : Rat)*p.1 + (pair nu j (k-1)).2,
     p.1 + ((k : Rat)-nu)*p.2)

def A (nu : Rat) (j : Nat) (k : Int) := (pair nu j k).1
def C (nu : Rat) (j : Nat) (k : Int) := (pair nu j k).2

theorem A_succ (nu : Rat) (j : Nat) (k : Int) :
    A nu (j+1) k = (k : Rat)*A nu j k + C nu j (k-1) := rfl

theorem C_succ (nu : Rat) (j : Nat) (k : Int) :
    C nu (j+1) k = A nu j k + ((k : Rat)-nu)*C nu j k := rfl

theorem negative_support (nu : Rat) (j : Nat) (k : Int) (hk : k < 0) :
    A nu j k = 0 ∧ C nu j k = 0 := by
  induction j generalizing k with
  | zero => simp [A, C, pair, show k ≠ 0 by omega]
  | succ j ih =>
    have h := ih k hk
    have h' := ih (k-1) (by omega)
    rw [A_succ, C_succ, h.1, h.2, h'.2]
    grind

structure EvenFacts (nu : Rat) (h : Nat) : Prop where
  asup : ∀ k : Int, (h : Int) < k → A nu (2*h) k = 0
  csup : ∀ k : Int, (h : Int) ≤ k → C nu (2*h) k = 0
  alead : A nu (2*h) h = 1
  csub : C nu (2*h) ((h : Int)-1) = (h : Rat)*((h : Rat)-1-nu)

structure OddFacts (nu : Rat) (h : Nat) : Prop where
  asup : ∀ k : Int, (h : Int) < k → A nu (2*h+1) k = 0
  csup : ∀ k : Int, (h : Int) < k → C nu (2*h+1) k = 0
  asub : A nu (2*h+1) h = (h : Rat)*((h : Rat)-nu)
  clead : C nu (2*h+1) h = 1

theorem odd_from_even (nu : Rat) (h : Nat) (e : EvenFacts nu h) : OddFacts nu h := by
  constructor
  · intro k hk
    rw [A_succ, e.asup k hk, e.csup (k-1) (by omega)]
    grind
  · intro k hk
    rw [C_succ, e.asup k hk, e.csup k (by omega)]
    grind
  · rw [A_succ, e.alead, e.csub, Rat.intCast_natCast]
    grind
  · rw [C_succ, e.alead, e.csup h (by omega)]
    grind

theorem even_from_odd (nu : Rat) (h : Nat) (o : OddFacts nu h) : EvenFacts nu (h+1) := by
  have hj : 2*(h+1) = (2*h+1)+1 := by omega
  have hcast : ((h+1 : Nat) : Int) = (h : Int)+1 := by omega
  constructor
  · intro k hk
    rw [hj, A_succ, o.asup k (by omega), o.csup (k-1) (by omega)]
    grind
  · intro k hk
    rw [hj, C_succ, o.asup k (by omega), o.csup k (by omega)]
    grind
  · rw [hj, A_succ, hcast, o.asup ((h : Int)+1) (by omega)]
    have hh : (h : Int)+1-1 = (h : Int) := by omega
    rw [hh, o.clead]
    grind
  · rw [hj, hcast]
    have hh : (h : Int)+1-1 = (h : Int) := by omega
    rw [hh, C_succ, o.asub, o.clead, Rat.intCast_natCast]
    grind

theorem even_facts (nu : Rat) (h : Nat) : EvenFacts nu h := by
  induction h with
  | zero =>
    constructor
    · intro k hk; simp [A, pair, show k ≠ 0 by omega]
    · intro k _; rfl
    · simp [A, pair]
    · simp [C, pair]
  | succ h ih => exact even_from_odd nu h (odd_from_even nu h ih)

theorem odd_facts (nu : Rat) (h : Nat) : OddFacts nu h :=
  odd_from_even nu h (even_facts nu h)

/-- Normalized Taylor coefficients of 0F1(;nu+1;z). -/
def bcoeff (nu : Rat) : Nat → Rat
  | 0 => 1
  | k+1 => bcoeff nu k / (((k+1 : Nat) : Rat)*(((k+1 : Nat) : Rat)+nu))

theorem bessel_ode_coeff (nu : Rat) (hnu : -1 < nu) (k : Nat) :
    (((k+1 : Nat) : Rat)*(((k+1 : Nat) : Rat)+nu))*bcoeff nu (k+1) = bcoeff nu k := by
  have hk : (1 : Rat) ≤ ((k+1 : Nat) : Rat) := by grind
  have hn : (0 : Rat) < ((k+1 : Nat) : Rat) + nu := by grind
  have hd : (0 : Rat) < ((k+1 : Nat) : Rat)*(((k+1 : Nat) : Rat)+nu) :=
    Rat.mul_pos (by grind) hn
  rw [bcoeff, Rat.mul_comm]
  exact Rat.div_mul_cancel (by grind)

/-- The compensating odd polynomial kQ(k^2) uses Q=eta*P'-zP''.
    This is its actual coefficient at z^(h-1), for h>=1. -/
def compensation (eta a : Rat) (h : Nat) : Rat :=
  a * (h : Rat) * (eta - ((h : Rat)-1))

theorem compensation_positive (eta a : Rat) (d h : Nat)
    (ha : 0 < a) (hh : 1 ≤ h) (hd : h ≤ d) (he : (d : Rat)-1 < eta) :
    0 < compensation eta a h := by
  unfold compensation
  have hp : (0 : Rat) < (h : Rat) := Rat.natCast_pos.mpr (by omega)
  have hb : (h : Rat) ≤ (d : Rat) := Rat.natCast_le_natCast.mpr hd
  have hq : (0 : Rat) < eta-((h : Rat)-1) := by grind
  exact Rat.mul_pos (Rat.mul_pos ha hp) hq

theorem compensation_identity (nu eta a : Rat) (h : Nat) :
    a*(h : Rat)*((h : Rat)-1-nu)+compensation eta a h =
    -(nu-eta)*(a*(h : Rat)) := by
  unfold compensation
  grind

theorem top_even_nonnegative (nu a b : Rat) (d : Nat)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hn : nu ≤ (d : Rat)-1) :
    0 ≤ a*(d : Rat)*((d : Rat)-1-nu)+b := by
  have hd : 0 ≤ (d : Rat) := by grind
  have hx : 0 ≤ (d : Rat)-1-nu := by grind
  exact Rat.add_nonneg (Rat.mul_nonneg (Rat.mul_nonneg ha hd) hx) hb

/-- Cleared numerator of the Riccati crossing equation; no division hypotheses
    are hidden in this identity. The equations express q=-u/v and q'. -/
theorem riccati_cleared (t v u nu q qp up vp r rp : Rat)
    (hq : v*q = -u) (hqp : v*v*qp = -(up*v-u*vp))
    (hr : r = q) (hrp : t*rp = -t-r*r-nu*r) :
    t*v*v*(rp-qp) = -t*v*v-u*u+nu*u*v+t*(up*v-u*vp) := by
  grind

theorem even_bound_parity (N d realCount nonrealCount : Nat)
    (hdeg : realCount+nonrealCount ≤ N+d)
    (hreal : N+1 ≤ realCount+d)
    (hpar : nonrealCount%2 = 0) (hd : 1 ≤ d) :
    nonrealCount ≤ 2*d-2 := by omega

theorem full_bound_parity (d c N realCount nonrealCount : Nat)
    (hc : c ≤ d)
    (hdeg : realCount+nonrealCount ≤ N+d)
    (hreal : N ≤ realCount+1+c)
    (hpar : nonrealCount%2=0) : nonrealCount ≤ 2*d := by omega

#print axioms negative_support
#print axioms even_facts
#print axioms odd_facts
#print axioms bessel_ode_coeff
#print axioms compensation_positive
#print axioms compensation_identity
#print axioms top_even_nonnegative
#print axioms riccati_cleared
#print axioms even_bound_parity
#print axioms full_bound_parity
end GammaBessel120
