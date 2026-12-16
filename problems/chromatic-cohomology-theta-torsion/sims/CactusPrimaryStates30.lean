import Lean

/-! Elementary exact identities for the finite p-adic primary-state
recursion. The full module/graph and cyclic decomposition proofs are
analytic in cactus-primary-state-transfer-agent30.md. -/
namespace Agent30.CactusPrimaryStates

-- A finite cyclic factor of length e reduces to min(e,N). A free axis
-- reduces to N. The count of top-length finite axes is exactly the
-- number of original valuations at least N.
def topCount (N : Nat) (es : List Nat) : Nat :=
  (es.filter fun e => N <= e).length

def clipped (N : Nat) (es : List Nat) : List Nat := es.map (min N)

theorem top_count (N : Nat) (es : List Nat) :
    ((clipped N es).filter fun e => e == N).length = topCount N es := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    by_cases h : N <= e
    · simp [clipped,topCount,Nat.min_eq_left h,h] at ih ⊢
      omega
    · have hlt : e < N := by omega
      have hn : e ≠ N := by omega
      simp [clipped,topCount,Nat.min_eq_right (Nat.le_of_lt hlt),hn,h] at ih ⊢
      exact ih

theorem no_hidden (N : Nat) (es : List Nat) (h : topCount N es = 0) :
    ∀ e ∈ es, e < N := by
  induction es with
  | nil => simp
  | cons a as ih =>
    have ha : a < N := by
      by_cases hge : N <= a
      · simp [topCount,hge] at h
      · omega
    have hb : topCount N as = 0 := by
      simpa [topCount,show ¬ N <= a by omega] using h
    intro e he
    simp only [List.mem_cons] at he
    rcases he with h | h
    · subst e; exact ha
    · exact ih hb e h

theorem stopping_exact (N free : Nat) (es : List Nat)
    (h : free + ((clipped N es).filter fun e => e == N).length = free) :
    clipped N es = es := by
  have hz : topCount N es = 0 := by rw [← top_count]; omega
  have hall := no_hidden N es hz
  clear h hz
  induction es with
  | nil => rfl
  | cons e es ih =>
    have he := hall e (by simp)
    have hs : ∀ a ∈ es, a < N := by intro a ha; exact hall a (by simp [ha])
    simp [clipped,Nat.min_eq_right (Nat.le_of_lt he),show List.map (min N) es=es from ih hs]

-- If every nonunit invariant is m-divisible, its p-exponent e>=v.
-- Saturation removes v from every exponent, and discards zero lengths.
-- The missing axes are exactly the original order-p^v axes.
theorem inflation_count (v : Nat) (es : List Nat)
    (h : ∀ e ∈ es, v <= e) :
    (es.filter fun e => e == v).length +
      ((es.map fun e => e-v).filter fun e => 0 < e).length = es.length := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    have he := h e (by simp)
    have hs : ∀ a ∈ es, v <= a := by intro a ha; exact h a (by simp [ha])
    have hi := ih hs
    by_cases heq : e=v
    · subst e
      simp
      omega
    · have hv : 0 < e-v := by omega
      simp [heq,hv]
      omega

theorem lift_positive (v e : Nat) (h : v <= e) : v+(e-v)=e := by omega

-- Row/column operations used in the chain-ring pivot algorithms are
-- exact identities before reduction; the choice of a least-valuation
-- pivot supplies these divisibilities in Z/p^N.
theorem row_inverse (a b c : Int) : (a-c*b)+c*b=a := by omega

theorem clear_pivot (z c : Int) : z*c-c*z=0 := by rw [Int.mul_comm z c]; omega

theorem col_update (a b c d t : Int) :
    (a-t*b)*c+b*(d+t*c)=a*c+b*d := by
  simp only [Int.sub_mul,Int.mul_add]
  rw [Int.mul_comm t b]
  simp only [Int.mul_assoc]
  omega

theorem congruence_scale (N a x : Nat) (p : Nat) (ha : a <= N)
    (hp : 0 < p) : p^N ∣ x*p^(N-a) ↔ p^a ∣ x := by
  have he : N=a+(N-a) := by omega
  have hpow : p^N=p^a*p^(N-a) := by
    rw [← Nat.pow_add]; congr 1
  rw [hpow]
  constructor
  · rintro ⟨k,hk⟩
    refine ⟨k,?_⟩
    have hpos : 0 < p^(N-a) := Nat.pow_pos hp
    have hx : x*p^(N-a) = (p^a*k)*p^(N-a) := by
      rw [hk]; ac_rfl
    exact Nat.eq_of_mul_eq_mul_right hpos hx
  · rintro ⟨k,rfl⟩
    exact ⟨k,by ac_rfl⟩

-- Composition maps across a graded interval: all interior identities
-- reduce to adding exponents, and the two boundary tests are exactly
-- the source annihilator and target functional conditions.
theorem interval_exponent (s t d : Nat) (hs : s <= d) (hd : d < t) :
    t-d=(t-(d+1))+1 := by omega

theorem interval_incoming (s l t : Nat) (hs : 0<s) (hl : 0<l)
    (ht : t=s+l-1) : t-(s-1)=l := by omega

#print axioms top_count
#print axioms no_hidden
#print axioms stopping_exact
#print axioms inflation_count
#print axioms lift_positive
#print axioms row_inverse
#print axioms clear_pivot
#print axioms col_update
#print axioms congruence_scale
#print axioms interval_exponent
#print axioms interval_incoming
end Agent30.CactusPrimaryStates
