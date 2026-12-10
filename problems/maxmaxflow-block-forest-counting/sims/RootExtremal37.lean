import Std
namespace RootExtremal37

def quartet (s t e qs qt : Int) : Int :=
  (e+3)*(s+2)*(t+2)-3*(s+t+4)+(s+2)*qt+(t+2)*qs

def threeBlocks (s t e qs qt : Int) : Int :=
  2+4*e+2*(s+t)+e*(s+t)+qs+qt+(s+2)*(t+2)

def scaledConst (N e h : Int) : Int :=
  4*(e+3)*(2*N+4)-12*(N+4)+2*N*N +
  h*(4*(6+4*e+4*N+e*N)+N*N)

theorem quartet_scaled (s t e h qs qt es et : Int)
    (hs : 4*qs=s*s-es) (ht : 4*qt=t*t-et) :
    4*(quartet s t e qs qt+h*threeBlocks s t e qs qt) =
      (4*e+8+s+t+2*h)*s*t+scaledConst (s+t) e h-
        ((s+2+h)*et+(t+2+h)*es) := by
  unfold quartet threeBlocks scaledConst
  grind

-- Moving one unit from the larger pair to the smaller increases the product.
theorem pair_transfer (a d : Nat) :
    (a+1)*(a+d+1) = a*(a+d+2)+d+1 := by
  grind

-- The integer balancing penalty in the equal-odd versus adjacent-even case
-- is exactly four times (e+1), including the relaxed-root objective.
theorem odd_even_margin (N e h : Int) :
    (4*e+8+N+2*h)-(N+4+2*h)=4*(e+1) := by omega

theorem odd_distance_margin (d : Nat) (hd : 3 ≤ d) :
    d+1 < 4*(d*d-1) := by
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hd
  subst d
  simp only [Nat.add_mul, Nat.mul_add]
  omega

-- Marked-centre tripod has at least as many exact-root partitions as a
-- path whose third root is internal, for every positive mark count.
theorem path_dominated (x : Nat) (hx : 1 ≤ x) :
    1+x+x*x/4 ≤ 1+2*x+(x-1)*(x-1)/3 := by
  by_cases h : x=1
  · subst x; decide
  · have hx2 : 2 ≤ x := by omega
    obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hx2
    subst x
    have hsub : 2+k-1=1+k := by omega
    rw [hsub]
    simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega

#print axioms quartet_scaled
#print axioms pair_transfer
#print axioms odd_even_margin
#print axioms odd_distance_margin
#print axioms path_dominated
end RootExtremal37
