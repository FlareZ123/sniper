import Std

/-!
Source-faithful, finite rational additive-potential certificate for an Erdős
matrix.  This file uses only Lean's standard library.  It has no custom axioms,
`sorry`, executable-only assertions, or `native_decide`.

`sumFin` enumerates every element of `Fin n` once using `List.finRange n`.
`Permutes sigma` says that the images of those indices are a permutation of the
same list.  `IsErdos E` expresses the source's equality with the maximum
permutation diagonal as an upper bound for every permutation and attainment by
one permutation.  Row sums, column sums, entry signs, and squared Frobenius
norm are literal matrix expressions, rather than abstract assumed totals.
-/

namespace ErdosSemantic43

universe u v

def total {α : Type u} (xs : List α) (f : α → Rat) : Rat :=
  match xs with
  | [] => 0
  | a :: ys => f a + total ys f

theorem total_congr {α : Type u} (xs : List α) (f g : α → Rat)
    (h : ∀ a, f a = g a) : total xs f = total xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [total, h a, ih]

theorem total_zero {α : Type u} (xs : List α) :
    total xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [total, ih] <;> grind

theorem total_add {α : Type u} (xs : List α) (f g : α → Rat) :
    total xs (fun a => f a + g a) = total xs f + total xs g := by
  induction xs with
  | nil => simp only [total] <;> grind
  | cons a xs ih =>
    simp only [total, ih] <;> grind

theorem total_mul_left {α : Type u} (xs : List α) (c : Rat)
    (f : α → Rat) :
    total xs (fun a => c * f a) = c * total xs f := by
  induction xs with
  | nil => simp only [total] <;> grind
  | cons a xs ih =>
    simp only [total, ih] <;> grind

theorem total_le {α : Type u} (xs : List α) (f g : α → Rat)
    (h : ∀ a, f a ≤ g a) : total xs f ≤ total xs g := by
  induction xs with
  | nil => simp only [total] <;> grind
  | cons a xs ih =>
    have ha := h a
    simp only [total] <;> grind

theorem total_map {α : Type u} {β : Type v} (xs : List α)
    (p : α → β) (f : β → Rat) :
    total (xs.map p) f = total xs (fun a => f (p a)) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons, total, ih]

theorem total_perm {α : Type u} {xs ys : List α}
    (h : xs.Perm ys) (f : α → Rat) : total xs f = total ys f := by
  induction h with
  | nil => rfl
  | cons a h ih =>
    simp only [total, ih]
  | swap a b xs =>
    simp only [total] <;> grind
  | trans h₁ h₂ ih₁ ih₂ =>
    exact ih₁.trans ih₂

theorem total_swap {α : Type u} {β : Type v}
    (xs : List α) (ys : List β) (f : α → β → Rat) :
    total xs (fun a => total ys (fun b => f a b)) =
      total ys (fun b => total xs (fun a => f a b)) := by
  induction xs with
  | nil =>
    simp only [total, total_zero]
  | cons a xs ih =>
    change total ys (fun b => f a b) +
        total xs (fun c => total ys (fun b => f c b)) =
      total ys (fun b => f a b + total xs (fun c => f c b))
    rw [total_add, ih]

def sumFin {n : Nat} (f : Fin n → Rat) : Rat :=
  total (List.finRange n) f

theorem sumFin_congr {n : Nat} (f g : Fin n → Rat)
    (h : ∀ i, f i = g i) : sumFin f = sumFin g :=
  total_congr (List.finRange n) f g h

theorem sumFin_add {n : Nat} (f g : Fin n → Rat) :
    sumFin (fun i => f i + g i) = sumFin f + sumFin g :=
  total_add (List.finRange n) f g

theorem sumFin_mul_left {n : Nat} (c : Rat) (f : Fin n → Rat) :
    sumFin (fun i => c * f i) = c * sumFin f :=
  total_mul_left (List.finRange n) c f

theorem sumFin_le {n : Nat} (f g : Fin n → Rat)
    (h : ∀ i, f i ≤ g i) : sumFin f ≤ sumFin g :=
  total_le (List.finRange n) f g h

