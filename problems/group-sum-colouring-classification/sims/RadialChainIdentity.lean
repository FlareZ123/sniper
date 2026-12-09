import Std

def radialInverse4 (t0 t1 t2 t3 x : ℚ) : ℚ :=
  1 - (1 - x/t0) * (1 - x/t1) * (1 - x/t2) * (1 - x/t3)

theorem radialInverse4_at_nodes (t0 t1 t2 t3 : ℚ)
    (h0 : t0 ≠ 0) (h1 : t1 ≠ 0) (h2 : t2 ≠ 0) (h3 : t3 ≠ 0) :
    radialInverse4 t0 t1 t2 t3 t0 = 1 ∧
    radialInverse4 t0 t1 t2 t3 t1 = 1 ∧
    radialInverse4 t0 t1 t2 t3 t2 = 1 ∧
    radialInverse4 t0 t1 t2 t3 t3 = 1 := by
  constructor
  · simp [radialInverse4, h0]
  constructor
  · simp [radialInverse4, h1]
  constructor
  · simp [radialInverse4, h2]
  · simp [radialInverse4, h3]

/-- The four primitive-eigenspace coordinates of an element of the radial algebra. -/
structure RadialSpectrum where
  s00 : ℚ
  s01 : ℚ
  s10 : ℚ
  s11 : ℚ
  deriving DecidableEq, Repr

def radialOne : RadialSpectrum := ⟨1, 1, 1, 1⟩

def radialMul (x y : RadialSpectrum) : RadialSpectrum :=
  ⟨x.s00 * y.s00, x.s01 * y.s01, x.s10 * y.s10, x.s11 * y.s11⟩

def radialInverse (t : RadialSpectrum) : RadialSpectrum :=
  ⟨radialInverse4 t.s00 t.s01 t.s10 t.s11 t.s00,
   radialInverse4 t.s00 t.s01 t.s10 t.s11 t.s01,
   radialInverse4 t.s00 t.s01 t.s10 t.s11 t.s10,
   radialInverse4 t.s00 t.s01 t.s10 t.s11 t.s11⟩

theorem radialInverse_eq_one (t : RadialSpectrum)
    (h00 : t.s00 ≠ 0) (h01 : t.s01 ≠ 0)
    (h10 : t.s10 ≠ 0) (h11 : t.s11 ≠ 0) :
    radialInverse t = radialOne := by
  cases t with
  | mk s00 s01 s10 s11 =>
    have h := radialInverse4_at_nodes s00 s01 s10 s11 h00 h01 h10 h11
    rcases h with ⟨h0, h1, h2, h3⟩
    simp [radialInverse, radialOne, h0, h1, h2, h3]

theorem radial_chain_identity (d e : RadialSpectrum)
    (h00 : (radialMul d e).s00 ≠ 0)
    (h01 : (radialMul d e).s01 ≠ 0)
    (h10 : (radialMul d e).s10 ≠ 0)
    (h11 : (radialMul d e).s11 ≠ 0) :
    radialMul e (radialInverse (radialMul d e)) = e := by
  have h := radialInverse_eq_one (radialMul d e) h00 h01 h10 h11
  simp [radialMul, radialOne, h]
