import Scalar39MomentRow10
import Scalar39Affine

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

def mm (xs : List Nat) (k : Nat) : Nat := labelMoment xs k%11

theorem evalMon_reduce (M : Nat → Nat) (m : Monomial) : evalMon M m%11=evalMon (fun i => M i%11) m%11 := by
  induction m with
  | nil => rfl
  | cons i is ih =>
    simp only [evalMon]
    rw [Nat.mul_mod,ih,← Nat.mul_mod,Nat.mod_mul_mod]

theorem evalPoly_reduce (M : Nat → Nat) (p : MomentPoly) : evalPoly M p%11=evalPoly (fun i => M i%11) p%11 := by
  unfold evalPoly
  apply sum_map_modEq
  intro p hp
  rw [Nat.mul_mod p.1,evalMon_reduce,← Nat.mul_mod]

theorem mm0 (xs : List Nat) (hm:xs.length=78) : mm xs 0=1 := by
  unfold mm labelMoment
  have h : ∀ ys : List Nat, (ys.map (·^0)).sum=ys.length := by
    intro ys
    induction ys with
    | nil => simp
    | cons x ys ih => simp only [List.map_cons,Nat.pow_zero,List.sum_cons,List.length_cons] at *; omega
  rw [h xs,hm]

theorem mm_bound (xs : List Nat) (k : Nat) : mm xs k<11 := Nat.mod_lt _ (by decide)

-- All five even-order formulas follow from indexed uniformity and the
-- verified symbolic recurrence, not from externally supplied equations.
theorem even_moments (xs : List Nat) (hm:xs.length=78) (h1:mm xs 1=0)
    (hU:∀ y<11,countAt xs 39 y=target) :
    mm xs 2=0 ∧ mm xs 4=0 ∧ mm xs 6=(6*mm xs 3*mm xs 3)%11 ∧
      mm xs 8=(mm xs 3*mm xs 5)%11 ∧ mm xs 10=(4+7*mm xs 3*mm xs 7+6*mm xs 5*mm xs 5)%11 := by
  have j2 := row2correct xs hm 39 (by decide)
  rw [evalPoly_reduce,uniform_jet xs 2 hU] at j2
  change evalPoly (mm xs) row2[39]!%11=0 at j2
  have e2 : (2*mm xs 2)%11=0 := by simpa [row2,evalPoly,evalMon,h1] using j2
  have h2 : mm xs 2=0 := by have h := mm_bound xs 2; omega
  have j4 := row4correct xs hm 39 (by decide)
  rw [evalPoly_reduce,uniform_jet xs 4 hU] at j4
  change evalPoly (mm xs) row4[39]!%11=0 at j4
  have e4 : (6*mm xs 4)%11=0 := by simpa [row4,evalPoly,evalMon,h1,h2] using j4
  have h4 : mm xs 4=0 := by have h := mm_bound xs 4; omega
  have j6 := row6correct xs hm 39 (by decide)
  rw [evalPoly_reduce,uniform_jet xs 6 hU] at j6
  change evalPoly (mm xs) row6[39]!%11=0 at j6
  have e6 : (2*(mm xs 3*mm xs 3)+7*mm xs 6)%11=0 := by simpa [row6,evalPoly,evalMon,h1,h2,h4] using j6
  have h6 : mm xs 6=(6*mm xs 3*mm xs 3)%11 := by
    rw [Nat.mul_assoc]
    have hb := mm_bound xs 6
    omega
  have j8 := row8correct xs hm 39 (by decide)
  rw [evalPoly_reduce,uniform_jet xs 8 hU] at j8
  change evalPoly (mm xs) row8[39]!%11=0 at j8
  have e8 : (mm xs 3*mm xs 5+10*mm xs 8)%11=0 := by simpa [row8,evalPoly,evalMon,h1,h2,h4] using j8
  have h8 : mm xs 8=(mm xs 3*mm xs 5)%11 := by have hb := mm_bound xs 8; omega
  have j10 := row10correct xs hm 39 (by decide)
  rw [evalPoly_reduce,uniform_jet xs 10 hU] at j10
  change evalPoly (mm xs) row10[39]!%11=10 at j10
  have e10 : (10*(mm xs 3*mm xs 7)+7*(mm xs 5*mm xs 5)+8*mm xs 10)%11=10 := by simpa [row10,evalPoly,evalMon,h1,h2,h4,Nat.add_assoc] using j10
  have h10 : mm xs 10=(4+7*mm xs 3*mm xs 7+6*mm xs 5*mm xs 5)%11 := by
    rw [Nat.mul_assoc 7,Nat.mul_assoc 6]
    have hb := mm_bound xs 10
    omega
  exact ⟨h2,h4,h6,h8,h10⟩

-- Reassemble all eleven low moments, including the zeroth moment, which
-- is the number of indexed occurrences modulo eleven.
theorem moments_match (xs : List Nat) (hm:xs.length=78) (h1:mm xs 1=0)
    (hU:∀ y<11,countAt xs 39 y=target) :
    (List.range 11).map (mm xs)=moments (oddMoment xs) := by
  obtain ⟨h2,h4,h6,h8,h10⟩ := even_moments xs hm h1 hU
  rw [show List.range 11=[0,1,2,3,4,5,6,7,8,9,10] by decide]
  simp only [List.map_cons,List.map_nil,moments,oddMoment,mm0 xs hm,h1,h2,h4,h6,h8,h10]
  simp [mm]

#print axioms even_moments
#print axioms moments_match
end Scalar39Agent50
