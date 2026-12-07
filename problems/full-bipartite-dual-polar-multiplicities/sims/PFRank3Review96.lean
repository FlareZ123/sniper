import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 2048

namespace PFRank3Review96

-- Polynomial is D^3 f_q(x/D); q and x,D are exact integers.
def fscaled (q x D : Int) : Int :=
  x^3 - (q^2+q+1)*x^2*D + (3*q^3+2*q^2+2*q-4)*x*D^2 +
    (-6*q^3+2*q^2+2*q+1)*D^3

def cubic (q x : Int) : Int := fscaled q x 1

theorem root_two (q : Int) : cubic q 2 = 2*q^2+2*q-3 := by
  unfold cubic fscaled
  grind

theorem root_threeq (v : Int) : cubic (v+11) (3*(v+11)) =
  18*v^3+593*v^2+6502*v+23728 := by
  unfold cubic fscaled
  grind

theorem root_nineteen (v : Int) : fscaled (v+11) 19 10 =
  -(300*v^3+7710*v^2+58530*v+113571) := by
  unfold fscaled
  grind

theorem root_nineq (v : Int) : fscaled (v+11) (9*(v+11)) 2 =
  -(54*v^4+1785*v^3+19775*v^2+74719*v+14347) := by
  unfold fscaled
  grind

theorem root_high (v : Int) : cubic (v+11) ((v+11)^2+(v+11)+1) =
  3*v^5+170*v^4+3851*v^3+43595*v^2+246642*v+557928 := by
  unfold cubic fscaled
  grind

theorem shifted_cubic (q t : Int) : cubic q (2-t) =
  -t^3-(q^2+q-5)*t^2-(3*q^3-2*q^2-2*q+4)*t+2*q^2+2*q-3 := by
  unfold cubic fscaled
  grind

-- Independent interval witness: l/D <= lambda <= u/D. The recurrence
-- computes outward integer endpoints for D H_j, conditional on H_{j-1}>0.
def hIntervalStep (D l u lm um ln un : Int) : Int × Int :=
  (l*ln/D-um, -((-u*un)/D)-lm)

def checkCheb (D l u : Int) : Nat → Int → Int → Int → Int → Bool
  | 0, _, _, _, _ => false
  | j+1, lm, um, ln, un =>
    let (a,b) := hIntervalStep D l u lm um ln un
    if !(0 < ln && ln <= un) then false
    else if j = 0 then b < 0 && a <= b
    else 0 < a && a <= b && checkCheb D l u j ln un a b

-- n>=2 here; all j<n have positive lower interval bound, j=n negative upper.
def angleWitness (q : Int) (n bits : Nat) (l u : Int) : Bool :=
  let D : Int := 2^bits
  0 < D && 0 < l && l < u && 19*D <= 10*l && u <= 2*D &&
    fscaled q l D < 0 && 0 < fscaled q u D &&
    checkCheb D l u (n-1) D D l u

-- Exact h_0=1, h_j=0 for j<0. Maintain six last entries.
def hstep (q : Int) (a b c d e f : Int) : Int :=
  (q^2+q+1)*a-(3*q^3+2*q^2+2*q-1)*b+(6*q^3+1)*c-
  (3*q^3+2*q^2+2*q-1)*d+(q^2+q+1)*e-f

def hrun (q : Int) : Nat → Int → Int → Int → Int → Int → Int → Int × Int × Int × Int × Int × Int
  | 0,a,b,c,d,e,f => (a,b,c,d,e,f)
  | n+1,a,b,c,d,e,f => hrun q n (hstep q a b c d e f) a b c d e

def central (q : Int) (n : Nat) : Int :=
  let (e,d,c,b,a,_) := hrun q (n+2) 1 0 0 0 0 0
  c^3-2*b*c*d+a*d^2+e*b^2-a*c*e

theorem det_expansion (a b c d e : Int) :
  c*(c*c-d*b)-d*(b*c-d*a)+e*(b*b-c*a) =
    c^3-2*b*c*d+a*d^2+e*b^2-a*c*e := by grind

-- Signed rounding bounds independent of the test cases.
theorem floor_upper (x D : Int) (h : 0 < D) : x / D * D <= x :=
  Int.ediv_mul_le x (by omega)

theorem ceil_lower (x D : Int) (h : 0 < D) : x <= -((-x)/D)*D := by
  have h1 := Int.ediv_mul_le (-x) (by omega : D ≠ 0)
  have h2 : -((-x / D)*D) = -(-x/D)*D := by grind
  omega

