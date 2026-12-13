import Lean
open Lean.Grind

namespace LastEntry3
variable {R : Type} [Ring R]
open Semiring
set_option linter.unusedSimpArgs false

-- Pure noncommutative ring identities; no commutative multiplication.
theorem sub_mul (a b c : R) : (a-b)*c=a*c-b*c := by grind
theorem mul_sub (a b c : R) : a*(b-c)=a*b-a*c := by grind

theorem cancel_middle (a b c : R) (h : a*b=1) : a*(b*c)=c := by
  rw [<- mul_assoc,h,one_mul]

theorem conj_mul (q r a c : R) (hqr : q*r=1) :
    (r*a*q)*(r*c*q)=r*(a*c)*q := by
  simp only [mul_assoc, cancel_middle q r _ hqr]

theorem conj_sub (q r a c : R) : r*(a-c)*q=r*a*q-r*c*q := by
  rw [mul_sub,sub_mul]

theorem inverse_comm (a v w : R) (hWV : w*v=1) (hVW : v*w=1) :
    a*v-v*a = -(v*(a*w-w*a)*v) := by
  rw [mul_sub,sub_mul]
  simp only [mul_assoc,hWV,mul_one,cancel_middle v w _ hVW]
  grind

theorem inverse_shift (d x xi : R) (hx : d*x-x*d=x)
    (hxi : xi*x=1) (hix : x*xi=1) : xi*d-d*xi=xi := by
  have hh := congrArg (fun z : R => xi*z*xi) hx
  change xi*(d*x-x*d)*xi=xi*x*xi at hh
  simp only [mul_sub,sub_mul,mul_assoc,hix,mul_one,cancel_middle xi x _ hxi,hxi,one_mul] at hh
  exact hh

