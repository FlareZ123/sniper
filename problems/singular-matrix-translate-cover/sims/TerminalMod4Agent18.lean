import Std
namespace TerminalMod4

theorem criticalBound (d r h : Int) (_hd : 1 ≤ d) (hdr : d ≤ r)
    (hh : 1 ≤ h) (hhd : h ≤ d) :
    h * (d + r - 1 - h) ≤ d * (r - 1) := by
  by_cases he : h = d
  · subst h
    have e : d + r - 1 - d = r - 1 := by omega
    rw [e]
    exact Int.le_refl _
  · have a : 0 ≤ d - h := by omega
    have b : 0 ≤ r - h - 1 := by omega
    have p : 0 ≤ (d-h)*(r-h-1) := Int.mul_nonneg a b
    have e : d*(r-1) - h*(d+r-1-h) = (d-h)*(r-h-1) := by
      simp only [Int.sub_mul, Int.mul_sub, Int.mul_add]
      have x : h*d = d*h := Int.mul_comm _ _
      omega
    omega

theorem earlierStrict (d r h : Int) (hd : 1 ≤ d) (hdr : d ≤ r)
    (hh : 1 ≤ h) (hhd : h ≤ d) :
    h * (d + r - 2 - h) < d * (r - 1) := by
  have p := criticalBound d r h hd hdr hh hhd
  have e : h*(d+r-2-h) = h*(d+r-1-h)-h := by
    simp only [Int.mul_sub, Int.mul_add, Int.mul_one]
    omega
  omega

theorem balanceForcesSquare (n r : Int)
    (he : n*(r-1) = (n-2)*r) : n = 2*r := by
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_one, Int.mul_comm n r] at he
  omega

theorem halfWeightPolar (a b c s : Int)
    (ha : a % 2 = 0) (hb : b % 2 = 0) (hc : c % 2 = 0)
    (he : s = a + b - 2*c) :
    (s / 2) % 2 = (a/2 + b/2) % 2 := by omega

theorem stratumDegree (d r h S : Int) (hd : 1 ≤ d) (hdr : d ≤ r)
    (hh : 1 ≤ h) (hhd : h ≤ d) (hs : d*(r-1) < S) :
    h*(d+r-2)-S+h < h*h ∧ h*(d+r-2)-S ≤ h*h-2 := by
  have p := criticalBound d r h hd hdr hh hhd
  have e : h*(d+r-2)-S+h = h*(d+r-1-h)+h*h-S := by
    simp only [Int.mul_sub, Int.mul_add, Int.mul_one]
    omega
  omega

#print axioms criticalBound
#print axioms earlierStrict
#print axioms balanceForcesSquare
#print axioms halfWeightPolar
#print axioms stratumDegree
end TerminalMod4
