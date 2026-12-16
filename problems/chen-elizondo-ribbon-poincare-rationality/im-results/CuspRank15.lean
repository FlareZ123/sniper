import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace CuspRank15

abbrev Poly := List Int

def add : Poly -> Poly -> Poly
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a+b) :: add p q

def scale (a : Int) (p : Poly) : Poly := p.map (a * ·)

def mul : Poly -> Poly -> Poly
  | [], _ => []
  | a :: p, q => add (scale a q) (0 :: mul p q)

def pow (p : Poly) : Nat -> Poly
  | 0 => [1]
  | n+1 => mul p (pow p n)

def trim (p : Poly) : Poly := (p.reverse.dropWhile (· == 0)).reverse

def norm (m : Int) (p : Poly) : Poly := trim (p.map (· % m))

def sub (p q : Poly) : Poly := add p (scale (-1) q)

def shift (n : Nat) (p : Poly) : Poly := List.replicate n 0 ++ p

def remAux (m : Int) (q : Poly) : Nat -> Poly -> Poly
  | 0, p => p
  | n+1, p =>
    if p.length < q.length then p else
      remAux m q n (norm m (sub p (scale (p.reverse.headD 0) (shift (p.length-q.length) q))))

def rem (m : Int) (q p : Poly) : Poly := remAux m (norm m q) (p.length+1) (norm m p)

def comp : Poly -> Poly -> Poly
  | [], _ => []
  | a :: p, q => add [a] (mul q (comp p q))

def homogeneous (p n d : Poly) (degree : Nat) : Poly :=
  (List.range (degree+1)).foldl
    (fun s i => add s (scale (p[i]?.getD 0) (mul (pow n i) (pow d (degree-i))))) []

def P : Poly := [2,0,2,-2,0,0,0,-4,0,0,1]
def Q : Poly := [-3,-1,-1,-2,-3,-1,2,2,3,1]
def A : Poly := [2,7,1,8,4]
def B : Poly := [2,-2,1,-1]
def U : Poly := [-24,139,24,-808]
def V : Poly := [20,122,-88,-536]
def W : Poly := [4,-36,-98,-195]
def delta : Poly := trim (sub (mul V V) (scale 4 (mul U W)))
def deriv (p : Poly) : Poly := (p.drop 1).zipIdx |>.map (fun (a,i) => a * Int.ofNat (i+1))
def F : Poly := [1,0,0,4,0,0,0,2,2,0,2]
def f1 : Poly := mul [1,1] F
def f2 : Poly := mul f1 [1,2,-3]
def d : Poly := [1,1,0,4]
def n : Poly := [0,0,1,1]
def xx : Poly := [0,0,1]

theorem eisenstein : P.length = 11 ∧ P[10]? = some 1 ∧
    (P.take 10).all (fun a => a % 2 == 0) = true ∧ P[0]? = some 2 := by decide

theorem mod7_factor : norm 7 P = norm 7 (mul [-3,1] Q) ∧
    norm 7 (comp Q [3]) ≠ [] := by decide

def frob (r : Poly) : Poly := rem 7 Q (pow r 7)
def iterateFrob : Nat -> Poly
  | 0 => [0,1]
  | j+1 => frob (iterateFrob j)

theorem rabin_nine : iterateFrob 9 = [0,1] := by decide

theorem rabin_three_bezout :
    norm 7 (add (mul [2,1,5,4,2,5] Q)
      (mul [0,2,2,5,2,1,1,3] (sub (iterateFrob 3) [0,1]))) = [1] := by decide

theorem curve1_primitive :
    norm 3 (add (mul [0,0,1] A) (mul [2,2,0,1] B)) = [1] ∧
    (norm 3 A).length = A.length ∧ (norm 3 B).length = B.length := by decide

theorem curve2_primitive :
    norm 3 (add (mul [2,1,2] U) (mul [2,0,2] V)) = [1] ∧
    (norm 3 U).length = U.length ∧ (norm 3 V).length = V.length := by decide

theorem discriminant_squarefree : delta.length = 7 ∧
    (norm 5 delta).length = delta.length ∧
    (norm 5 (deriv delta)).length = (deriv delta).length ∧
    norm 5 (add (mul [4,0,0,0,2] delta)
      (mul [0,3,0,1,0,3] (deriv delta))) = [1] := by decide

theorem pullback1 : trim (add (mul (comp A xx) n) (mul (comp B xx) d)) = trim (scale 2 f1) := by decide

theorem pullback2 : trim (add (add (mul (pow xx 2) (homogeneous U n d 3))
    (mul xx (homogeneous V n d 3))) (homogeneous W n d 3)) = trim (scale 4 f2) := by decide

theorem reversed_polynomial : F = (P.reverse.zipIdx).map (fun (a,i) => if i % 2 = 0 then a else -a) := by decide

theorem line_bundle_coordinates :
    (-13 * (-2) - 2 : Int) = 24 ∧ (-13 * (-2) - 26 : Int) = 0 ∧
    (-2 + 2 : Int) = 0 ∧ (-2 + 26 : Int) = 24 ∧
    (1+0-1+3 : Int) = 3 ∧ (1+12-1+27 : Int) = 39 ∧
    (2-3 : Int) = -1 ∧ (26-39 : Int) = -13 := by decide

theorem support_exact : (trim f1).length = 12 ∧ (trim f2).length = 14 ∧
    trim (comp P [-1]) ≠ [] ∧ trim (comp P [1]) ≠ [] ∧ trim (comp P [3]) ≠ [] := by decide

theorem orthogonal_numeric (a b r e : Int) (he : 0 ≤ e)
    (hc : 0 ≤ 2*a+3*b-r-e) (h1 : a+4*b-r = 0) (h2 : 3*a+2*b-r-e = 0) :
    a = b ∧ e = 0 ∧ r = 5*a := by omega

theorem orthogonal_pic (a r c : Int) (h1 : r = a) (h2 : r+12*c = 13*a)
    (hd : r+10*c = 5*a) : a = 0 := by omega

theorem curve_charge (a b r e : Int) (he : 0 ≤ e) :
    2*(2*a+3*b-r-e) ≤ (a+4*b-r)+(3*a+2*b-r-e) := by omega

theorem cubic_graph (m n : Int) :
    1+24*n = (1+24*m)^3 ↔ n = 3*m+72*m*m+576*m*m*m := by
  simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_add, Int.add_mul]
  grind

theorem noncanonical (m : Int) (_hm : 0 ≤ m) : 2+24*m ≠ 0 := by omega

theorem intersection_numbers :
    (2*4*1-11 : Int) = -3 ∧ (2*2*3-13 : Int) = -1 ∧
    (4*3+1*2-11 : Int) = 3 ∧ (2*3*2-13 : Int) = -1 ∧
    (-3+4*3-4 : Int) = 5 ∧ (5-1 : Int) = 4 := by decide

#print axioms eisenstein
#print axioms mod7_factor
#print axioms rabin_nine
#print axioms rabin_three_bezout
#print axioms curve1_primitive
#print axioms curve2_primitive
#print axioms discriminant_squarefree
#print axioms pullback1
#print axioms pullback2
#print axioms reversed_polynomial
#print axioms line_bundle_coordinates
#print axioms support_exact
#print axioms orthogonal_numeric
#print axioms orthogonal_pic
#print axioms curve_charge
#print axioms cubic_graph
#print axioms noncanonical
#print axioms intersection_numbers
end CuspRank15