theorem sumFin_swap {n m : Nat} (f : Fin n → Fin m → Rat) :
    sumFin (fun i => sumFin (fun j => f i j)) =
      sumFin (fun j => sumFin (fun i => f i j)) :=
  total_swap (List.finRange n) (List.finRange m) f

def Permutes {n : Nat} (sigma : Fin n → Fin n) : Prop :=
  ((List.finRange n).map sigma).Perm (List.finRange n)

theorem sumFin_permute {n : Nat} (sigma : Fin n → Fin n)
    (hsigma : Permutes sigma) (f : Fin n → Rat) :
    sumFin (fun i => f (sigma i)) = sumFin f :=
  (total_map (List.finRange n) sigma f).symm.trans (total_perm hsigma f)

def FrobeniusSq {n : Nat} (E : Fin n → Fin n → Rat) : Rat :=
  sumFin (fun i => sumFin (fun j => E i j * E i j))

def Diagonal {n : Nat} (E : Fin n → Fin n → Rat)
    (sigma : Fin n → Fin n) : Rat :=
  sumFin (fun i => E i (sigma i))

def DoublyStochastic {n : Nat} (E : Fin n → Fin n → Rat) : Prop :=
  (∀ i j, 0 ≤ E i j) ∧
  (∀ i, sumFin (fun j => E i j) = 1) ∧
  (∀ j, sumFin (fun i => E i j) = 1)

def IsErdos {n : Nat} (E : Fin n → Fin n → Rat) : Prop :=
  DoublyStochastic E ∧
  (∀ sigma, Permutes sigma → Diagonal E sigma ≤ FrobeniusSq E) ∧
  (∃ sigma, Permutes sigma ∧ Diagonal E sigma = FrobeniusSq E)

/-- The literal matrix energy identity.  No permutation or target equality
is assumed.  The identity follows from both margin families and the entry
equations. -/
theorem additive_frobenius {n : Nat}
    (E : Fin n → Fin n → Rat) (u v : Fin n → Rat)
    (hrows : ∀ i, sumFin (fun j => E i j) = 1)
    (hcols : ∀ j, sumFin (fun i => E i j) = 1)
    (hshape : ∀ i j, E i j = 0 ∨ E i j = u i + v j) :
    FrobeniusSq E = sumFin u + sumFin v := by
  have hentry : ∀ i j,
      E i j * E i j = u i * E i j + v j * E i j := by
    intro i j
    rcases hshape i j with hz | he
    · rw [hz] <;> grind
    · rw [he] <;> grind
  have hrow : ∀ i,
      sumFin (fun j => E i j * E i j) =
        u i + sumFin (fun j => v j * E i j) := by
    intro i
    calc
      sumFin (fun j => E i j * E i j) =
          sumFin (fun j => u i * E i j + v j * E i j) :=
        sumFin_congr _ _ (hentry i)
      _ = sumFin (fun j => u i * E i j) +
          sumFin (fun j => v j * E i j) := sumFin_add _ _
      _ = u i * sumFin (fun j => E i j) +
          sumFin (fun j => v j * E i j) := by
        rw [sumFin_mul_left]
      _ = u i + sumFin (fun j => v j * E i j) := by
        rw [hrows i] <;> grind
  calc
    FrobeniusSq E =
        sumFin (fun i => u i + sumFin (fun j => v j * E i j)) :=
      sumFin_congr _ _ hrow
    _ = sumFin u + sumFin (fun i => sumFin (fun j => v j * E i j)) :=
      sumFin_add _ _
    _ = sumFin u + sumFin (fun j => sumFin (fun i => v j * E i j)) := by
      rw [sumFin_swap]
    _ = sumFin u + sumFin v := by
      congr 1
      apply sumFin_congr
      intro j
      rw [sumFin_mul_left, hcols j] <;> grind

