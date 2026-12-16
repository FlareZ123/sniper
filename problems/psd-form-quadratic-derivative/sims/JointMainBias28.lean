import Std

/-! Exact scalar and rational matrix certificates for the shared singleton
    correction.  The real moment-map and optimization arguments are analytic. -/
namespace JointMainBias28

-- Clearing the positive denominator in the midpoint concavity identity.
theorem midpoint_numerator (k x y : Int) :
    2*(x+y)*(1+k*x)*(1+k*y) - (2+k*(x+y))*(x*(1+k*y)+y*(1+k*x))
      = k*(x-y)^2 := by grind

-- The square completion is linear in the mass allocated to this face.
theorem mass_square_completion (m h s v : Int) :
    4*h*(m*(h*v*v+s*v))+m*s*s = m*(2*h*v+s)^2 := by grind

-- In the joint main/main face correction the two signed odd terms enter
-- one square, not two independent singleton penalties.
theorem signed_pair_square (x a b : Int) :
    4*(x*x + x*(a-b))+(a-b)^2=(2*x+a-b)^2 := by grind

abbrev Vec4 := Fin 4 → Rat
abbrev Mat4 := Fin 4 → Vec4

def dot (v w : Vec4) : Rat := v 0*w 0+v 1*w 1+v 2*w 2+v 3*w 3
def mul (M : Mat4) (v : Vec4) : Vec4 := fun i => dot (M i) v

def M : Mat4 := fun i j =>
  #[#[2508617/185280, -121709/12352, -689731/46320, -1547/5790],
    #[-121709/12352, 186991/12352, 76335/3088, 119/386],
    #[-689731/46320, 76335/3088, 8513111/173700, 1442/2895],
    #[-1547/5790, 119/386, 1442/2895, 16/965]][i.val]![j.val]!

def ell : Vec4 := fun i => #[0,0,-4,16/15][i.val]!
def s : Vec4 := fun i => #[-75/16,105/16,45/4,2/15][i.val]!
def gamma : Rat := 64/195

def ul : Vec4 := fun i => #[3458273/3075778,-1905225/3075778,-1694025/3075778,679840583/6151556][i.val]!
def us : Vec4 := fun i => #[-460963/6151556,1704435/6151556,442125/6151556,-1466737/3075778][i.val]!

theorem stationary_ell : ∀ i : Fin 4, mul M ul i = ell i := by decide +kernel
theorem stationary_s : ∀ i : Fin 4, mul M us i = s i := by decide +kernel

def Q0 : Rat := -dot ell ul/4
def J : Rat := gamma*(dot s ul)^2/4
def K : Rat := gamma*dot s us

theorem exact_Q0 : Q0 = -1385091541/46136670 := by decide +kernel
theorem exact_J : J = 5396824710791056/103768875536083875 ∧ J>0 := by decide +kernel
theorem exact_K : K = 4302934832/4498325325 ∧ K>0 := by decide +kernel

def margin (theta : Rat) : Rat := 1816/15+4*(Q0+J*theta/(1+K*theta))
theorem zero_reserve : margin 0 = 7541114/7689445 ∧ margin 0>0 := by decide +kernel
theorem equal_eight : margin (1/8) = 75840265714/75542882685 ∧ margin (1/8)>margin 0 := by decide +kernel
theorem full_reserve : margin 1 = 143509198262/132018902355 ∧ margin 1>margin (1/8) := by decide +kernel

#print axioms midpoint_numerator
#print axioms mass_square_completion
#print axioms signed_pair_square
#print axioms stationary_ell
#print axioms stationary_s
#print axioms exact_Q0
#print axioms exact_J
#print axioms exact_K
#print axioms zero_reserve
#print axioms equal_eight
#print axioms full_reserve
end JointMainBias28
