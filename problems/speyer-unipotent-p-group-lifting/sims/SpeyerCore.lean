import Std

/-
Finite characteristic-two identity core of the Speyer D16 obstruction.
This deliberately abstracts the algebraic geometry; see the manuscript for
central-series, rational-point count, descent, and dimension arguments.
-/
namespace SpeyerCore

class AddGroup2 (X : Type u) extends Add X, Zero X where
  assoc : ∀ a b c : X, (a + b) + c = a + (b + c)
  comm : ∀ a b : X, a + b = b + a
  zero_add : ∀ a : X, 0 + a = a
  add_zero : ∀ a : X, a + 0 = a
  self : ∀ a : X, a + a = 0

variable {X : Type u} [AddGroup2 X]

@[simp] theorem zero_add (a : X) : 0 + a = a := AddGroup2.zero_add a
@[simp] theorem add_zero (a : X) : a + 0 = a := AddGroup2.add_zero a
@[simp] theorem add_self (a : X) : a + a = 0 := AddGroup2.self a

theorem add_assoc (a b c : X) : (a + b) + c = a + (b + c) := AddGroup2.assoc a b c

theorem add_comm (a b : X) : a + b = b + a := AddGroup2.comm a b

@[simp] theorem add_cancel_right (a b : X) : (a + b) + b = a := by
  rw [add_assoc, add_self, add_zero]

theorem eq_of_add_eq_zero {a b : X} (h : a + b = 0) : a = b := by
  calc
    a = (a + b) + b := (add_cancel_right a b).symm
    _ = b := by rw [h, zero_add]

def Additive (f : X → X) : Prop := ∀ a b, f (a + b) = f a + f b

theorem additive_zero {f : X → X} (hf : Additive f) : f 0 = 0 := by
  have h := hf 0 0
  simpa only [zero_add, add_self] using h

structure Biadditive (B : X → X → X) : Prop where
  left : ∀ u, Additive (fun t => B t u)
  right : ∀ t, Additive (B t)

/-- The properties of regular maps on a connected algebraic additive line
used by the argument. For Ga over an algebraically closed field, nonzero
regular additive homomorphisms are surjective with finite kernel; a regular
map from a connected variety to a finite set is constant. -/
structure LineGeometry (X : Type u) [AddGroup2 X] where
  Regular : (X → X) → Prop
  regularAdd : ∀ f g, Regular f → Regular g → Regular (fun t => f t + g t)
  regularShift : ∀ f a, Regular f → Regular (fun t => f (t + a))
  additiveSurj : ∀ f, Regular f → Additive f → (∃ a, f a ≠ 0) → Function.Surjective f
  zeroKernel : ∀ f g, Regular f → Additive f → (∃ a, f a ≠ 0) →
    Regular g → g 0 = 0 → (∀ t, f (g t) = 0) → ∀ t, g t = 0
  twoValues : ∀ g a, Regular g → g 0 = 0 →
    (∀ t, g t = 0 ∨ g t = a) → ∀ t, g t = 0

structure RegularBiadditive (geom : LineGeometry X) (B : X → X → X) : Prop where
  additive : Biadditive B
  regularLeft : ∀ u, geom.Regular (fun t => B t u)
  regularRight : ∀ t, geom.Regular (B t)

