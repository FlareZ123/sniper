import Std

namespace BoundaryBulk89

-- Three local exchange constraints reduce the six-type table to a
-- constant plus its two individual descent indicators. Lex order:
-- 123, 132, 213, 231, 312, 321.
theorem triple_gauge (a b c d e f : Int)
    (h1 : b = d) (h2 : c = e) (h3 : a + f = b + c) :
    ∃ k l r : Int, a = k ∧ b = k+r ∧ c = k+l ∧
      d = k+r ∧ e = k+l ∧ f = k+l+r := by
  refine ⟨a,c-a,b-a,?_,?_,?_,?_,?_,?_⟩ <;> omega

-- Signature jump when an adjacent interior pair moves across the left or
-- right endpoint's value. This is the exact relation used analytically.
theorem left_jump (l123 l132 l213 l231 l312 l321 : Int) :
    (l132-l123)-(l321-l312) =
      -1-((-1+l231-l132-l312+l213)+(l321-l231-l213+l123)) := by omega

theorem right_jump (r123 r132 r213 r231 r312 r321 : Int) :
    (r321-r231)-(r213-r123) =
      -1-((r312-r321-r123+r132)+(-1+r213-r312-r132+r231)) := by omega

-- At most two exceptional endpoint positions can compensate for the
-- change in the count of ordinary left-of-middle signatures.
theorem split_bound (r L a b : Nat) (hr : 1 ≤ r) (hL : 1 ≤ L)
    (ha : a ≤ 2) (hb : b ≤ 2) (h : r-1+a = L-1+b) :
    r ≤ L+2 ∧ L ≤ r+2 := by omega

-- The bounded-versus-unbounded exchange obstruction, in integer form.
-- The manuscript uses the identical ordered-field inequality over reals.
theorem bounded_swap (K d e t : Int) (hK : 0 ≤ K)
    (hd : -K ≤ d ∧ d ≤ K) (he : -K ≤ e ∧ e ≤ K)
    (ht : 2*K+1 < t) : t+d ≠ e+1 ∧ t+d ≠ e-1 ∧
      t+d ≠ e ∧ t+d ≠ -t+e := by omega

-- If both split internal path segments have length at most two, their
-- total cannot reach five; reversal must expose a nonexceptional edge.
theorem segment_length (a b : Nat) (h : 5 ≤ a+b) :
    3 ≤ a ∨ 3 ≤ b := by omega

#print axioms triple_gauge
#print axioms left_jump
#print axioms right_jump
#print axioms split_bound
#print axioms bounded_swap
#print axioms segment_length
end BoundaryBulk89