-- A normalized symbol of order zero is an invertible Q; here r is its
-- two-sided inverse. D is the formal derivation symbol, x the coefficient
-- variable, and b a central scalar. The hypothesis hLinear is (9).
-- We verify the entire ring-algebra step (9) -> (11), with explicit inverses.
theorem linear_to_nonlinear
    (d x b q r xi ai hi di : R)
    (hCentral : forall z : R, b*z = z*b)
    (hx : d*x - x*d = x)
    (hqr : q*r = 1) (hrq : r*q = 1)
    (hxi : xi*x = 1) (hix : x*xi = 1)
    (hai : ai*(d+x) = 1) (hia : (d+x)*ai = 1)
    (hhi : hi*(d+(b+1)*x-1) = 1)
    (hih : (d+(b+1)*x-1)*hi = 1)
    (hdi : d*di = 1)
    (hLinear : (d+(b+1)*x-1)*(d*q-q*d) = -(b*x*x*q)) :
    let u := r*(d*q-q*d+x*q)
    d*u-u*d = u+(d*u-u*d+(b-1)*u)*(-di)*u := by
  let a := d+x
  let h := d+(b+1)*x-1
  let v := x+(d*q-q*d)*r
  let w := xi+b*ai
  let u := r*v*q
  have haL : ai*a=1 := hai
  have haR : a*ai=1 := hia
  have hhL : hi*h=1 := hhi
  have hhR : h*hi=1 := hih
  have hV : h*v = x*a := by
    change h*(x+(d*q-q*d)*r)=x*a
    rw [left_distrib, <- mul_assoc h, show h*(d*q-q*d)=-(b*x*x*q) from hLinear]
    rw [Ring.neg_mul, mul_assoc (b*x*x) q r, hqr, mul_one]
    dsimp [h,a]
    have hx' : d*x=x*d+x := by grind
    simp only [right_distrib, left_distrib, mul_assoc, one_mul, sub_mul]
    rw [hx']
    grind
  have hShift : xi*h = a*xi+b := by
    dsimp [h,a]
    have h1 := inverse_shift d x xi hx hxi hix
    have h2 : xi*d=d*xi+xi := by grind
    simp only [mul_sub,left_distrib,right_distrib,mul_assoc,mul_one,hxi,hix,one_mul]
    rw [h2, <- mul_assoc xi b x, <- hCentral xi, mul_assoc b xi x, hxi, mul_one]
    grind
  have hW : w = ai*xi*h := by
    change xi+b*ai = ai*xi*h
    rw [mul_assoc ai, hShift, left_distrib, <- mul_assoc ai a, haL, one_mul, hCentral ai]
  have hWV : w*v = 1 := by
    rw [hW, mul_assoc (ai*xi) h v, hV]
    simp only [mul_assoc, cancel_middle xi x _ hxi,haL]
  have hVH : v = hi*x*a := by
    have hh := congrArg (fun z : R => hi*z) hV
    change hi*(h*v)=hi*(x*a) at hh
    rw [cancel_middle hi h v hhL, <- mul_assoc] at hh
    exact hh
  have hVW : v*w = 1 := by
    rw [hVH, hW]
    simp only [mul_assoc,cancel_middle a ai _ haR,cancel_middle x xi _ hix,hhL]
  have hAX : a*xi-xi*a = -xi := by
    dsimp [a]
    have h1 := inverse_shift d x xi hx hxi hix
    simp only [right_distrib,left_distrib,hxi,hix]
    grind
  have hAW : a*w-w*a = -xi := by
    change a*(xi+b*ai)-(xi+b*ai)*a = -xi
    rw [left_distrib a xi (b*ai),right_distrib xi (b*ai) a, mul_assoc b ai a, haL, mul_one,
      <- mul_assoc a b ai, <- hCentral a, mul_assoc b a ai, haR, mul_one]
    grind
  have hAV : a*v-v*a = v-b*v*ai*v := by
    rw [inverse_comm a v w hWV hVW,hAW,Ring.mul_neg,Ring.neg_mul]
    have hvwv : v*w*v=v := by rw [hVW,one_mul]
    change v*(xi+b*ai)*v=v at hvwv
    rw [left_distrib v xi (b*ai), right_distrib (v*xi) (v*(b*ai)) v, <- mul_assoc v b ai, <- hCentral v] at hvwv
    grind
  have hU : r*a*q = d+u := by
    dsimp [a,u,v]
    simp only [left_distrib,right_distrib,mul_sub,sub_mul,mul_assoc,cancel_middle r q _ hrq,hrq,mul_one]
    grind
  have hEU : d*u-u*d = u-b*u*(r*ai*q)*u := by
    have hAV' := congrArg (fun z : R => r*z*q) hAV
    change r*(a*v-v*a)*q=r*(v-b*v*ai*v)*q at hAV'
    rw [conj_sub,conj_sub] at hAV'
    rw [<- conj_mul q r a v hqr, <- conj_mul q r v a hqr] at hAV'
    have hb : r*(b*v*ai*v)*q=b*u*(r*ai*q)*u := by
      change r*(b*v*ai*v)*q=b*(r*v*q)*(r*ai*q)*(r*v*q)
      rw [mul_assoc b, mul_assoc b, <- mul_assoc r b, <- hCentral r]
      simp only [mul_assoc,cancel_middle q r _ hqr]
    rw [hb] at hAV'
    change (r*a*q)*u-u*(r*a*q)=u-b*u*(r*ai*q)*u at hAV'
    rw [hU,right_distrib,left_distrib] at hAV'
    grind
  have hInv : (r*ai*q)*(d+u) = 1 := by
    rw [<- hU,conj_mul q r ai a hqr,haL,mul_one,hrq]
  let e := d*u-u*d+(b-1)*u
  let c := r*ai*q
  have he : e = b*u*c*d := by
    change d*u-u*d+(b-1)*u=b*u*c*d
    rw [hEU]
    have hCd : c*d+c*u=1 := by
      rw [<- left_distrib]
      exact hInv
    have hAux : b*u*(c*d+c*u)=b*u := by rw [hCd,mul_one]
    simp only [left_distrib, <- mul_assoc] at hAux
    change b*u*c*d+b*u*c*u=b*u at hAux
    rw [sub_mul,one_mul]
    grind
  have he2 : e+e*di*u=b*u := by
    rw [he]
    simp only [mul_assoc, cancel_middle d di _ hdi]
    have hAux : b*u*(c*(d+u))=b*u := by
      rw [show c*(d+u)=1 from hInv,mul_one]
    simp only [left_distrib,mul_assoc] at hAux
    exact hAux
  have hConclusion : d*u-u*d = u+(d*u-u*d+(b-1)*u)*(-di)*u := by
    change e+e*di*u=b*u at he2
    rw [Ring.mul_neg,Ring.neg_mul]
    change d*u-u*d=u+-(e*di*u)
    have hSum : (d*u-u*d)+(b*u-u)+e*di*u=b*u := by
      calc
        _ = e+e*di*u := by
          change _ = (d*u-u*d+(b-1)*u)+e*di*u
          rw [sub_mul,one_mul]
        _ = _ := he2
    grind
  have huEq : u = r*(d*q-q*d+x*q) := by
    dsimp [u,v]
    rw [mul_assoc r, right_distrib, mul_assoc (d*q-q*d) r q,hrq,mul_one]
    grind
  change d*(r*(d*q-q*d+x*q))-(r*(d*q-q*d+x*q))*d =
    r*(d*q-q*d+x*q)+(d*(r*(d*q-q*d+x*q))-(r*(d*q-q*d+x*q))*d+(b-1)*(r*(d*q-q*d+x*q)))*(-di)*(r*(d*q-q*d+x*q))
  rw [<- huEq]
  exact hConclusion

-- Evaluation at x=1 is not a ring homomorphism in the symbol ring.
-- It is additive and its equality relation is stable under RIGHT products.
theorem right_module_boundary {M : Type} [Add M]
    (ev : R -> M) (q r v xi ai b : R)
    (evAdd : forall a c, ev (a+c)=ev a+ev c)
    (evRight : forall a c, ev a=ev c -> forall t, ev (a*t)=ev (c*t))
    (hqr : q*r=1) (hwv : (xi+b*ai)*v=1)
    (hxi : ev xi=ev 1)
    (hboundary : ev ((1+b*ai)*q)=ev 1) :
    ev (r*v*q)=ev q := by
  have hw : ev (xi+b*ai)=ev (1+b*ai) := by
    rw [evAdd,evAdd,hxi]
  have hwq : ev ((xi+b*ai)*q)=ev 1 :=
    (evRight _ _ hw q).trans hboundary
  have hwr := evRight _ _ hwq r
  rw [mul_assoc, hqr, mul_one,one_mul] at hwr
  have hres := evRight _ _ hwr (v*q)
  rw [<- mul_assoc (xi+b*ai), hwv, one_mul, <- mul_assoc r] at hres
  exact hres.symm

#print axioms linear_to_nonlinear
#print axioms right_module_boundary
end LastEntry3
