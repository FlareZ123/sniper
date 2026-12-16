import Std

/-! Exact rational certificates for the d=16 capped-petal local dual on
    Eulerian biconnected blocks whose local degrees are at most 14.
    The metric-series and spanning-tree arguments are analytic in the
    accompanying manuscript; this file checks every scalar inequality. -/
namespace NBEvenCap16LowDegree68

def lam : Rat := 15/14

def A (k : Rat) : Rat :=
  let a := 17-k
  a*(a-1)/(16*k*17*(1+16*lam)) +
    a/((a+1)*(1+(k-1)*lam)) +
    k*(k-2)/(16*(a+1)*18*(1+17*lam))

def c : Rat := (2/3-1/16+A 14)/18

def M (r : Nat) : Rat :=
  if r=0 then 0 else
    max (A (2*(r:Rat))-17*c) ((r:Rat)*(A 2-17*c))

def h (b : Nat) : Rat := 1/16+c-M (8-b/2)

def rootMax : Rat := 9899478463/8739442008

def w0 : Rat := 2/15
def A0 : Rat := 41/30
def a : Rat := 1/7
def alpha : Rat := 3/7
def sigma : Rat := 721/1920
def gamma : Rat := 11/30

def C (b : Nat) : Rat := (A0-3/2)*(b:Rat)/2+(3-A0)
def beta (b : Nat) : Rat := 1/2-2/(b:Rat)
def s (b : Nat) : Rat := 3*h b-C b

def u : Rat := 917985859/17600265155
def eta : Rat := 8035957869/211034758270
def K0 : Rat := -8568896357/4855245560
def K1 : Rat := -1567383206779/1631362508160

def lowDegrees : List Nat := [4,6,8,10,12,14]
def midDegrees : List Nat := [6,8,10,12]
def roots : List Nat := [1,2,3,4,5,6,7,8]
def smallTs : List Nat := [2,3,4]
def middleTs : List Nat := [5,6,7,8,9,10,11,12,13]

def choose2 (t : Nat) : Rat := (t:Rat)*((t:Rat)-1)/2

def splitPairs : List (Nat × Nat) :=
  [(1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),
   (2,1),(2,2),(2,3),(2,4),(2,5),(2,6),
   (3,1),(3,2),(3,3),(3,4),(3,5),
   (4,1),(4,2),(4,3),(4,4),
   (5,1),(5,2),(5,3),(6,1),(6,2),(7,1)]

theorem M_superadditive : splitPairs.all (fun p => decide
    (M (p.1+p.2) >= M p.1+M p.2)) = true := by decide +kernel

theorem candidate_density : c = 642914707/17478884016 := by decide +kernel
theorem candidate_coefficient : 16*c = 642914707/1092430251 := by decide +kernel
theorem minimal_cap_A2 : A 2 = 474705/1001776 := by decide +kernel
theorem minimal_cap_A14 : A 14 = 337435211/5826294672 := by decide +kernel

theorem h_two : h 2 = 2/3 := by decide +kernel
theorem root_max_attained : h 8-M 4 = rootMax := by decide +kernel
theorem root_bounds : roots.all (fun r => decide (h (2*r)-M r <= rootMax)) = true := by decide +kernel
theorem M1_le_c : M 1 <= c := by decide +kernel

theorem alpha_identity : alpha = 1/2-a/2 := by decide +kernel
theorem sigma_identity : sigma = A0/(1+a)-alpha-1/(2*(1+a)^2)-a^2/(2*(1+a)) := by decide +kernel
theorem gamma_identity : gamma = A0-1 := by decide +kernel
theorem w0_identity : A0 = 3/2-w0 := by decide +kernel

theorem u_identity : s 14 = u := by decide +kernel
theorem eta_identity : eta = (s 4+beta 4-u-beta 14)/5 := by decide +kernel
theorem K0_identity : K0 = 3-A0-3*rootMax := by decide +kernel
theorem K1_identity : K1 = K0+alpha+sigma := by decide +kernel

theorem u_positive : 0 < u := by decide +kernel
theorem sigma_positive : 0 < sigma := by decide +kernel
theorem beta14_positive : 0 < beta 14 := by decide +kernel
theorem K1_negative : K1 < 0 := by decide +kernel

