import Std
namespace AUTernarySubfield64

def add (a b : Nat) : Nat := (a%3+b%3)%3 + 3*((a/3%3+b/3%3)%3) + 9*((a/9%3+b/9%3)%3)
def neg (a : Nat) : Nat := add a a
def sub (a b : Nat) : Nat := add a (neg b)
-- GF(27), t^3=t+2, coefficients in base three.
def mul (a b : Nat) : Nat :=
  let a0 := a%3; let a1 := a/3%3; let a2 := a/9%3
  let b0 := b%3; let b1 := b/3%3; let b2 := b/9%3
  let p0 := a0*b0; let p1 := a0*b1+a1*b0; let p2 := a0*b2+a1*b1+a2*b0
  let p3 := a1*b2+a2*b1; let p4 := a2*b2
  (p0+2*p3)%3 + 3*((p1+p3+2*p4)%3) + 9*((p2+p4)%3)
def pow (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => mul a (pow a n)
def inv (a : Nat) : Nat := pow a 25
def square (a : Nat) : Bool := pow a 13 == 1
def fieldElems := List.range 27

def proj (x y : Nat) : Nat × Nat := if x == 0 then (0,1) else (1,mul y (inv x))
def projective (n : Nat) : Bool := n%3 == 1 || (n%3 == 0 && n/3%3 == 1) || (n%9 == 0 && n/9%3 == 1)
def projective3 := (List.range 27).filter projective

def top (z : Nat) : Nat × Nat := (add (z%3) (mul (z/9) 3), add (z/3%3) (mul (z/9) 15))
def X : List (Nat × Nat) := projective3.map fun z => let (x,y) := top z; proj (neg y) x

def trit (x j : Nat) : Nat := x / 3^j % 3
def rows (n : Nat) (piv : List Nat) (i : Nat) : List Nat :=
  (List.range (3^n)).filter fun x => x%(3^i)==0 && trit x i == 1 && piv.all (fun j => j==i || trit x j == 0)
def bottomBases : List (Nat × Nat) := (List.range 3).flatMap fun i => (List.range 3).flatMap fun j =>
  if i<j then (rows 3 [i,j] i).flatMap fun x => (rows 3 [i,j] j).map fun y => (x,y) else []
def ev (z : Nat) : Nat := add (add (z%3) (mul (z/3%3) 3)) (mul (z/9) 15)
def Y : List (Nat × Nat) := bottomBases.map fun (x,y) =>
  let r := mul (ev y) (inv (ev x))
  proj (sub (trit y 1) (mul r (trit x 1))) (sub (trit y 2) (mul r (trit x 2)))

def Q (f : Nat × Nat × Nat) (p : Nat × Nat) : Nat :=
  let (a,b,c) := f; let (x,y) := p
  add (add (mul a (mul x x)) (mul b (mul x y))) (mul c (mul y y))
def discr (f : Nat × Nat × Nat) : Nat := let (a,b,c) := f; sub (mul b b) (mul a c)
def normForms : List (Nat × Nat × Nat) :=
  fieldElems.flatMap (fun b => fieldElems.map fun c => (1,b,c)) ++
  fieldElems.map (fun c => (0,1,c)) ++ [(0,0,1)]
def uniform (P : List (Nat × Nat)) (f : Nat × Nat × Nat) : Bool :=
  let vals := P.map (Q f)
  vals.all (fun v => v != 0 && square v == square vals.head!)
def validForms (P : List (Nat × Nat)) := normForms.filter (uniform P)
def rank1 (P : List (Nat × Nat)) := (validForms P).filter (fun f => discr f == 0)
def split (P : List (Nat × Nat)) := (validForms P).filter (fun f => square (discr f))
def anisotropic (P : List (Nat × Nat)) := (validForms P).filter (fun f => discr f != 0 && !square (discr f))

def pivots : List (Nat × Nat × Nat) := (List.range 6).flatMap fun i => (List.range 6).flatMap fun j =>
  (List.range 6).filterMap fun k => if i<j && j<k then some (i,j,k) else none
def basesAt (i j k : Nat) : List (Nat × Nat × Nat) :=
  (rows 6 [i,j,k] i).flatMap fun x => (rows 6 [i,j,k] j).flatMap fun y => (rows 6 [i,j,k] k).map fun z => (x,y,z)
def vadd (a b : Nat) : Nat := add (a%27) (b%27) + 27*add (a/27) (b/27)
def vscale (s a : Nat) : Nat := mul s (a%27) + 27*mul s (a/27)
def lin (a b c t : Nat) : Nat := vadd (vadd (vscale (t%3) a) (vscale (t/3%3) b)) (vscale (t/9) c)
def goodPt (a : Nat) : Bool := let t := mul (a%27) (a/27); t == 0 || square t
def goodSpace (a b c : Nat) : Bool := projective3.all (fun t => goodPt (lin a b c t))
def goodGraph (a b c : Nat) : Bool :=
  let v := [a,b,c]
  v.all (fun t => t%27 == 0) || v.all (fun t => t/27 == 0) ||
  ([1,3,9].any fun e => fieldElems.any fun k => square k &&
      v.all (fun t => t/27 == mul k (pow (t%27) e)))
def checkAt (i j k : Nat) : Bool := (basesAt i j k).all fun (a,b,c) => !goodSpace a b c || goodGraph a b c
def goodCountAt (i j k : Nat) : Nat := ((basesAt i j k).filter fun (a,b,c) => goodSpace a b c).length

set_option maxHeartbeats 0
set_option maxRecDepth 1000000

theorem inverses : (List.range 26).all (fun i => mul (i+1) (inv (i+1)) == 1) = true := by decide
theorem nonsquare_neg_one : square 2 = false := by decide
theorem projective_counts : X.length == 13 && Y.length == 13 && X.eraseDups.length == 13 && Y.eraseDups.length == 13 := by decide
-- For the quadratic discriminant, the factor 4 equals 1 in characteristic 3.
theorem quadratic_types_X : (rank1 X).length = 15 ∧ (split X).length = 1 ∧ (anisotropic X).length = 0 := by native_decide
theorem quadratic_types_Y : (rank1 Y).length = 15 ∧ (split Y).length = 1 ∧ (anisotropic Y).length = 0 := by native_decide
theorem basis_count : (pivots.map fun (i,j,k) => (basesAt i j k).length).sum = 33880 := by decide
theorem image_space_classification : (pivots.all fun (i,j,k) => checkAt i j k) = true := by native_decide
theorem image_space_count : (pivots.map fun (i,j,k) => goodCountAt i j k).sum = 41 := by native_decide

#print axioms inverses
#print axioms nonsquare_neg_one
#print axioms projective_counts
#print axioms quadratic_types_X
#print axioms quadratic_types_Y
#print axioms basis_count
#print axioms image_space_classification
#print axioms image_space_count
end AUTernarySubfield64
