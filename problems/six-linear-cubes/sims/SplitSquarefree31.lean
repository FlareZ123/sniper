import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace SplitSquarefree31

def six (a b c d e f : Int) : Int := a^3+b^3+c^3+d^3+e^3+f^3

def family (x u v s t : Int) : Int :=
  six (3*x + u*(-2*s-26*t) + v*(896*s-1222*t))
      (30*x + u*(13*s-557*t) + v*(4142*s+28139*t))
      (55*x + u*(-54*s-135*t) + v*(21924*s-111564*t))
      (-x)
      (-33*x + u*(-8*s+541*t) + v*(-5716*s-17758*t))
      (-54*x + u*(55*s+110*t) + v*(-21890*s+113685*t))

theorem literalIdentity (x u v s t : Int) :
    family x u v s t = family 0 u v s t := by
  unfold family six
  grind

theorem fiber (s t : Int) :
    family 0 1 0 s t = 10588*s^3-361569*s^2*t+4115361*s*t^2-15615223*t^3 := by
  unfold family six
  grind

theorem residueFourSeed : family 0 1 0 (-32) (-3) = 179437 := by decide
theorem residueFiveSeed : family 0 1 0 (-103) (-9) = 2216957 := by decide

theorem noRoot37 : ∀ i : Fin 37,
    (6*(i.val:Int)^3-5*(i.val:Int)^2-i.val-2)%37 ≠ 0 := by decide

theorem noSixthPower (n : Nat) (hn : 2 ≤ n) : ¬ n^6 ∣ 113648396132161 := by
  intro hd
  have hle : n^6 ≤ 113648396132161 := Nat.le_of_dvd (by decide) hd
  have hsmall : n < 230 := by
    by_cases h : 230 ≤ n
    · have hp : 230^6 ≤ n^6 := Nat.pow_le_pow_left h 6
      omega
    · omega
  have cert : ∀ i : Fin 230, 2 ≤ i.val → ¬ i.val^6 ∣ 113648396132161 := by decide
  exact cert ⟨n,hsmall⟩ hn hd

#print axioms literalIdentity
#print axioms fiber
#print axioms residueFourSeed
#print axioms residueFiveSeed
#print axioms noRoot37
#print axioms noSixthPower

end SplitSquarefree31
