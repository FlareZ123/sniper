import Std

/- Integer-scaled exact critical-point and Sturm certificate for F={1,2,3,5,7}.
All polynomial lists have ascending coefficients; normalization removes only
trailing zeros and (for Sturm) positive integer content. No native_decide. -/
namespace DPVTriple110
abbrev Poly := List Int

def trim (p : Poly) : Poly := (p.reverse.dropWhile (· == 0)).reverse

def addRaw : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::addRaw p q

def add (p q : Poly) : Poly := trim (addRaw p q)

def scale (c : Int) (p : Poly) : Poly := trim (p.map (c * ·))

def sub (p q : Poly) : Poly := add p (scale (-1) q)

def shift (n : Nat) (p : Poly) : Poly := trim (List.replicate n 0 ++ p)

def mul : Poly → Poly → Poly
  | [], _ => []
  | a::p, q => add (scale a q) (shift 1 (mul p q))

def deriv (p : Poly) : Poly := trim ((p.drop 1).zipIdx.map (fun (v,i) => v * (Int.ofNat (i+1))))

def eval (p : Poly) (x : Int) : Int := p.foldr (fun a v => a + x*v) 0

def primitive (p : Poly) : Poly :=
  let p := trim p
  let g := p.foldl (fun g a => Nat.gcd g a.natAbs) 0
  if g == 0 then [] else p.map (fun a => a / Int.ofNat g)

def lc (p : Poly) : Int := p.getLastD 0

def prem (p q : Poly) (fuel : Nat) : Poly :=
  match fuel with
  | 0 => p
  | n+1 => if q.isEmpty || p.length < q.length then p else
      let a := lc p; let b := lc q
      let s : Int := if b < 0 then -1 else 1
      let r := primitive (sub (scale (Int.ofNat b.natAbs) p)
                              (shift (p.length-q.length) (scale (s*a) q)))
      prem r q n

def sturmTail (p q : Poly) (fuel : Nat) : List Poly :=
  match fuel with
  | 0 => []
  | n+1 => if q.isEmpty then [] else
      let r := scale (-1) (prem p q (p.length+1))
      q :: sturmTail q r n

def sturm (p : Poly) : List Poly :=
  let p := primitive p
  p :: sturmTail p (primitive (deriv p)) (p.length+1)

def sign (a : Int) : Int := if a > 0 then 1 else if a < 0 then -1 else 0

def infSigns (s : List Poly) (negative : Bool) : List Int :=
  s.map (fun p => sign (lc p) * (if negative && (p.length-1)%2 == 1 then -1 else 1))

def variations : List Int → Nat
  | a::b::s => (if a != b then 1 else 0) + variations (b::s)
  | _ => 0

def jacobi (ab : List (Int × Int)) : List Poly :=
  let (_,_,out) := ab.foldl (fun (prev,cur,out) (a,b) =>
    let next := sub (mul [-a,1] cur) (scale b prev)
    (cur,next,out++[next])) ([1],[0,1],[[1],[0,1]])
  out

-- A Laplace expansion down the first row; all five-row determinants
-- are computed from the recurrence, not from externally supplied coefficients.
def minor (rows : List (List Poly)) (j : Nat) : List (List Poly) :=
  rows.map (fun r => r.take j ++ r.drop (j+1))
def det (rows : List (List Poly)) (fuel : Nat) : Poly :=
  match fuel,rows with
  | _, [] => [1]
  | 0, _ => []
  | n+1, r::rs => r.zipIdx.foldl (fun acc (p,j) =>
      add acc (scale (if j%2==0 then 1 else -1) (mul p (det (minor rs j) n)))) []

def jets (p : Poly) : List Poly := [p,deriv p,deriv (deriv p),deriv (deriv (deriv p)),deriv (deriv (deriv (deriv p)))]
def W (ab : List (Int × Int)) (t : Int) : Poly :=
  let ps := jacobi (ab++[(t,100000000)])
  primitive (det ([1,2,3,5,7].map (fun i => jets ps[i]!)) 5)

