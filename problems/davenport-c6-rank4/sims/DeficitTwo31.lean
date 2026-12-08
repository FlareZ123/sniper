import Std

namespace DeficitTwo31
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Inaccessible types (1, 2, 3, 4); each hypothesis comes from a listed orbit.
theorem mask00 : ∀ (x5 : Fin 5) (x6 : Fin 5) (x7 : Fin 5) (x8 : Fin 5) (x10 : Fin 5) (x11 : Fin 5),
  x8 = x10 →
  x8 = x11 →
  x5 = x6 →
  x5 = x7 →
  x8 + x5 = 1 →
  x10 + x11 + x8 + x5 = 1 →
  x7 + x6 + x5 + x8 = 1 →
  False := by
  intro x5 x6 x7 x8 x10 x11 h0 h1 h2 h3 h4 h5 h6
  subst x10
  subst x11
  subst x6
  subst x7
  revert x5 x8
  decide

-- Inaccessible types (1, 2, 4, 5); each hypothesis comes from a listed orbit.
theorem mask01 : ∀ (x3 : Fin 5) (x6 : Fin 5) (x7 : Fin 5) (x8 : Fin 5) (x9 : Fin 5) (x10 : Fin 5) (x11 : Fin 5),
  x8 = x9 →
  x8 = x10 →
  x8 = x11 →
  x6 = x7 →
  x9 + x8 + x11 + x6 = 1 →
  x3 + x10 + x9 = 1 →
  x3*x7 = x9*x10 →
  False := by
  intro x3 x6 x7 x8 x9 x10 x11 h0 h1 h2 h3 h4 h5 h6
  subst x9
  subst x10
  subst x11
  subst x7
  revert x3 x6 x8
  decide

-- Inaccessible types (1, 2, 4, 7); each hypothesis comes from a listed orbit.
theorem mask02 : ∀ (x3 : Fin 5) (x5 : Fin 5) (x6 : Fin 5) (x8 : Fin 5) (x9 : Fin 5) (x10 : Fin 5) (x11 : Fin 5),
  x8 = x9 →
  x8 = x10 →
  x8 = x11 →
  x5 = x6 →
  x8 + x5 = 1 →
  x3 + x6 + x5 = 1 →
  x10 + x11 + x8 + x5 = 1 →
  x3 + x10 + x9 = 1 →
  False := by
  intro x3 x5 x6 x8 x9 x10 x11 h0 h1 h2 h3 h4 h5 h6 h7
  subst x9
  subst x10
  subst x11
  subst x6
  revert x3 x5 x8
  decide

-- Inaccessible types (1, 2, 4, 8); each hypothesis comes from a listed orbit.
theorem mask03 : ∀ (x3 : Fin 5) (x5 : Fin 5) (x6 : Fin 5) (x7 : Fin 5) (x9 : Fin 5) (x10 : Fin 5),
  x9 = x10 →
  x5 = x6 →
  x5 = x7 →
  x9 + x5 = 1 →
  x3 + x6 + x5 = 1 →
  x3*x7 = x9*x10 →
  False := by
  intro x3 x5 x6 x7 x9 x10 h0 h1 h2 h3 h4 h5
  subst x10
  subst x6
  subst x7
  revert x3 x5 x9
  decide

-- Inaccessible types (1, 2, 4, 9); each hypothesis comes from a listed orbit.
theorem mask04 : ∀ (x5 : Fin 5) (x6 : Fin 5) (x7 : Fin 5) (x8 : Fin 5) (x10 : Fin 5) (x11 : Fin 5),
  x8 = x10 →
  x8 = x11 →
  x5 = x6 →
  x5 = x7 →
  x8 + x5 = 1 →
  x10 + x11 + x8 + x5 = 1 →
  x7 + x6 + x5 + x8 = 1 →
  False := by
  intro x5 x6 x7 x8 x10 x11 h0 h1 h2 h3 h4 h5 h6
  subst x10
  subst x11
  subst x6
  subst x7
  revert x5 x8
  decide

-- Inaccessible types (1, 2, 4, 11); each hypothesis comes from a listed orbit.
theorem mask05 : ∀ (x3 : Fin 5) (x5 : Fin 5) (x6 : Fin 5) (x7 : Fin 5) (x8 : Fin 5) (x9 : Fin 5) (x10 : Fin 5),
  x8 = x9 →
  x8 = x10 →
  x5 = x6 →
  x5 = x7 →
  x8 + x5 = 1 →
  x3 + x6 + x5 = 1 →
  x3 + x10 + x9 = 1 →
  x8 + x9 + x10 + x7 = 1 →
  False := by
  intro x3 x5 x6 x7 x8 x9 x10 h0 h1 h2 h3 h4 h5 h6 h7
  subst x9
  subst x10
  subst x6
  subst x7
  revert x3 x5 x8
  decide

