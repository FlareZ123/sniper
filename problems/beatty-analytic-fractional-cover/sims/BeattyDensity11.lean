import Std

namespace BeattyDensity11

/-- Cross-multiplied logistic increment for normalized integer measures a/L and b/L. -/
theorem odds_gain (L a b p : Int)
    (ha : 0 ≤ a) (hab : a ≤ b) (_hL : b < L) (_hp : 0 < p)
    (hstep : a*(L-a) ≤ 2*p*L*(b-a)) :
    (2*p+1)*a*(L-b) ≤ 2*p*b*(L-a) := by
  have h := Int.mul_nonneg ha (by omega : 0 ≤ b-a)
  have he : 2*p*b*(L-a)-(2*p+1)*a*(L-b)=2*p*L*(b-a)-a*(L-a)+a*(b-a) := by grind
  omega

/-- If the complement has measure at least delta and the grid error at most half delta,
    the grid-averaged escape probability is at least half the actual missing measure.
    Integer numerator model for a common denominator. -/
theorem half_complement (L a err delta : Int)
    (hgap : delta ≤ L-a) (herr : 2*err ≤ delta) :
    L-a ≤ 2*(L-a-err) := by omega

/-- Every component of a thickened set has length at least delta; this
    bounds the total grid counting error, in cross-multiplied form. -/
theorem grid_error_gate (L d J p : Int)
    (hL : 0 < L) (hd : 0 < d) (hJ : J*d ≤ L)
    (hp : 2*L*L ≤ p*d*d) : 2*J*L ≤ p*d := by
  have h1 := Int.mul_le_mul_of_nonneg_left hJ (by omega : 0 ≤ 2*L)
  have e1 : 2*L*(J*d)=d*(2*J*L) := by grind
  have e2 : 2*L*L=2*L*L := rfl
  have e3 : p*d*d=d*(p*d) := by grind
  rw [e1] at h1
  rw [e3] at hp
  apply Int.le_of_mul_le_mul_left (a:=d) ?_ hd
  omega

/-- Abstract finite Markov count: nonnegative integer loss in each residue;
    at least threshold on all bad residues. -/
theorem markov_list (xs : List Int) (T : Int) (h : ∀ x ∈ xs, 0 ≤ x) :
    (Int.ofNat (xs.filter (fun x => decide (T ≤ x))).length)*T ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hxs : ∀ x ∈ xs, 0 ≤ x := fun x hx => h x (by simp [hx])
    have hi := ih hxs
    by_cases hT : T ≤ a
    · simp [hT]
      have he : ((Int.ofNat (xs.filter (fun x => decide (T ≤ x))).length)+1)*T = (Int.ofNat (xs.filter (fun x => decide (T ≤ x))).length)*T+T := by grind
      change ((Int.ofNat (xs.filter (fun x => decide (T ≤ x))).length)+1)*T ≤ a + xs.sum
      rw [he]; omega
    · simp [hT]
      change (Int.ofNat (xs.filter (fun x => decide (T ≤ x))).length)*T ≤ a + xs.sum
      omega

/-- Odd parity of the coefficient sum would contradict zero signed slope. -/
theorem signed_slope_even (P N : Int) (h : P-N=0) : ∃ k : Int, P+N=2*k := by
  exact ⟨P,by omega⟩

/-- Two separate zero-slope blocks give an even total character coefficient. -/
theorem two_blocks_even (P N Q R : Int) (h1 : P-N=0) (h2 : Q-R=0) :
    ∃ k : Int, P+N+Q+R=2*k := by
  exact ⟨P+Q,by omega⟩

#print axioms odds_gain
#print axioms half_complement
#print axioms grid_error_gate
#print axioms markov_list
#print axioms signed_slope_even
#print axioms two_blocks_even
end BeattyDensity11
