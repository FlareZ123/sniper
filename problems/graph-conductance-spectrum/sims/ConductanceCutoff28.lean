import Std

namespace ConductanceCutoff28
open Lean.Grind

/-! Exact rational certificate of the finite constants in the 5000-edge cutoff.
The graph, random rounding, and weighted tree centroid arguments are analytic. -/
def m0 : Rat := 5000
def k : Rat := 18
def Q : Rat := 101
def eps : Rat := k*(k-1)/(2*m0)
def D : Rat := 1/(k+1)+k/(2*m0)
def qbar : Rat := Q/m0
def cost (d : Rat) : Rat := 5*d/9+min qbar (d+1/m0)/2
def cross (j : Rat) : Rat := j*(k-j)/m0
def score (r d j : Rat) : Rat := r*r+(1-r*r)*cross j+cost d
def upper (j : Rat) : Rat := (1+eps)/((2*j-1)*(1-eps))
def kap (r : Rat) : Rat := (1-3*r)/(1-r)
def X : Rat := (7/12)*(1+1/m0)
def Z (r x : Rat) : Rat := 2*x-1+kap r*(1-x)
def Ds (r : Rat) : Rat := min D (Z r X/(k-1))
def alpha (r : Rat) : Rat := 6*r/(1+3*r)
def eta (r : Rat) : Rat := 1-alpha r+3/m0
def Dt (r : Rat) : Rat := min D (3/m0+2*eta r/(k-2))

theorem parameter_domains : 0 < eps ∧ eps < 1/2 ∧
    0 < D ∧ D < 1 ∧ k*(k-1)/2 < m0 ∧
    2*m0 <= Q*(Q-1) ∧ 0 < Q-1 ∧ 0 < m0 ∧ 3 < k := by decide +kernel

theorem many_heavy_gap : ∀ j : Fin 19, 3 <= j.val →
    0 <= upper (j.val : Rat) ∧ upper (j.val : Rat) < 1 ∧
    0 <= cross (j.val : Rat) ∧ cross (j.val : Rat) < 1 ∧
    score (upper (j.val : Rat)) D (j.val : Rat) < 1/9 := by decide +kernel

theorem singleton_bootstrap :
    score (259/1000) D 1 < 1/9 ∧
    score (299/1000) (Ds (259/1000)) 1 < 1/9 ∧
    score (306/1000) (Ds (299/1000)) 1 < 1/9 ∧
    score (307/1000) (Ds (306/1000)) 1 < 1/9 := by decide +kernel

theorem doubleton_bootstrap :
    score (254/1000) D 2 < 1/9 ∧
    score (294/1000) (Dt (254/1000)) 2 < 1/9 ∧
    score (310/1000) (Dt (294/1000)) 2 < 1/9 ∧
    score (315/1000) (Dt (310/1000)) 2 < 1/9 ∧
    score (317/1000) (Dt (315/1000)) 2 < 1/9 ∧
    score (318/1000) (Dt (317/1000)) 2 < 1/9 ∧
    score (3184/10000) (Dt (318/1000)) 2 < 1/9 := by decide +kernel

def rs : Rat := 307/1000
def rt : Rat := 3184/10000
def x0 : Rat := 516/1000
def xlo : Rat := 2*rs/(1+rs)
def dsmall : Rat := min (Ds rs) (Z rs x0/(k-1))
def loss : Rat := dsmall*(1-xlo)/(2-xlo-dsmall)

theorem singleton_small_gap : 0 <= kap rs ∧ kap rs < 2 ∧
    0 < 5-7*kap rs ∧ 0 <= xlo ∧ xlo < 1 ∧ 0 <= dsmall ∧ dsmall < 1 ∧
    0 < 2-xlo-dsmall ∧
    18/m0+9*loss < 3-5*x0-7*kap rs*(1-x0) := by decide +kernel

theorem singleton_large_gap : 1/2 <= x0 ∧ x0 < X ∧ X < 2/3 ∧
    Z rs X < 1-X ∧ (5/7)*x0*m0 > k ∧
    2*k/m0+cost (Ds rs)/2 < 2/(9*(1-x0))-4/9 := by decide +kernel

def ebar : Rat := eta rt
def R0 : Rat := 6*ebar+6/m0
def g0 : Rat := alpha rt-R0
def betaFrom (e : Rat) : Rat := rt*(1-min eps (3*(k-2)/m0+e))
def Hmax (b : Rat) : Rat := 1+3/m0-2*b
def a (b : Rat) : Rat := 1/3-b+1/m0
def C : Rat := 1+(29/4)*(1+ebar)*(1+ebar)
def edgeBound (b : Rat) : Rat := 18*a b*a b+3*C/m0

theorem initial_dirty_feasibility : 0 < rt ∧ rt < 1/3 ∧
    0 < ebar ∧ 0 < g0 ∧ 0 < (3086/10000 : Rat) ∧
    (3086/10000 : Rat) < betaFrom ebar ∧
    0 < 1-Hmax (3086/10000)-8*ebar ∧
    1-3086/10000 < g0 := by decide +kernel