theorem additive_diagonal_upper {n : Nat}
    (E : Fin n → Fin n → Rat) (u v : Fin n → Rat)
    (hpositive : ∀ i j, 0 < u i + v j)
    (hshape : ∀ i j, E i j = 0 ∨ E i j = u i + v j)
    (sigma : Fin n → Fin n) (hsigma : Permutes sigma) :
    Diagonal E sigma ≤ sumFin u + sumFin v := by
  have hle : ∀ i, E i (sigma i) ≤ u i + v (sigma i) := by
    intro i
    have hp := hpositive i (sigma i)
    rcases hshape i (sigma i) with hz | he
    · rw [hz] <;> grind
    · rw [he] <;> grind
  calc
    Diagonal E sigma ≤ sumFin (fun i => u i + v (sigma i)) :=
      sumFin_le _ _ hle
    _ = sumFin u + sumFin (fun i => v (sigma i)) := sumFin_add _ _
    _ = sumFin u + sumFin v := by rw [sumFin_permute sigma hsigma v]

theorem supported_diagonal_exact {n : Nat}
    (E : Fin n → Fin n → Rat) (u v : Fin n → Rat)
    (hshape : ∀ i j, E i j = 0 ∨ E i j = u i + v j)
    (sigma : Fin n → Fin n) (hsigma : Permutes sigma)
    (hsupported : ∀ i, E i (sigma i) ≠ 0) :
    Diagonal E sigma = sumFin u + sumFin v := by
  have he : ∀ i, E i (sigma i) = u i + v (sigma i) := by
    intro i
    rcases hshape i (sigma i) with hz | h
    · exact False.elim (hsupported i hz)
    · exact h
  calc
    Diagonal E sigma = sumFin (fun i => u i + v (sigma i)) :=
      sumFin_congr _ _ he
    _ = sumFin u + sumFin (fun i => v (sigma i)) := sumFin_add _ _
    _ = sumFin u + sumFin v := by rw [sumFin_permute sigma hsigma v]

/-- A source-faithful sufficient certificate.  In particular the supported
permutation hypothesis says only that its entries are nonzero; it does not
assume any target equality or maximum-diagonal property. -/
theorem additive_potential_isErdos {n : Nat}
    (E : Fin n → Fin n → Rat) (u v : Fin n → Rat)
    (hrows : ∀ i, sumFin (fun j => E i j) = 1)
    (hcols : ∀ j, sumFin (fun i => E i j) = 1)
    (hpositive : ∀ i j, 0 < u i + v j)
    (hshape : ∀ i j, E i j = 0 ∨ E i j = u i + v j)
    (sigma : Fin n → Fin n) (hsigma : Permutes sigma)
    (hsupported : ∀ i, E i (sigma i) ≠ 0) :
    IsErdos E ∧ FrobeniusSq E = Diagonal E sigma := by
  have hnonnegative : ∀ i j, 0 ≤ E i j := by
    intro i j
    have hp := hpositive i j
    rcases hshape i j with hz | he
    · rw [hz] <;> grind
    · rw [he] <;> grind
  have hf := additive_frobenius E u v hrows hcols hshape
  have hd := supported_diagonal_exact E u v hshape sigma hsigma hsupported
  have hbound : ∀ tau, Permutes tau → Diagonal E tau ≤ FrobeniusSq E := by
    intro tau htau
    rw [hf]
    exact additive_diagonal_upper E u v hpositive hshape tau htau
  exact ⟨⟨⟨hnonnegative, hrows, hcols⟩, hbound,
    ⟨sigma, hsigma, hd.trans hf.symm⟩⟩, hf.trans hd.symm⟩

#print axioms additive_frobenius
#print axioms additive_diagonal_upper
#print axioms supported_diagonal_exact
#print axioms additive_potential_isErdos

end ErdosSemantic43


/-!
One literal instance of Agent43's single-edge construction: m=3, q=1,
digit word [1,1,1], continuant word [16,16,16], and matrix order 39.
The definitions below contain only literal tables and ordinary rational
arithmetic. Every finite check is proved by kernel-reduced `decide`.
The preceding semantic source is included byte-for-byte unchanged.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ErdosWitness43

open ErdosSemantic43

