import Std

namespace DPVOddFold25
abbrev Poly := List Int

def coeff (p : Poly) (i : Nat) : Int := p[i]?.getD 0

def add (p q : Poly) : Poly :=
  (List.range (max p.length q.length)).map (fun i => coeff p i + coeff q i)

def neg (p : Poly) : Poly := p.map (fun x => -x)
def sub (p q : Poly) : Poly := add p (neg q)
def scale (a : Int) (p : Poly) : Poly := p.map (a * ·)
def mul (p q : Poly) : Poly :=
  (List.range (p.length + q.length - 1)).map (fun i =>
    ((List.range (i+1)).map (fun j => coeff p j * coeff q (i-j))).foldl (· + ·) 0)
def deriv (p : Poly) : Poly :=
  (List.range (p.length-1)).map (fun i => Int.ofNat (i+1) * coeff p (i+1))
def step (a b : Int) (p q : Poly) : Poly := sub (mul [-a,1] p) (scale b q)
def det3 (a b c d e f g h i : Poly) : Poly :=
  add (sub (mul a (sub (mul e i) (mul f h)))
    (mul b (sub (mul d i) (mul f g)))) (mul c (sub (mul d h) (mul e g)))
def wr3 (p q r : Poly) : Poly :=
  det3 p (deriv p) (deriv (deriv p)) q (deriv q) (deriv (deriv q)) r (deriv r) (deriv (deriv r))
def trim (p : Poly) : Poly := (p.reverse.dropWhile (· == 0)).reverse

-- Tail G = {0,2,4}; diagonals (-1,0,1,-1), squared couplings all 1.
def q0 : Poly := [1]
def q1 : Poly := [1,1]
def q2 : Poly := step 0 1 q1 q0
def q3 : Poly := step 1 1 q2 q1
def q4 : Poly := step (-1) 1 q3 q2
def s0 : Poly := [0]
def s1 : Poly := [1]
def s2 : Poly := step 0 1 s1 s0
def s3 : Poly := step 1 1 s2 s1
def s4 : Poly := step (-1) 1 s3 s2

theorem tailWronskian : trim (wr3 q0 q2 q4) = [0,6,18,16] := by decide

theorem tailD : coeff (det3 s0 q0 (deriv q0) s2 q2 (deriv q2) s4 q4 (deriv q4)) 0 = -1 := by decide

theorem tailDerivative : coeff (deriv (wr3 q0 q2 q4)) 0 = 6 := by decide

theorem tailConstantSign : (2 : Int) * (-1) < 0 ∧ (6 : Int) > 0 := by decide

theorem tailQuadraticDisc : (18 : Int)^2 - 4*16*6 = -60 := by decide

-- Explicit zero-free seed: prepend a zero site with squared coupling 1/1000.
def p0 : Poly := [1]
def p1 : Poly := [0,1]
-- p2 through p5 are scaled by 1000.
def p2 : Poly := sub (mul [1,1] (scale 1000 p1)) p0
def p3 : Poly := step 0 1 p2 (scale 1000 p1)
def p4 : Poly := step 1 1 p3 p2
def p5 : Poly := step (-1) 1 p4 p3

theorem zeroFreeWronskian : trim (wr3 p1 p3 p5) = [2000,6000,0,-2000,6000000,18000000,16000000] := by decide

-- The elementary positivity proof uses these exact scalar constants.
theorem completeSquareConstant : (3 : Int)*256 - 8*9^2 = 15*8 := by decide

theorem smallRegionMargin : (64 : Int) - 3*16 - 1 = 15 := by decide

theorem largeRegionMargin : (15 : Int)*1000 - 32*(4+192+256) > 0 := by decide

-- A second tail with three real roots; a3 = -9/8. Discriminant > 0.
-- q4Three is scaled by 8.
def q4Three : Poly := sub (mul [9,8] q3) (scale 8 q2)

theorem threeTail : trim (wr3 q0 q2 q4Three) = [6,54,150,128] := by decide

def discCubic (a b c d : Int) : Int := b^2*c^2 - 4*a*c^3 - 4*b^3*d - 27*a^2*d^2 + 18*a*b*c*d

theorem threeTailDisc : discCubic 64 75 27 3 = 2349 := by decide

-- The transverse double-tail value a3 = -10/9.
-- q4Double is scaled by 9.
def q4Double : Poly := sub (mul [10,9] q3) (scale 9 q2)

theorem doubleTail : trim (wr3 q0 q2 q4Double) = trim (scale 6 (mul (mul [1,2] [1,2]) [1,6])) := by decide

#print axioms tailWronskian
#print axioms tailD
#print axioms tailDerivative
#print axioms tailConstantSign
#print axioms tailQuadraticDisc
#print axioms zeroFreeWronskian
#print axioms completeSquareConstant
#print axioms smallRegionMargin
#print axioms largeRegionMargin
#print axioms threeTail
#print axioms threeTailDisc
#print axioms doubleTail
end DPVOddFold25