/-- The main functional contradiction in Case II. All geometric inputs
are explicit. Here e is the coordinate of the rational reflection. -/
theorem noHiddenQuotient
    (geom : LineGeometry X)
    (e : X) (f h P : X → X) (D M E : X → X → X)
    (freg : geom.Regular f) (fadd : Additive f) (fne : ∃ a, f a ≠ 0)
    (hreg : geom.Regular h) (hadd : Additive h) (hne : ∃ a, h a ≠ 0)
    (Preg : geom.Regular P) (P0 : P 0 = 0) (Pe : P e = 0)
    (Pne : ∃ t, P t ≠ 0)
    (Dbi : RegularBiadditive geom D) (Mbi : RegularBiadditive geom M)
    (Ebi : RegularBiadditive geom E) (Dene : ∃ u, D e u ≠ 0)
    (compat : ∀ t u, M t (h u) = f (D t u))
    (engel : ∀ t, D t (P t) = 0)
    (square : ∀ t u, E (P t) u = M t (D t u) + f (D t u)) : False := by
  classical
  have De_surj : Function.Surjective (D e) :=
    geom.additiveSurj (D e) (Dbi.regularRight e) (Dbi.additive.right e) Dene
  have Me : ∀ a, M e a = f a := by
    intro a
    obtain ⟨u, hu⟩ := De_surj a
    have H := square e u
    rw [Pe, additive_zero (Ebi.additive.left u), hu] at H
    exact eq_of_add_eq_zero H.symm
  have De : ∀ u, D e u = h u := by
    let g : X → X := fun u => D e u + h u
    have greg : geom.Regular g := geom.regularAdd (D e) h (Dbi.regularRight e) hreg
    have g0 : g 0 = 0 := by
      dsimp [g]
      rw [additive_zero (Dbi.additive.right e), additive_zero hadd, zero_add]
    have kg : ∀ u, f (g u) = 0 := by
      intro u
      dsimp [g]
      rw [fadd, ← compat e u, Me, add_self]
    intro u
    exact eq_of_add_eq_zero (geom.zeroKernel f g freg fadd fne greg g0 kg u)
  have Mshift : ∀ t a, M (t + e) a = M t a + f a := by
    intro t a
    calc
      M (t + e) a = M t a + M e a := Mbi.additive.left a t e
      _ = M t a + f a := by rw [Me]
  have Dshift : ∀ t u, D (t + e) u = D t u + h u := by
    intro t u
    calc
      D (t + e) u = D t u + D e u := Dbi.additive.left u t e
      _ = D t u + h u := by rw [De]
  by_cases Enz : ∃ x u, E x u ≠ 0
  · obtain ⟨x₀, u₀, Eu⟩ := Enz
    have shiftEq : ∀ t u, E (P (t + e)) u = E (P t) u := by
      intro t u
      rw [square, Dshift, Mshift, add_cancel_right, Mbi.additive.right t, compat, ← square]
    let g : X → X := fun t => P (t + e) + P t
    have greg : geom.Regular g := geom.regularAdd _ _ (geom.regularShift P e Preg) Preg
    have g0 : g 0 = 0 := by simp [g, Pe, P0]
    have kg : ∀ t, E (g t) u₀ = 0 := by
      intro t
      dsimp [g]
      calc
        E (P (t + e) + P t) u₀ = E (P (t + e)) u₀ + E (P t) u₀ :=
          Ebi.additive.left u₀ (P (t + e)) (P t)
        _ = 0 := by rw [shiftEq, add_self]
    have periodic : ∀ t, P (t + e) = P t := by
      intro t
      exact eq_of_add_eq_zero (geom.zeroKernel (fun z => E z u₀) g
        (Ebi.regularLeft u₀) (Ebi.additive.left u₀) ⟨x₀, Eu⟩ greg g0 kg t)
    have hp : ∀ t, h (P t) = 0 := by
      intro t
      have H := engel (t + e)
      rw [periodic, Dshift, engel, zero_add] at H
      exact H
    obtain ⟨t, hP⟩ := Pne
    exact hP (geom.zeroKernel h P hreg hadd hne Preg P0 hp t)
  · have Ezero : ∀ x u, E x u = 0 := by
      intro x u
      by_cases hz : E x u = 0
      · exact hz
      · exact False.elim (Enz ⟨x, u, hz⟩)
    have hsurj := geom.additiveSurj h hreg hadd hne
    have dichotomy : ∀ t, (∀ a, M t a = 0) ∨ (∀ a, M t a = f a) := by
      intro t
      by_cases Dnz : ∃ u, D t u ≠ 0
      · right
        intro a
        obtain ⟨u, hu⟩ := geom.additiveSurj (D t) (Dbi.regularRight t) (Dbi.additive.right t) Dnz a
        have H := square t u
        rw [Ezero, hu] at H
        exact eq_of_add_eq_zero H.symm
      · left
        intro a
        obtain ⟨u, hu⟩ := hsurj a
        have H := compat t u
        have D0 : D t u = 0 := by
          by_cases hz : D t u = 0
          · exact hz
          · exact False.elim (Dnz ⟨u, hz⟩)
        rw [hu, D0, additive_zero fadd] at H
        exact H
    obtain ⟨a₀, ha⟩ := fne
    have zero := geom.twoValues (fun t => M t a₀) (f a₀) (Mbi.regularLeft a₀)
      (additive_zero (Mbi.additive.left a₀)) (fun t => by
        rcases dichotomy t with hz | he
        · exact Or.inl (hz a₀)
        · exact Or.inr (he a₀)) e
    rw [Me] at zero
    exact ha zero

/-- The irreducible zero-fiber argument of Case I, with the geometric
facts (closed radical, positive-dimensional irreducible component through
zero, and closed level sets) explicit in the hypotheses. -/
theorem noCommutativeQuotient
    {Q : Type v} [Zero Q]
    (S : Q → X) (C : Q → Q → X) (L : Q → X → X) (f : X → X)
    (fne : ∃ a, f a ≠ 0)
    (Lzero : ∀ x, L x 0 = 0) (LzeroFirst : ∀ a, L 0 a = 0)
    (surjC : ∀ x, (∃ y, C x y ≠ 0) → Function.Surjective (C x))
    (sqComm : ∀ x y, L y (S x) = L x (C x y) + f (C x y))
    (Closed : (Q → Prop) → Prop) (W : Q → Prop)
    (Wzero : ∀ x, W x → S x = 0) (Worigin : W 0)
    (Wirred : ∀ R V : Q → Prop, Closed R → Closed V →
      (∀ x, W x → R x ∨ V x) →
      (∀ x, W x → R x) ∨ (∀ x, W x → V x))
    (closedRad : Closed (fun x => ∀ y, C x y = 0))
    (closedLevel : ∀ a, Closed (fun x => L x a = f a))
    (WnotRad : ∃ x, W x ∧ ∃ y, C x y ≠ 0) : False := by
  classical
  obtain ⟨a₀, fa⟩ := fne
  have covered : ∀ x, W x → (∀ y, C x y = 0) ∨ L x a₀ = f a₀ := by
    intro x wx
    by_cases hn : ∃ y, C x y ≠ 0
    · right
      obtain ⟨y, hy⟩ := surjC x hn a₀
      have H := sqComm x y
      rw [Wzero x wx, Lzero, hy] at H
      exact eq_of_add_eq_zero H.symm
    · left
      intro y
      by_cases hz : C x y = 0
      · exact hz
      · exact False.elim (hn ⟨y, hz⟩)
  rcases Wirred _ _ closedRad (closedLevel a₀) covered with hR | hV
  · obtain ⟨x, wx, y, hxy⟩ := WnotRad
    exact hxy (hR x wx y)
  · have H := hV 0 Worigin
    rw [LzeroFirst] at H
    exact fa H.symm

#print axioms noHiddenQuotient
#print axioms noCommutativeQuotient

end SpeyerCore