-- Primitive normalization of W0 and W(1) could differ. Instead compute raw
-- W and then divide both W0 and W(1)-W0 by the same Vandermonde/4.
def rawW (ab : List (Int × Int)) (t : Int) : Poly :=
  let ps := jacobi (ab++[(t,100000000)])
  det ([1,2,3,5,7].map (fun i => jets ps[i]!)) 5

def sturmGood (p : Poly) : Bool :=
  let s := sturm p
  s.getLast!.length == 1 && s.all (fun r => !r.isEmpty)
def finiteSigns (s : List Poly) (x : Int) : List Int :=
  (s.map (fun p => sign (eval p x))).filter (· != 0)
def total (p : Poly) : Nat :=
  let s := sturm p
  variations (infSigns s true)-variations (infSigns s false)
def count (p : Poly) (l r : Int) : Nat :=
  let s := sturm p
  variations (finiteSigns s l)-variations (finiteSigns s r)
def avoids (p : Poly) (l r : Int) : Bool :=
  eval p l != 0 && eval p r != 0 && count p l r == 0

def bracket (h w1 wL wR : Poly) (l : Int) : Bool :=
  eval h l != 0 && eval h (l+1) != 0 && count h l (l+1) == 1 &&
  avoids w1 l (l+1) && avoids wL l (l+1) && avoids wR l (l+1)

def certify (w0 w1 : Poly) (L R : Int) (br : List Int) (cL cR : Nat) : Bool :=
  let wL := add w0 (scale L w1); let wR := add w0 (scale R w1)
  let h := sub (mul (deriv w0) w1) (mul w0 (deriv w1))
  sturmGood h && sturmGood w1 && sturmGood wL && sturmGood wR &&
  total wL == cL && total wR == cR && total h == br.length &&
  br.all (fun l => bracket h w1 wL wR l) &&
  (br.filter (fun l => sign (eval wL l) != sign (eval wR l))).length == 1

def abA : List (Int × Int) := [(-7900,99800000),(-21000,25900000),(-300,421300000),(6200,1000000),(31900,5400000)]
def abB : List (Int × Int) := [(24400,900000),(-12800,400000),(-12200,1900000),(28900,25000000),(24600,197900000)]
def a0 : Poly := [-733806906344276380000000000000000, -284384163831549000000000000000, -36545617584410000000000000, -4596422781900000000000, 63387970000000000, 31642722100000, 2692050000, 25600, 4]
def a1 : Poly := [-15828583809463400000000000000, -6520424846340000000000000, -1053625476100000000000, -181203866000000000, -14271400000000, -857387000, -11500, -1]
def b0 : Poly := [2828592627942600000000000000000, -1298696802120000000000000000, 643931748810000000000000, -158406615900000000000, 18396967500000000, -3246498000000, 773735000, -95350, 4]
def b1 : Poly := [1058343066882000000000000000, -241787046870000000000000, 36005318100000000000, -3834225000000000, 224415000000, -156567000, 14150, -1]
set_option maxRecDepth 10000
set_option maxHeartbeats 0
-- Vandermonde for (1,2,3,5,7) is 11520.
theorem recurrenceA0 : rawW abA 0 = scale 2880 a0 := by decide
theorem recurrenceA1 : rawW abA 1 = scale 2880 (add a0 a1) := by decide
theorem recurrenceB0 : rawW abB 0 = scale 2880 b0 := by decide
theorem recurrenceB1 : rawW abB 1 = scale 2880 (add b0 b1) := by decide
theorem foldedA : certify a0 a1 (-49160) (-49140) [-6825,-6490,-4722,-2505] 2 0 = true := by decide
theorem foldedB : certify b0 b1 (-2716) (-2713) [978,3952,4761,5571,6656,7940] 4 6 = true := by decide
#print axioms recurrenceA0
#print axioms recurrenceA1
#print axioms recurrenceB0
#print axioms recurrenceB1
#print axioms foldedA
#print axioms foldedB
end DPVTriple110
