import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev V := Int × Int
abbrev Ends := V × V

def axisBase : List V :=
  [(3,1),(2,-2),(4,-2),(5,-3),(1,-1),(3,-1),(5,-1),(7,-1),(2,0),(4,0)]

def axisPairs : List V := axisBase.flatMap fun p =>
  [p,(p.2,p.1),(-p.1,-p.2),(-p.2,-p.1)]

def mid (p q : V) : V := ((p.1+q.1)/2,(p.2+q.2)/2)
def odd (p : V) : Bool := (p.1+p.2)%2 == 1
def translation (p : V) : Bool := p.1.natAbs + p.2.natAbs == 1
def valid (p q : V) : Bool :=
  p.1*q.2 != p.2*q.1 && odd p && odd q && odd (mid p q) &&
  !translation p && !translation q

def cases14 : List Ends :=
  [((-7,-2),(1,2)),((-7,0),(1,-4)),((-5,-4),(1,2)),((-5,-4),(3,0)),
   ((-5,-2),(1,4)),((-5,-2),(3,2)),((-5,0),(1,-2)),((-5,0),(3,-4)),
   ((-4,-3),(2,-1)),((-4,-1),(0,3)),((-4,-1),(2,-3)),((-4,-1),(2,1)),
   ((-3,-2),(1,2)),((-3,0),(-1,-2))]

def transform (p : V) (x y : Int) (sw : Bool) : V :=
  if sw then (x*p.2,y*p.1) else (x*p.1,y*p.2)

def orbit (pq : Ends) : List Ends :=
  [-1,1].flatMap fun x => [-1,1].flatMap fun y => [false,true].flatMap fun sw =>
    let p := transform pq.1 x y sw
    let q := transform pq.2 x y sw
    [(p,q),(q,p)]

def covered (p q : V) : Bool := (cases14.flatMap orbit).contains (p,q)

theorem finite_midpoint_coverage :
  axisPairs.all (fun a => axisPairs.all (fun b =>
    let p := (a.1,b.1)
    let q := (a.2,b.2)
    !valid p q || covered p q)) = true := by decide

theorem all_representatives_valid : cases14.all (fun pq => valid pq.1 pq.2) = true := by decide

def low (d j : Int) : Int := 40*d*d - 24*j*j*d - j*j

theorem highlow7_signs : low 0 2 = -4 ∧ low 2 4 = -624 := by decide

theorem highhigh3_signs : low 0 2 = -4 ∧ low 2 2 = -36 := by decide

-- The two quartic residuals from the hardest endpoint (4,-2), other degrees (-1,5,2).
-- Coefficients listed in increasing order. The modular Bezout identity certifies coprimality.
def p1 : List Int := [-1734548540,-2528364724,-252781523,788999862,235653201]
def p2 : List Int := [-215091060,-382299820,-152571051,39416356,24654093]
def bez1 : List Int := [26,-27,-18,-35]
def bez2 : List Int := [-46,-11,-10,-5]
def conv (a b : List Int) (k : Nat) : Int :=
  (List.range (k+1)).foldl (fun acc i => acc + (a[i]?.getD 0)*(b[k-i]?.getD 0)) 0

theorem leading_coefficients_preserved : 235653201 % 101 = 1 ∧ 24654093 % 101 = 94 := by decide

theorem bezout_mod101 : (List.range 8).all (fun k =>
  (conv bez1 p1 k + conv bez2 p2 k) % 101 == (if k == 0 then 1 else 0)) = true := by decide

-- Denominator-cleared nonzero residual after the two higher jets are eliminated.
theorem ss_residual : (75 : Int)*448*300 - 25*1241*55 - 88*55*300 ≠ 0 := by decide

theorem translation_case_defect : (-72 : Int)*2*2 + 9*low 2 2 + 9*8*6 = 9*(-20) := by decide

theorem translation_flat_residual : (9012 : Int) ≠ 0 := by decide

#print axioms finite_midpoint_coverage
#print axioms all_representatives_valid
#print axioms highlow7_signs
#print axioms highhigh3_signs
#print axioms leading_coefficients_preserved
#print axioms bezout_mod101
#print axioms ss_residual
#print axioms translation_case_defect
#print axioms translation_flat_residual
