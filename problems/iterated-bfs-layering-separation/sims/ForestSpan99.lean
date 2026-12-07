import Std

namespace ForestSpan99

-- A cycle carrying two labels separated by m cannot lie in an m-window.
theorem window_excludes_span {m i x y : Nat}
    (span : y >= x + m) (hx : i <= x) (hy : y < i + m) : False := by
  omega

theorem even_length_full_span (m : Nat) :
    m <= 2 * ((m + 1) / 2) := by omega

theorem even_length_double_span (m : Nat) :
    m <= 4 * ((m + 3) / 4) := by omega

theorem odd_length_double_span (m : Nat) :
    m <= 2 * (2 * ((m + 1) / 4) + 1) := by omega

theorem odd_length_parity (m : Nat) :
    (2 * ((m + 1) / 4) + 1) % 2 = 1 := by omega

theorem smallest_even_full_span (m l : Nat)
    (he : l % 2 = 0) (h : m <= l) : 2 * ((m + 1) / 2) <= l := by omega

theorem smallest_even_double_span (m l : Nat)
    (he : l % 2 = 0) (h : m <= 2*l) : 2 * ((m + 3) / 4) <= l := by omega

theorem smallest_odd_double_span (m l : Nat)
    (ho : l % 2 = 1) (h : m <= 2*l) : 2 * ((m + 1) / 4) + 1 <= l := by omega

-- Positive degree allocations to the two adjacent layer trees.
theorem allocation_budget {n total left right : Nat}
    (h : left + right = total) (hl : n <= left) (hr : n <= right) :
    n <= left ∧ left <= total - n ∧ n <= right ∧ right <= total - n := by omega

def chainOK (caps sizes : List Nat) : Bool :=
  match caps, sizes with
  | c0 :: cs, n0 :: ns =>
    let rec go (prev n : Nat) (cc nn : List Nat) : Bool :=
      match cc, nn with
      | [c], [k] => (0 < k) && (n+k-1 == c*k) && (1 <= prev)
      | c :: c' :: ct, k :: k' :: kt =>
        (0 < k) && (0 < k') && (n+k-1 + (k+k'-1) == c*k) &&
          go n k (c'::ct) (k'::kt)
      | _, _ => false
    match ns with
    | k :: _ => (0 < n0) && (n0+k-1 == c0*n0) && go n0 n0 cs ns
    | [] => false
  | _, _ => false

theorem cubic_chain : chainOK [3,3,3,3] [2,5,5,2] = true := by decide

theorem three_four_chain : chainOK [3,4,3,4,3] [4,9,16,9,4] = true := by decide

theorem three_five_chain : chainOK [3,5,3,5,3,5,3] [10,21,55,36,55,21,10] = true := by decide

-- Exact local obstruction for a lifted cycle at a maximum base-tree depth.
-- The two cycle neighbors must project to the same parent; a lift matching
-- then makes the two neighbors identical. Choosing a maximum on a finite
-- cycle and rooting each base tree are the analytic graph steps.
theorem lifted_cycle_max_contradiction {V W : Type}
    (proj : V -> W) (dep : W -> Nat) (E : V -> V -> Prop)
    (step : ∀ x y, E x y -> dep (proj x) + 1 = dep (proj y) ∨
                                dep (proj y) + 1 = dep (proj x))
    (parent : ∀ x y z, E x y -> E x z -> dep (proj y) < dep (proj x) ->
       dep (proj z) < dep (proj x) -> proj y = proj z)
    (matching : ∀ x y z, E x y -> E x z -> proj y = proj z -> y = z)
    (x y z : V) (hy : E x y) (hz : E x z)
    (my : dep (proj y) <= dep (proj x)) (mz : dep (proj z) <= dep (proj x))
    (neq : y ≠ z) : False := by
  have hy' := step x y hy
  have hz' := step x z hz
  have ly : dep (proj y) < dep (proj x) := by omega
  have lz : dep (proj z) < dep (proj x) := by omega
  exact neq (matching x y z hy hz (parent x y z hy hz ly lz))

#print axioms window_excludes_span
#print axioms even_length_full_span
#print axioms even_length_double_span
#print axioms odd_length_double_span
#print axioms odd_length_parity
#print axioms smallest_even_full_span
#print axioms smallest_even_double_span
#print axioms smallest_odd_double_span
#print axioms allocation_budget
#print axioms cubic_chain
#print axioms three_four_chain
#print axioms three_five_chain
#print axioms lifted_cycle_max_contradiction
end ForestSpan99
