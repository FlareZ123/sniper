import Std

namespace WangSwitch4

-- Multiaffine polynomials as a binary coefficient tree.  Leaves at a
-- smaller depth are allowed (unused later variables).
inductive ML where
  | leaf : Int -> ML
  | node : ML -> ML -> ML

open ML

def eval : ML -> List Int -> Int
  | leaf c, _ => c
  | node a _, [] => eval a []
  | node a b, x :: xs => eval a xs + x * eval b xs

def coeffDiv (m : Int) : ML -> Prop
  | leaf c => m ∣ c
  | node a b => coeffDiv m a ∧ coeffDiv m b

def grid : List Bool -> List Int := List.map (fun b => if b then 2 else 1)

def depth : ML -> Nat
  | leaf _ => 0
  | node a b => max (depth a) (depth b) + 1

-- Values at 1 and 2 determine all multiaffine coefficients modulo any m.
-- The grid vectors have exactly n coordinates, at least the tree depth.
theorem coefficients_from_grid (m : Int) (f : ML) (n : Nat)
    (hn : depth f ≤ n)
    (h : ∀ bs : List Bool, bs.length = n -> m ∣ eval f (grid bs)) : coeffDiv m f := by
  induction f generalizing n with
  | leaf c => simpa [eval, coeffDiv] using h (List.replicate n false) (by simp)
  | node a b ha hb =>
    cases n with
    | zero => simp [depth] at hn
    | succ n =>
      have hma : depth a ≤ max (depth a) (depth b) := Nat.le_max_left _ _
      have hmb : depth b ≤ max (depth a) (depth b) := Nat.le_max_right _ _
      simp only [depth] at hn
      have hna : depth a ≤ n := by omega
      have hnb : depth b ≤ n := by omega
      have hb' (bs : List Bool) (hs : bs.length = n) : m ∣ eval b (grid bs) := by
        have h1 := h (false :: bs) (by simp [hs])
        have h2 := h (true :: bs) (by simp [hs])
        simp [grid, eval] at h1 h2
        have hd := Int.dvd_sub h2 h1
        have he : (eval a (grid bs) + 2 * eval b (grid bs)) -
            (eval a (grid bs) + eval b (grid bs)) = eval b (grid bs) := by omega
        change m ∣ (eval a (grid bs) + 2 * eval b (grid bs)) -
            (eval a (grid bs) + eval b (grid bs)) at hd
        rwa [he] at hd
      have ha' (bs : List Bool) (hs : bs.length = n) : m ∣ eval a (grid bs) := by
        have h1 := h (false :: bs) (by simp [hs])
        change m ∣ eval a (grid bs) + 1 * eval b (grid bs) at h1
        simp only [Int.one_mul] at h1
        have hd := Int.dvd_sub h1 (hb' bs hs)
        simpa using hd
      exact ⟨ha n hna ha', hb n hnb hb'⟩

-- A nonzero coefficient produces a nonzero value on the fixed unit grid.
theorem nonzero_grid (m : Int) (f : ML) (n : Nat) (hn : depth f ≤ n)
    (h : ¬ coeffDiv m f) :
    ∃ bs : List Bool, bs.length = n ∧ ¬ m ∣ eval f (grid bs) := by
  classical
  by_cases hex : ∃ bs : List Bool, bs.length = n ∧ ¬ m ∣ eval f (grid bs)
  · exact hex
  · have hall (bs : List Bool) (hs : bs.length = n) : m ∣ eval f (grid bs) := by
      by_cases hd : m ∣ eval f (grid bs)
      · exact hd
      · exact False.elim (hex ⟨bs, hs, hd⟩)
    exact False.elim (h (coefficients_from_grid m f n hn hall))

-- Changing one bit suffices to cross a nonconstant Boolean cut of a cube.
theorem differing_edge (x y : List Bool) (f : List Bool -> Bool)
    (hLen : x.length = y.length) (h : f x ≠ f y) :
    ∃ pre post : List Bool,
      pre.length + 1 + post.length = x.length ∧
      f (pre ++ false :: post) ≠ f (pre ++ true :: post) := by
  induction x generalizing y f with
  | nil =>
    have hy : y = [] := List.eq_nil_of_length_eq_zero (by simpa using hLen.symm)
    subst y
    exact False.elim (h rfl)
  | cons a xs ih =>
    cases y with
    | nil => simp at hLen
    | cons b ys =>
      have ht : xs.length = ys.length := by simpa using hLen
      by_cases hc : f (a :: xs) = f (b :: xs)
      · have hd : (fun zs => f (b :: zs)) xs ≠ (fun zs => f (b :: zs)) ys := by
          intro he
          exact h (hc.trans he)
        obtain ⟨pre, post, hpre, hedge⟩ := ih ys (fun zs => f (b :: zs)) ht hd
        exact ⟨b :: pre, post, by simp only [List.length_cons]; omega, by simpa using hedge⟩
      · refine ⟨[], xs, by simp; omega, ?_⟩
        cases a <;> cases b <;> simp_all
        intro he
        exact hc he.symm

-- Holding all but one coordinate fixed leaves an affine integer function.
theorem affine_coordinate (f : ML) (pre post : List Int) (t : Int) :
    eval f (pre ++ t :: post) =
      eval f (pre ++ 0 :: post) +
        t * (eval f (pre ++ 1 :: post) - eval f (pre ++ 0 :: post)) := by
  induction f generalizing pre with
  | leaf c => simp [eval]
  | node a b ha hb =>
    cases pre with
    | nil => simp [eval]; grind
    | cons x xs =>
      simp only [List.cons_append, eval]
      rw [ha xs, hb xs]
      grind

-- The difference between the values at 1 and 2 is the affine slope.
theorem grid_edge_slope (f : ML) (pre post : List Int) :
    eval f (pre ++ 2 :: post) - eval f (pre ++ 1 :: post) =
      eval f (pre ++ 1 :: post) - eval f (pre ++ 0 :: post) := by
  have h := affine_coordinate f pre post 2
  omega

-- A difference between zero and nonzero residues across a grid edge gives
-- a nondivisible slope; this is the simple-root mechanism.
theorem edge_unit_slope (m : Int) (f : ML) (pre post : List Int)
    (hzero : m ∣ eval f (pre ++ 1 :: post))
    (hunit : ¬ m ∣ eval f (pre ++ 2 :: post)) :
    ¬ m ∣ (eval f (pre ++ 1 :: post) - eval f (pre ++ 0 :: post)) := by
  intro hd
  rw [← grid_edge_slope] at hd
  have he := Int.dvd_add hd hzero
  exact hunit (by simpa using he)

theorem edge_unit_slope_reverse (m : Int) (f : ML) (pre post : List Int)
    (hunit : ¬ m ∣ eval f (pre ++ 1 :: post))
    (hzero : m ∣ eval f (pre ++ 2 :: post)) :
    ¬ m ∣ (eval f (pre ++ 1 :: post) - eval f (pre ++ 0 :: post)) := by
  intro hd
  rw [← grid_edge_slope] at hd
  have he := Int.dvd_sub hzero hd
  have heq : eval f (pre ++ 2 :: post) -
      (eval f (pre ++ 2 :: post) - eval f (pre ++ 1 :: post)) =
      eval f (pre ++ 1 :: post) := by omega
  rw [heq] at he
  exact hunit he

-- Given an inverse modulo M, the affine equation has an exact solution.
theorem affine_inverse (M a b u c : Int) (h : M ∣ b*u - 1) :
    M ∣ a + b * (u * (c-a)) - c := by
  obtain ⟨k,hk⟩ := h
  refine ⟨k*(c-a), ?_⟩
  grind

-- Replacing a value by a congruent representative preserves divisibility.
theorem affine_congruence (M a b x y : Int) (h : M ∣ x-y) :
    M ∣ (a+b*x) - (a+b*y) := by
  obtain ⟨k,hk⟩ := h
  refine ⟨b*k, ?_⟩
  grind

-- Repetition does not affect a Boolean profile.
theorem bool_power (b : Bool) (n : Nat) (hn : 0 < n) :
    (if b then 1 else 0 : Nat)^n = (if b then 1 else 0 : Nat) := by
  cases b <;> simp_all [Nat.zero_pow hn]

#print axioms coefficients_from_grid
#print axioms nonzero_grid
#print axioms differing_edge
#print axioms affine_coordinate
#print axioms grid_edge_slope
#print axioms edge_unit_slope
#print axioms edge_unit_slope_reverse
#print axioms affine_inverse
#print axioms affine_congruence
#print axioms bool_power

end WangSwitch4
