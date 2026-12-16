import Std
open Lean.Grind
namespace AUOddWidthSigned31

-- The exact binary collision condition in the restricted squaring graph.
theorem collision {F : Type} [Field F] (h2 : (2:F)=0)
    (x y a : F) (hx : x≠0) :
    (y*y+a)*x=y*(x*x) ↔ y*(x+y)=a := by
  have hy : y*y+y*y=0 := by calc
    y*y+y*y=2*(y*y) := by grind
    _=0 := by rw [h2]; grind
  constructor
  · intro h
    have h' : x*(a-y*(x+y))=0 := by grind
    grind
  · intro h
    grind

-- The nonzero translates have quotient degree at most s-2=3 for s=5.
-- Here m=2*n-7, h=n-2, so the actual degree cap is h=n-2=(m+3)/2.
theorem quotient_degree_bound (m h p f a q : Nat)
    (hm : m=2*h-3) (hh : h≥2) (hp : p=m)
    (hf : f≤2*h) (ha : a<m) (hprod : f=q+p) : q≤3 := by omega

theorem odd_width_dimensions (m n d h : Nat) (hn : n≥10)
    (hm : m+7=2*n) (hd : d+1=n) (hh : h+1=d) :
    2*d=m+5 ∧ 2*h=m+3 ∧ h<m := by omega

-- Falling factorial evaluation and the size-bias shift identity.
def fall (x : Int) : Nat → Int
  | 0 => 1
  | k+1 => (x-(k:Int))*fall x k

theorem shift (x : Int) (k : Nat) : x*fall (x-1) k=fall x (k+1) := by
  induction k with
  | zero => simp [fall]
  | succ k ih =>
    simp only [fall]
    -- ih relates x*fall (x-1) k to fall x (k+1).
    have h : x*fall (x-1) k = (x-(k:Int))*fall x k := ih
    grind

-- For any real-valued evaluation in an ordered ring, the polynomial cannot
-- be positive at a nonnegative integer other than 1. Int suffices here.
theorem lower_sign (x : Nat) (v : Int) (hx : x≠1) :
    (x:Int)*(2-(x:Int))*v*v≤0 := by
  by_cases h0 : x=0
  · simp [h0]
  · have h : 0≤(x:Int) := by omega
    have h2 : 2-(x:Int)≤0 := by omega
    have h3 : 0≤v*v := by
      rcases Int.le_total 0 v with hv | hv
      · exact Int.mul_nonneg hv hv
      · exact Int.mul_nonneg_of_nonpos_of_nonpos hv hv
    have h4 : (x:Int)*(2-(x:Int))≤0 := Int.mul_nonpos_of_nonneg_of_nonpos h h2
    have h5 := Int.mul_nonpos_of_nonpos_of_nonneg h4 h3
    simpa [Int.mul_assoc] using h5

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def choose (n k : Nat) : Nat := if k≤n then fact n/(fact k*fact (n-k)) else 0

def fc (L lam i : Nat) : Int := Id.run do
  let mut a := 0
  for j in List.range (L-i+1) do
    a := a+fact L/(fact i*fact j)*lam^j
  return if i%2==0 then (a:Int) else -(a:Int)

-- Literal vectors, independently checked by polynomial evaluations at 44
-- points (degree <= 43). The proof of the interpolation step is elementary
-- polynomial degree/root counting and is given in the manuscript.
def f21 : List Int := [413490891223269902351859712, -394148078109435835556560896, 184380317948764311443865600, -56171055522107434508615680, 12472577024972701593600000, -2141223362494854986170368, 294308427889823220056064, -33106613623405325107200, 3090969573584383088640, -241614676156751206400, 15888073625218808832, -880275284761506816, 41038328454905600, -1603047127530240, 52076016604800, -1390822785408, 30026496024, -511119000, 6604780, -60900, 357, -1]
def c21 : List Int := [170974717124614022763756384939975754955781704928722944, -170974717124614022763756384939975754955781704928722944, 85469089791840375095400646409578923940145153307574272, -28477547864919811901292647339687687210780827829927936, 7114781550136023622215710727598564098967160917852160, -1421699370337986793114687875138746756112825421135872, 236678731844209333490575701148275577749191054589952, -33762564759767833563593931409085172203591613546496, 4212802236627552025549388386263717929407016337408, -467066690975423222620195535183632333146286981120, 46582041739842784746377132472257471986586877952, -4220921410938559314271499943971786574016806912, 350335784047069321523828670724968389537693696, -26815530227820025972565056825403894417850368, 1903536724173824938688187703698910882037760, -125904409528048916753479476798617093668864, 7788857444524536729024236803712975110144, -451976987259386698312333395569978376192, 24647391856427792499465602550444589056, -1263685237529622352633268951816601600, 60817204352132233991402987413831680, -2733782742962454263357201067540480, 113495990409534064995832957501440, -4247467905877185608587058872320, 135136802276671371806566809600, -2998655631598227752021950464, -13855710560696976237428736, 6879069670450676713914368, -526679674864914682486784, 28789571745109057904640, -1268456850325199976448, 44883255727527712768, -1133076084088342464, 7238137700007872, 1281729710521120, -97618441138272, 4616099862232, -167117988856, 4837322448, -111867560, 2012969, -26649, 232, -1]

def evalFall (x : Int) (coeffs : List Int) : Int := Id.run do
  let mut j := 0
  let mut p : Int := 1
  let mut z : Int := 0
  for a in coeffs do
    z := z+a*p
    p := p*(x-j)
    j := j+1
  return z

def fcOK : Bool := ((List.range 22).zip f21).all fun (i,a) => fc 21 16 i == a

def identityOK (lo count : Nat) : Bool := (List.range count).all fun i =>
  let x : Int := (lo+i : Nat)
  let v := evalFall x f21
  evalFall x c21 == (1-x)*v*v

-- The literal certificate uses a common denominator 2^512.
def cert5 : Bool := Id.run do
  let mut ideal : Int := 0
  let mut err : Nat := 0
  for (j,a) in (List.range 44).zip c21 do
    let k := j+1
    let es := 2^(512+2*k-166)+k*(k+1)*2^(512-327)+17*k*257^k*2^(512-165-5*k)
    ideal := ideal+a*(16^k:Nat)
    err := err+a.natAbs*16^k*es
  return ideal>0 && ideal*(2^512:Nat)>(err:Int)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem coefficients_exact : fcOK = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem identity0 : identityOK 0 11 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem identity11 : identityOK 11 11 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem identity22 : identityOK 22 11 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem identity33 : identityOK 33 11 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem threshold5 : cert5 = true := by decide +kernel

#print axioms collision
#print axioms quotient_degree_bound
#print axioms odd_width_dimensions
#print axioms shift
#print axioms lower_sign
#print axioms coefficients_exact
#print axioms identity0
#print axioms identity11
#print axioms identity22
#print axioms identity33
#print axioms threshold5
end AUOddWidthSigned31
