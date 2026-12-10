import Std

/- The exact integer certificate rule used by the rank-inequality checker.
   No axioms beyond Lean's standard foundations; no floating point. -/

def dot : List Int → List Int → Int
  | a :: as, b :: bs => a*b + dot as bs
  | _, _ => 0

inductive Nonneg : List Int → Prop
  | nil : Nonneg []
  | cons {x xs} : 0 ≤ x → Nonneg xs → Nonneg (x :: xs)

inductive RowLE : List Int → List Int → Prop
  | nil : RowLE [] []
  | cons {a b as bs} : a ≤ b → RowLE as bs → RowLE (a :: as) (b :: bs)

theorem dot_nonneg (a b : List Int) (ha : Nonneg a) (hb : Nonneg b) : 0 ≤ dot a b := by
  induction a generalizing b with
  | nil => simp [dot]
  | cons x xs ih =>
    cases b with
    | nil => simp [dot]
    | cons y ys =>
      cases ha with
      | cons hx hxs =>
        cases hb with
        | cons hy hys =>
          exact Int.add_nonneg (Int.mul_nonneg hx hy) (ih ys hxs hys)

theorem weighted_le (a b y : List Int) (h : RowLE a b)
    (hy : Nonneg y) : dot y a ≤ dot y b := by
  induction h generalizing y with
  | nil => cases y <;> simp [dot]
  | cons hab hrest ih =>
    cases y with
    | nil => simp [dot]
    | cons w ws =>
      cases hy with
      | cons hw hws =>
        exact Int.add_le_add (Int.mul_le_mul_of_nonneg_left hab hw) (ih ws hws)

theorem certificate_contradiction (lhs rhs weights cols vars : List Int)
    (hrow : RowLE lhs rhs) (hweights : Nonneg weights)
    (hcols : Nonneg cols) (hvars : Nonneg vars)
    (hassoc : dot weights lhs = dot cols vars)
    (hstrict : dot weights rhs < 0) : False := by
  have h1 := weighted_le lhs rhs weights hrow hweights
  have h2 := dot_nonneg cols vars hcols hvars
  omega

-- Linearization of a complete bipartite count when both sizes are at least 2.
theorem complete_bipartite_lower (n m : Int) (hn : 2 ≤ n) (hm : 2 ≤ m) :
    2*n+2*m-4 ≤ n*m := by
  have h := Int.mul_nonneg (show 0 ≤ n-2 by omega) (show 0 ≤ m-2 by omega)
  rw [Int.sub_mul, Int.mul_sub, Int.mul_sub] at h
  omega

#print axioms dot_nonneg
#print axioms weighted_le
#print axioms certificate_contradiction
#print axioms complete_bipartite_lower
