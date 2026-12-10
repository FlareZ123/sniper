import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 10000

-- The third-scale bound follows from charging all non-central good
-- hull blocks to non-sink mass. These are its exact scalar consequences.
theorem quadratic_charge (f ell C : Int) (hf : 5 <= f) (he : 2*f+1 <= ell)
    (hc : 2*ell*ell*(ell-1) < f*C) : 4*(2*f+1)^2 < C := by
  have h1 : 0 <= ell-(2*f+1) := by omega
  have h2 : 0 <= ell+2*f+1 := by omega
  have h3 := Int.mul_nonneg h1 h2
  have h4 : 0 <= ell*ell := Int.mul_nonneg (by omega) (by omega)
  have h5 := Int.mul_nonneg h4 (show 0 <= ell-1-2*f by omega)
  have h6 := Int.mul_nonneg (show 0 <= 4*f by omega) h3
  have h7 : 0 <= f*(4*(2*f+1)^2-C) -> False := by
    intro H
    grind
  by_cases H : 4*(2*f+1)^2 < C
  · exact H
  · have h8 : 0 <= 4*(2*f+1)^2-C := by omega
    exact False.elim (h7 (Int.mul_nonneg (by omega) h8))

theorem f6_first_scale (A B : Int) (hB : 1 <= B) (hAB : A-B <= 4)
    (hcase : A-B = 4 -> A <= 4) : A-B <= 3 := by omega

theorem f6_third_scale (C : Int) (h : 169*12 <= 3*13*12+56*12+C) : 888 <= C := by omega

theorem f6_K : 200*(2:Nat)^(6*172)*4^(2*172+1)*5^716 < 27^716 := by decide

theorem f57_K : 200*(2:Nat)^(7*172)*4^(2*172+1)*5^1028 < 27^1028 := by decide

theorem f8_K : 200*(2:Nat)^(8*192)*4^(2*192+1)*5^964 < 27^964 := by decide

theorem fifth_power : (5:Nat)^5*2^12 < 27^5 := by decide

theorem large_f_K (f m N : Int) (hf : 9 <= f) (hm : m <= 24*f)
    (hN : 4*(2*f+1)^2-m <= N) : 5*(f*m+4*m+10) <= 12*N := by
  have h1 := Int.mul_nonneg (show 0 <= f-9 by omega) (show 0 <= f-9 by omega)
  have h2 := Int.mul_nonneg (show 0 <= f-9 by omega) (show 0 <= (720:Int) by decide)
  have h3 := Int.mul_nonneg (show 0 <= 5*f+32 by omega) (show 0 <= 24*f-m by omega)
  have h4 : 12*N-5*(f*m+4*m+10) = 646+72*(f-9)^2+720*(f-9)+(5*f+32)*(24*f-m)+12*(N-(4*(2*f+1)^2-m)) := by grind
  grind

theorem long_fixed_range (q f m N : Int) (hq : 3 <= q) (hf : 2*q+3 <= f)
    (hm : m <= 341) (hN : 304*f-1292-q-m+1 <= N) :
    q+m+1 < N /\ 2*m+2*q-2 <= N /\ 2*q+m <= N /\ q+m+7 <= N := by omega

theorem long_fixed_K (q f m N D : Int) (hq : 3 <= q) (hf : 2*q+3 <= f)
    (hm : m <= 341) (hN : 304*f-1292-q-m+1 <= N) (hD : D <= q+m-1) :
    3*q+m+3+(f+2*q)*D-(2*q-1)*N <= -7 := by
  have a := Int.mul_nonneg (show 0 <= q-3 by omega) (show 0 <= q-3 by omega)
  have b := Int.mul_nonneg (show 0 <= f+4*q by omega) (show 0 <= 341-m by omega)
  have c := Int.mul_nonneg (show 0 <= 607*q-644 by omega) (show 0 <= f-2*q-3 by omega)
  have e := Int.mul_nonneg (show 0 <= 2*q-1 by omega) (show 0 <= N-(304*f-1292-q-m+1) by omega)
  have g := Int.mul_nonneg (show 0 <= f+2*q by omega) (show 0 <= q+m-1-D by omega)
  have he : 3*q+m+3+(f+2*q)*D-(2*q-1)*N =
      -7-1210*(q-3)^2-3847*(q-3)-(f+4*q)*(341-m)-(607*q-644)*(f-2*q-3)-
      (2*q-1)*(N-(304*f-1292-q-m+1))-(f+2*q)*(q+m-1-D) := by grind
  grind

