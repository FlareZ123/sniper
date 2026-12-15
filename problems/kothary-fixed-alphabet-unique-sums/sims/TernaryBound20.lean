import Std

namespace Ternary20

inductive Sign where
  | neg | zero | pos
  deriving DecidableEq, Repr

def value : Sign → Int
  | .neg => -1
  | .zero => 0
  | .pos => 1

def meetSign (a b : Sign) : Sign := if a = b then a else .zero

def Point (n : Nat) := Fin n → Sign

def Extends {n : Nat} (p x : Point n) : Prop :=
  ∀ i, x i ≠ .zero → p i = x i

def Midpoint {n : Nat} (x y z : Point n) : Prop :=
  ∀ i, 2 * value (x i) = value (y i) + value (z i)

def meet {n : Nat} (p q : Point n) : Point n := fun i => meetSign (p i) (q i)

theorem sign_ext (x y z : Sign) :
    2 * value x = value y + value z → x ≠ .zero → y = x := by
  cases x <;> cases y <;> cases z <;> decide

theorem sign_disjoint (x y z p : Sign) :
    2 * value x = value y + value z →
    (y ≠ .zero → p = y) → (z ≠ .zero → p = z) → y = z := by
  cases x <;> cases y <;> cases z <;> cases p <;> decide

theorem sign_meet (x y z p : Sign) :
    2 * value x = value y + value z →
    (z ≠ .zero → p = z) → meetSign p y = x := by
  cases x <;> cases y <;> cases z <;> cases p <;> decide

theorem sign_diag (x y : Sign) :
    2 * value x = value y + value y → y = x := by
  cases x <;> cases y <;> decide

theorem ext_refl {n : Nat} (x : Point n) : Extends x x := by
  intro i _; rfl

theorem ext_trans {n : Nat} {x y z : Point n} (h : Extends x y) (g : Extends y z) : Extends x z := by
  intro i hi
  have hy := g i hi
  exact (h i (by rw [hy]; exact hi)).trans hy

theorem mid_symm {n : Nat} {x y z : Point n} (h : Midpoint x y z) : Midpoint x z y := by
  intro i; rw [Int.add_comm]; exact h i

theorem mid_ext {n : Nat} {x y z : Point n} (h : Midpoint x y z) : Extends y x := by
  intro i hi; exact sign_ext _ _ _ (h i) hi

theorem mid_disjoint {n : Nat} {x y z p : Point n} (h : Midpoint x y z)
    (hy : Extends p y) (hz : Extends p z) : y = z := by
  funext i; exact sign_disjoint _ _ _ _ (h i) (hy i) (hz i)

theorem mid_meet {n : Nat} {x y z p : Point n} (h : Midpoint x y z)
    (hz : Extends p z) : meet p y = x := by
  funext i; exact sign_meet _ _ _ _ (h i) (hz i)

theorem mid_diag {n : Nat} {x y : Point n} (h : Midpoint x y y) : y = x := by
  funext i; exact sign_diag _ _ (h i)

theorem meet_idem {n : Nat} (x : Point n) : meet x x = x := by
  funext i; simp [meet, meetSign]

-- A listed point has unique diagonal sum iff every midpoint witness is trivial.
def IsDiagonal {n : Nat} (A : List (Point n)) (x : Point n) : Prop :=
  ∀ y ∈ A, ∀ z ∈ A, Midpoint x y z → y = z

theorem diagonal_exact {n : Nat} {A : List (Point n)} {x : Point n} :
    IsDiagonal A x ↔ ∀ y ∈ A, ∀ z ∈ A, Midpoint x y z → y = x ∧ z = x := by
  constructor
  · intro h y hy z hz hm
    have he := h y hy z hz hm
    subst z
    exact ⟨mid_diag hm, mid_diag hm⟩
  · intro h y hy z hz hm
    obtain ⟨hyx, hzx⟩ := h y hy z hz hm
    exact hyx.trans hzx.symm

noncomputable def diagonals {n : Nat} (A : List (Point n)) : List (Point n) :=
  A.filter fun x => @decide (IsDiagonal A x) (Classical.propDecidable _)

noncomputable def fiber {n : Nat} (A : List (Point n)) (x : Point n) : List (Point n) :=
  A.filter fun p => @decide (Extends p x) (Classical.propDecidable _)

theorem mem_diag {n : Nat} {A : List (Point n)} {x : Point n} :
    x ∈ diagonals A ↔ x ∈ A ∧ IsDiagonal A x := by
  simp [diagonals]

theorem mem_fiber {n : Nat} {A : List (Point n)} {x p : Point n} :
    p ∈ fiber A x ↔ p ∈ A ∧ Extends p x := by
  simp [fiber]

theorem diag_nodup {n : Nat} {A : List (Point n)} (h : A.Nodup) : (diagonals A).Nodup := by
  exact h.sublist List.filter_sublist

theorem fiber_nodup {n : Nat} {A : List (Point n)} (h : A.Nodup) (x : Point n) : (fiber A x).Nodup := by
  exact h.sublist List.filter_sublist

