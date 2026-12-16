import Std
namespace NBEvenCap26Metric

def ell : Rat := 25/24
def A (k : Rat) : Rat :=
  let m := 27-k
  m*(m-1)/(26*k*27*(1+26*ell)) + m/((m+1)*(1+(k-1)*ell)) +
    k*(k-2)/(26*(m+1)*28*(1+27*ell))
def c : Rat := (2/3-1/26+A 24)/28
def M (r : Nat) : Rat := if r=0 then 0 else max (A (2*(r:Rat))-27*c) ((r:Rat)*(A 2-27*c))
def h (b : Nat) : Rat := 1/26+c-M (13-b/2)
def w0 : Rat := 2/27
def B : Rat := 50
def C (b : Nat) : Rat := 1+w0+2/B-w0*(b:Rat)/2

def a : Rat := 1/12
def A0 : Rat := 71/50
def alpha : Rat := 11/24
def sigma : Rat := A0/(1+a)-alpha-1/(2*(1+a)^2)-a^2/(2*(1+a))
def gamma : Rat := A0-1
def rootMax : Rat := 44481777530537/36999170109034
def K0 : Rat := 3-A0-3*rootMax
def K1 : Rat := K0+alpha+sigma

def beta (b : Nat) : Rat := 1/2-2/(b:Rat)
def s (b : Nat) : Rat := 3*h b-C b
def metricLambda : Rat := (s 4+beta 4-s 24-beta 24)/10
def degrees : List Nat := [4,6,8,10,12,14,16,18,20,22,24]

theorem metric_constants : a=1/12 ∧ A0=3/2-2/25 ∧ alpha=1/2-a/2 ∧
  sigma=1788/4225 ∧ gamma=21/50 ∧ K0<0 ∧ K1<0 := by decide +kernel

theorem metric_lambda_positive : 0<metricLambda := by decide +kernel

theorem metric_slope : degrees.all (fun b => decide
  (s b+beta b >= s 24+beta 24+metricLambda*(12-b/2))) = true := by decide +kernel

theorem unit_chord (x : Rat) (hx0 : 0<=x) (hxmax : x<=23/25) :
  A0*x-1/2-(x^2-(1-x)/2) >= 0 := by
  have heq : A0*x-1/2-(x^2-(1-x)/2)=x*(23/25-x) := by norm_num [A0]; ring
  rw [heq]
  exact mul_nonneg hx0 (sub_nonneg.mpr hxmax)

theorem nonunit_chord (l : Nat) (x : Rat) (hl : 2<=l) (hx0 : 0<=x) (hx1 : x<=1) :
  A0*x-1/2-(x^2/(l:Rat)-(l:Rat)*(1-x)/2) >= gamma*x := by
  have hlpos : (0:Rat)<(l:Rat) := by exact_mod_cast (lt_of_lt_of_le (by decide : 0<2) hl)
  have hltwo : (2:Rat)<=(l:Rat) := by exact_mod_cast hl
  have hxone : 0<=1-x := sub_nonneg.mpr hx1
  have hxsq : 0<=x^2 := sq_nonneg x
  have hleft : 0 <= (l:Rat)*(1-x^2)+((l:Rat)-2)*((l:Rat)*(1-x)+x^2) := by
    have hlsub : 0<=(l:Rat)-2 := sub_nonneg.mpr hltwo
    have hxupper : 0<=1-x^2 := by nlinarith
    have hinner : 0<=(l:Rat)*(1-x)+x^2 := by positivity
    positivity
  have hEq : 2*(l:Rat)*(A0*x-1/2-(x^2/(l:Rat)-(l:Rat)*(1-x)/2)-gamma*x) =
      (l:Rat)*(1-x^2)+((l:Rat)-2)*((l:Rat)*(1-x)+x^2) := by
    field_simp [hlpos.ne']
    ring
  rw [← hEq] at hleft
  nlinarith [hleft]

#print axioms metric_constants
#print axioms metric_lambda_positive
#print axioms metric_slope
#print axioms unit_chord
#print axioms nonunit_chord
end NBEvenCap26Metric
