import Std

set_option linter.unusedVariables false
namespace CycleGaps30

-- A hole repaired by transporting both ends to a known edge.
theorem repair {α : Type} (f : Int → α) (t z A : Int)
    (h1 : f t = f z) (h2 : f (t+A) = f (z+A))
    (h3 : f z = f (z+A)) : f t = f (t+A) :=
  h1.trans (h3.trans h2.symm)

-- If the high gap exists at k=1, shifting by +aA gives a present edge.
-- P=a^2, HP=(a-1)P, T=a-e, D=aT; the abstract inequalities suffice.
theorem high_k1 (a P HP T D r v : Int)
    (ha : 4 ≤ a) (hp : 2*a+4 ≤ P) (hh : 3*P ≤ HP)
    (ht : 2 ≤ T ∧ T ≤ a-1) (hd : 2*a ≤ D ∧ D ≤ P-a)
    (hr : 1 ≤ r ∧ r ≤ a) (hv : 1 ≤ v ∧ v ≤ r) :
    let z := HP-v-D
    let R := HP-a-3
    1 ≤ z ∧ z ≤ R ∧ 1 ≤ z-T ∧ z-T ≤ R ∧
      D < z ∧ z < HP-r := by
  dsimp
  omega

-- Low gap at k=1, transported by -aA.
theorem low_k1 (a P HP T D r v : Int)
    (ha : 4 ≤ a) (hp : 2*a+4 ≤ P) (hh : 3*P ≤ HP)
    (ht : 2 ≤ T ∧ T ≤ a-1) (hd : 2*a ≤ D ∧ D ≤ P-a)
    (hr : 1 ≤ r ∧ r ≤ a) (hv : 1 ≤ v ∧ v ≤ r) :
    let t := D+1-v
    let z := t+D
    let R := HP-a-3
    1 ≤ t ∧ t ≤ R ∧ 1 ≤ t-T ∧ t-T ≤ R ∧
      D < z ∧ z < HP-r := by
  dsimp
  omega

-- Low gap at k=2, transported by -aA.
theorem low_k2 (a P HP T D r v : Int)
    (ha : 5 ≤ a) (hp : 2*a+4 ≤ P) (hh : 3*P ≤ HP)
    (ht : 3 ≤ T ∧ T ≤ a-1) (hd : 3*a ≤ D ∧ D ≤ P-a)
    (hr : 1 ≤ r ∧ r ≤ a) (hv : 1 ≤ v ∧ v ≤ r) :
    let t := D+1-v
    let z := P+2*D+1-v
    let R := HP-2*a-4
    1 ≤ t ∧ t ≤ R ∧ 1 ≤ t-a-T ∧ t-a-T ≤ R ∧
      D < z ∧ z < HP := by
  dsimp
  omega

-- Number of complete gap rows after reducing first and second lifts.
theorem gap_shapes (a k s h : Int) (hk : 0 ≤ k)
    (hs : s=2*a-2-k) (hh : h=a-k ∨ h=a-k-1) :
    (h=a-k → 2*h-s+1=3-k) ∧
    (h=a-k-1 → 2*h-s+1=1-k) := by omega

theorem delta_bounds (a e r : Int) (ha : 2 ≤ a)
    (he : 1 ≤ e ∧ e ≤ a-1) (hr : 1 ≤ r ∧ r ≤ a)
    (hn : ¬(e=1 ∧ r=a)) : r ≤ a*e-1 ∧ a*e-1 < a*a-r := by
  have hhi := Int.mul_le_mul_of_nonneg_left he.2 (show 0 ≤ a by omega)
  rw [Int.mul_sub] at hhi
  by_cases h : e=1
  · subst e
    simp at *
    omega
  · have hlo := Int.mul_le_mul_of_nonneg_left (show 2 ≤ e by omega) (show 0 ≤ a by omega)
    omega

end CycleGaps30
