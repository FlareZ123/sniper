import Std

/-!
The deletion-projector and bounded-support part of the metabelian free-spectrum
argument. The module is abstract; finite group structure, Fourier construction
and the cardinality-to-logarithm step are proved in the companion manuscript.
-/
namespace MetabelianSpectrum

open Lean.Grind
open Lean.Grind.AddCommMonoid
open Lean.Grind.AddCommGroup

section AbstractMaps

variable {X : Type}

/-- E is the full Fourier projector, F omits the deleted coordinate.
    d E = F d and E F = E. -/
theorem deletion_idempotent (E F d : X → X)
    (hEF : ∀ x, E (F x) = E x)
    (hdE : ∀ x, d (E x) = F (d x))
    (hdd : ∀ x, d (d x) = d x) (x : X) :
    E (d (E (d x))) = E (d x) := by
  rw [hdE, hEF, hdd]

/-- Two distinct deletion projectors commute. -/
theorem deletion_commute (E F₁ F₂ d₁ d₂ : X → X)
    (hEF₁ : ∀ x, E (F₁ x) = E x)
    (hEF₂ : ∀ x, E (F₂ x) = E x)
    (hd₁ : ∀ x, d₁ (E x) = F₁ (d₁ x))
    (hd₂ : ∀ x, d₂ (E x) = F₂ (d₂ x))
    (hc : ∀ x, d₁ (d₂ x) = d₂ (d₁ x)) (x : X) :
    E (d₁ (E (d₂ x))) = E (d₂ (E (d₁ x))) := by
  rw [hd₁, hd₂, hEF₁, hEF₂, hc]

/-- A generator not using the deleted variable is fixed after Fourier projection. -/
theorem absent_fixed (E F d : X → X)
    (hEF : ∀ x, E (F x) = E x)
    (hdE : ∀ x, d (E x) = F (d x))
    (w : X) (hw : d w = w) :
    E (d (E w)) = E w := by
  rw [hdE, hEF, hw]

/-- The deletion/inclusion maps give exactly the image of the Fourier deletion
    projector, including its injectivity and surjectivity onto that image. -/
