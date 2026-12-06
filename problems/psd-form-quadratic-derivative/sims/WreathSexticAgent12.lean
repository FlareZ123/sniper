import Std

namespace WreathSexticAgent12

abbrev Profile := List Int
abbrev Atom := List (Rat × Profile)
abbrev Row := List (Rat × Atom)

def moment (v : Profile) (j : Nat) : Int := (v.map (fun x => x^j)).sum

def ratio (v : Profile) (j : Nat) : Rat := (moment v j : Rat) / (moment v 2 : Rat)^(j/2)
def skew (v : Profile) : Rat := (moment v 3 : Rat)^2 / (moment v 2 : Rat)^3

def feat (a : Atom) : List Rat :=
  let A := (a.map (fun (t,_) => t^3)).sum
  let B := (a.map (fun (t,v) => t^3 * ratio v 4)).sum
  let C := (a.map (fun (t,v) => t^3 * ratio v 6)).sum
  let D := (a.map (fun (t,v) => t^3 * skew v)).sum
  let E := (a.map (fun (t,_) => t^2)).sum - A
  let F := (a.map (fun (t,v) => t^2 * ratio v 4)).sum - B
  let G := (1-A-3*E)/6
  [A,B,C,D,E,F,G]

def target (n k : Nat) (a r : Rat) : List Rat :=
  let d : Rat := (n : Rat)-1
  let b := a*r
  let K : Rat := k
  let N : Rat := n
  let vals := [6*(d+4)*a, (2*d+16)*b+12*d/N*a, 30*d/N*b,
    18*(b-a/N), 4*(d+2)*(1-a)+2*d*(K-1)*a,
    12*d/N*(1-a)+2*d*(K-1)*b, d*(K-2)*(1-a)]
  vals.map (fun z => z/(6*(K*d+4)))

def validAtom (n k : Nat) (a : Atom) : Bool :=
  a.length ≤ k && (a.map Prod.fst).sum == 1 &&
    a.all (fun (t,v) => 0 < t && v.length == n && moment v 1 == 0 && 0 < moment v 2)

def evalRow (row : Row) : List Rat :=
  (List.range 7).map (fun i => (row.map (fun (w,a) => w*(feat a)[i]!)).sum)

def validRow (n k : Nat) (a r : Rat) (row : Row) : Bool :=
  (row.map Prod.fst).sum == 1 && row.all (fun (w,v) => 0 < w && validAtom n k v) &&
  evalRow row == target n k a r

def s4 : Profile := [-3,1,1,1]
def b4 : Profile := [-1,-1,1,1]
def o4 : Profile := [-1,0,0,1]
def s5 : Profile := [-4,1,1,1,1]
def m5 : Profile := [-3,-3,2,2,2]
def b5 : Profile := [-1,-1,0,1,1]
def o5 : Profile := [-1,0,0,0,1]

def repeatProfile (k : Nat) (v : Profile) : Atom := List.replicate k ((1:Rat)/(k:Rat),v)
def row41 : Row := [(3/4,repeatProfile 2 b4),(1/12,repeatProfile 1 b4),(1/6,repeatProfile 1 o4)]
def row42 : Row := [(3/4,repeatProfile 2 s4),(1/36,repeatProfile 1 b4),(2/9,repeatProfile 1 o4)]
def row43 : Row := [(9/64,repeatProfile 3 b4),(3/16,repeatProfile 2 b4),(1/192,repeatProfile 1 b4),(2/3,repeatProfile 4 o4)]
def row44 : Row := [(3/8,[(1/2,s4),(1/6,b4),(1/6,b4),(1/6,b4)]),(1/36,repeatProfile 4 b4),(2/9,repeatProfile 4 o4),(3/8,repeatProfile 3 o4)]