-- Inaccessible types (1, 4, 5, 6); each hypothesis comes from a listed orbit.
theorem mask06 : ∀ (x2 : Fin 5) (x3 : Fin 5) (x7 : Fin 5) (x8 : Fin 5) (x9 : Fin 5) (x10 : Fin 5) (x11 : Fin 5),
  x8 = x10 →
  x8 = x11 →
  x8 + x7 = 1 →
  x7 + x10 + x3 + x2 = 1 →
  x9 + x2 + x11 = 1 →
  x3 + x10 + x9 = 1 →
  x8 + x9 + x10 + x7 = 1 →
  False := by
  intro x2 x3 x7 x8 x9 x10 x11 h0 h1 h2 h3 h4 h5 h6
  subst x10
  subst x11
  revert x2 x3 x7 x8 x9
  decide

-- Inaccessible types (1, 4, 5, 8); each hypothesis comes from a listed orbit.
theorem mask07 : ∀ (x2 : Fin 5) (x3 : Fin 5) (x6 : Fin 5) (x7 : Fin 5) (x9 : Fin 5) (x10 : Fin 5) (x11 : Fin 5),
  x9 = x10 →
  x9 = x11 →
  x6 = x7 →
  x9 + x6 = 1 →
  x7 + x10 + x3 + x2 = 1 →
  x9 + x2 + x11 = 1 →
  x3*x7 = x9*x10 →
  False := by
  intro x2 x3 x6 x7 x9 x10 x11 h0 h1 h2 h3 h4 h5 h6
  subst x10
  subst x11
  subst x7
  revert x2 x3 x6 x9
  decide

-- Inaccessible types (1, 4, 5, 10); each hypothesis comes from a listed orbit.
theorem mask08 : ∀ (x2 : Fin 5) (x3 : Fin 5) (x6 : Fin 5) (x8 : Fin 5) (x9 : Fin 5) (x11 : Fin 5),
  x8 = x9 →
  x8 = x11 →
  x8 + x6 = 1 →
  x6 + x11 + x3 + x2 = 1 →
  x9 + x2 + x11 = 1 →
  x9 + x8 + x11 + x6 = 1 →
  x3 + x11 + x8 = 1 →
  False := by
  intro x2 x3 x6 x8 x9 x11 h0 h1 h2 h3 h4 h5 h6
  subst x9
  subst x11
  revert x2 x3 x6 x8
  decide

-- Inaccessible types (1, 4, 6, 8); each hypothesis comes from a listed orbit.
theorem mask09 : ∀ (x2 : Fin 5) (x3 : Fin 5) (x5 : Fin 5) (x7 : Fin 5) (x9 : Fin 5) (x10 : Fin 5) (x11 : Fin 5),
  x9 = x10 →
  x9 = x11 →
  x5 = x7 →
  x9 + x5 = 1 →
  x7 + x10 + x3 + x2 = 1 →
  x9 + x2 + x11 = 1 →
  x3*x7 = x9*x10 →
  False := by
  intro x2 x3 x5 x7 x9 x10 x11 h0 h1 h2 h3 h4 h5 h6
  subst x10
  subst x11
  subst x7
  revert x2 x3 x5 x9
  decide

-- Inaccessible types (1, 4, 6, 9); each hypothesis comes from a listed orbit.
theorem mask10 : ∀ (x2 : Fin 5) (x5 : Fin 5) (x7 : Fin 5) (x8 : Fin 5) (x10 : Fin 5) (x11 : Fin 5),
  x8 = x10 →
  x8 = x11 →
  x5 = x7 →
  x8 + x5 = 1 →
  x10 + x11 + x8 + x5 = 1 →
  x8 + x2 + x10 = 1 →
  x7 + x2 + x5 = 1 →
  False := by
  intro x2 x5 x7 x8 x10 x11 h0 h1 h2 h3 h4 h5 h6
  subst x10
  subst x11
  subst x7
  revert x2 x5 x8
  decide

-- Inaccessible types (4, 5, 6, 7); each hypothesis comes from a listed orbit.
theorem mask11 : ∀ (x1 : Fin 5) (x2 : Fin 5) (x3 : Fin 5) (x8 : Fin 5) (x9 : Fin 5) (x10 : Fin 5) (x11 : Fin 5),
  x8 = x9 →
  x8 = x10 →
  x8 = x11 →
  x10 + x11 + x1 = 1 →
  x9 + x2 + x11 = 1 →
  x3 + x10 + x9 = 1 →
  x9*x10 + x3*x11 + x9*x11 + x2*x10 + x10*x11 + x1*x9 = 1 →
  False := by
  intro x1 x2 x3 x8 x9 x10 x11 h0 h1 h2 h3 h4 h5 h6
  subst x9
  subst x10
  subst x11
  revert x1 x2 x3 x8
  decide

