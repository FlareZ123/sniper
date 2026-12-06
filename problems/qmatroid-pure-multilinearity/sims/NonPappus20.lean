import Std

/-! Finite symbolic incidence certificate for the scalar Pappus specialization.
The full block lift and finite field existence are analytic in the manuscript. -/
abbrev Mon := Nat × Nat × Int
abbrev Poly := List Mon
abbrev Point := Poly × Poly × Poly

def p0 : Poly := []
def p1 : Poly := [(0,0,1)]
def pa : Poly := [(1,0,1)]
def pb : Poly := [(0,1,1)]
def pab : Poly := [(1,1,1)]
def neg (p : Poly) : Poly := p.map (fun (i,j,c) => (i,j,-c))
def add (p q : Poly) : Poly := p ++ q
def sub (p q : Poly) : Poly := add p (neg q)
def mul (p q : Poly) : Poly := p.flatMap (fun (i,j,c) => q.map (fun (k,l,d) => (i+k,j+l,c*d)))
def coeff (p : Poly) (i j : Nat) : Int := p.foldl (fun s (k,l,c) => if i == k && j == l then s+c else s) 0
def isZero (p : Poly) : Bool := p.all (fun (i,j,_) => coeff p i j == 0)
def hasUnitCoeff (p : Poly) : Bool := p.any (fun (i,j,_) => coeff p i j == 1 || coeff p i j == -1)
def det : Point → Point → Point → Poly
  | (x,y,z), (u,v,w), (h,i,j) => add (sub (mul x (sub (mul v j) (mul w i))) (mul y (sub (mul u j) (mul w h)))) (mul z (sub (mul u i) (mul v h)))
def pts : Array Point := #[(p1,p0,p0),(p1,p0,p1),(p1,p0,pa),(p0,p1,p0),(p0,p1,p1),(p0,p1,pb),(p1,p1,p1),(pb,pa,pab),(sub pb p1,sub pa p1,sub pab p1)]
def triples : List (Nat × Nat × Nat) := (List.range 9).flatMap (fun i => (List.range 9).flatMap (fun j => (List.range 9).filterMap (fun k => if i<j && j<k then some (i,j,k) else none)))
def pappusLines : List (Nat × Nat × Nat) := [(0,1,2),(0,5,7),(0,4,6),(1,3,6),(1,5,8),(2,3,7),(2,4,8),(3,4,5),(6,7,8)]
def testTriple (t : Nat × Nat × Nat) : Bool :=
  let (i,j,k) := t
  let p := det pts[i]! pts[j]! pts[k]!
  if pappusLines.contains t then isZero p else hasUnitCoeff p

theorem triple_count : triples.length = 84 := by decide

theorem scalar_incidence_certificate : triples.all testTriple = true := by decide

def badLines : List (List Nat) := [[0,1,2],[0,5,7],[0,4,6],[1,3,6],[1,5,8],[2,3,7],[2,4,8],[3,4,5]]
def pairwiseTest : Bool := badLines.all (fun a => badLines.all (fun b => a == b || (a.filter b.contains).length <= 1))
theorem bad_lines_share_at_most_one : pairwiseTest = true := by decide

#print axioms triple_count
#print axioms scalar_incidence_certificate
#print axioms bad_lines_share_at_most_one
