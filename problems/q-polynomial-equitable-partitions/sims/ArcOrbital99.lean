import Std

namespace ArcOrbital99

-- The matrix of A on centered tail/head coordinates; a,b,c,d are 0/1
-- selections of same-tail, same-head, path, reversal, after complementing.
def ss (a b c d : Int) : Int := -a-b-2*c+d
def det (m a b c d : Int) : Int :=
  (a*(m-2)-b-c-ss a b c d)*( -a+b*(m-2)-c-ss a b c d) -
  (-a+c*(m-3)+d)*(-b+c*(m-3)+d)

theorem det0000 (m : Int) : det m 0 0 0 0 = 0 := by simp [det,ss]
theorem det0001 (m : Int) : det m 0 0 0 1 = 0 := by simp [det,ss]
theorem det0010 (m : Int) : det m 0 0 1 0 = -(m-4)*(m-2) := by simp [det,ss]; grind
theorem det0011 (m : Int) : det m 0 0 1 1 = -(m-2)*(m-2) := by simp [det,ss]; grind
theorem det0100 (m : Int) : det m 0 1 0 0 = 0 := by simp [det,ss]
theorem det0101 (m : Int) : det m 0 1 0 1 = 2-m := by simp [det,ss]; grind
theorem det0110 (m : Int) : det m 0 1 1 0 = -(m-6)*(m-2) := by simp [det,ss]; grind
theorem det0111 (m : Int) : det m 0 1 1 1 = -(m-3)*(m-2) := by simp [det,ss]; grind
theorem det1100 (m : Int) : det m 1 1 0 0 = m*(m-2) := by simp [det,ss]; grind
theorem det1101 (m : Int) : det m 1 1 0 1 = (m-2)*(m-2) := by simp [det,ss]; grind
theorem det1110 (m : Int) : det m 1 1 1 0 = 8*(m-2) := by simp [det,ss]; grind
theorem det1111 (m : Int) : det m 1 1 1 1 = 4*(m-2) := by simp [det,ss]; grind

-- With a<=b the 12 cases are exactly these. No numerical range search in m.
def bit (x : Int) : Prop := x = 0 ∨ x = 1

theorem determinant_candidates (m a b c d : Int)
    (hm : 4 ≤ m) (ha : bit a) (hb : bit b) (hc : bit c) (hd : bit d)
    (hab : a ≤ b) (h : det m a b c d = 0) :
    (a=0 ∧ b=0 ∧ c=0 ∧ d=0) ∨
    (a=0 ∧ b=0 ∧ c=0 ∧ d=1) ∨
    (a=0 ∧ b=1 ∧ c=0 ∧ d=0) ∨
    (a=0 ∧ b=0 ∧ c=1 ∧ d=0 ∧ m=4) ∨
    (a=0 ∧ b=1 ∧ c=1 ∧ d=0 ∧ m=6) := by
  rcases ha with ha|ha <;> rcases hb with hb|hb <;> rcases hc with hc|hc <;> rcases hd with hd|hd <;>
    subst a <;> subst b <;> subst c <;> subst d <;>
    simp [det0000,det0001,det0010,det0011,det0100,det0101,det0110,det0111,det1100,det1101,det1110,det1111, Int.mul_eq_zero] at * <;>
    omega

-- In the path-only m=4 case the eigenvalue not fused with the symmetric
-- zero-row component is 0, and its coefficient vector must have equal entries.
theorem path4_remaining_symmetric (u v : Int) (h : -u+v=0) : u=v := by omega

-- The standard component corresponding to V1 must include two nonzero and
-- unequal weights; two products recover an unoriented indicator, then a
-- coordinate distinguishes its orientations. These algebraic identities hold
-- over integers (the analytic proof divides by nonzero reals).
theorem orientation_separation (u v p q : Int) (h : u ≠ v)
    (h1 : p+q=0) (h2 : u*p+v*q=0) : p=0 ∧ q=0 := by
  have hz : (u-v)*p=0 := by grind
  rcases Int.mul_eq_zero.mp hz with h'|h'
  · omega
  · omega

#print axioms determinant_candidates
#print axioms path4_remaining_symmetric
#print axioms orientation_separation

end ArcOrbital99