-- Exact finite witnesses, compiled by kernel reduction (not native_decide).
theorem angle11 : angleWitness 11 11 64 35606802922697628364 35606802922697628365 = true := by decide

theorem angle26 : angleWitness 26 18 64 36390169955222632299 36390169955222632300 = true := by decide

theorem angle3009 : angleWitness 3009 210 512 26812643613399247111632317268342385865456580602025598511390645523455702942259748835393814913946667400932994094170513198199847059420853363721473834166677649 26812643613399247111632317268342385865456580602025598511390645523455702942259748835393814913946667400932994094170513198199847059420853363721473834166677650 = true := by decide

theorem angle6368 : angleWitness 6368 306 512 26814211827524357472313953780061563305711284970946710558902921744594308403816179094141139793240774790827996795895510054159441124789456544635444914955804374 26814211827524357472313953780061563305711284970946710558902921744594308403816179094141139793240774790827996795895510054159441124789456544635444914955804375 = true := by decide

theorem center11 : central 11 11 < 0 := by decide

theorem center26 : 0 < central 26 18 := by decide

theorem center3009 : 0 < central 3009 210 := by decide

theorem center6368 : 0 < central 6368 306 := by decide

#print axioms root_two
#print axioms root_threeq
#print axioms root_nineteen
#print axioms root_nineq
#print axioms root_high
#print axioms shifted_cubic
#print axioms det_expansion
#print axioms floor_upper
#print axioms ceil_lower
#print axioms angle11
#print axioms angle26
#print axioms angle3009
#print axioms angle6368
#print axioms center11
#print axioms center26
#print axioms center3009
#print axioms center6368

-- Uniform error derivative bound, valid for every r >= 9.
theorem derivativeError (r : Nat) (hr : 9 ≤ r) :
    100 * 19 * 3^9 * (1022+50*r) < 32^r := by
  obtain ⟨k, rfl⟩ : ∃ k, r = 9+k := ⟨r-9, by omega⟩
  clear hr
  induction k with
  | zero => decide
  | succ k ih =>
    have hlin : 1022+50*(9+(k+1)) ≤ 2*(1022+50*(9+k)) := by omega
    calc
      100*19*3^9*(1022+50*(9+(k+1))) ≤
          100*19*3^9*(2*(1022+50*(9+k))) := Nat.mul_le_mul_left _ hlin
      _ = 2*(100*19*3^9*(1022+50*(9+k))) := by grind
      _ < 2*32^(9+k) := Nat.mul_lt_mul_of_pos_left ih (by decide)
      _ ≤ 32^(9+k+1) := by rw [Nat.pow_succ]; omega
      _ = 32^(9+(k+1)) := by rw [Nat.add_assoc]

theorem endpointError : 36 * 19 * 3^9 < 2^9 * 11^7 := by decide

-- Denominators in each rational comparison have been cleared positively.
theorem rootDerivativeConstants :
    5*(3*121-2*11-2) > 14*121 ∧
    48*5 < 28*11 ∧
    (3 : Int)*5 + 6*11^3 + 9*11^2 - 4*11^4 - 48*11^3 < 0 ∧
    9*(3*121+11+2) < 28*121 ∧
    5*(7*11+6) < 4*121 ∧
    4*(8*11+1) < 3*121 ∧
    36*14 < 71*11 := by decide

theorem phaseDerivativeConstants :
    380*49+310*99 < 11*99*49 ∧
    20*(5*14+5*33) < 11*33*14 ∧
    9*2*3*10-5 > 500 ∧
    5*(11*18+10) < 6*10*18 := by decide

theorem seriesCoefficients :
    (3 : Int)*2-2*3 = 0 ∧
    (3 : Int)*10-2*2*3-2*9 = 0 ∧
    (3 : Int)*1-2*10*3-2*2*9+4*3+3*27 = 0 ∧
    10*3+1 = 31 ∧
    45+150+4 = 199 ∧
    (2 : Int)*(-31)*9+31*3*6 = 0 ∧
    (2 : Int)*1469*9+31*(-31)*30+199*3*4 = 0 := by decide

#print axioms derivativeError
#print axioms endpointError
#print axioms rootDerivativeConstants
#print axioms phaseDerivativeConstants
#print axioms seriesCoefficients

end PFRank3Review96
