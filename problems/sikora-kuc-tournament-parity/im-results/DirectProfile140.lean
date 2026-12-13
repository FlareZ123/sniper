import Std

namespace DirectProfile140

-- All certificates concern finite lists and exact integer/rational algebra.
def prodCross (s : V → V → Int) (u d : List V) : Int :=
  (u.map fun x => (d.map fun y => s x y).prod).prod

theorem prodMapMul (xs : List V) (f g : V → Int) :
    (xs.map (fun x => f x * g x)).prod = (xs.map f).prod * (xs.map g).prod := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.prod_cons, ih]
    ac_rfl

theorem prodMapNeg (xs : List V) (f : V → Int) :
    (xs.map (fun x => -f x)).prod = (-1 : Int)^xs.length * (xs.map f).prod := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.prod_cons, List.length_cons, ih, Int.pow_succ]
    rw [show -f x = (-1 : Int) * f x by simp]
    ac_rfl

theorem crossConsRight (s : V → V → Int) (u d : List V) (x : V) :
    prodCross s u (x :: d) = (u.map (fun y => s y x)).prod * prodCross s u d := by
  unfold prodCross
  simp only [List.map_cons, List.prod_cons]
  exact prodMapMul u (fun y => s y x) (fun y => (d.map fun z => s y z).prod)

-- Exchanging the short and long parts of a skew-product cut is exact.
theorem crossSwap (s : V → V → Int) (h : ∀ x y, s x y = -s y x)
    (u d : List V) :
    prodCross s u d = (-1 : Int)^(u.length * d.length) * prodCross s d u := by
  induction u with
  | nil =>
    unfold prodCross
    simp only [List.map_nil, List.prod_nil, List.length_nil, Nat.zero_mul, Int.pow_zero, Int.one_mul]
    induction d with
    | nil => rfl
    | cons x d ih =>
      simp only [List.map_cons, List.prod_cons, Int.one_mul]
      exact ih
  | cons x u ih =>
    have hp : (d.map (fun y => s x y)).prod = (-1 : Int)^d.length * (d.map (fun y => s y x)).prod := by
      calc
        _ = (d.map (fun y => -s y x)).prod := by
          have he : (fun y => s x y) = (fun y => -s y x) := funext (h x)
          rw [he]
        _ = _ := prodMapNeg d (fun y => s y x)
    change (d.map fun y => s x y).prod * prodCross s u d = _
    rw [ih, hp, crossConsRight, List.length_cons, Nat.succ_mul, Int.pow_add]
    ac_rfl

-- Product of evaluations of a sign-character group respects products.
-- This is the outside-profile consistency mechanism; no rank assumption
-- about the sampled rows themselves is used.
theorem evaluationCharacter (ys : List V) (f g : V → Int) :
    (ys.map (fun y => f y * g y)).prod = (ys.map f).prod * (ys.map g).prod :=
  prodMapMul ys f g

#print axioms crossSwap
#print axioms evaluationCharacter
end DirectProfile140