theorem dirty_edge_bootstrap :
    edgeBound (3086/10000) < 164/10000 ∧
    (3101/10000 : Rat) < betaFrom (164/10000) ∧
    edgeBound (3101/10000) < 151/10000 ∧
    (3105/10000 : Rat) < betaFrom (151/10000) ∧
    edgeBound (3105/10000) < 148/10000 ∧
    (3106/10000 : Rat) < betaFrom (148/10000) ∧
    edgeBound (3106/10000) < 147/10000 := by decide +kernel

def beta : Rat := 3106/10000
def e2 : Rat := 147/10000
def R2 : Rat := 6*e2+6/m0
def g2 : Rat := 1-e2-R2
def lam : Rat := 2/7
def coeff : Rat := 6/(lam*(1-3/m0)*(1-3/m0))

theorem perturbed_dirty_feasibility : 0 < lam ∧ lam < 1 ∧
    0 < a beta ∧ 0 < g2 ∧ e2 < ebar ∧
    0 < 1-(1+lam)*Hmax beta-8*e2 ∧
    1-(1+lam)*beta+lam*R2 < (1-lam)*g2 := by decide +kernel

theorem final_cutoff : 21 <= coeff ∧
    3/m0+coeff*(6*a beta*a beta+C/m0)+
      6*(6*a beta*a beta+2*a beta*R2+(2/3)*R2*R2)/g2 < 19/100 ∧
    (19/100 : Rat) < 1/4 := by decide +kernel

/-! Algebraic checks valid in every commutative ring, without rational division. -/
section Algebra
variable {K : Type} [CommRing K]

theorem balanced_internal (m W da p ea eb eab : K)
    (h : da+p*(2*m-W)=m) :
    ea+p*(da-2*ea-eab)+p*p*(m-W+ea+eb+eab) =
      p*(1-p)*m+(1-p)*(1-p)*ea+p*p*eb-p*(1-p)*eab := by
  grind

theorem leaf_factorization (x y T p : K)
    (h : p*T=(1-2*x+y)*(1-p)) :
    x-y+p*y+p*p*(T-x) = (1-p)*(1-x-p*(T-x)) := by grind

theorem leaf_p_difference (x A p q : K) :
    (1-q)*(1-x-q*A)-(1-p)*(1-x-p*A) =
      (q-p)*(-(1-x+A)+(p+q)*A) := by grind

theorem leaf_at_y0 (x T p : K)
    (h : p*T=(2-3*x)*(1-p)) :
    (1-p)*(1-x-p*(T-x))=(1-p)*(2*x-1+p*(2-2*x)) := by grind

theorem leaf_z_difference (x p q : K) :
    (1-q)*(2*x-1+q*(2-2*x))-(1-p)*(2*x-1+p*(2-2*x)) =
      (q-p)*(3-4*x-(2-2*x)*(p+q)) := by grind

theorem tail_internal_baseline (m e h L n : K)
    (hL : L=m+e-h) (hn : n=2*m+e-h) :
    n*(m-e+h)*L+e*n*n = 2*m*L*L + m*m*(e-h)+h*n*n := by grind

theorem centered_variance_identity (a u v w : K) (hz : u+v+w=0) :
    6*a*a-(u*u+v*v+w*w) =
      2*((u+a)*(v+a)+(v+a)*(w+a)+(w+a)*(u+a)) := by grind

theorem residual_variance_identity (u v w a b c : K) :
    3*((u-a)*(u-a)+(v-b)*(v-b)+(w-c)*(w-c))-(a+b+c)*(a+b+c) =
      3*(u*u+v*v+w*w)-6*(u*a+v*b+w*c)+
      2*(a*a+b*b+c*c-a*b-b*c-c*a) := by grind
end Algebra

theorem forest_rearrange (m w b S loss : Int)
    (h : 9*(b-1-S-loss) <= 2*(2*(m-w)+b-S)) :
    7*(b-S) <= 4*(m-w)+9*(1+loss) := by omega

theorem clean_tail_count (m z M : Int) (_hm : 1 <= m)
    (h : m = 3*z+M) (hM : 4*M < m) (hn : 0 <= M) :
    z >= M ∧ z >= 1 := by omega

#print axioms parameter_domains
#print axioms many_heavy_gap
#print axioms singleton_bootstrap
#print axioms doubleton_bootstrap
#print axioms singleton_small_gap
#print axioms singleton_large_gap
#print axioms initial_dirty_feasibility
#print axioms dirty_edge_bootstrap
#print axioms perturbed_dirty_feasibility
#print axioms final_cutoff
#print axioms balanced_internal
#print axioms leaf_factorization
#print axioms leaf_p_difference
#print axioms leaf_at_y0
#print axioms leaf_z_difference
#print axioms tail_internal_baseline
#print axioms centered_variance_identity
#print axioms residual_variance_identity
#print axioms forest_rearrange
#print axioms clean_tail_count
end ConductanceCutoff28
