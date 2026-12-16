import Std

namespace ReweightedCollision59

-- Exact polynomial identity behind the positive sixth-moment reserve.
theorem pair_identity (x y : Rat) :
    ((x+y)^6+(x-y)^6)/2 = x^6+y^6+15*(x^4*y^2+x^2*y^4) := by grind

-- Denominator-cleared reciprocal chord estimate; the RHS is nonnegative
-- for gamma >= 0 and x in [0,1].
theorem chord_identity (g x : Rat) :
    (1+g*x)*(1+g*(1-x))-(1+g) = g*g*x*(1-x) := by grind

-- The elementary square identity gives 2uv <= u^2+v^2.
theorem offdiag_identity (u v : Rat) :
    u*u+v*v-2*u*v=(u-v)*(u-v) := by grind

-- Cleared exact cost for the skew triple.
theorem budget : 3*3*(3+(3-1))=15*3 := by decide

-- Integer numerators of u=(1,2,2)/3, b=(19,25,25)/69, P=K/9.
def u (i : Fin 3) : Int := if i=0 then 1 else 2
def b (i : Fin 3) : Int := if i=0 then 19 else 25
def k (i j : Fin 3) : Int := (if i=j then 9 else 0)-u i*u j
def kU (i j : Fin 3) : Int := if i=j then 2 else -1

theorem norm_u : u 0*u 0+u 1*u 1+u 2*u 2=9 := by decide
theorem kernel_u : ∀ i : Fin 3, k i 0*u 0+k i 1*u 1+k i 2*u 2=0 := by decide
theorem example_balanced : ∀ i : Fin 3,
    b i*(9+2*k i i)=475 := by decide
theorem example_positive : ∀ i j a b c d : Fin 3,
    0 <= 18+k i j*kU a b*kU c d := by decide
-- Diagonal probability divided by row mass is 475/(69*9*9).
theorem example_reserve : 16*475 > 69*9*9 := by decide

#print axioms pair_identity
#print axioms chord_identity
#print axioms offdiag_identity
#print axioms budget
#print axioms norm_u
#print axioms kernel_u
#print axioms example_balanced
#print axioms example_positive
#print axioms example_reserve
end ReweightedCollision59