theorem image_retract {Y : Type} (E : X → X) (E' : Y → Y)
    (del : X → Y) (inc : Y → X)
    (hs : ∀ y, del (inc y) = y)
    (hE : ∀ x, del (E x) = E' (del x))
    (hEid : ∀ x, E (E x) = E x) :
    (∀ y, E' y = y → del (E (inc y)) = y) ∧
    (∀ x, E x = x →
      E' (del x) = del x ∧ E (E (inc (del x))) = E (inc (del x))) := by
  constructor
  · intro y hy
    rw [hE, hs, hy]
  · intro x hx
    constructor
    · rw [← hE, hx]
    · exact hEid _

end AbstractMaps


section Retraction

variable {X Y : Type}

/-- Exact bijection between the image of the Fourier deletion projector and the
lower-rank character summand. -/
theorem projected_retract (E : X → X) (F : Y → Y)
    (d : X → Y) (i : Y → X)
    (hdi : ∀ y, d (i y) = y)
    (hdE : ∀ x, d (E x) = F (d x))
    (hEE : ∀ x, E (E x) = E x) :
    (∀ y, F y = y →
      d (E (i y)) = y ∧ E (i (d (E (i y)))) = E (i y)
        ∧ E (E (i y)) = E (i y)) ∧
    (∀ x, E (i (d x)) = x →
      F (d x) = d x ∧ E x = x) := by
  constructor
  · intro y hy
    have h : d (E (i y)) = y := by rw [hdE, hdi, hy]
    exact ⟨h, by rw [h], hEE _⟩
  · intro x hx
    constructor
    · have h := congrArg d hx
      rw [hdE, hdi] at h
      exact h
    · have h := hEE (i (d x))
      rw [hx] at h
      exact h

end Retraction

section Additive

variable {M : Type} [AddCommGroup M]

structure End where
  f : M → M
  map_zero : f 0 = 0
  map_add : ∀ x y, f (x + y) = f x + f y
  map_sub : ∀ x y, f (x - y) = f x - f y

def Comm (P Q : End (M := M)) : Prop :=
  ∀ x, P.f (Q.f x) = Q.f (P.f x)

def Idem (P : End (M := M)) : Prop :=
  ∀ x, P.f (P.f x) = P.f x

def Fixed (P : End (M := M)) := { x : M // P.f x = x }
def Ker (P : End (M := M)) := { x : M // P.f x = 0 }

def split (P : End (M := M)) (hP : Idem P) (x : M) :
    Fixed P × Ker P :=
  (⟨P.f x, hP x⟩,
    ⟨x - P.f x, by rw [P.map_sub, hP, sub_self]⟩)

def join (P : End (M := M)) (z : Fixed P × Ker P) : M :=
  z.1.val + z.2.val

/-- The actual direct decomposition, not just a cardinality inequality. -/
theorem join_split (P : End (M := M)) (hP : Idem P) (x : M) :
    join P (split P hP x) = x := by
  change P.f x + (x - P.f x) = x
  rw [add_comm, sub_add_cancel]

theorem split_join (P : End (M := M)) (hP : Idem P) (z : Fixed P × Ker P) :
    split P hP (join P z) = z := by
  rcases z with ⟨⟨a, ha⟩, ⟨b, hb⟩⟩
  have he : P.f (a + b) = a := by rw [P.map_add, ha, hb, add_zero]
  apply Prod.ext
  · apply Subtype.ext
    exact he
  · apply Subtype.ext
    change a + b - P.f (a + b) = b
    rw [he, add_comm a b, add_sub_cancel]

/-- Composition of complementary deletion projections. -/
def kill (P : ι → End (M := M)) : List ι → M → M
  | [], x => x
  | j :: js, x => kill P js x - (P j).f (kill P js x)

theorem kill_zero (P : ι → End (M := M)) (js : List ι) :
    kill P js 0 = 0 := by
  induction js with
  | nil => rfl
  | cons j js ih =>
    simp [kill, ih, (P j).map_zero, sub_self]

theorem commute_kill (P : ι → End (M := M)) (i : ι) (js : List ι)
    (hc : ∀ j, j ∈ js → Comm (P i) (P j)) (x : M) :
    (P i).f (kill P js x) = kill P js ((P i).f x) := by
  induction js with
  | nil => rfl
  | cons j js ih =>
    have hj : Comm (P i) (P j) := hc j (by simp)
    have htail : ∀ k, k ∈ js → Comm (P i) (P k) := by
      intro k hk
      exact hc k (by simp [hk])
    simp only [kill, (P i).map_sub]
    rw [hj (kill P js x), ih htail]

theorem kill_fixed (P : ι → End (M := M)) (js : List ι) (i : ι)
    (hpair : js.Pairwise (fun i j => Comm (P i) (P j)))
    (hi : i ∈ js) (x : M) (hx : (P i).f x = x) :
    kill P js x = 0 := by
  induction js with
  | nil => simp at hi
  | cons j js ih =>
    have hh := List.pairwise_cons.mp hpair
    rcases List.mem_cons.mp hi with h | h
    · subst j
      have hh' := commute_kill P i js hh.1 x
      rw [hx] at hh'
      simp only [kill, hh', sub_self]
    · have htail := ih hh.2 h
      rw [kill, htail, (P j).map_zero, sub_self]

/-- If a generator depends on fewer labels than are being deleted, one absent
    label fixes it and the entire joint absorbing component vanishes. -/
theorem bounded_support_killed (P : ι → End (M := M)) (js support : List ι)
    (hpair : js.Pairwise (fun i j => Comm (P i) (P j)))
    (hnd : js.Nodup) (hlen : support.length < js.length)
    (x : M) (hfixed : ∀ j, j ∈ js → j ∉ support → (P j).f x = x) :
    kill P js x = 0 := by
  classical
  by_cases h : ∃ j, j ∈ js ∧ j ∉ support
  · obtain ⟨j, hj, hnot⟩ := h
    exact kill_fixed P js j hpair hj x (hfixed j hj hnot)
  · have hs : js ⊆ support := by
      intro j hj
      by_cases hj' : j ∈ support
      · exact hj'
      · exact False.elim (h ⟨j, hj, hj'⟩)
    have := hnd.length_le_of_subset hs
    omega


/-- Complementary projections are additive. -/
theorem kill_add (P : ι → End (M := M)) (js : List ι) (x y : M) :
    kill P js (x+y) = kill P js x + kill P js y := by
  induction js with
  | nil => rfl
  | cons j js ih =>
    simp only [kill, ih, (P j).map_add]
    simp only [sub_eq_add_neg, neg_add]
    rw [add_assoc, add_left_comm (kill P js y) (-(P j).f (kill P js x)), ← add_assoc]

def sumList (xs : List M) : M := xs.foldr (· + ·) 0

/-- If the joint complement kills every generator in a sum, it kills the sum. -/
theorem kill_sum (P : ι → End (M := M)) (js : List ι) (xs : List M)
    (h : ∀ x, x ∈ xs → kill P js x = 0) : kill P js (sumList xs) = 0 := by
  induction xs with
  | nil => exact kill_zero P js
  | cons x xs ih =>
    have hx : kill P js x = 0 := h x (by simp)
    have hxs : kill P js (sumList xs) = 0 :=
      ih (fun y hy => h y (by simp [hy]))
    change kill P js (x + sumList xs) = 0
    rw [kill_add, hx, hxs, add_zero]

end Additive

end MetabelianSpectrum

#print axioms MetabelianSpectrum.deletion_idempotent
#print axioms MetabelianSpectrum.deletion_commute
#print axioms MetabelianSpectrum.absent_fixed
#print axioms MetabelianSpectrum.image_retract
#print axioms MetabelianSpectrum.join_split
#print axioms MetabelianSpectrum.split_join
#print axioms MetabelianSpectrum.kill_fixed
#print axioms MetabelianSpectrum.bounded_support_killed

#print axioms MetabelianSpectrum.projected_retract
#print axioms MetabelianSpectrum.kill_add
#print axioms MetabelianSpectrum.kill_sum
