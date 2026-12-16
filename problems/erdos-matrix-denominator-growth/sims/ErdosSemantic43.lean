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
