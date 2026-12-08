import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace SplitCube86

def C (a b c d e f : Int) : Int := a^3+b^3+c^3+d^3+e^3+f^3

def F (s t : Int) : Int := 10588*s^3-361569*s^2*t+4115361*s*t^2-15615223*t^3

theorem literalLine (x s t : Int) :
  C (3*x-2*s-26*t) (30*x+13*s-557*t) (55*x-54*s-135*t)
    (-x) (-33*x-8*s+541*t) (-54*x+55*s+110*t)
  = F s t := by
  unfold C F
  grind

def discr (a b c d : Int) : Int := b^2*c^2-4*a*c^3-4*b^3*d-27*a^2*d^2+18*a*b*c*d

theorem cubicDiscr : discr 10588 (-361569) 4115361 (-15615223) = -27616560260115123 := by decide

theorem restrictedDiscr : discr 10588 (-1084707) 37038249 (-421611021) ≠ 0 := by decide

theorem cubeMod9 (z : Int) : z^3 % 9 = (z%3)^3 % 9 := by
  have h : z = 3*(z/3) + z%3 := by omega
  have he : z^3 = 9*(3*(z/3)^3+3*(z/3)^2*(z%3)+(z/3)*(z%3)^2)+(z%3)^3 := by
    calc
      z^3 = (3*(z/3)+z%3)^3 := congrArg (fun q : Int => q^3) h
      _ = _ := by grind
  omega

theorem mod9Restrict (s t : Int) : F s (3*t) % 9 = (4*(s%3)^3)%9 := by
  have h : F s (3*t) = 10588*s^3+9*(-120523*s^2*t+4115361*s*t^2-46845669*t^3) := by unfold F; grind
  have h2 := cubeMod9 s
  omega

theorem threeDivImpliesTwentySeven (s t : Int) (h : s % 3 = 0) : F s (3*t) % 27 = 0 := by
  have hs : s = 3*(s/3) := by omega
  have hF : F s (3*t) = 27*F (s/3) t := by
    calc
      F s (3*t) = F (3*(s/3)) (3*t) := congrArg (fun z => F z (3*t)) hs
      _ = _ := by unfold F; grind
  omega

theorem exceptionalCubeFree (s t : Int) (h : F s (3*t) % 27 ≠ 0) :
  F s (3*t) % 9 = 4 ∨ F s (3*t) % 9 = 5 := by
  have hs : s%3 ≠ 0 := fun h0 => h (threeDivImpliesTwentySeven s t h0)
  have h9 := mod9Restrict s t
  have hr : s%3 = 1 ∨ s%3 = 2 := by omega
  rcases hr with h1 | h2
  · left; simp [h1] at h9; omega
  · right; simp [h2] at h9; omega

theorem seed : F 1 0 = 10588 := by decide

theorem seedNotCubeDivisible (n : Nat) (hn : 2 ≤ n) : ¬ n^3 ∣ 10588 := by
  intro h
  have hle : n^3 ≤ 10588 := Nat.le_of_dvd (by decide) h
  have hsmall : n < 22 := by
    by_cases hbig : 22 ≤ n
    · have hb : 22^3 ≤ n^3 := Nat.pow_le_pow_left hbig 3
      omega
    · omega
  have hc : ∀ i : Fin 22, 2 ≤ i.val → ¬ i.val^3 ∣ 10588 := by decide
  exact hc ⟨n,hsmall⟩ hn h

-- The rational affine-plane obstruction's exact scalar core.
theorem balance (a b c d : Int)
  (h1 : a+c+d=0) (h2 : b+c-d=0) (h3 : a+b-c=0) (h4 : a-b-d=0) :
  a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by omega

theorem projectiveBalance (a b c d : Int)
  (h1 : (a+c+d)%3=0) (h2 : (c-d)%3=0) (h3 : (b+c+d)%3=0)
  (h4 : a%3=0 ∨ b%3=0 ∨ c%3=0 ∨ d%3=0) :
  a%3=0 ∧ b%3=0 ∧ c%3=0 ∧ d%3=0 := by omega

