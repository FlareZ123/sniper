import ChainFirst129

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ChainFirst129Global

open ChainFirst129

universe u

/-- Integer summation, with no imported algebraic hierarchy. -/
def isum : List Int → Int
  | [] => 0
  | x :: xs => x + isum xs

theorem isum_map_add {α : Type u} (xs : List α) (f g : α → Int) :
    isum (xs.map (fun x => f x + g x)) =
      isum (xs.map f) + isum (xs.map g) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, isum, ih]
    omega

theorem isum_map_sub {α : Type u} (xs : List α) (f g : α → Int) :
    isum (xs.map (fun x => f x - g x)) =
      isum (xs.map f) - isum (xs.map g) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, isum, ih]
    omega

theorem isum_map_mul {α : Type u} (xs : List α) (f : α → Int) (a : Int) :
    isum (xs.map (fun x => a * f x)) = a * isum (xs.map f) := by
  induction xs with
  | nil => simp [isum]
  | cons x xs ih => simp only [List.map_cons, isum, ih, Int.mul_add]

theorem isum_ones {α : Type u} (xs : List α) :
    isum (xs.map (fun _ => (1 : Int))) = Int.ofNat xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, isum, ih, List.length_cons]
    omega

theorem isum_map_mono {α : Type u} : ∀ (xs : List α) (f g : α → Int),
    (∀ x ∈ xs, f x ≤ g x) →
      isum (xs.map f) ≤ isum (xs.map g) := by
  intro xs
  induction xs with
  | nil => intro f g h; simp [isum]
  | cons x xs ih =>
    intro f g h
    have hx : f x ≤ g x := h x (by simp)
    have ht : ∀ y ∈ xs, f y ≤ g y := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih f g ht
    simp only [List.map_cons, isum]
    omega

theorem isum_map_perm {α : Type u} {xs ys : List α}
    (h : xs.Perm ys) (f : α → Int) :
    isum (xs.map f) = isum (ys.map f) := by
  induction h with
  | nil => rfl
  | cons x h ih => simp only [List.map_cons, isum, ih]
  | swap x y xs =>
    simp only [List.map_cons, isum]
    omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

/-- The finite list is invariant under the actual shift; repeats cause no gap. -/
theorem sum_shift {α : Type u} {xs : List α} {T : α → α}
    (h : (xs.map T).Perm xs) (f : α → Int) :
    isum (xs.map (fun x => f (T x))) = isum (xs.map f) := by
  have hp := isum_map_perm h f
  simpa only [List.map_map, Function.comp_def] using hp

/-- Iteration is written in the direction needed for a one-step telescope. -/
def step {α : Type u} (T : α → α) : Nat → α → α
  | 0, x => x
  | n+1, x => step T n (T x)

theorem sum_iter {α : Type u} {xs : List α} {T : α → α}
    (h : (xs.map T).Perm xs) (f : α → Int) (n : Nat) :
    isum (xs.map (fun x => f (step T n x))) = isum (xs.map f) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    calc
      isum (xs.map (fun x => f (step T (n+1) x))) =
          isum (xs.map (fun x => f (step T n x))) :=
        sum_shift h (fun x => f (step T n x))
      _ = isum (xs.map f) := ih

/-- Literal two-sided occupancy surplus, not an assumed upper/lower bound. -/
def surplus {α : Type u} (xs : List α) (c : α → Fin 4) : Int :=
  isum (xs.map (fun x => aBit (c x) + dBit (c x) - 1))

/-- The actual number of occupied directed edges of a specified shift. -/
def representations {α : Type u} (xs : List α) (T : α → α)
    (c : α → Fin 4) (n : Nat) : Int :=
  isum (xs.map (fun x => aBit (c (step T n x)) * dBit (c x)))

/-- All 27 edges induced on a translated ten-site window have degree at most one. -/
def WindowMatching {α : Type u} (xs : List α) (T : α → α)
    (c : α → Fin 4) : Prop :=
  ∀ x ∈ xs, Legal
    (c (step T 0 x)) (c (step T 1 x)) (c (step T 2 x))
    (c (step T 3 x)) (c (step T 4 x)) (c (step T 5 x))
    (c (step T 6 x)) (c (step T 7 x)) (c (step T 8 x))
    (c (step T 9 x))

