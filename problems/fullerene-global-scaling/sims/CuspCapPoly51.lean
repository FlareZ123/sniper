import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 20000
namespace CuspCapPoly51

/-- Valuations at 2, theta, 5 in E. Inert prime norms are 4,25. -/
abbrev V := Nat × Nat × Nat

def gcdNorm (x d : V) : Int := (4 : Int)^(min x.1 d.1) * 3^(min x.2.1 d.2.1) * 25^(min x.2.2 d.2.2)
def term (x : V) (ds : List V) : Int := (ds.map (gcdNorm x)).prod

def unitV : V := (0,0,0)
def th : V := (0,1,0)
def two : V := (1,0,0)
def three : V := (0,2,0)
def five : V := (0,0,1)
def four : V := (2,0,0)
def six : V := (1,2,0)
def twoth : V := (1,1,0)

/-- The nonzero Smith-indexed inclusion-exclusion coefficients of the arrangement. -/
def regular : List (List V × Int) := [([],1),([unitV],-40),([unitV,unitV],510),([unitV,unitV,unitV],-2040),([unitV,unitV,unitV,unitV],324),([unitV,unitV,unitV,th],960),([unitV,unitV,unitV,two],405),([unitV,unitV,th],-160),([unitV,unitV,th,th],40)]

/-- Full unitary Burnside sum, grouped by the Smith invariants. -/
def burnside : List (List V × Int) := [([unitV,unitV,unitV,six],2880),([unitV,unitV,unitV,twoth],-4320),([unitV,unitV,unitV,three],-6480),([unitV,unitV,unitV,th],6480),([unitV,unitV,unitV,five],5184),([unitV,unitV,unitV,unitV],-5318),([unitV,unitV,two,four],540),([unitV,unitV,two,two],780),([unitV,unitV,unitV,four],-2160),([unitV,unitV,unitV,two],3200),([unitV,unitV,three],960),([unitV,unitV,th],-1440),([unitV,unitV,th,three],-2880),([unitV,unitV,th,th],3060),([unitV,unitV,three,three],240),([unitV,th,th,three],80),([unitV,th,th,th],-240),([unitV,unitV,th,twoth],720),([unitV,th,th],80),([unitV,two],90),([unitV,unitV],420),([unitV,unitV,two],-1800),([two,two,two,two],1),([unitV,two,two,two],-40),([th,th,th,th],2),([],1),([unitV],-40)]

def coeff (T : List (List V × Int)) (x : V) (h : Nat) : Int := (T.map (fun (ds,c) => if 4-ds.length=h then c*term x ds else 0)).sum

def ind (b : Bool) : Int := if b then 1 else 0

def regFormula (a b : Nat) : List Int :=
  let u := ind (a>0)
  let v := ind (b>0)
  [1729+1215*u+2240*v, -2200-320*v,510,-40,1]

def orbFormula (a b c : Nat) : List Int :=
  let u:=ind (a>0)
  let v:=ind (b>0)
  let w:=ind (b>1)
  let t:=ind (c>0)
  [1729+2240*v-51840*w+u*(18495+8640*v+51840*w)+124416*t, -2200-320*v+5760*w-5400*u,510+270*u,-40,1]

def capped : List V := (List.range 3).flatMap (fun a => (List.range 3).flatMap (fun b => (List.range 2).map (fun c => (a,b,c))))

def table (T : List (List V × Int)) (x : V) : List Int := (List.range 5).map (coeff T x)

theorem regular_table : capped.all (fun x => table regular x == regFormula x.1 x.2.1) = true := by decide

theorem burnside_table : capped.all (fun x => table burnside x == orbFormula x.1 x.2.1 x.2.2) = true := by decide

theorem no_small_prime_stabilizers (b : Nat) (hb : b≤1) : orbFormula 0 b 0 = regFormula 0 b := by
  have h : b=0 ∨ b=1 := by omega
  rcases h with rfl|rfl <;> decide

theorem primitive_unramified (N : Int) : N^4-40*N^3+510*N^2-2200*N+1729=(N-1)*(N-7)*(N-13)*(N-19) := by grind

theorem primitive_ramified (N : Int) : N^4-40*N^3+510*N^2-2520*N+3969=(N-3)*(N-7)*(N-9)*(N-21) := by grind

/-- The ordered/diagonal correction is the number of unordered pairs. -/
theorem pair_formula (a b : Int) : (a+b)^2+(a+b)=a*(a+1)+b*(b+1)+2*a*b := by grind

/-- Additive-character square for the direct sum of two identical cap forms. -/
theorem two_cap_poly (x a b c d e : Int) : (a*x^4+b*x^3+c*x^2+d*x+e)^2 = a^2*x^8+2*a*b*x^7+(b^2+2*a*c)*x^6+(2*a*d+2*b*c)*x^5+(c^2+2*a*e+2*b*d)*x^4+(2*b*e+2*c*d)*x^3+(d^2+2*c*e)*x^2+2*d*e*x+e^2 := by grind

/-- In a squarefree determinant class D, replacing D by D*u^2 preserves
    the one-variable quadratic form via change of variable on any unit u. -/
theorem squareclass_identity (D u x : Int) : (D*u^2)*x^2=D*(u*x)^2 := by grind

#print axioms regular_table
#print axioms burnside_table
#print axioms no_small_prime_stabilizers
#print axioms primitive_unramified
#print axioms primitive_ramified
#print axioms pair_formula
#print axioms two_cap_poly
#print axioms squareclass_identity
end CuspCapPoly51
