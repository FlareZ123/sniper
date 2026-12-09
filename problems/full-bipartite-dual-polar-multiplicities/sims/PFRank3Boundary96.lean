import Std

namespace PFRank3Boundary96

-- Exact bivariate integer polynomial operations, low-degree coefficient first.
abbrev U := List Int
def addU : U → U → U
  | [], b => b
  | a, [] => a
  | a::as, b::bs => (a+b)::addU as bs
def negU (a : U) : U := a.map (-·)
def scaleU (a : Int) (b : U) : U := b.map (a*·)
def mulU : U → U → U
  | [], _ => []
  | a::as, b => addU (scaleU a b) (0::mulU as b)
def trimU : U → U
  | [] => []
  | a::as => let bs := trimU as; if a == 0 && bs.isEmpty then [] else a::bs

structure P where
  rows : List U
  deriving DecidableEq

def addRows : List U → List U → List U
  | [], b => b
  | a, [] => a
  | a::as, b::bs => addU a b :: addRows as bs
def trimRows : List U → List U
  | [] => []
  | a::as => let b := trimU a; let bs := trimRows as
             if b.isEmpty && bs.isEmpty then [] else b::bs
def mulRows : List U → List U → List U
  | [], _ => []
  | a::as, b => addRows (b.map (mulU a)) ([]::mulRows as b)
def addP (a b : P) : P := ⟨trimRows (addRows a.rows b.rows)⟩
def negP (a : P) : P := ⟨a.rows.map negU⟩
def mulP (a b : P) : P := ⟨trimRows (mulRows a.rows b.rows)⟩
def constP (n : Int) : P := ⟨if n == 0 then [] else [[n]]⟩
def powP (a : P) : Nat → P
  | 0 => constP 1
  | n+1 => mulP a (powP a n)
instance : Add P := ⟨addP⟩
instance : Neg P := ⟨negP⟩
instance : Sub P := ⟨fun a b => addP a (negP b)⟩
instance : Mul P := ⟨mulP⟩
instance : Pow P Nat := ⟨powP⟩
instance (n : Nat) : OfNat P n := ⟨constP (Int.ofNat n)⟩

def q : P := ⟨[[2],[1]]⟩
def v : P := ⟨[[1,1]]⟩
def a1 := v
def a2 := v*q
def a3 := v*q^2
def b2 := (q-1)*(v+2)
def b3 := (q^2-1)*(1+(v+1)*q)
def A := a1+a2+a3
def B := a1*a2+a1*a3+a2*a3+b2+b3
def C := a1*a2*a3+b2*a3+b3*a1
def Delta := A^2*B^2-4*B^3-4*A^3*C-27*C^2+18*A*B*C
def T2 := C-2*B+4*A-8
def negTprime2 := B-4*A+12

def Dcore : P := ⟨[
 [-20871,-21588,-7178,-1676,-563,12,36],
 [-38199,-43456,-18452,-6114,-1441,358,168],
 [-31470,-40628,-21310,-7002,-175,1204,325],
 [-14448,-20248,-10452,-1068,2493,1694,337],
 [-3549,-4360,-212,3042,2907,1230,202],
 [-285,304,1694,2172,1409,484,70],
 [51,296,578,572,320,98,13],
 [9,36,60,54,28,8,1]]⟩
def Ucore : P := ⟨[[-9,19,6,8],[-10,33,21,12],[-2,21,15,6],[0,4,3,1]]⟩
def Vcore : P := ⟨[[16,7,14],[26,26,17],[16,16,7],[3,3,1]]⟩

def coef (p : P) (i j : Nat) : Int := (p.rows[i]?.getD [])[j]?.getD 0

def dominance (p : P) (n m : Nat) (ks : List (Int × Int)) (transpose : Bool) : Bool :=
  let c := fun i j => if transpose then coef p j i else coef p i j
  (List.range n).all fun i =>
    let (a,b) := ks[i]?.getD (0,0)
    decide (0 < a ∧ 0 < b) && (List.range m).all (fun j => decide (0 < b*c (i+1) j-a*c i j))

