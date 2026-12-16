import Std

/-! Algebraic core and exact small-field arithmetic for the all-degree
    U_{2,4}(q) + U_{1,2}(q) theorem. No native_decide or sorry.
    Vector-space geometry and finite-field irreducibility reductions are prose. -/
namespace MixedUniform46
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Two annihilating coefficient functionals for the seven-dimensional space
-- <1,X,X^2,R,XR,X^2R,R^2>, R=X^4+kX^3+lX^2.
def ell8 {F : Type} [CommRing F] (k l : F) : F := k^5-2*k^3*l-k*l^2

def ell {F : Type} [CommRing F] (k l c3 c4 c5 c6 c8 : F) : F :=
  c3-k*c4+(k^2-l)*c5+(2*k*l-k^3)*c6+ell8 k l*c8

theorem ell_R {F : Type} [CommRing F] (k l : F) : ell k l k 1 0 0 0 = 0 := by
  unfold ell ell8; grind

theorem ell_XR {F : Type} [CommRing F] (k l : F) : ell k l l k 1 0 0 = 0 := by
  unfold ell ell8; grind

theorem ell_X2R {F : Type} [CommRing F] (k l : F) : ell k l 0 l k 1 0 = 0 := by
  unfold ell ell8; grind

theorem ell_R2 {F : Type} [CommRing F] (k l : F) :
    ell k l 0 (l^2) (2*k*l) (k^2+2*l) 1 = 0 := by
  unfold ell ell8; grind

-- Necessary conditions on coefficients of any member of W. Coefficients
-- of 1,X,X^2 do not enter these functionals.
theorem ell_span {F : Type} [CommRing F] (k l a b c d : F) :
    ell k l (a*k+b*l) (a+b*k+c*l+d*l^2)
      (b+c*k+d*(2*k*l)) (c+d*(k^2+2*l)) d = 0 := by
  unfold ell ell8; grind

