import Std

namespace PowerCriterion23

-- The strict comparison of consecutive binomial-weighted ratio averages.
-- We formulate the algebra for arbitrary ordered finite lists of triples.
structure Datum where
  w : Rat
  v : Rat
  r : Rat

def W : List Datum → Rat
  | [] => 0
  | x :: xs => x.w + W xs

def V : List Datum → Rat
  | [] => 0
  | x :: xs => x.v + V xs

def WR : List Datum → Rat
  | [] => 0
  | x :: xs => x.w*x.r + WR xs

def VR : List Datum → Rat
  | [] => 0
  | x :: xs => x.v*x.r + VR xs

def term (x y : Datum) : Rat := (x.r-y.r)*(x.w*y.v-y.w*x.v)

def cross (x : Datum) : List Datum → Rat
  | [] => 0
  | y :: ys => term x y + cross x ys

def pairs : List Datum → Rat
  | [] => 0
  | x :: xs => cross x xs + pairs xs

def monotone : List Datum → Prop
  | [] => True
  | x :: xs => (∀ y ∈ xs, y.r ≤ x.r ∧ y.w*x.v ≤ x.w*y.v) ∧ monotone xs

theorem cross_identity (x : Datum) (xs : List Datum) :
    cross x xs = x.r*x.w*V xs - x.r*x.v*W xs - x.w*VR xs + x.v*WR xs := by
  induction xs with
  | nil => simp only [cross, V, W, VR, WR]; grind
  | cons y ys ih => simp only [cross, term, W, V, WR, VR, ih]; grind

theorem pair_identity (xs : List Datum) :
    pairs xs = WR xs * V xs - VR xs * W xs := by
  induction xs with
  | nil => simp only [pairs, W, V, WR, VR]; grind
  | cons x xs ih => simp only [pairs, cross_identity, W, V, WR, VR, ih]; grind

theorem term_nonneg (x y : Datum) (hr : y.r ≤ x.r) (hd : y.w*x.v ≤ x.w*y.v) :
    0 ≤ term x y := by
  unfold term
  exact Rat.mul_nonneg (by grind) (by grind)

theorem cross_nonneg (x : Datum) (xs : List Datum)
    (h : ∀ y ∈ xs, y.r ≤ x.r ∧ y.w*x.v ≤ x.w*y.v) :
    0 ≤ cross x xs := by
  induction xs with
  | nil => simp [cross]
  | cons y ys ih =>
    have hy := h y List.mem_cons_self
    have ht : ∀ z ∈ ys, z.r ≤ x.r ∧ z.w*x.v ≤ x.w*z.v :=
      fun z hz => h z (List.mem_cons_of_mem y hz)
    exact Rat.add_nonneg (term_nonneg x y hy.1 hy.2) (ih ht)

theorem pairs_nonneg (xs : List Datum) (h : monotone xs) : 0 ≤ pairs xs := by
  induction xs with
  | nil => simp [pairs]
  | cons x xs ih =>
    exact Rat.add_nonneg (cross_nonneg x xs h.1) (ih h.2)

theorem strict_pair_comparison (x y : Datum) (xs : List Datum)
    (h : monotone (x :: y :: xs)) (hr : y.r < x.r) (hd : y.w*x.v < x.w*y.v) :
    VR (x :: y :: xs) * W (x :: y :: xs) <
      WR (x :: y :: xs) * V (x :: y :: xs) := by
  have ht : 0 < term x y := Rat.mul_pos (by grind) (by grind)
  have hc : 0 ≤ cross x xs := cross_nonneg x xs (fun z hz => h.1 z (List.mem_cons_of_mem y hz))
  have hp := pairs_nonneg (y :: xs) h.2
  have he := pair_identity (x :: y :: xs)
  have hn : 0 < pairs (x :: y :: xs) := by
    change 0 < term x y + cross x xs + pairs (y :: xs)
    grind
  grind

-- Newton coefficient scaling: the factorial / rising-factorial adjustment
-- preserves (strict) log concavity, via a stronger ratio than needed.
-- Here M=n-j>0, j>=1, a>0.  Denominators are cleared.
theorem newton_scaling_strict (M a j : Rat) (hM : 0 < M) (ha : 0 < a) (hj : 1 ≤ j) :
    M*(a+j-1) < (M+1)*(a+j) := by
  have h : 0 < M+a+j := by grind
  grind

#print axioms pair_identity
#print axioms pairs_nonneg
#print axioms strict_pair_comparison
#print axioms newton_scaling_strict

end PowerCriterion23