theorem degree14_is_minimum_below_top : ([4,6,8,10,12] : List Nat).all (fun b => decide
    (s 12 <= s b)) = true := by decide +kernel

theorem eta_positive : 0 < eta /\ eta <= gamma := by decide +kernel

theorem degree_reserves : lowDegrees.all (fun b => decide
    (u+eta*(7-(b:Rat)/2) <= s b)) = true := by decide +kernel

theorem leaf_reserves : lowDegrees.all (fun b => decide
    (u+beta 14+eta*(7-(b:Rat)/2) <= s b+beta b)) = true := by decide +kernel

theorem joint_degree_leaf_reserve : lowDegrees.all (fun b => decide
    (s 4+2*gamma <= s b+gamma*(b:Rat)/2)) = true := by decide +kernel

theorem two_low_vertex_reserve : ([4,6,8,10,12] : List Nat).all (fun b => decide
    (5*eta <= s b-u /\ 5*eta <= s b+beta b-u-beta 14)) = true := by decide +kernel

theorem one_mid_vertex_reserve : midDegrees.all (fun b => decide
    (29/100 <= s b-u /\ 29/100 <= s b+beta b-u-beta 14)) = true := by decide +kernel

theorem small_one_core : smallTs.all (fun t => decide
    (0 < (t:Rat)*(s 4+2*gamma)-gamma*choose2 t+K0)) = true := by decide +kernel

theorem middle_one_core : middleTs.all (fun t => decide
    (0 < u*(t:Rat)+2*beta 14+eta*(t:Rat)*(15-(t:Rat))/2+K0)) = true := by decide +kernel

theorem degree14_simple_core : 0 < 14*s 12+K0 := by decide +kernel
theorem one_nonunit_core : 0 < 14*u+2*beta 14+gamma+K0 := by decide +kernel
theorem large_core_threshold : 0 < 21*u+2*beta 14+K0 := by decide +kernel

theorem two_low_core_threshold : 0 < 15*u+2*beta 14+10*eta+K0 := by decide +kernel
theorem one_mid_core_threshold : 0 < 15*u+2*beta 14+29/100+K0 := by decide +kernel
theorem one_degree_four_core_threshold : 0 < 15*u+13*beta 14+K0 := by decide +kernel
theorem all_degree_fourteen_core_threshold : 0 < 15*u+14*beta 14+K0 := by decide +kernel

theorem internal_split_core : 0 < 2*u+sigma-alpha := by decide +kernel
theorem large_leaf_core_margin : 0 < 2*(5*u+2*beta 14-alpha)+K1 := by decide +kernel

theorem small_leaf_core_margin : smallTs.all (fun t => decide
    (0 < 2*((t:Rat)*(s 4+2*gamma)-gamma*(1+choose2 t)-alpha)+K1)) = true := by decide +kernel

#print axioms M_superadditive
#print axioms candidate_density
#print axioms candidate_coefficient
#print axioms minimal_cap_A2
#print axioms minimal_cap_A14
#print axioms h_two
#print axioms root_max_attained
#print axioms root_bounds
#print axioms M1_le_c
#print axioms alpha_identity
#print axioms sigma_identity
#print axioms gamma_identity
#print axioms w0_identity
#print axioms u_identity
#print axioms eta_identity
#print axioms K0_identity
#print axioms K1_identity
#print axioms u_positive
#print axioms sigma_positive
#print axioms beta14_positive
#print axioms K1_negative
#print axioms degree14_is_minimum_below_top
#print axioms eta_positive
#print axioms degree_reserves
#print axioms leaf_reserves
#print axioms joint_degree_leaf_reserve
#print axioms two_low_vertex_reserve
#print axioms one_mid_vertex_reserve
#print axioms small_one_core
#print axioms middle_one_core
#print axioms degree14_simple_core
#print axioms one_nonunit_core
#print axioms large_core_threshold
#print axioms two_low_core_threshold
#print axioms one_mid_core_threshold
#print axioms one_degree_four_core_threshold
#print axioms all_degree_fourteen_core_threshold
#print axioms internal_split_core
#print axioms large_leaf_core_margin
#print axioms small_leaf_core_margin

end NBEvenCap16LowDegree68
