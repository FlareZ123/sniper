import Lean

structure Trunc4 where
  c0 : Rat
  c1 : Rat
  c2 : Rat
  c3 : Rat
  deriving Repr, DecidableEq

/-- Truncated Cauchy product modulo X^4. -/
def mul4 (a b : Trunc4) : Trunc4 :=
  { c0 := a.c0 * b.c0
    c1 := a.c0 * b.c1 + a.c1 * b.c0
    c2 := a.c0 * b.c2 + a.c1 * b.c1 + a.c2 * b.c0
    c3 := a.c0 * b.c3 + a.c1 * b.c2 + a.c2 * b.c1 + a.c3 * b.c0 }

/-- Degree-three truncation of exp(-m X). -/
def centeredExp3 (m : Rat) : Trunc4 :=
  { c0 := 1
    c1 := -m
    c2 := m^2 / 2
    c3 := -(m^3) / 6 }

/-- Degree-three truncation of 1 + a₁ X + a₂ X² + a₃ X³. -/
def rawSeries3 (a1 a2 a3 : Rat) : Trunc4 :=
  { c0 := 1
    c1 := a1
    c2 := a2
    c3 := a3 }

theorem centered_c0 (a1 a2 a3 : Rat) :
    (mul4 (centeredExp3 a1) (rawSeries3 a1 a2 a3)).c0 = 1 := by
  rfl

theorem centered_c1 (a1 a2 a3 : Rat) :
    (mul4 (centeredExp3 a1) (rawSeries3 a1 a2 a3)).c1 = 0 := by
  simp [mul4, centeredExp3, rawSeries3]
  ring

theorem centered_c2 (a1 a2 a3 : Rat) :
    (mul4 (centeredExp3 a1) (rawSeries3 a1 a2 a3)).c2 = a2 - a1^2 / 2 := by
  simp [mul4, centeredExp3, rawSeries3]
  ring

theorem centered_c3 (a1 a2 a3 : Rat) :
    (mul4 (centeredExp3 a1) (rawSeries3 a1 a2 a3)).c3 =
      a3 - a1 * a2 + a1^3 / 3 := by
  simp [mul4, centeredExp3, rawSeries3]
  ring

def expF0 : Rat := 1
def expF1 (g1 : Rat) : Rat := g1
def expF2 (g1 g2 : Rat) : Rat := g2 + g1^2 / 2
def expF3 (g1 g2 g3 : Rat) : Rat := g3 + g1 * g2 + g1^3 / 6

/-- Coefficients of F = exp(G) satisfy F' = F G', through degree one. -/
theorem exp_recurrence_degree1 (g1 : Rat) :
    expF1 g1 = g1 * expF0 := by
  rfl

/-- Coefficients of F = exp(G) satisfy F' = F G', through degree two. -/
theorem exp_recurrence_degree2 (g1 g2 : Rat) :
    2 * expF2 g1 g2 = g1 * expF1 g1 + 2 * g2 * expF0 := by
  simp [expF2, expF1, expF0]
  ring

/-- Coefficients of F = exp(G) satisfy F' = F G', through degree three. -/
theorem exp_recurrence_degree3 (g1 g2 g3 : Rat) :
    3 * expF3 g1 g2 g3 =
      g1 * expF2 g1 g2 + 2 * g2 * expF1 g1 + 3 * g3 * expF0 := by
  simp [expF3, expF2, expF1, expF0]
  ring

theorem centered_third_is_connected_third (a1 a2 a3 : Rat) :
    a3 - a1 * a2 + a1^3 / 3 =
      a3 - a1 * a2 + a1^3 / 2 - a1^3 / 6 := by
  ring
