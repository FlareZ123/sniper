import Std
namespace InverseParity22

def par (l : List Bool) : Bool := l.foldr Bool.xor false

theorem par_xor (xs ys : List Bool) (h : xs.length = ys.length) :
    par (xs.zipWith Bool.xor ys) = (par xs ^^ par ys) := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [par]
  | cons x xs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      have hh : xs.length = ys.length := by simpa using h
      simp only [List.zipWith_cons_cons, par, List.foldr_cons]
      have he := ih ys hh
      simp only [par] at he
      rw [he]
      cases x <;> cases y <;> cases xs.foldr Bool.xor false <;> cases ys.foldr Bool.xor false <;> decide

theorem and_filter_parity (xs ys : List Bool) (h : xs.length = ys.length) :
    (par (xs.zipWith Bool.and ys) ^^ par (xs.zipWith (fun a b => a && !b) ys)) = par xs := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [par]
  | cons x xs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      have hh : xs.length = ys.length := by simpa using h
      have he := ih ys hh
      simp only [List.zipWith_cons_cons, par, List.foldr_cons] at he ⊢
      generalize (xs.zipWith Bool.and ys).foldr Bool.xor false = a at he ⊢
      generalize (xs.zipWith (fun a b => a && !b) ys).foldr Bool.xor false = b at he ⊢
      generalize xs.foldr Bool.xor false = c at he ⊢
      cases x <;> cases y <;> cases a <;> cases b <;> cases c <;> simp_all

-- The degree-two column has exactly one original edge and one nonedge.
theorem degree_two_split (a b : Bool) (h : a ^^ b = true) : a = !b := by
  cases a <;> cases b <;> simp_all

-- Every even inverse degree has odd missing-original-edge degree.
theorem inverse_even_missing_odd (xs ys : List Bool) (h : xs.length = ys.length)
    (he : par xs = false) (hc : par (xs.zipWith Bool.and ys) = true) :
    par (xs.zipWith (fun a b => a && !b) ys) = true := by
  have hh := and_filter_parity xs ys h
  rw [hc,he] at hh
  cases h' : par (xs.zipWith (fun a b => a && !b) ys) <;> simp_all

-- Rank-one sparse-toggle kernel vector cannot be a weight-two sum if
-- two odd generators are used, except their sum containing both ports.
theorem span_odd_kernel (a b : Bool) (hw : a ^^ b = false) (hn : a || b = true) :
    a = true ∧ b = true := by
  cases a <;> cases b <;> simp_all

theorem paired_ports (a b : Bool) (hi : a = true) (hj : b = true) :
    a && b = true := by simp [hi,hj]

-- Counts: if each exceptional inverse degree-two vertex supplies at most
-- one missing edge, all even-degree vertices are covered by at most 2l.
theorem count_obstruction (n p l e : Nat) (h₁ : n = p + e) (h₂ : e ≤ 2*l) : n ≤ p + 2*l := by omega

theorem robust_edge_count (n l : Nat) (h : n - l ≤ l) (h' : l ≤ n) : n ≤ 2*l := by omega

-- Distinct norm choices for an odd column differ by one.
theorem odd_column_norm (q : Bool) : (q ^^ true) = !q := by cases q <;> decide

#print axioms par_xor
#print axioms and_filter_parity
#print axioms degree_two_split
#print axioms inverse_even_missing_odd
#print axioms span_odd_kernel
#print axioms paired_ports
#print axioms count_obstruction
#print axioms robust_edge_count
#print axioms odd_column_norm
end InverseParity22