def rowPotential (i : Fin 39) : Rat :=
  match i.val with
  | 0 => (1256377595 / 107847635448 : Rat)
  | 1 => (1256377595 / 107847635448 : Rat)
  | 2 => (1256377595 / 107847635448 : Rat)
  | 3 => (1256377595 / 107847635448 : Rat)
  | 4 => (1256377595 / 107847635448 : Rat)
  | 5 => (1256377595 / 107847635448 : Rat)
  | 6 => (1256377595 / 107847635448 : Rat)
  | 7 => (1256377595 / 107847635448 : Rat)
  | 8 => (1256377595 / 107847635448 : Rat)
  | 9 => (1256377595 / 107847635448 : Rat)
  | 10 => (1256377595 / 107847635448 : Rat)
  | 11 => (1256377595 / 107847635448 : Rat)
  | 12 => (1256377595 / 107847635448 : Rat)
  | 13 => (1256377595 / 107847635448 : Rat)
  | 14 => (3877729579 / 107847635448 : Rat)
  | 15 => (2891823959 / 107847635448 : Rat)
  | 16 => (2892418841 / 107847635448 : Rat)
  | 17 => (2938415484029 / 109573197615168 : Rat)
  | 18 => (653167826503 / 13696649701896 : Rat)
  | 19 => (1719528475825 / 36524399205056 : Rat)
  | 20 => (5230177737299 / 109573197615168 : Rat)
  | 21 => (635193220595 / 13696649701896 : Rat)
  | 22 => (5167572730429 / 109573197615168 : Rat)
  | 23 => (736286875837 / 27501147039240 : Rat)
  | 24 => (1330673194163 / 27501147039240 : Rat)
  | 25 => (1311474264893 / 27501147039240 : Rat)
  | 26 => (1294723982347 / 27501147039240 : Rat)
  | 27 => (33586628404397 / 328719592845504 : Rat)
  | 28 => (33586628404397 / 328719592845504 : Rat)
  | 29 => (33586628404397 / 328719592845504 : Rat)
  | 30 => (16792830689671 / 164359796422752 : Rat)
  | 31 => (16792830689671 / 164359796422752 : Rat)
  | 32 => (16792830689671 / 164359796422752 : Rat)
  | 33 => (8428202280007 / 82503441117720 : Rat)
  | 34 => (8428202280007 / 82503441117720 : Rat)
  | 35 => (8428202280007 / 82503441117720 : Rat)
  | 36 => (8432042065861 / 82503441117720 : Rat)
  | 37 => (8432042065861 / 82503441117720 : Rat)
  | 38 => (8432042065861 / 82503441117720 : Rat)
  | _ => 0

def columnPotential (i : Fin 39) : Rat :=
  match i.val with
  | 0 => (1256377595 / 107847635448 : Rat)
  | 1 => (1256377595 / 107847635448 : Rat)
  | 2 => (1256377595 / 107847635448 : Rat)
  | 3 => (1256377595 / 107847635448 : Rat)
  | 4 => (1256377595 / 107847635448 : Rat)
  | 5 => (1256377595 / 107847635448 : Rat)
  | 6 => (1256377595 / 107847635448 : Rat)
  | 7 => (1256377595 / 107847635448 : Rat)
  | 8 => (1256377595 / 107847635448 : Rat)
  | 9 => (1256377595 / 107847635448 : Rat)
  | 10 => (1256377595 / 107847635448 : Rat)
  | 11 => (1256377595 / 107847635448 : Rat)
  | 12 => (1256377595 / 107847635448 : Rat)
  | 13 => (1256377595 / 107847635448 : Rat)
  | 14 => (3877729579 / 107847635448 : Rat)
  | 15 => (2891823959 / 107847635448 : Rat)
  | 16 => (2892418841 / 107847635448 : Rat)
  | 17 => (2938415484029 / 109573197615168 : Rat)
  | 18 => (653167826503 / 13696649701896 : Rat)
  | 19 => (1719528475825 / 36524399205056 : Rat)
  | 20 => (5230177737299 / 109573197615168 : Rat)
  | 21 => (635193220595 / 13696649701896 : Rat)
  | 22 => (5167572730429 / 109573197615168 : Rat)
  | 23 => (736286875837 / 27501147039240 : Rat)
  | 24 => (1330673194163 / 27501147039240 : Rat)
  | 25 => (1311474264893 / 27501147039240 : Rat)
  | 26 => (1294723982347 / 27501147039240 : Rat)
  | 27 => (36524076863371 / 219146395230336 : Rat)
  | 28 => (36524076863371 / 219146395230336 : Rat)
  | 29 => (75986569210771 / 328719592845504 : Rat)
  | 30 => (12174907182247 / 73048798410112 : Rat)
  | 31 => (12174907182247 / 73048798410112 : Rat)
  | 32 => (37993768117913 / 164359796422752 : Rat)
  | 33 => (4584164470849 / 27501147039240 : Rat)
  | 34 => (4584164470849 / 27501147039240 : Rat)
  | 35 => (19072944759233 / 82503441117720 : Rat)
  | 36 => (4582884542231 / 27501147039240 : Rat)
  | 37 => (4582884542231 / 27501147039240 : Rat)
  | 38 => (19069104973379 / 82503441117720 : Rat)
  | _ => 0

