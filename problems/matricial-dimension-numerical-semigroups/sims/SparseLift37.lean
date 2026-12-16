import Std

/- Exact integer certificate for the sparse degree-40 separator.
All polynomial lists are coefficient vectors in ascending order, padded to 42.
The degree bounds in the companion proof ensure no truncation in these identities.
No external algebra library or native_decide is used. -/
namespace SparseLift37

abbrev Poly := List Int

def cf (p : Poly) (i : Nat) : Int := p[i]?.getD 0

def mk (f : Nat → Int) : Poly := (List.range 42).map f

def add (p q : Poly) : Poly := mk (fun i => cf p i + cf q i)
def scl (a : Int) (p : Poly) : Poly := mk (fun i => a * cf p i)
def shift (p : Poly) (k : Nat) : Poly := mk (fun i => if k ≤ i then cf p (i-k) else 0)
def mul (p q : Poly) : Poly := mk (fun i => ((List.range (i+1)).map (fun j => cf p j * cf q (i-j))).sum)
def mon (k : Nat) (c : Int) : Poly := mk (fun i => if i = k then c else 0)

def D : Poly := [1,-2,1]
def F : Poly := mk (fun i => if i ≤ 38 then (i : Int)+1 else 0)
def G : Poly := mk (fun i => if i ≤ 37 then 32*((i : Int)+1)-39*((i-6 : Nat) : Int) else 0)
def H : Poly := [33,34,35,36,37,38,39]
def rawF : Poly := add (add (mon 0 1) (mon 39 (-40))) (mon 40 39)
def rawG : Poly := add (add (mon 0 32) (mon 7 (-39))) (mon 39 7)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem factor_F : mul D F = rawF := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem factor_G : mul D G = rawG := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem combination_H : add (scl 7 F) (mul [40,-39] G) = scl 39 H := by decide

-- Pseudo-division of G (degree 37) by H (degree 6, leading coefficient 39).
def step (qr : Poly × Poly) (j : Nat) : Poly × Poly :=
  let c := cf qr.2 (j+6)
  (add (scl 39 qr.1) (mon j c), add (scl 39 qr.2) (scl (-c) (shift H j)))
def qr : Poly × Poly := ((List.range 32).reverse).foldl step ([],G)
def Q : Poly := qr.1
def M : Poly := (qr.2.take 6).map (fun v => v / 32)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pseudo_identity : scl ((39:Int)^32) G = add (mul Q H) (scl 32 M) := by decide

def A : Poly := [
 -398860101315417964649812845856537174405045860115738520780147537544954316227358710707090277184876,
 314431031910815449465649730496048934045770934282176422225661750411883892708396400000614819803805,
 212617067793921266257750976650129554725818916494671056252330011255996273705893199201733160513690,
 161194983710775061548747025182105742439410181223635004714642772538507038174797929429427298952832]
def B : Poly := [
 91369932510856490622242534382998615901339957760,
 87174828458069945483946224183308597198080853920,
 83159107837587152649371339991570981439889151120,
 -146081889940774817123065067641714768392606362175,
 488884775939134296898504515613571559324133873728]
def L : Poly := [
 -13165196694017407967678302583499222047508993833217994627458032514550257041180360122289167877128428,
 -4141447482278357165664626273139566580822047174326063313427528745843400667848647366780979765602299]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem linear_identity : add (mul A H) (mul B M) = mk (cf L) := by decide

theorem content_identity :
  (-48477539731416868431040191228266582111465256 : Int) * cf L 0 +
  154104657498890085882253471384276957657240379 * cf L 1 = 7 * (39:Int)^32 := by decide

-- First-order compatibility matrix's determinant factor, as an integer identity.
theorem rank_det (a b e : Int) :
    (32*e-7*a)*(-40*b) - (-7*b)*(-39*a) = b*(7*a-1280*e) := by
  grind

#print axioms factor_F
#print axioms factor_G
#print axioms combination_H
#print axioms pseudo_identity
#print axioms linear_identity
#print axioms content_identity
#print axioms rank_det
end SparseLift37