/-- All-order finite-action form of the sharp four-label density theorem. -/
theorem density_global {α : Type u} (xs : List α) (T : α → α)
    (c : α → Fin 4) (hshift : (xs.map T).Perm xs)
    (hmatch : WindowMatching xs T c) :
    27 * surplus xs c ≤ Int.ofNat xs.length := by
  let d : α → Int := fun x => aBit (c x) + dBit (c x) - 1
  let p : α → Int := fun x => densityPotential
    (c (step T 0 x)) (c (step T 1 x)) (c (step T 2 x))
    (c (step T 3 x)) (c (step T 4 x)) (c (step T 5 x))
    (c (step T 6 x)) (c (step T 7 x)) (c (step T 8 x))
  have hpoint : ∀ x ∈ xs,
      27 * d (step T 9 x) - 1 + p x ≤ p (T x) := by
    intro x hx
    have h := density_certificate
      (c (step T 0 x)) (c (step T 1 x)) (c (step T 2 x))
      (c (step T 3 x)) (c (step T 4 x)) (c (step T 5 x))
      (c (step T 6 x)) (c (step T 7 x)) (c (step T 8 x))
      (c (step T 9 x)) (hmatch x hx)
    simpa only [d, p, step] using h
  have hs := isum_map_mono xs
    (fun x => 27 * d (step T 9 x) - 1 + p x)
    (fun x => p (T x)) hpoint
  have hd : isum (xs.map (fun x => d (step T 9 x))) = surplus xs c := by
    exact sum_iter hshift d 9
  have hp := sum_shift hshift p
  rw [isum_map_add, isum_map_sub, isum_map_mul, isum_ones, hd, hp] at hs
  omega

/-- All-order finite-action form of the first middle-representation bound. -/
theorem first_global {α : Type u} (xs : List α) (T : α → α)
    (c : α → Fin 4) (hshift : (xs.map T).Perm xs)
    (hmatch : WindowMatching xs T c) :
    9 * surplus xs c ≤ representations xs T c 1 := by
  let d : α → Int := fun x => aBit (c x) + dBit (c x) - 1
  let p : α → Int := fun x => firstPotential
    (c (step T 0 x)) (c (step T 1 x)) (c (step T 2 x))
    (c (step T 3 x)) (c (step T 4 x)) (c (step T 5 x))
    (c (step T 6 x)) (c (step T 7 x)) (c (step T 8 x))
  let q : α → Int := fun x => aBit (c (step T 9 x)) *
    dBit (c (step T 8 x))
  have hpoint : ∀ x ∈ xs,
      9 * d (step T 9 x) - q x + p x ≤ p (T x) := by
    intro x hx
    have h := first_certificate
      (c (step T 0 x)) (c (step T 1 x)) (c (step T 2 x))
      (c (step T 3 x)) (c (step T 4 x)) (c (step T 5 x))
      (c (step T 6 x)) (c (step T 7 x)) (c (step T 8 x))
      (c (step T 9 x)) (hmatch x hx)
    simpa only [d, p, q, step] using h
  have hs := isum_map_mono xs
    (fun x => 9 * d (step T 9 x) - q x + p x)
    (fun x => p (T x)) hpoint
  have hd : isum (xs.map (fun x => d (step T 9 x))) = surplus xs c := by
    exact sum_iter hshift d 9
  have hp := sum_shift hshift p
  have h1 : isum (xs.map (fun x =>
      aBit (c (step T 9 x)) * dBit (c (step T 8 x)))) =
        representations xs T c 1 := by
    have h := sum_iter hshift
      (fun x => aBit (c (step T 1 x)) * dBit (c x)) 8
    simpa only [step, representations] using h
  have hq : isum (xs.map q) = representations xs T c 1 := by
    exact h1
  rw [isum_map_add, isum_map_sub, isum_map_mul, hd, hq, hp] at hs
  omega

#print axioms density_global
#print axioms first_global

end ChainFirst129Global
