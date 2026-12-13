import Std

/- The graph-of-maps chart for a connected bipartite graph with >=3 vertices.
   Each cross-row can be nonzero only at the neighbour of a leaf. Therefore
   every summand of each matrix product XY or YX is zero. -/
theorem cross_XY_zero {A B : Type} (edge : A → B → Prop)
    (leafA : A → Prop) (leafB : B → Prop)
    (X : B → A → Int) (Y : A → B → Int)
    (hX : ∀ b a, X b a ≠ 0 → leafB b ∧ edge a b)
    (hY : ∀ a b, Y a b ≠ 0 → leafA a ∧ edge a b)
    (hNo : ∀ a b, edge a b → leafA a → leafB b → False)
    (b b' : B) (a : A) : X b a * Y a b' = 0 := by
  by_cases hx : X b a = 0
  · simp [hx]
  by_cases hy : Y a b' = 0
  · simp [hy]
  exact False.elim (hNo a b (hX b a hx).2 (hY a b' hy).1 (hX b a hx).1)

theorem cross_YX_zero {A B : Type} (edge : A → B → Prop)
    (leafA : A → Prop) (leafB : B → Prop)
    (X : B → A → Int) (Y : A → B → Int)
    (hX : ∀ b a, X b a ≠ 0 → leafB b ∧ edge a b)
    (hY : ∀ a b, Y a b ≠ 0 → leafA a ∧ edge a b)
    (hNo : ∀ a b, edge a b → leafA a → leafB b → False)
    (a a' : A) (b : B) : Y a b * X b a' = 0 := by
  by_cases hy : Y a b = 0
  · simp [hy]
  by_cases hx : X b a' = 0
  · simp [hx]
  exact False.elim (hNo a b (hY a b hy).2 (hY a b hy).1 (hX b a' hx).1)

/- Zero individual summands imply a zero entire finite dot product. -/
theorem sum_of_zero_terms {A : Type} (l : List A) (f : A → Int)
    (h : ∀ a, f a = 0) : (l.map f).sum = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [h a, ih]

/- The block matrix (1 Y; X 1) has inverse (1 -Y; -X 1) when XY=YX=0.
   This abstract scalar identity is the cancellation used in multiplication. -/
theorem opposite_cross_cancel (u v xy : Int) (h : xy = 0) :
    u + v - v + xy = u ∧ v + u - u + xy = v := by
  omega

/- Dimension equality after quotient by the isolated-vertex radical. -/
theorem radical_dimension_balance (n h z a b d e w r : Nat)
    (hn : n = h+z) (hab : h = a+b) (hde : n = d+e)
    (hd : d = a+w) (he : e = b+r) : z = w+r := by
  omega