theorem long_fixed_G (q f m N k : Int) (hq : 3 <= q) (hf : 2*q+3 <= f)
    (hm : m <= 341) (hN : 304*f-1292-q-m+1 <= N) (hk : k <= q) :
    (f+2*q+1)*k+2-(2*q-1)*N <= -5455 := by
  have a := Int.mul_nonneg (show 0 <= q-3 by omega) (show 0 <= q-3 by omega)
  have b := Int.mul_nonneg (show 0 <= 2*q-1 by omega) (show 0 <= 341-m by omega)
  have c := Int.mul_nonneg (show 0 <= 607*q-304 by omega) (show 0 <= f-2*q-3 by omega)
  have e := Int.mul_nonneg (show 0 <= 2*q-1 by omega) (show 0 <= N-(304*f-1292-q-m+1) by omega)
  have g := Int.mul_nonneg (show 0 <= f+2*q+1 by omega) (show 0 <= q-k by omega)
  have he : (f+2*q+1)*k+2-(2*q-1)*N =
      -5455-1210*(q-3)^2-5209*(q-3)-(2*q-1)*(341-m)-(607*q-304)*(f-2*q-3)-
      (2*q-1)*(N-(304*f-1292-q-m+1))-(f+2*q+1)*(q-k) := by grind
  grind

-- For the growing bound m <= 10*q*f, write q=w+3 and f=2*q+3+v.
-- The following polynomial certificates have nonnegative coefficients
-- after reversing the sign of the exponents.
def polyK (v w : Int) : Int :=
  22*v*v*w+50*v*v+48*v*w*w+387*v*w+618*v+8*w*w*w+210*w*w+1123*w+1498

def polyG (v w : Int) : Int :=
  32*v*v*w+80*v*v+108*v*w*w+817*v*w+1367*v+88*w*w*w+1130*w*w+4601*w+5810

theorem growing_K_identity (v w : Int) :
    let q := w+3
    let f := 2*q+3+v
    let m := 10*q*f
    let N := 4*(2*f+1)^2-q-m+1
    3*q+m+3+(f+2*q)*(q+m-1)-(2*q-1)*N = -polyK v w := by
  dsimp [polyK]
  grind

theorem growing_G_identity (v w : Int) :
    let q := w+3
    let f := 2*q+3+v
    let m := 10*q*f
    let N := 4*(2*f+1)^2-q-m+1
    (f+2*q+1)*q+2-(2*q-1)*N = -polyG v w := by
  dsimp [polyG]
  grind

theorem growing_range_identity (v w : Int) :
    let q := w+3
    let f := 2*q+3+v
    let m := 10*q*f
    let N := 4*(2*f+1)^2-q-m+1
    N-2*m-2*q+2 = 16*v*v+34*v*w+214*v+4*w*w+155*w+628 /\
    N-2*q-m = 16*v*v+44*v*w+244*v+24*w*w+305*w+896 /\
    N-q-m-7 = 16*v*v+44*v*w+244*v+24*w*w+306*w+892 := by
  dsimp
  constructor
  · grind
  constructor <;> grind

#print axioms quadratic_charge
#print axioms f6_first_scale
#print axioms f6_third_scale
#print axioms f6_K
#print axioms f57_K
#print axioms f8_K
#print axioms fifth_power
#print axioms large_f_K
#print axioms long_fixed_range
#print axioms long_fixed_K
#print axioms long_fixed_G
#print axioms growing_K_identity
#print axioms growing_G_identity
#print axioms growing_range_identity
