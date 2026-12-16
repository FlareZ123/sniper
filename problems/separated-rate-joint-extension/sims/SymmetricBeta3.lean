import Std

/-! Exact central determinant and threshold certificate for symmetric beta laws.
    Integer coefficient polynomials are in ascending order; normalization,
    multiplication, determinants, and Descartes sign-change tests are computed
    by kernel reduction (not native_decide). Analytic HCIZ inversion, the
    Wronskian lemma, and the off-center recurrence proof are in the manuscript. -/
namespace SymmetricBeta3

abbrev P := List Int

def trim (p : P) : P := ((p.reverse.dropWhile (· == 0)).reverse)

def addRaw : P → P → P
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::addRaw p q

def add (p q : P) : P := trim (addRaw p q)
def scale (c : Int) (p : P) : P := trim (p.map (c * ·))
def mulRaw : P → P → P
  | [], _ => []
  | a::p, q => addRaw (q.map (a * ·)) (0::mulRaw p q)
def mul (p q : P) : P := trim (mulRaw p q)
def eval (p : P) (x : Int) : Int := p.foldr (fun a y => a+x*y) 0

def shift (p : P) (x : Int) : P :=
  p.foldr (fun a q => add [a] (mul [x,1] q)) []

def prod (ps : List P) : P := ps.foldl mul [1]
def falling (n : Nat) : P := prod ((List.range n).map fun i => [-Int.ofNat i,1])
def fact (n : Nat) : Nat := (List.range n).foldl (fun x i => x*(i+1)) 1

def evenMoment (j : Nat) : P :=
  scale (Int.ofNat (fact (2*j) / fact j)) (falling j)

-- Determinant of the consecutive rows starting with row i, on the given
-- ordered columns. Laplace expansion computes an exact polynomial.
def det : Nat → Nat → Nat → List Nat → P
  | 0, _, _, _ => [1]
  | n+1, i, offset, cs =>
    (List.range cs.length).foldl (fun p j =>
      add p (scale (if j%2==0 then 1 else -1)
        (mul (evenMoment (i + cs.getD j 0 + offset))
             (det n (i+1) offset (cs.eraseIdx j))))) []

def block (m offset : Nat) : P := det m 0 offset (List.range m)

-- Dynamic-programming determinant: V[mask] is the determinant of
-- the first popcount(mask) rows on the columns selected by mask.
-- Expand along its final row, using submasks computed earlier.
def blockDP (m offset : Nat) : P :=
  let vals : Array P := (List.range (2^m-1)).foldl (fun vals k =>
    let mask := k+1
    let cs := (List.range m).filter fun j => mask.testBit j
    let row := cs.length-1
    let p := (List.range cs.length).foldl (fun p j =>
      let c := cs.getD j 0
      add p (scale (if (row+j)%2==0 then 1 else -1)
        (mul (evenMoment (row+c+offset)) (vals.getD (mask-2^c) [])))) []
    vals.push p) #[[1]]
  vals.getD (2^m-1) []

-- Positive elementary factor of the new parity block at dimension d.
-- d=2m: factors A^m times prod_{j=1}^{m-1}(A-j)^(m-j).
-- d=2m+1: same factor with m=floor(d/2).
def base (m : Nat) : P := prod ((List.range m).map fun j => falling (j+1))

def p3 : P := [-3,2]
def p4 : P := [-7,2]
def p5 : P := [-165,198,-76,8]
def p6 : P := [-921,582,-124,8]
def p7 : P := [276885,-470100,324828,-112864,20528,-1856,64]
def p8 : P := [3733965,-3752388,1584540,-351328,42416,-2624,64]
def p9 : P := [19830640725,-43233239700,41804166420,-23196517632,8122491168,-1872427136,287782528,-29100032,1849600,-66560,1024]
def p10 : P := [649499449725,-904948467300,571154663700,-212654533632,51309917728,-8338738816,921085568,-68073472,3211520,-87040,1024]
def p11 : P := [-77900926027530375,206748122234840550,-253679275046213100,188817165617746680,-94865442868249776,34019740452436704,-8993345331100608,1784986340915584,-268230976718080,30516636176896,-2606460797952,164047054848,-7359074304,221880320,-4014080,32768]
def p12 : P := [-6216632357949475875,11138396990256386550,-9363418901166535740,4867806720933945720,-1741768093127865456,452784096800692704,-88121330887151808,13050702349773184,-1480731482241280,128545632764416,-8458605622272,413819332608,-14551732224,346726400,-4997120,32768]

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem block2 : block 1 1 = [0,2] := by decide
theorem block3 : block 2 0 = scale 4 (mul (base 1) p3) := by decide
theorem block4 : block 2 1 = scale 48 (mul (base 2) p4) := by decide
theorem block5 : block 3 0 = scale 384 (mul (base 2) p5) := by decide
theorem block6 : block 3 1 = scale 46080 (mul (base 3) p6) := by decide
theorem block7 : block 4 0 = scale 2211840 (mul (base 3) p7) := by decide
theorem block8 : block 4 1 = scale 3715891200 (mul (base 4) p8) := by decide
theorem block9 : blockDP 5 0 = scale 1426902220800 (mul (base 4) p9) := by decide
theorem block10 : blockDP 5 1 = scale 43149523156992000 (mul (base 5) p10) := by decide

theorem block11 : blockDP 6 0 = scale 165694168922849280000 (mul (base 5) p11) := by decide
theorem block12 : blockDP 6 1 = scale 110233016700993168998400000 (mul (base 6) p12) := by decide