theorem oppositePairCubes (u v : Int) (h : (u+v)%3=0) : (u^3+v^3)%9=0 := by
  have hu := cubeMod9 u
  have hv := cubeMod9 v
  have h0 : (u%3=0 ∧ v%3=0) ∨ (u%3=1 ∧ v%3=2) ∨ (u%3=2 ∧ v%3=1) := by omega
  rcases h0 with h00 | h12 | h21
  · rcases h00 with ⟨h0,h1⟩; simp [h0] at hu; simp [h1] at hv; omega
  · rcases h12 with ⟨h0,h1⟩; simp [h0] at hu; simp [h1] at hv; omega
  · rcases h21 with ⟨h0,h1⟩; simp [h0] at hu; simp [h1] at hv; omega

theorem twoPairsNoExceptional (u v w z b c : Int)
  (h1 : (u+v)%3=0) (h2 : (w+z)%3=0) :
  C u v w z b c % 9 ≠ 4 ∧ C u v w z b c % 9 ≠ 5 := by
  have h3 := oppositePairCubes u v h1
  have h4 := oppositePairCubes w z h2
  have hb := cubeMod9 b
  have hc := cubeMod9 c
  have hb0 : b%3=0 ∨ b%3=1 ∨ b%3=2 := by omega
  have hc0 : c%3=0 ∨ c%3=1 ∨ c%3=2 := by omega
  unfold C
  rcases hb0 with h0|h0|h0 <;> rcases hc0 with h1|h1|h1 <;>
    simp [h0] at hb <;> simp [h1] at hc <;> omega

-- Rank-one determinant parameterization up to a nonzero integer scale.
theorem rankOneParam (a b c d : Int) (h : a*d=b*c) :
  ∃ k x y r s : Int, k ≠ 0 ∧ x*r=k*a ∧ x*s=k*b ∧ y*r=k*c ∧ y*s=k*d := by
  by_cases ha : a=0
  · by_cases hb : b=0
    · exact ⟨1,0,1,c,d,by decide,by omega,by omega,by omega,by omega⟩
    · have hc : c=0 := by
        have hbc : b*c=0 := by rw [ha] at h; simpa using h.symm
        exact (Int.mul_eq_zero.mp hbc).resolve_left hb
      exact ⟨1,b,d,0,1,by decide,by omega,by omega,by omega,by omega⟩
  · exact ⟨a,a,c,a,b,ha,by grind,by grind,by grind,by grind⟩

-- Exact determinant-form computation for the explicit split lattice.
def qSplit (a b c d : Int) : Int :=
  -19*a^2+20*b^2+15*c^2-153*d^2-28*a*b+36*a*c+252*a*d-28*b*c+468*b*d-522*c*d

theorem splitForm (a b c d : Int) :
  qSplit (120*a+60*b+60*c-174*d) (-48*a-12*c+36*d)
    (12*a+15*b+15*c-42*d) (12*a+5*b+5*c-16*d) = 2880*(a*d-b*c) := by
  unfold qSplit
  grind

-- Identity in the original slope/intercept variables, not just quotient variables.
theorem literalSplit (x u v r s : Int) :
  C (6*x-168*u*r-24*v*r+78*v*s)
    (24*x-192*u*r-150*u*s-114*v*r+342*v*s)
    (32*x-276*u*r-135*u*s-159*v*r+456*v*s)
    (-5*x+168*u*r+24*v*r-78*v*s)
    (-27*x+216*u*r+160*u*s+136*v*r-386*v*s)
    (-30*x+264*u*r+120*u*s+144*v*r-426*v*s)
  = C (-168*u*r-24*v*r+78*v*s)
    (-192*u*r-150*u*s-114*v*r+342*v*s)
    (-276*u*r-135*u*s-159*v*r+456*v*s)
    (168*u*r+24*v*r-78*v*s)
    (216*u*r+160*u*s+136*v*r-386*v*s)
    (264*u*r+120*u*s+144*v*r-426*v*s) := by
  unfold C
  grind

#print axioms literalLine
#print axioms cubicDiscr
#print axioms restrictedDiscr
#print axioms cubeMod9
#print axioms mod9Restrict
#print axioms threeDivImpliesTwentySeven
#print axioms exceptionalCubeFree
#print axioms seed
#print axioms seedNotCubeDivisible
#print axioms balance
#print axioms projectiveBalance
#print axioms oppositePairCubes
#print axioms twoPairsNoExceptional
#print axioms rankOneParam
#print axioms splitForm
#print axioms literalSplit

end SplitCube86
