import Std

namespace RankMark129

def bx (xs : List Bool) : Bool := xs.foldr Bool.xor false

theorem bx_pointwise {α : Type} (xs : List α) (f g : α → Bool) :
    bx (xs.map (fun x => f x ^^ g x)) = (bx (xs.map f) ^^ bx (xs.map g)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, bx, List.foldr_cons] at ih ⊢
    rw [ih]
    cases f x <;> cases g x <;> cases (xs.map f).foldr Bool.xor false <;>
      cases (xs.map g).foldr Bool.xor false <;> rfl

theorem bx_congr {α : Type} (xs : List α) (f g : α → Bool)
    (h : ∀ x ∈ xs, f x = g x) : bx (xs.map f) = bx (xs.map g) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, bx, List.foldr_cons]
    rw [h x (by simp)]
    exact congrArg (Bool.xor (g x)) (ih (fun y hy => h y (by simp [hy])))

-- A marked undirected edge contributes iff its cut bits differ.
theorem cut_edge_split (c d w : Bool) : ((c ^^ d) && w) = ((c && w) ^^ (d && w)) := by
  cases c <;> cases d <;> cases w <;> rfl

theorem cut_sum_split (es : List (Bool × Bool × Bool)) :
    bx (es.map (fun e => (e.1 ^^ e.2.1) && e.2.2)) =
      (bx (es.map (fun e => e.1 && e.2.2)) ^^
       bx (es.map (fun e => e.2.1 && e.2.2))) := by
  rw [← bx_pointwise]
  apply bx_congr
  intro e he
  exact cut_edge_split e.1 e.2.1 e.2.2

-- Each triple records the endpoints of another pair and the dot-product bit
-- of its mark with the distinguished pair's mark.
def rowToPairs {α : Type} (a : α → α → Bool) (x : α)
    (ps : List (α × α × Bool)) : Bool :=
    bx (ps.map (fun p => p.2.2 && (a x p.1 ^^ a x p.2.1)))

def crossToPairs {α : Type} (a : α → α → Bool) (x y : α)
    (ps : List (α × α × Bool)) : Bool :=
    bx (ps.map (fun p => p.2.2 && ((a x p.1 ^^ a x p.2.1) ^^ (a y p.1 ^^ a y p.2.1))))

theorem row_pair_xor {α : Type} (a : α → α → Bool) (x y : α)
    (ps : List (α × α × Bool)) :
    (rowToPairs a x ps ^^ rowToPairs a y ps) = crossToPairs a x y ps := by
  unfold rowToPairs crossToPairs
  rw [← bx_pointwise]
  apply bx_congr
  intro p hp
  cases p.2.2 <;> cases a x p.1 <;> cases a x p.2.1 <;>
    cases a y p.1 <;> cases a y p.2.1 <;> rfl

-- If the mark has odd self-dot, the distinguished pair is part of its own
-- degree-parity subhost and its internal arc contributes exactly one.
theorem marked_pair_degree {α : Type} (a : α → α → Bool) (x y : α)
    (ps : List (α × α × Bool)) (b : Bool) (hs : (a x y ^^ a y x) = true) :
    (((b && a x y) ^^ rowToPairs a x ps) ^^
     ((b && a y x) ^^ rowToPairs a y ps)) = (b ^^ crossToPairs a x y ps) := by
  rw [← row_pair_xor]
  cases b <;> cases h1 : a x y <;> cases h2 : a y x <;>
    cases rowToPairs a x ps <;> cases rowToPairs a y ps <;> simp [h1,h2] at hs ⊢

#print axioms cut_sum_split
#print axioms row_pair_xor
#print axioms marked_pair_degree
end RankMark129
