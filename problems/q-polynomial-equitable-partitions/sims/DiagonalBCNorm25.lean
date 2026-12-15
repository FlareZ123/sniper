import Std.Tactic
set_option autoImplicit false
namespace DiagonalBCNorm25

-- Valuations measured in units of 1/e(P/3): Δ has valuation h,
-- and a quotient x/y of valuation at least 2 implies v(x) >= 3.
theorem valuation_gate (vx vy h : Int) (_hh : 0 < h)
    (hr : 2*h ≤ vx-vy) (hd : min vx vy = h) : 3*h ≤ vx := by
  omega

-- The Bezout identity, applied in the manuscript in O_F rather than Z.
theorem combine_ideals (x a b : Int) (h7 : x = 7*a) (h27 : x = 27*b) :
    x = 189*(4*b-a) := by omega

-- The absolute norm of an algebraic integer divisible by 189 has
-- magnitude at least 189^degree; the spectral bound is 105^degree.
theorem norm_gap (d : Nat) (hd : 0 < d) : 105^d < 189^d := by
  exact Nat.pow_lt_pow_left (by decide) (by omega)

-- On L_(7,k), A is separated from both B,C at k, even when k=17
-- and B,C collide. C is separated from A,B at 7.
theorem foreign_residues (k : Int) (hk : 11 ≤ k) (hprime : k ∈ ([11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97] : List Int) ∨ 105 < k) :
    105 % k ≠ 0 ∧ 54 % k ≠ 0 := by
  rcases hprime with h | h
  · simp only [List.mem_cons, List.not_mem_nil, or_false] at h
    rcases h with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst k <;> decide
  · rw [Int.emod_eq_of_lt (by decide) h, Int.emod_eq_of_lt (by decide) (by omega : 54 < k)]
    decide

-- Only the other label may move B -> C in a foreign lift of AB;
-- mixed W2 rules out AC. On lifting 7, C cannot occur and A cannot
-- occur after lifting the remaining foreign coordinate to primitive BB.
inductive L where | A | B | C deriving DecidableEq

theorem pair_gate (a b : L)
    (hA : a = .A ∨ b = .A)
    (huniq : ¬ (a = .A ∧ b = .A))
    (hnonconsecutive : ¬ ((a = .A ∧ b = .C) ∨ (a = .C ∧ b = .A))) :
    (a = .A ∧ b = .B) ∨ (a = .B ∧ b = .A) := by
  cases a <;> cases b <;> simp_all

theorem scalar_gate (a b : L)
    (ha : a ≠ .A ∧ b ≠ .A) (hc : a ≠ .C ∧ b ≠ .C) :
    a = .B ∧ b = .B := by cases a <;> cases b <;> simp_all

#print axioms valuation_gate
#print axioms combine_ideals
#print axioms norm_gap
#print axioms foreign_residues
#print axioms pair_gate
#print axioms scalar_gate
end DiagonalBCNorm25