def support (i j : Fin 39) : Bool :=
  match i.val with
  | 0 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26] : List Nat).contains j.val
  | 1 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26] : List Nat).contains j.val
  | 2 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26] : List Nat).contains j.val
  | 3 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26] : List Nat).contains j.val
  | 4 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26] : List Nat).contains j.val
  | 5 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26] : List Nat).contains j.val
  | 6 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26] : List Nat).contains j.val
  | 7 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26] : List Nat).contains j.val
  | 8 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26] : List Nat).contains j.val
  | 9 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26] : List Nat).contains j.val
  | 10 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26] : List Nat).contains j.val
  | 11 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26] : List Nat).contains j.val
  | 12 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26] : List Nat).contains j.val
  | 13 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26] : List Nat).contains j.val
  | 14 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 19, 22, 24, 26] : List Nat).contains j.val
  | 15 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 20, 30, 31] : List Nat).contains j.val
  | 16 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 25, 36, 37] : List Nat).contains j.val
  | 17 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 18, 27, 28] : List Nat).contains j.val
  | 18 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 17, 19] : List Nat).contains j.val
  | 19 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 18] : List Nat).contains j.val
  | 20 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 21] : List Nat).contains j.val
  | 21 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 20, 22] : List Nat).contains j.val
  | 22 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 21] : List Nat).contains j.val
  | 23 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 24, 33, 34] : List Nat).contains j.val
  | 24 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 23] : List Nat).contains j.val
  | 25 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 16, 26] : List Nat).contains j.val
  | 26 => ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 25] : List Nat).contains j.val
  | 27 => ([15, 27, 28, 29] : List Nat).contains j.val
  | 28 => ([15, 27, 28, 29] : List Nat).contains j.val
  | 29 => ([15, 27, 28, 29] : List Nat).contains j.val
  | 30 => ([17, 30, 31, 32] : List Nat).contains j.val
  | 31 => ([17, 30, 31, 32] : List Nat).contains j.val
  | 32 => ([17, 30, 31, 32] : List Nat).contains j.val
  | 33 => ([16, 33, 34, 35] : List Nat).contains j.val
  | 34 => ([16, 33, 34, 35] : List Nat).contains j.val
  | 35 => ([16, 33, 34, 35] : List Nat).contains j.val
  | 36 => ([23, 36, 37, 38] : List Nat).contains j.val
  | 37 => ([23, 36, 37, 38] : List Nat).contains j.val
  | 38 => ([23, 36, 37, 38] : List Nat).contains j.val
  | _ => false

def matrix (i j : Fin 39) : Rat :=
  if support i j then rowPotential i + columnPotential j else 0

