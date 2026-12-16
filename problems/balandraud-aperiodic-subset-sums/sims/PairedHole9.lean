import Std

namespace PairedHole9

/-- Arithmetic obstruction behind the diagonal-packing theorem.
    s is the nonnegative slack in the involution-rigidity inequality. -/
theorem defect_gap (v d delta K e s : Int)
    (hslack : 4*d + 2*v = 4*delta + v*v + 3 + s)
    (hs : 0 <= s) (hdelta : 2 <= delta)
    (hK : 2*(v*v) + 18 - 8*e + s <= 8*K)
    (hgap : 0 < v*v + 2*v + 7 - 8*e)
    (hcoef : 0 <= 2*(v*v) + 10 - 8*e) :
    0 < delta*K-d := by
  have hd0 : 0 <= delta := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hK hd0
  have h2 := Int.mul_nonneg (show 0 <= delta-2 by omega) (show 0 <= 2*(v*v)+10-8*e+s by omega)
  have ident : 8*(delta*K-d) - 2*(v*v+2*v+7-8*e)
      = delta*(8*K-(2*(v*v)+18-8*e+s)) + (delta-2)*(2*(v*v)+10-8*e+s) := by
    grind
  have h3 := Int.mul_nonneg hd0 (show 0 <= 8*K-(2*(v*v)+18-8*e+s) by omega)
  omega

/-- The three possible period-loss bands give the strict gap. -/
theorem band_gap (v e : Int) (hv : 0 <= v)
    (he : (v <= 3 ∧ e <= 0) ∨ (4 <= v ∧ v <= 5 ∧ e <= 2) ∨ (6 <= v ∧ e <= 6)) :
    0 < v*v + 2*v + 7 - 8*e ∧ 0 <= 2*(v*v)+10-8*e := by
  rcases he with h | h | h
  · have hh := Int.mul_nonneg hv hv
    omega
  · have h1 := Int.mul_nonneg (show 0 <= v-4 by omega) (show 0 <= v+4 by omega)
    have h2 : (v-4)*(v+4) = v*v-16 := by grind
    omega
  · have h1 := Int.mul_nonneg (show 0 <= v-6 by omega) (show 0 <= v+6 by omega)
    have h2 : (v-6)*(v+6) = v*v-36 := by grind
    omega

/-- A collision-free assignment of all valid diagonal pairs cannot have
    two or more missing fibers. u is the surplus over F(d). -/
theorem injective_defect_one (v d delta K e s u N D : Int)
    (hv : 0 <= v) (hs : 0 <= s) (hu : 0 <= u) (hdelta : 1 <= delta)
    (hslack : 4*d + 2*v = 4*delta + v*v + 3 + s)
    (hK : 2*(v*v) + 18 - 8*e + s <= 8*K)
    (he : (v <= 3 ∧ e <= 0) ∨ (4 <= v ∧ v <= 5 ∧ e <= 2) ∨ (6 <= v ∧ e <= 6))
    (hN : delta*(K+u) <= N) (hD : D <= d+u) (hinj : N <= D) : delta = 1 := by
  by_cases hn : delta = 1
  · exact hn
  · exfalso
    have h2 : 2 <= delta := by omega
    obtain ⟨hg,hc⟩ := band_gap v e hv he
    have hbad := defect_gap v d delta K e s hslack hs h2 hK hg hc
    have hprod := Int.mul_nonneg (show 0 <= delta-1 by omega) hu
    have hi : delta*(K+u) = delta*K + (delta-1)*u + u := by grind
    omega

/-- Count deficit in the diagonal assignment is paid by crossed holes. -/
theorem crossed_hole_budget (delta K u N D P : Int)
    (hN : delta*(K+u) <= N)
    (hcoll : N-D <= (delta-1)*P) : delta*(K+u)-D <= (delta-1)*P := by omega

#print axioms defect_gap
#print axioms band_gap
#print axioms injective_defect_one
#print axioms crossed_hole_budget
end PairedHole9
