import Lean

/- Scalar certificate accompanying the exact clique-bridge-component theorem.
   Graph, electrical, Schur, finite allocation and asymptotic arguments are analytic. -/
namespace NBMinThreeClique24
set_option linter.unusedSimpArgs false

def c : Rat := 10397/35340
def ell : Rat := 13163/35340
def beta : Rat := 1/100
def bound (s k : Rat) : Rat := c*s + ell*(k-2)
def bigJ : Rat := 1+1/7+5/16+1/12

theorem cap_direct_port : ((5:Rat)/12+1/3)/(3*(5/12)+1/3)=9/19 := by grind
theorem cap_modified_port : ((5:Rat)/12+1/3+1/3)/(3*(5/12)+1/3+1)=13/31 := by grind
theorem cap_cross : (3:Rat)*(9/19* (13/31)+2*(5/19)*(9/31))=621/589 := by grind
theorem good_cap : 1+ (621:Rat)/589-(1/4+3/3)=bound 4 1 := by try simp only [c, ell, beta, bound, bigJ]; grind
theorem good_hub : 1-(1:Rat)/3=bound 1 3 := by try simp only [c, ell, beta, bound, bigJ]; grind
theorem cap_constant : c=((2:Rat)/3+3/4+32/589)/5 := by try simp only [c, ell, beta, bound, bigJ]; grind

theorem sqrt_rational : (16:Rat)/168 <= (5/16)^2 := by grind

theorem big_base : bigJ+1/36+beta*(7+1)<=bound 7 1 := by try simp only [c, ell, beta, bound, bigJ]; grind

theorem large_clique (s k : Rat) (hs : 7<=s) (hk : 1<=k) :
    bigJ+k/36+beta*(s+k)<=bound s k := by
  have h1 := Rat.mul_nonneg (show 0<=c-beta by try simp only [c, ell, beta, bound, bigJ]; grind) (show 0<=s-7 by grind)
  have h2 := Rat.mul_nonneg (show 0<=ell-1/36-beta by try simp only [c, ell, beta, bound, bigJ]; grind) (show 0<=k-1 by grind)
  have h3 := big_base
  grind [bound]

theorem high_port_base : (3:Rat)+beta*11<=bound 3 8 ∧
    4+beta*14<=bound 4 10 ∧ 5+beta*17<=bound 5 12 ∧ 6+beta*20<=bound 6 14 := by try simp only [c, ell, beta, bound, bigJ]; grind

theorem high_port (s k k0 : Rat) (h : s+beta*(s+k0)<=bound s k0) (hk : k0<=k) :
    s+beta*(s+k)<=bound s k := by
  have h1 := Rat.mul_nonneg (show 0<=ell-beta by try simp only [c, ell, beta, bound, bigJ]; grind) (show 0<=k-k0 by grind)
  grind [bound]

theorem bad_hub_linear (k : Rat) (hk : 4<=k) :
    1-1/3+(k-3)/12+beta*(1+k)<=bound 1 k := by
  have h1 := Rat.mul_nonneg (show 0<=ell-1/12-beta by try simp only [c, ell, beta, bound, bigJ]; grind) (show 0<=k-4 by grind)
  have h2 : (1:Rat)-1/3+(4-3)/12+beta*(1+4)<=bound 1 4 := by try simp only [c, ell, beta, bound, bigJ]; grind
  grind [bound]

theorem hub_reciprocal (k r : Rat) (hk : 4<=k) (hr : k*r=1) (hr0 : 0<=r) :
    1-r<=1-1/3+(k-3)/12 := by
  have h1 := Rat.mul_nonneg (show 0<=k-3 by grind) (show 0<=1/4-r by
    have h := Rat.mul_nonneg (show 0<=k-4 by grind) hr0
    grind)
  grind

theorem bridge_sum (x : Rat) : x*x+(1-x)*(1-x)=1-2*x*(1-x) := by grind

#print axioms cap_direct_port
#print axioms cap_modified_port
#print axioms cap_cross
#print axioms good_cap
#print axioms good_hub
#print axioms cap_constant
#print axioms sqrt_rational
#print axioms big_base
#print axioms large_clique
#print axioms high_port_base
#print axioms high_port
#print axioms bad_hub_linear
#print axioms hub_reciprocal
#print axioms bridge_sum
end NBMinThreeClique24