-- Exactly one sign change after translating by the lower bracket of the
-- preceding threshold. Coefficients here are ascending. The first is
-- negative and the last positive, so Descartes plus continuity gives
-- a unique root on the positive ray.
def signs (p : P) : List Int := (p.filter (· != 0)).map Int.sign

def changes : List Int → Nat
  | a::b::cs => (if a==b then 0 else 1) + changes (b::cs)
  | _ => 0

def certificate (p : P) (previous lo : Int) : Bool :=
  let q := shift p previous
  q.headD 0 < 0 && 0 < q.getLastD 0 && changes (signs q)==1 &&
  eval p lo < 0 && 0 < eval p (lo+1)

theorem bracket3 : certificate p3 0 1 = true := by decide
theorem bracket4 : certificate p4 1 3 = true := by decide
theorem bracket5 : certificate p5 3 5 = true := by decide
theorem bracket6 : certificate p6 5 8 = true := by decide
theorem bracket7 : certificate p7 8 11 = true := by decide
theorem bracket8 : certificate p8 11 14 = true := by decide
theorem bracket9 : certificate p9 14 17 = true := by decide
theorem bracket10 : certificate p10 17 21 = true := by decide
theorem bracket11 : certificate p11 21 24 = true := by decide
theorem bracket12 : certificate p12 24 28 = true := by decide

-- Independent full derivative-determinant sign certificate at low orders.
-- B is a polynomial in x (or z), each coefficient a polynomial in A.
abbrev B := List P

def btrim (b : B) : B := ((b.reverse.dropWhile (· == [])).reverse)
def baddRaw : B → B → B
  | [], q => q
  | p, [] => p
  | a::p, b::q => add a b :: baddRaw p q

def badd (p q : B) : B := btrim (baddRaw p q)
def bscale (c : P) (p : B) : B := btrim (p.map (mul c ·))
def bmulRaw : B → B → B
  | [], _ => []
  | a::p, q => baddRaw (q.map (mul a ·)) ([]::bmulRaw p q)
def bmul (p q : B) : B := btrim (bmulRaw p q)
def bdiff (p : B) : B :=
  (List.range (p.length-1)).map fun j => scale (Int.ofNat (j+1)) (p.getD (j+1) [])

-- p_j=f_A^(j)(1-x²)^j/f_A. Exact polynomial recurrence.
def derivPoly : Nat → B
  | 0 => [[1]]
  | j+1 =>
    let p := derivPoly j
    badd (bmul [[1],[],[-1]] (bdiff p))
      (bmul [[],[2*Int.ofNat j,-2]] p)

-- Direct determinant by column-subset dynamic programming.
def derivativeDet (m : Nat) : B :=
  let moments := (List.range (2*m-1)).map derivPoly
  let vals : Array B := (List.range (2^m-1)).foldl (fun vals k =>
    let mask := k+1
    let cs := (List.range m).filter fun j => mask.testBit j
    let row := cs.length-1
    let p := (List.range cs.length).foldl (fun p j =>
      let c := cs.getD j 0
      badd p (bscale [if (row+j)%2==0 then 1 else -1]
        (bmul (moments.getD (row+c) []) (vals.getD (mask-2^c) [])))) []
    vals.push p) #[[[1]]]
  bscale [if (m*(m-1)/2)%2==0 then 1 else -1] (vals.getD (2^m-1) [])

def powerOnePlus (n : Nat) : P := prod (List.replicate n [1,1])

-- x²=z/(1+z), multiply the even determinant by (1+z)^N.
def offcenterQ (m : Nat) : B :=
  let n := m*(m-1)/2
  let p := derivativeDet m
  (List.range (n+1)).foldl (fun q j =>
    let v := p.getD (2*j) []
    let t := List.replicate j [] ++ (powerOnePlus (n-j)).map (fun c => scale c v)
    badd q t) []

def offcenterCertificate (m : Nat) (lo : Int) : Bool :=
  let p := derivativeDet m
  let q := offcenterQ m
  let n := m*(m-1)/2
  p.length <= 2*n+1 &&
  (List.range n).all (fun j => p.getD (2*j+1) [] == []) &&
  q.length == n+1 &&
  q.headD [] == mul (blockDP ((m+1)/2) 0) (blockDP (m/2) 1) &&
  (q.drop 1).all (fun v =>
    let w := shift v lo
    w.all (fun c => 0 <= c) && w.headD 0 > 0)

-- At d=3 the coefficients vanish at A=1 but are strictly positive at
-- its root A=3/2. Use a stronger integer-shift test for d>=4.
theorem offcenter4 : offcenterCertificate 4 3 = true := by decide

end SymmetricBeta3

#print axioms SymmetricBeta3.block2
#print axioms SymmetricBeta3.block3
#print axioms SymmetricBeta3.block4
#print axioms SymmetricBeta3.block5
#print axioms SymmetricBeta3.block6
#print axioms SymmetricBeta3.block7
#print axioms SymmetricBeta3.block8
#print axioms SymmetricBeta3.block9
#print axioms SymmetricBeta3.block10
#print axioms SymmetricBeta3.block11
#print axioms SymmetricBeta3.block12
#print axioms SymmetricBeta3.bracket3
#print axioms SymmetricBeta3.bracket4
#print axioms SymmetricBeta3.bracket5
#print axioms SymmetricBeta3.bracket6
#print axioms SymmetricBeta3.bracket7
#print axioms SymmetricBeta3.bracket8
#print axioms SymmetricBeta3.bracket9
#print axioms SymmetricBeta3.bracket10
#print axioms SymmetricBeta3.bracket11
#print axioms SymmetricBeta3.bracket12

#print axioms SymmetricBeta3.offcenter4
