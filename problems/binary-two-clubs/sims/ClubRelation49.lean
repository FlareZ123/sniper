import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ClubRelation49

def bit (x i : Nat) : Nat := (x / 2^i) % 2

def monomials (m : Nat) : List (Nat × Nat) :=
  (List.range m).flatMap fun i => ((List.range m).filter (i ≤ ·)).map fun j => (i,j)

def prod (m x y : Nat) : Nat :=
  ((monomials m).zipIdx).foldl (fun s ((i,j),k) =>
    s + 2^k * ((bit x i * bit y j + (if i=j then 0 else bit x j * bit y i)) % 2)) 0

def pairs (m : Nat) : List (Nat × Nat) :=
  ((List.range (2^m)).filter (0 < ·)).flatMap fun x =>
    ((List.range (2^m)).filter (x ≤ ·)).map fun y => (x,y)

def decomps (m q : Nat) : List ((Nat × Nat) × (Nat × Nat)) :=
  (pairs m).flatMap fun u =>
    ((pairs m).filter fun v => prod m u.1 u.2 < prod m v.1 v.2 &&
      (prod m u.1 u.2 ^^^ prod m v.1 v.2) == q).map fun v => (u,v)

def q4 : Nat := prod 4 1 2 ^^^ prod 4 4 8

def canon : List ((Nat × Nat) × (Nat × Nat)) :=
  [((1,2),(4,8)), ((1,6),(4,9)), ((1,10),(5,8)), ((1,15),(5,9)),
   ((2,5),(4,10)), ((2,9),(6,8)), ((2,15),(6,10)), ((4,15),(5,6)), ((8,15),(9,10))]

-- The literal enumeration has nine elements; compare membership, not ordering.
theorem rank4_exact : (decomps 4 q4).length = 9 := by decide

theorem canon_valid : canon.all (fun (u,v) =>
  (prod 4 u.1 u.2 ^^^ prod 4 v.1 v.2) == q4) = true := by decide

def canonEndpoints : List Nat :=
  canon.flatMap fun (u,v) => [prod 4 u.1 u.2, prod 4 v.1 v.2]

theorem canon_distinct : canonEndpoints.eraseDups.length = 18 := by decide

def products3 : List Nat := (pairs 3).map fun (x,y) => prod 3 x y

def countDec3 (q : Nat) : Nat := products3.countP fun u =>
  (u < (u ^^^ q)) && products3.contains (u ^^^ q)

theorem low_support_capacity : (List.range 64).all (fun q =>
  if q == 0 || products3.contains q then true else countDec3 q ≤ 6) = true := by decide

def aval (a : Nat) (u : Nat × Nat) : Nat :=
  ((([(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)] : List (Nat × Nat)).zipIdx).foldl
    (fun s ((i,j),k) => s + bit a k * (bit u.1 i * bit u.2 j + bit u.1 j * bit u.2 i)) 0) % 2

def eligible (a : Nat) : Nat :=
  (canon.filter fun (u,v) => aval a u == 0 && aval a v == 0).length

theorem nonzero_alt_capacity : ((List.range 64).filter (0 < ·)).all (fun a => eligible a ≤ 6) = true := by decide

def inrad (r s x : Nat) : Bool := x == 0 || x == r || x == s || x == (r ^^^ s)

def indep (r s : Nat) (p : Nat × Nat) : Bool :=
  !(inrad r s p.1) && !(inrad r s p.2) && !(inrad r s (p.1 ^^^ p.2))

def countII (r s : Nat) : Nat :=
  (canon.flatMap fun (u,v) => [u,v]).countP (indep r s)

theorem quotient_capacity : (List.range 16).all (fun r => (List.range 16).all (fun s =>
  if r != 0 && s != 0 && r != s then countII r s ≤ 9 else true)) = true := by decide

theorem rank0_arithmetic : 1953 > 18*63 := by decide
theorem rank2_arithmetic : 1185 > 18*63 := by decide
theorem rank4_arithmetic : 993+2*720 > 36*63 := by decide
theorem rank6_arithmetic : 945 > 12*63 := by decide

#print axioms rank4_exact
#print axioms canon_valid
#print axioms canon_distinct
#print axioms low_support_capacity
#print axioms nonzero_alt_capacity
#print axioms quotient_capacity
#print axioms rank0_arithmetic
#print axioms rank2_arithmetic
#print axioms rank4_arithmetic
#print axioms rank6_arithmetic
end ClubRelation49