def qScales : List (Int × Int) := [(4,1),(3,2),(3,4),(1,3),(1,5),(1,10),(1,20)]
def vScales : List (Int × Int) := [(2,1),(1,1),(1,2),(2,5),(1,10),(1,16)]
def uScales : List (Int × Int) := [(5,4),(1,4),(1,10)]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem discriminant_expansion : Delta = (q-1)^3*Dcore := by decide
set_option maxRecDepth 10000 in
theorem at_two_expansion : T2 = Ucore := by decide
theorem derivative_at_two_expansion : negTprime2 = Vcore := by decide

theorem q_dominance : dominance Dcore 7 7 qScales false = true := by decide
theorem v_dominance : dominance Dcore 6 8 vScales true = true := by decide
theorem unit_q_dominance : dominance Ucore 3 4 uScales false = true := by decide
theorem leading_rows : (List.range 7).all (fun j => decide (0 < coef Dcore 7 j)) = true := by decide
theorem leading_cols : (List.range 8).all (fun i => decide (0 < coef Dcore i 6)) = true := by decide

-- At T(2)=0, the quadratic cofactor has discriminant (q^2+q+1)W.
def W := (q^2-3*q+1)*v^2+(8-4*q)*v-4*q

theorem quadratic_cofactor_disc : (A-2)^2-4*(B-2*A+4) = (q^2+q+1)*W := by decide

def J := q^2-3*q+1
def L1 := q^6+2*q^5-10*q^4-8*q^3+18*q^2-2*q-5
def L0 := -2*q^6+8*q^5-8*q^3+16*q^2-8*q+2
def L := L1*v+L0
def g := q^6-10*q^5+6*q^4-4*q^3-14*q^2+34*q-21
def G := q*(q^4*v-3*q^3*v+q^3+q^2*v-2*q^2+6*q-3)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem elimination_one : J^2*T2 = G*W+(q-1)*L := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem elimination_two : J*L0^2-(8-4*q)*L1*L0-4*q*L1^2 =
    4*(q-1)*(q+1)^3*J^2*g := by decide

theorem g_shift : g = ⟨[[-201],[-486],[-454],[-196],[-34],[2],[1]]⟩ := by decide

def evalU : U → Int → Int
  | [], _ => 0
  | a::as, w => a+w*evalU as w
def evalRows : List U → Int → Int → Int
  | [], _, _ => 0
  | a::as, u, w => evalU a w+u*evalRows as u w

theorem discriminant_brackets :
    evalRows Dcore.rows 0 5 = -269636 ∧ evalRows Dcore.rows 0 6 = 272457 ∧
    evalRows Dcore.rows 8 0 = -1369791 ∧ evalRows Dcore.rows 9 0 = 16589934 := by decide

def gHom (n d : Int) : Int := n^6-10*n^5*d+6*n^4*d^2-4*n^3*d^3-14*n^2*d^4+34*n*d^5-21*d^6

theorem intersection_bracket : gHom 47 5 = -22657496 ∧ gHom 19 2 = 370581 := by decide

theorem unit_vertical_positive : (List.range 4).all (fun i => (List.range 3).all (fun j => decide (0 < coef Ucore i (j+1)))) = true := by decide

theorem derivative_positive : (List.range 4).all (fun i => (List.range 3).all (fun j => decide (0 < coef Vcore i j))) = true := by decide

#print axioms discriminant_brackets
#print axioms intersection_bracket
#print axioms unit_vertical_positive
#print axioms derivative_positive

#print axioms discriminant_expansion
#print axioms at_two_expansion
#print axioms derivative_at_two_expansion
#print axioms q_dominance
#print axioms v_dominance
#print axioms unit_q_dominance
#print axioms leading_rows
#print axioms leading_cols
#print axioms quadratic_cofactor_disc
#print axioms elimination_one
#print axioms elimination_two
#print axioms g_shift

end PFRank3Boundary96