def row51 : Row := [(1/648,repeatProfile 1 s5),(41/216,repeatProfile 1 b5),(23/162,repeatProfile 1 o5),(2/3,repeatProfile 2 m5)]
def row52 : Row := [(1/16,repeatProfile 1 b5),(1/4,repeatProfile 1 o5),(1/2,repeatProfile 2 s5),(3/16,[(2/3,s5),(1/3,s5)])]
def row53 : Row := [(1/216,repeatProfile 1 s5),(25/1728,[(2/5,b5),(2/5,b5),(1/5,o5)]),(7/54,repeatProfile 2 b5),(98/135,[(1/2,b5),(1/4,o5),(1/4,o5)]),(1/8,repeatProfile 3 o5),(1/2880,repeatProfile 1 o5)]
def row54 : Row := [(7/3240,repeatProfile 1 s5),(91/1620,[(1/2,s5),(1/2,o5)]),(89/1440,[(2/3,s5),(1/3,o5)]),(1307/4860,[(1/2,s5),(1/4,m5),(1/4,m5)]),(1141/4860,[(1/2,o5),(1/4,m5),(1/4,m5)]),(325/864,[(2/5,o5),(2/5,o5),(1/5,m5)])]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exactWreathQuadratures :
  validRow 4 4 1 (1/4) row41 = true ∧
  validRow 4 4 1 (7/12) row42 = true ∧
  validRow 4 4 (1/4) (1/4) row43 = true ∧
  validRow 4 4 (1/4) (7/12) row44 = true ∧
  validRow 5 3 1 (7/30) row51 = true ∧
  validRow 5 3 1 (13/20) row52 = true ∧
  validRow 5 3 (1/3) (7/30) row53 = true ∧
  validRow 5 3 (1/3) (13/20) row54 = true := by decide +kernel

theorem h4Negative (k : Int) (hk : k ≥ 5) : 96-24*k < 0 := by omega
theorem h5Negative (k : Int) (hk : k ≥ 4) : 936-288*k < 0 := by omega

theorem h4Coefficients :
  (18*(12:Rat)*(7/12-1/4) = 72) ∧ (6*(31-60*(7/12):Rat) = -24) := by decide +kernel

theorem h5Coefficients :
  (18*(80:Rat)*(13/20-1/5) = 648) ∧ (8*(159-300*(13/20):Rat) = -288) := by decide +kernel

def h5expr (t p3 p4 : Int) : Int := 3*t^3-6*t*p4+2*p3^2

theorem h5factor113 (a b : Int) :
  h5expr ((3*a)^2+(3*b)^2+3*(-a-b)^2)
         ((3*a)^3+(3*b)^3+3*(-a-b)^3)
         ((3*a)^4+(3*b)^4+3*(-a-b)^4) =
  18*(a+b)^2*(a+4*b)^2*(4*a+b)^2 := by
  unfold h5expr
  grind

theorem h5factor122 (a b : Int) :
  h5expr ((2*a)^2+2*(2*b)^2+2*(-a-2*b)^2)
         ((2*a)^3+2*(2*b)^3+2*(-a-2*b)^3)
         ((2*a)^4+2*(2*b)^4+2*(-a-2*b)^4) =
  24*(a+4*b)^2*(3*a^2*(a+2*b)^2+16*b^2*(a^2+a*b+b^2)) := by
  unfold h5expr
  grind

theorem highPure (h : Int) (hh : h ≥ 2) (C : Int) (hc : C ≥ 12) :
  0 ≤ h*(h-2)*(C*(h-1)-24) := by
  have ha : 0 ≤ h := by omega
  have hb : 0 ≤ h-2 := by omega
  have hC : 0 ≤ C-12 := by omega
  have hprod := Int.mul_nonneg hC (show 0 ≤ h-1 by omega)
  by_cases he : h=2
  · simp [he]
  · have hh3 : h≥3 := by omega
    have hc2 : 0 ≤ C*(h-1)-24 := by grind
    exact Int.mul_nonneg (Int.mul_nonneg ha hb) hc2

theorem singleHighIdentity (a b l c : Int) :
  4*a^2-4*l*a*b+l*(1+c*(l-1))*b^2 =
  (2*a-l*b)^2+l*(l-1)*(c-1)*b^2 := by grind

#print axioms exactWreathQuadratures
#print axioms h4Negative
#print axioms h5Negative
#print axioms h4Coefficients
#print axioms h5Coefficients
#print axioms h5factor113
#print axioms h5factor122
#print axioms highPure
#print axioms singleHighIdentity

end WreathSexticAgent12