theorem fiber_split {n : Nat} {P : List (Point n)} (hP : P.Nodup)
    {x y z : Point n} (h : Midpoint x y z) (hne : y ≠ z) :
    (fiber P y).length + (fiber P z).length ≤ (fiber P x).length := by
  have hn : (fiber P y ++ fiber P z).Nodup := List.nodup_append.mpr
    ⟨fiber_nodup hP y, fiber_nodup hP z, by
      intro p hp q hq he; subst q
      exact hne (mid_disjoint h (mem_fiber.mp hp).2 (mem_fiber.mp hq).2)⟩
  have hs : fiber P y ++ fiber P z ⊆ fiber P x := by
    intro p hp
    rcases List.mem_append.mp hp with hp | hp
    · obtain ⟨hm, he⟩ := mem_fiber.mp hp
      exact mem_fiber.mpr ⟨hm, ext_trans he (mid_ext h)⟩
    · obtain ⟨hm, he⟩ := mem_fiber.mp hp
      exact mem_fiber.mpr ⟨hm, ext_trans he (mid_ext (mid_symm h))⟩
  simpa using hn.length_le_of_subset hs

theorem self_fiber_pos {n : Nat} {A : List (Point n)} {x : Point n} (hx : x ∈ A) :
    0 < (fiber A x).length := by
  exact List.length_pos_iff_exists_mem.mpr ⟨x, mem_fiber.mpr ⟨hx, ext_refl x⟩⟩

theorem not_diag_split {n : Nat} {A : List (Point n)} {x : Point n}
    (h : ¬IsDiagonal A x) : ∃ y ∈ A, ∃ z ∈ A, Midpoint x y z ∧ y ≠ z := by
  classical
  apply Classical.byContradiction
  intro hn
  apply h
  intro y hy z hz hm
  apply Classical.byContradiction
  intro hne
  exact hn ⟨y, hy, z, hz, hm, hne⟩

-- Termination is on the size of the full extension fiber, not on an assumed
-- nonempty diagonal fiber. This proves existence of a diagonal extension.
theorem diagonal_fiber_pos {n : Nat} {A : List (Point n)} (hA : A.Nodup)
    {x : Point n} (hx : x ∈ A) : 0 < (fiber (diagonals A) x).length := by
  classical
  let P := diagonals A
  suffices hh : ∀ l : Nat, ∀ x ∈ A, (fiber A x).length = l → 0 < (fiber P x).length by
    exact hh _ x hx rfl
  intro l
  induction l using Nat.strongRecOn with
  | ind l ih =>
    intro x hx hl
    by_cases hd : IsDiagonal A x
    · exact self_fiber_pos (mem_diag.mpr ⟨hx, hd⟩)
    · obtain ⟨y, hy, z, hz, hm, hne⟩ := not_diag_split hd
      have hs := fiber_split hA hm hne
      have hzpos := self_fiber_pos hz
      have hly : (fiber A y).length < l := by omega
      have hpos := ih _ hly y hy rfl
      obtain ⟨p, hp⟩ := List.length_pos_iff_exists_mem.mp hpos
      obtain ⟨hpP, hpy⟩ := mem_fiber.mp hp
      exact List.length_pos_iff_exists_mem.mpr ⟨p, mem_fiber.mpr ⟨hpP, ext_trans hpy (mid_ext hm)⟩⟩

def common {n : Nat} : List (Point n) → Point n
  | [] => fun _ => .zero
  | [x] => x
  | x :: y :: ys => meet x (common (y :: ys))

theorem common_cons {n : Nat} (p : Point n) (xs : List (Point n)) (h : xs ≠ []) :
    common (p :: xs) = meet p (common xs) := by
  cases xs with
  | nil => contradiction
  | cons y ys => rfl

theorem common_replicate {n : Nat} (x : Point n) (k : Nat) :
    common (List.replicate (k+1) x) = x := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [List.replicate_succ, common_cons]
    · rw [ih, meet_idem]
    · simp