-- Inaccessible types (4, 5, 6, 8); each hypothesis comes from a listed orbit.
theorem mask12 : ∀ (x1 : Fin 5) (x3 : Fin 5) (x7 : Fin 5) (x9 : Fin 5) (x10 : Fin 5) (x11 : Fin 5),
  x9 = x10 →
  x9 = x11 →
  x9 + x7 = 1 →
  x7 + x9 + x3 + x1 = 1 →
  x10 + x11 + x1 = 1 →
  x3*x7 = x9*x10 →
  False := by
  intro x1 x3 x7 x9 x10 x11 h0 h1 h2 h3 h4 h5
  subst x10
  subst x11
  revert x1 x3 x7 x9
  decide

-- Inaccessible types (4, 5, 6, 11); each hypothesis comes from a listed orbit.
theorem mask13 : ∀ (x1 : Fin 5) (x2 : Fin 5) (x3 : Fin 5) (x7 : Fin 5) (x8 : Fin 5) (x9 : Fin 5) (x10 : Fin 5),
  x8 = x9 →
  x8 = x10 →
  x8 + x7 = 1 →
  x7 + x8 + x2 + x1 = 1 →
  x7 + x9 + x3 + x1 = 1 →
  x7 + x10 + x3 + x2 = 1 →
  x8 + x2 + x10 = 1 →
  x8 + x9 + x10 + x7 = 1 →
  False := by
  intro x1 x2 x3 x7 x8 x9 x10 h0 h1 h2 h3 h4 h5 h6 h7
  subst x9
  subst x10
  revert x1 x2 x3 x7 x8
  decide

-- Inaccessible types (4, 5, 8, 9); each hypothesis comes from a listed orbit.
theorem mask14 : ∀ (x1 : Fin 5) (x2 : Fin 5) (x3 : Fin 5) (x6 : Fin 5) (x7 : Fin 5) (x10 : Fin 5) (x11 : Fin 5),
  x10 = x11 →
  x6 = x7 →
  x10 + x6 = 1 →
  x7 + x10 + x3 + x2 = 1 →
  x10 + x11 + x1 = 1 →
  x7 + x6 + x1 = 1 →
  x3*x7 + x3*x11 + x2*x6 + x2*x10 + x10*x11 + x6*x7 = 1 →
  False := by
  intro x1 x2 x3 x6 x7 x10 x11 h0 h1 h2 h3 h4 h5 h6
  subst x11
  subst x7
  revert x1 x2 x3 x6 x10
  decide

-- Inaccessible types (4, 5, 8, 10); each hypothesis comes from a listed orbit.
theorem mask15 : ∀ (x1 : Fin 5) (x2 : Fin 5) (x3 : Fin 5) (x6 : Fin 5) (x7 : Fin 5) (x9 : Fin 5) (x11 : Fin 5),
  x9 = x11 →
  x6 = x7 →
  x7 + x9 + x3 + x1 = 1 →
  x6 + x9 + x2 + x1 = 1 →
  x6 + x11 + x3 + x2 = 1 →
  x9 + x2 + x11 = 1 →
  x2*x6 = x9*x11 →
  False := by
  intro x1 x2 x3 x6 x7 x9 x11 h0 h1 h2 h3 h4 h5 h6
  subst x11
  subst x7
  revert x1 x2 x3 x6 x9
  decide

-- Inaccessible types (4, 5, 10, 11); each hypothesis comes from a listed orbit.
theorem mask16 : ∀ (x1 : Fin 5) (x6 : Fin 5) (x7 : Fin 5) (x8 : Fin 5) (x9 : Fin 5),
  x8 = x9 →
  x6 = x7 →
  x8 + x6 = 1 →
  x8 + x9 + x1 = 1 →
  x1*x9 = x6*x7 →
  False := by
  intro x1 x6 x7 x8 x9 h0 h1 h2 h3 h4
  subst x9
  subst x7
  revert x1 x6 x8
  decide

#print axioms mask00
#print axioms mask01
#print axioms mask02
#print axioms mask03
#print axioms mask04
#print axioms mask05
#print axioms mask06
#print axioms mask07
#print axioms mask08
#print axioms mask09
#print axioms mask10
#print axioms mask11
#print axioms mask12
#print axioms mask13
#print axioms mask14
#print axioms mask15
#print axioms mask16
end DeficitTwo31
