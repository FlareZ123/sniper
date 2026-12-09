import Std

namespace ThreeQAgent6

theorem triplePencil (q a b c : Nat) (hq : 11 ≤ q)
    (h : a * (q - 3) + b * (q - 2) + c * (q - 1) = 3*q - 3) :
    a = 0 ∧ b = 0 ∧ c = 3 := by
  have h1 := Nat.mul_le_mul_left b (show q-3 ≤ q-2 by omega)
  have h2 := Nat.mul_le_mul_left c (show q-3 ≤ q-1 by omega)
  have h3 := Nat.mul_le_mul_left a (show q-3 ≤ q-1 by omega)
  have h4 := Nat.mul_le_mul_left b (show q-2 ≤ q-1 by omega)
  have hlo : (a+b+c)*(q-3) ≤ 3*q-3 := by simp [Nat.add_mul]; omega
  have hhi : 3*q-3 ≤ (a+b+c)*(q-1) := by simp [Nat.add_mul]; omega
  have hsum : a+b+c = 3 := by
    have hl : a+b+c ≤ 3 := by
      by_cases hh : a+b+c ≤ 3
      · exact hh
      · have hh' := Nat.mul_le_mul_right (q-3) (show 4 ≤ a+b+c by omega)
        omega
    have hu : 3 ≤ a+b+c := by
      by_cases hh : 3 ≤ a+b+c
      · exact hh
      · have hh' := Nat.mul_le_mul_right (q-1) (show a+b+c ≤ 2 by omega)
        omega
    omega
  have hgap1 : a*(q-1) = a*(q-3)+2*a := by
    rw [show q-1 = (q-3)+2 by omega, Nat.mul_add]; omega
  have hgap2 : b*(q-1) = b*(q-2)+b := by
    rw [show q-1 = (q-2)+1 by omega, Nat.mul_add]; omega
  have ht : (a+b+c)*(q-1) = 3*(q-1) := by rw [hsum]
  rw [Nat.add_mul, Nat.add_mul] at ht
  omega

theorem doublePencil (q a b c d : Nat) (hq : 7 ≤ q)
    (h : a*(q-2) + b*(q-1) + c*q + d = 3*q-2)
    (hcount : a+b+c+d ≤ q+1) : 2 ≤ a+b+c ∧ a+b+c ≤ 3 := by
  have h1 := Nat.mul_le_mul_left b (show q-2 ≤ q-1 by omega)
  have h2 := Nat.mul_le_mul_left c (show q-2 ≤ q by omega)
  have h3 := Nat.mul_le_mul_left a (show q-2 ≤ q by omega)
  have h4 := Nat.mul_le_mul_left b (show q-1 ≤ q by omega)
  have hlo : (a+b+c)*(q-2) ≤ 3*q-2 := by simp [Nat.add_mul]; omega
  have hhi : 3*q-2 ≤ (a+b+c)*q+d := by simp [Nat.add_mul]; omega
  constructor
  · by_cases hh : 2 ≤ a+b+c
    · exact hh
    · have h5 := Nat.mul_le_mul_right q (show a+b+c ≤ 1 by omega)
      simp at h5
      omega
  · by_cases hh : a+b+c ≤ 3
    · exact hh
    · have h5 := Nat.mul_le_mul_right (q-2) (show 4 ≤ a+b+c by omega)
      omega

theorem incidenceContradiction (q n : Nat) (hq : 11 ≤ q)
    (hu : n*(q-1) ≤ 27*(q-1)+18)
    (hl : q*(q-1) ≤ 3*(n-1)) : False := by
  have hn : n ≤ 28 := by
    by_cases hh : n ≤ 28
    · exact hh
    · have h := Nat.mul_le_mul_right (q-1) (show 29 ≤ n by omega)
      omega
  have h1 := Nat.mul_le_mul_right (q-1) hq
  have h2 := Nat.mul_le_mul_left 11 (show 10 ≤ q-1 by omega)
  omega

theorem projectionGap (q : Nat) (hq : 8 ≤ q) : 7*q+49 < 2*(q*q) := by
  obtain ⟨s, hs⟩ := Nat.exists_eq_add_of_le hq
  subst q
  simp [Nat.add_mul, Nat.mul_add]
  omega

theorem eightPencils (a b c : Nat) (h : 5*a+6*b+7*c=21) :
    (a=0 ∧ b=0 ∧ c=3) ∨ (a=3 ∧ b=1 ∧ c=0) := by omega

theorem eightObstruction (a b c y z : Nat)
    (hpair : 15*a+12*b+7*c=183)
    (htriple : y+z+180=20*a+20*b+14*c)
    (hpairs : 3*(y+z) ≤ 276)
    (hinc : 28*(3*a+2*b+c) ≤ 828+3*(y+z))
    (hcap8 : 3*z ≤ 24*a)
    (hcap9 : z ≤ 24*b)
    (hcap10 : 3*y ≤ 13*c) : False := by omega

end ThreeQAgent6
#print axioms ThreeQAgent6.triplePencil
#print axioms ThreeQAgent6.doublePencil
#print axioms ThreeQAgent6.incidenceContradiction
#print axioms ThreeQAgent6.projectionGap
#print axioms ThreeQAgent6.eightPencils
#print axioms ThreeQAgent6.eightObstruction