def permutation (i : Fin 39) : Fin 39 :=
  match i.val with
  | 0 => 19
  | 1 => 22
  | 2 => 14
  | 3 => 15
  | 4 => 16
  | 5 => 5
  | 6 => 6
  | 7 => 7
  | 8 => 8
  | 9 => 9
  | 10 => 10
  | 11 => 11
  | 12 => 12
  | 13 => 13
  | 14 => 2
  | 15 => 3
  | 16 => 4
  | 17 => 18
  | 18 => 17
  | 19 => 0
  | 20 => 21
  | 21 => 20
  | 22 => 1
  | 23 => 24
  | 24 => 23
  | 25 => 26
  | 26 => 25
  | 27 => 27
  | 28 => 28
  | 29 => 29
  | 30 => 30
  | 31 => 31
  | 32 => 32
  | 33 => 33
  | 34 => 34
  | 35 => 35
  | 36 => 36
  | 37 => 37
  | 38 => 38
  | _ => 0

def denominator : Nat := 167646992351207040

theorem row_potentials_positive :
    ∀ i : Fin 39, 0 < rowPotential i := by decide +kernel

theorem column_potentials_positive :
    ∀ j : Fin 39, 0 < columnPotential j := by decide +kernel

theorem positive_extension :
    ∀ i j : Fin 39, 0 < rowPotential i + columnPotential j := by
  intro i j
  have hr := row_potentials_positive i
  have hc := column_potentials_positive j
  grind

theorem rows_one :
    ∀ i : Fin 39, sumFin (fun j => matrix i j) = 1 := by decide +kernel

theorem columns_one :
    ∀ j : Fin 39, sumFin (fun i => matrix i j) = 1 := by decide +kernel

theorem supported_permutation : Permutes permutation := by
  unfold Permutes
  decide +kernel

theorem permutation_supported :
    ∀ i : Fin 39, matrix i (permutation i) ≠ 0 := by decide +kernel

theorem entry_shape :
    ∀ i j : Fin 39, matrix i j = 0 ∨
      matrix i j = rowPotential i + columnPotential j := by
  intro i j
  unfold matrix
  split
  · exact Or.inr rfl
  · exact Or.inl rfl

/-- No matrix hypotheses are assumed: all finite data are literal and every
certificate premise was proved above. The universal diagonal bound follows
from the previously audited theorem, without enumerating permutations. -/
theorem literal_matrix_isErdos :
    IsErdos matrix ∧ FrobeniusSq matrix = Diagonal matrix permutation :=
  additive_potential_isErdos matrix rowPotential columnPotential
    rows_one columns_one positive_extension entry_shape
    permutation supported_permutation permutation_supported

/-- Literal continuant witnesses taken from unchanged anchor-column entries. -/
theorem continuant_entry_witnesses :
    matrix 22 0 - matrix 19 0 = (1 / 12192 : Rat) ∧
    matrix 26 0 - matrix 24 0 = -(1 / 765 : Rat) := by decide +kernel

theorem common_denominator :
    ∀ i j : Fin 39, (matrix i j).den ∣ denominator := by decide +kernel

/-- No individual entry has the entire matrix lcd. These three actual entry
denominators have exactly that lcm and therefore witness minimality. -/
theorem three_entry_denominators :
    Nat.lcm (Nat.lcm (matrix 13 13).den (matrix 17 28).den)
      (matrix 38 23).den = denominator := by decide +kernel

/-- The literal integer is a positive common multiple of every reduced entry
denominator and divides every other common multiple: it is the actual lcd. -/
theorem exact_lcd :
    0 < denominator ∧
    (∀ i j : Fin 39, (matrix i j).den ∣ denominator) ∧
    (∀ d : Nat, (∀ i j : Fin 39, (matrix i j).den ∣ d) → denominator ∣ d) := by
  refine ⟨by decide +kernel, common_denominator, ?_⟩
  intro d hd
  rw [← three_entry_denominators]
  exact Nat.lcm_dvd (Nat.lcm_dvd (hd 13 13) (hd 17 28)) (hd 38 23)

#print axioms literal_matrix_isErdos
#print axioms continuant_entry_witnesses
#print axioms exact_lcd

end ErdosWitness43