-- Exact length d+1, rather than a variable-length certificate, permits
-- direct enumeration of D^(d+1) tuples without any counting assumptions.
theorem certificate {n : Nat} {A : List (Point n)} (hA : A.Nodup) (d : Nat)
    {x : Point n} (hx : x ∈ A) (hb : (fiber (diagonals A) x).length < 2^(d+1)) :
    ∃ xs : List (Point n), xs.length = d+1 ∧ xs ⊆ diagonals A ∧ common xs = x := by
  classical
  induction d generalizing x with
  | zero =>
    by_cases hd : IsDiagonal A x
    · exact ⟨[x], rfl, by simpa using mem_diag.mpr ⟨hx, hd⟩, rfl⟩
    · obtain ⟨y, hy, z, hz, hm, hne⟩ := not_diag_split hd
      have hs := fiber_split (diag_nodup hA) hm hne
      have hypos := diagonal_fiber_pos hA hy
      have hzpos := diagonal_fiber_pos hA hz
      simp at hb
      omega
  | succ d ih =>
    by_cases hd : IsDiagonal A x
    · refine ⟨List.replicate (d+2) x, by simp, ?_, common_replicate x (d+1)⟩
      intro p hp
      have he : p = x := List.eq_of_mem_replicate hp
      subst p
      exact mem_diag.mpr ⟨hx, hd⟩
    · obtain ⟨y, hy, z, hz, hm, hne⟩ := not_diag_split hd
      have hs := fiber_split (diag_nodup hA) hm hne
      have hypos := diagonal_fiber_pos hA hy
      have hzpos := diagonal_fiber_pos hA hz
      rw [Nat.pow_succ] at hb
      have branch : ∀ {y z : Point n}, y ∈ A → z ∈ A → Midpoint x y z →
          (fiber (diagonals A) y).length < 2^(d+1) →
          ∃ xs : List (Point n), xs.length = d+2 ∧ xs ⊆ diagonals A ∧ common xs = x := by
        intro y z hy hz hm hsmall
        obtain ⟨ys, hlen, hsub, hcom⟩ := ih hy hsmall
        obtain ⟨p, hp⟩ := List.length_pos_iff_exists_mem.mp (diagonal_fiber_pos hA hz)
        obtain ⟨hpP, hpz⟩ := mem_fiber.mp hp
        refine ⟨p :: ys, by simp [hlen], ?_, ?_⟩
        · intro q hq; rcases List.mem_cons.mp hq with he | hq
          · subst q; exact hpP
          · exact hsub hq
        · have hn : ys ≠ [] := by intro he; simp [he] at hlen
          rw [common_cons p ys hn, hcom]
          exact mid_meet hm hpz
      by_cases hsmall : (fiber (diagonals A) y).length < 2^(d+1)
      · exact branch hy hz hm hsmall
      · exact branch hz hy (mid_symm hm) (by omega)

def words {α : Type} (P : List α) : Nat → List (List α)
  | 0 => [[]]
  | k+1 => P.flatMap fun p => (words P k).map (p :: ·)

theorem words_len {α : Type} (P : List α) (k : Nat) : (words P k).length = P.length^k := by
  induction k with
  | zero => simp [words]
  | succ k ih =>
    have hh : ∀ Q : List α, (Q.flatMap fun p => (words P k).map (p :: ·)).length = Q.length * (words P k).length := by
      intro Q; induction Q with
      | nil => simp
      | cons q qs iq => simp [iq, Nat.add_mul, Nat.add_comm]
    simp [words, hh, ih, Nat.pow_succ, Nat.mul_comm]

theorem words_mem {α : Type} (P : List α) {xs : List α} {k : Nat}
    (hlen : xs.length = k) (hsub : xs ⊆ P) : xs ∈ words P k := by
  induction xs generalizing k with
  | nil => subst k; simp [words]
  | cons x xs ih =>
    cases k with
    | zero => simp at hlen
    | succ k =>
      simp only [List.length_cons, Nat.add_right_cancel_iff] at hlen
      apply List.mem_flatMap.mpr
      refine ⟨x, hsub (by simp), List.mem_map.mpr ⟨xs, ?_, rfl⟩⟩
      exact ih hlen (fun a ha => hsub (List.mem_cons_of_mem _ ha))

theorem ternary_bound_budget {n : Nat} (A : List (Point n)) (hA : A.Nodup) (d : Nat)
    (hb : (diagonals A).length < 2^(d+1)) : A.length ≤ (diagonals A).length^(d+1) := by
  have hs : A ⊆ (words (diagonals A) (d+1)).map common := by
    intro x hx
    have hfx : (fiber (diagonals A) x).length ≤ (diagonals A).length := List.length_filter_le _ _
    obtain ⟨xs, hlen, hsub, hcom⟩ := certificate hA d hx (by omega)
    exact List.mem_map.mpr ⟨xs, words_mem _ hlen hsub, hcom⟩
  simpa [words_len] using hA.length_le_of_subset hs

-- The literal Section 4 integer cardinality bound, for every finite ternary set.
theorem ternary_diagonal_bound {n : Nat} (A : List (Point n)) (hA : A.Nodup) :
    A.length ≤ (diagonals A).length^(1 + (diagonals A).length.log2) := by
  cases A with
  | nil => simp [diagonals]
  | cons x xs =>
    have hpos := diagonal_fiber_pos hA (List.mem_cons_self (a := x) (l := xs))
    have hle : (fiber (diagonals (x::xs)) x).length ≤ (diagonals (x::xs)).length := List.length_filter_le _ _
    have hn : (diagonals (x::xs)).length ≠ 0 := by omega
    have hb : (diagonals (x::xs)).length < 2^((diagonals (x::xs)).length.log2+1) := (Nat.log2_lt hn).mp (by omega)
    simpa [Nat.add_comm] using ternary_bound_budget (x::xs) hA _ hb

#print axioms diagonal_exact
#print axioms diagonal_fiber_pos
#print axioms ternary_diagonal_bound

end Ternary20
