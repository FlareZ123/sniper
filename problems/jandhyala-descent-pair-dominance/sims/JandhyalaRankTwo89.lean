import Std

set_option warningAsError true
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace JandhyalaRankTwo89

/-- Exact integral coordinates a+b sqrt(5); the real interpretation uses
    (sqrt 5)^2=5. The finite certificates below compare coefficient vectors. -/
abbrev Q5 := Int × Int

def q (a : Int) (b : Int := 0) : Q5 := (a,b)
def qa (x y : Q5) : Q5 := (x.1+y.1, x.2+y.2)
def qm (x y : Q5) : Q5 := (x.1*y.1+5*x.2*y.2, x.1*y.2+x.2*y.1)
def qneg (x : Q5) : Q5 := (-x.1,-x.2)
def conj (x : Q5) : Q5 := (x.1,-x.2)

abbrev Poly := List Q5

def pa : Poly → Poly → Poly
  | [], ys => ys
  | xs, [] => xs
  | x::xs, y::ys => qa x y :: pa xs ys

def ps (a : Q5) (p : Poly) : Poly := p.map (qm a)

def pm : Poly → Poly → Poly
  | [], _ => []
  | x::xs, ys => pa (ps x ys) (q 0 :: pm xs ys)

def pp (p : Poly) : Nat → Poly
  | 0 => [q 1]
  | n+1 => pm p (pp p n)

def trim (p : Poly) : Poly := (p.reverse.dropWhile (· == q 0)).reverse

def peq (p r : Poly) : Bool := trim p == trim r

def P (xs : List Int) : Poly := xs.map (fun x => q x)

def X : Poly := P [0,1]

def C (a : Int) : Poly := P [a]

def rho : Q5 := q 3 1
def rhoBar : Q5 := conj rho

def pole (r : Q5) : Poly := [q 8,qneg r]

def c1 : Q5 := q 120 (-128)
def c2 : Q5 := q 145 (-33)
def c3 : Q5 := q (-1220) 524
def c4 : Q5 := q 1080 (-480)

def coeffs : List (Nat × Q5) := [(1,c1),(2,c2),(3,c3),(4,c4)]

def poleNumerator : Poly := coeffs.foldl (fun acc (j,c) =>
  pa acc (pa (ps (qm (q (8^j)) c) (pm (pp (pole rho) (4-j)) (pp (pole rhoBar) 4)))
             (ps (qm (q (8^j)) (conj c)) (pm (pp (pole rho) 4) (pp (pole rhoBar) (4-j)))))) []

def Knum : Poly := ps (q (-1024000)) (P [-4096,10240,-8704,2560,32,-8,-43,1])

/-- Denominator scaled by 64: (1-rho*x)(1-rhobar*x). -/
theorem quadratic_factor : peq (pm (pole rho) (pole rhoBar)) (P [64,-48,4]) = true := by decide

/-- All eight partial-fraction numerators, cleared by 125 * 8^8. -/
theorem exact_partial_fraction : peq poleNumerator Knum = true := by decide

/-- The coefficient of x^n in a pole of order j is binom(n+j-1,j-1).
    This certificate checks the full cubic, scaled by 750. -/
def binomPolys : List Poly := [P [6],P [6,6],P [6,9,3],P [6,11,6,1]]

def coefficientCubic : Poly := (coeffs.zip binomPolys).foldl (fun acc ((_,c),p) => pa acc (ps c p)) []

def explicitCubic : Poly := [q 750 (-702), q 1770 (-762), q 2820 (-1308), q 1080 (-480)]

theorem exact_cubic : peq coefficientCubic explicitCubic = true := by decide

/-- Rational comparisons used for exponentially negligible tails. -/
theorem smallR_comparison : (4 : Nat)*25^8 < 3*26^8 := by decide

theorem lowHeight_comparison : (2 : Nat)*5^16 < 6^16 := by decide

theorem positive_lead_comparison : (16 : Nat)^2*5 < 36^2 := by decide

/-- The sums of the first four geometrically weighted moments are 1,2,6,26;
    their application to the marked-run polynomial is checked coefficientwise
    in R (q is a parameter represented as a separate linear coefficient). -/
def momentQ : Poly := pa (pa (P [14,9,1]) (P [-18,-4])) (P [6])
def momentConst : Poly := pa (pa (ps (q (-1)) (P [14,9,1])) (P [36,8])) (P [-20])

theorem geometric_q_polynomial : peq momentQ (P [2,5,1]) = true := by decide

theorem geometric_const_polynomial : peq momentConst (P [2,-1,-1]) = true := by decide

end JandhyalaRankTwo89

#print axioms JandhyalaRankTwo89.quadratic_factor
#print axioms JandhyalaRankTwo89.exact_partial_fraction
#print axioms JandhyalaRankTwo89.exact_cubic
#print axioms JandhyalaRankTwo89.smallR_comparison
#print axioms JandhyalaRankTwo89.lowHeight_comparison
#print axioms JandhyalaRankTwo89.positive_lead_comparison
#print axioms JandhyalaRankTwo89.geometric_q_polynomial
#print axioms JandhyalaRankTwo89.geometric_const_polynomial