theorem span_triangular {F : Type} [CommRing F] (k l a b c d : F)
    (h8 : d=0) (h6 : c+d*(k^2+2*l)=0)
    (h5 : b+c*k+d*(2*k*l)=0) (h4 : a+b*k+c*l+d*l^2=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by grind

-- A degree-seven monic f: any (X+b)f in W must have b=2k-f6.
theorem multiplier_forced {F : Type} [CommRing F] (k f6 b : F)
    (h : f6+b=2*k) : b=2*k-f6 := by grind

theorem odd_condition {F : Type} [CommRing F] (l f2 f3 f4 f5 f6 : F) :
    ell 0 l (f2-f6*f3) (f3-f6*f4) (f4-f6*f5) (f5-f6*f6) 1 =
      (f2-f6*f3)-l*(f4-f6*f5) := by
  unfold ell ell8; grind

theorem char_two_condition {F : Type} [CommRing F] (k n A3 A4 A5 A6 : F)
    (h : (2:F)=0) :
    ell k (k^2*n) A3 A4 A5 A6 1 =
      A3+k*A4+k^2*(1+n)*A5+k^3*A6+k^5*(1+n^2) := by
  unfold ell ell8
  grind

theorem odd_two_parameter {F : Type} [Field F] (A B l1 l2 : F)
    (h : l1≠l2) (hA : A≠0 ∨ B≠0) :
    A-l1*B≠0 ∨ A-l2*B≠0 := by grind

theorem char_two_leading {F : Type} [Field F] (n : F) (h2 : (2:F)=0) (hn : n≠1) :
    1+n^2≠0 := by
  intro h
  have hsq : (n-1)*(n-1)=0 := by grind
  grind

-- Rank-one diagonal Hermitian forms have disjoint projective zero sets.
-- The nonzero conjugates are supplied by the field involution.
theorem diagonal_no_common {F : Type} [Field F] (x y bx by_ : F)
    (hx : x=0 ↔ bx=0) (hy : y=0 ↔ by_=0)
    (h1 : x*bx=0) (h2 : y*by_=0) : x=0 ∧ y=0 := by grind

-- The even-degree conjugate pencil. Here na,nb are the two norms in the
-- base field, bar(a),bar(b) nonzero iff a,b are; hdelta excludes nonzero
-- base-field scalar ratios. This proves determinant nonvanishing.
theorem even_norm_det {L : Type} [Field L]
    (a b ba bb delta : L) (ha : a=0 ↔ ba=0) (hb : b=0 ↔ bb=0)
    (_hd : delta≠0) (hpair : a≠0 ∨ b≠0)
    (hdelta : a*ba≠0 → delta*(a*ba)≠b*bb) :
    delta*a*ba-b*bb≠0 := by grind

-- Finite-field arithmetic for q=2,3,4 (the latter x^2+x+1).
def addB (q a b : Nat) : Nat := if q=4 then Nat.xor a b else (a+b)%q
def negB (q a : Nat) : Nat := if q=4 then a else (q-a)%q
def mulB (q a b : Nat) : Nat := if q=4 then
  if a=0 || b=0 then 0 else if a=1 then b else if b=1 then a
  else if a=2 && b=2 then 3 else if a=3 && b=3 then 2 else 1
  else (a*b)%q
private def addAux (q : Nat) : Nat → Nat → Nat → Nat
  | 0,_,_ => 0
  | n+1,a,b => addB q (a%q) (b%q)+q*addAux q n (a/q) (b/q)
private def smulAux (q c : Nat) : Nat → Nat → Nat
  | 0,_ => 0
  | n+1,a => mulB q c (a%q)+q*smulAux q c n (a/q)
def addK (q m a b : Nat) : Nat := addAux q m a b
def smulK (q m c a : Nat) : Nat := smulAux q c m a
def negK (q m a : Nat) : Nat := smulK q m (negB q 1) a
-- red = coefficient code of X^m modulo the chosen monic polynomial.
def shiftK (q m red a : Nat) : Nat :=
  addK q m ((q*a)%(q^m)) (smulK q m (a/q^(m-1)) red)
private def mulAux (q m red : Nat) : Nat → Nat → Nat → Nat
  | 0,_,_ => 0
  | n+1,a,b => addK q m (smulK q m (b%q) a) (mulAux q m red n (shiftK q m red a) (b/q))
def mulK (q m red a b : Nat) : Nat := mulAux q m red m a b
private def powAux (q m red : Nat) : Nat → Nat → Nat → Nat → Nat
  | 0,_,_,acc => acc
  | n+1,a,e,acc => powAux q m red n (mulK q m red a a) (e/2)
      (if e%2=1 then mulK q m red acc a else acc)
def powK (q m red a e : Nat) : Nat := powAux q m red 20 a e 1

def f7 (q : Nat) : List Nat := if q=3 then [1,0,0,0,0,1,2,1] else [1,0,0,0,0,0,1,1]
def red7 (q : Nat) : Nat := if q=3 then 1217 else 1+q^6

def evalB (q : Nat) (f : List Nat) (x : Nat) : Nat :=
  f.foldr (fun a z => addB q a (mulB q x z)) 0

theorem f7_q2 : powK 2 7 (red7 2) 2 (2^7) = 2 ∧
    (List.range 2).map (evalB 2 (f7 2))=[1,1] := by decide +kernel

theorem f7_q3 : powK 3 7 (red7 3) 3 (3^7) = 3 ∧
    (List.range 3).map (evalB 3 (f7 3))=[1,2,1] := by decide +kernel

theorem f7_q4 : powK 4 7 (red7 4) 4 (4^7) = 4 ∧
    (List.range 4).map (evalB 4 (f7 4))=[1,1,2,3] := by decide +kernel

-- Irreducible quadratic constant-field polynomials.
theorem quadratics :
    (List.range 2).map (evalB 2 [1,1,1])=[1,1] ∧
    (List.range 3).map (evalB 3 [1,0,1])=[1,2,2] ∧
    (List.range 4).map (evalB 4 [2,1,1])=[2,2,3,3] := by decide +kernel

-- Exact rank by descending-pivot normalized elimination.
def invB (q a : Nat) : Nat := if q=4 then (if a=2 then 3 else if a=3 then 2 else a)
  else if q=3 then a else 1

def digit (q x p : Nat) : Nat := x/q^p%q

def reduceK (q m : Nat) (E : List (Nat×Nat)) (x : Nat) : Nat :=
  E.foldl (fun u (p,w) => addK q m u (smulK q m (negB q (digit q u p)) w)) x

def insertPivot (a : Nat×Nat) : List (Nat×Nat) → List (Nat×Nat)
  | [] => [a]
  | b::bs => if a.1>b.1 then a::b::bs else b::insertPivot a bs

def insertK (q m : Nat) (E : List (Nat×Nat)) (x : Nat) : List (Nat×Nat) :=
  let u := reduceK q m E x
  if u=0 then E else
    let p := ((List.range m).filter (fun j => digit q u j != 0)).getLast!
    insertPivot (p,smulK q m (invB q (digit q u p)) u) E

def rankK (q m : Nat) (xs : List Nat) : Nat := (xs.foldl (insertK q m) []).length

def W7 (q k l : Nat) : List Nat :=
  let x:=q
  let r:=q^4+k*q^3+l*q^2
  [1,x,x*x,r,mulK q 7 (red7 q) x r,mulK q 7 (red7 q) (x*x) r,mulK q 7 (red7 q) r r]

theorem W7_q2 : rankK 2 7 (W7 2 1 1)=7 := by decide +kernel
theorem W7_q3 : rankK 3 7 (W7 3 0 1)=7 := by decide +kernel
theorem W7_q4 : rankK 4 7 (W7 4 1 2)=7 := by decide +kernel

-- Direct determinant-support rank certificate, independent of the Hermitian
-- criterion. For each nonzero projective x in F^4, rank D_x=3 and
-- rank(D_x+rD_x)=6.
def mat7 (q : Nat) : List (Nat×Nat) := if q=2 then [(1,0),(0,1),(2,4),(4,6)]
  else if q=3 then [(1,0),(0,1),(3,9),(18,3)] else [(1,0),(0,1),(8,16),(32,24)]
def ratio7 (q : Nat) : Nat := if q=2 then 28 else if q=3 then 90 else 352

def addV (q m : Nat) (x y : Nat×Nat) : Nat×Nat :=
  (addK q m x.1 y.1,addK q m x.2 y.2)
def smulV (q m a : Nat) (x : Nat×Nat) : Nat×Nat :=
  (smulK q m a x.1,smulK q m a x.2)
def detV (q m red : Nat) (x y : Nat×Nat) : Nat :=
  addK q m (mulK q m red x.1 y.2) (negK q m (mulK q m red x.2 y.1))
def imageV (q m : Nat) (G : List (Nat×Nat)) (x : Nat) : Nat×Nat :=
  (List.zipWith (smulV q m) ((List.range 4).map (digit q x)) G).foldl (addV q m) (0,0)
def checkSupport (q m red r : Nat) (G : List (Nat×Nat)) (x : Nat) : Bool :=
  let v:=imageV q m G x
  let D:=G.map (detV q m red v)
  v != (0,0) && rankK q m D==3 && rankK q m (D++D.map (mulK q m red r))==6

def projective4 (q : Nat) : List Nat :=
  (List.range (q^4)).filter (fun x =>
    match ((List.range 4).map (digit q x)).find? (· != 0) with
    | some a => a==1
    | none => false)

def checkOdd (q x : Nat) : Bool := checkSupport q 7 (red7 q) (ratio7 q) (mat7 q) x

theorem projective_counts : (projective4 2).length=15 ∧ (projective4 3).length=40 ∧
    (projective4 4).length=85 := by decide +kernel

-- All small odd examples, split into bounded kernel reductions.
theorem support_2_0 : ((projective4 2).drop 0 |>.take 5).all (checkOdd 2) = true := by decide +kernel
theorem support_2_1 : ((projective4 2).drop 5 |>.take 5).all (checkOdd 2) = true := by decide +kernel
theorem support_2_2 : ((projective4 2).drop 10 |>.take 5).all (checkOdd 2) = true := by decide +kernel
theorem support_3_0 : ((projective4 3).drop 0 |>.take 5).all (checkOdd 3) = true := by decide +kernel
theorem support_3_1 : ((projective4 3).drop 5 |>.take 5).all (checkOdd 3) = true := by decide +kernel
theorem support_3_2 : ((projective4 3).drop 10 |>.take 5).all (checkOdd 3) = true := by decide +kernel
theorem support_3_3 : ((projective4 3).drop 15 |>.take 5).all (checkOdd 3) = true := by decide +kernel
theorem support_3_4 : ((projective4 3).drop 20 |>.take 5).all (checkOdd 3) = true := by decide +kernel
theorem support_3_5 : ((projective4 3).drop 25 |>.take 5).all (checkOdd 3) = true := by decide +kernel
theorem support_3_6 : ((projective4 3).drop 30 |>.take 5).all (checkOdd 3) = true := by decide +kernel
theorem support_3_7 : ((projective4 3).drop 35 |>.take 5).all (checkOdd 3) = true := by decide +kernel
theorem support_4_0 : ((projective4 4).drop 0 |>.take 5).all (checkOdd 4) = true := by decide +kernel
theorem support_4_1 : ((projective4 4).drop 5 |>.take 5).all (checkOdd 4) = true := by decide +kernel
theorem support_4_2 : ((projective4 4).drop 10 |>.take 5).all (checkOdd 4) = true := by decide +kernel
theorem support_4_3 : ((projective4 4).drop 15 |>.take 5).all (checkOdd 4) = true := by decide +kernel
theorem support_4_4 : ((projective4 4).drop 20 |>.take 5).all (checkOdd 4) = true := by decide +kernel
theorem support_4_5 : ((projective4 4).drop 25 |>.take 5).all (checkOdd 4) = true := by decide +kernel
theorem support_4_6 : ((projective4 4).drop 30 |>.take 5).all (checkOdd 4) = true := by decide +kernel
theorem support_4_7 : ((projective4 4).drop 35 |>.take 5).all (checkOdd 4) = true := by decide +kernel
theorem support_4_8 : ((projective4 4).drop 40 |>.take 5).all (checkOdd 4) = true := by decide +kernel
theorem support_4_9 : ((projective4 4).drop 45 |>.take 5).all (checkOdd 4) = true := by decide +kernel
theorem support_4_10 : ((projective4 4).drop 50 |>.take 5).all (checkOdd 4) = true := by decide +kernel
theorem support_4_11 : ((projective4 4).drop 55 |>.take 5).all (checkOdd 4) = true := by decide +kernel
theorem support_4_12 : ((projective4 4).drop 60 |>.take 5).all (checkOdd 4) = true := by decide +kernel
theorem support_4_13 : ((projective4 4).drop 65 |>.take 5).all (checkOdd 4) = true := by decide +kernel
theorem support_4_14 : ((projective4 4).drop 70 |>.take 5).all (checkOdd 4) = true := by decide +kernel
theorem support_4_15 : ((projective4 4).drop 75 |>.take 5).all (checkOdd 4) = true := by decide +kernel
theorem support_4_16 : ((projective4 4).drop 80 |>.take 5).all (checkOdd 4) = true := by decide +kernel

#print axioms ell_R
#print axioms ell_XR
#print axioms ell_X2R
#print axioms ell_R2
#print axioms ell_span
#print axioms span_triangular
#print axioms multiplier_forced
#print axioms odd_condition
#print axioms char_two_condition
#print axioms odd_two_parameter
#print axioms char_two_leading
#print axioms diagonal_no_common
#print axioms even_norm_det
#print axioms f7_q2
#print axioms f7_q3
#print axioms f7_q4
#print axioms quadratics
#print axioms W7_q2
#print axioms W7_q3
#print axioms W7_q4
#print axioms projective_counts
#print axioms support_2_0
#print axioms support_2_1
#print axioms support_2_2
#print axioms support_3_0
#print axioms support_3_1
#print axioms support_3_2
#print axioms support_3_3
#print axioms support_3_4
#print axioms support_3_5
#print axioms support_3_6
#print axioms support_3_7
#print axioms support_4_0
#print axioms support_4_1
#print axioms support_4_2
#print axioms support_4_3
#print axioms support_4_4
#print axioms support_4_5
#print axioms support_4_6
#print axioms support_4_7
#print axioms support_4_8
#print axioms support_4_9
#print axioms support_4_10
#print axioms support_4_11
#print axioms support_4_12
#print axioms support_4_13
#print axioms support_4_14
#print axioms support_4_15
#print axioms support_4_16
end MixedUniform46
