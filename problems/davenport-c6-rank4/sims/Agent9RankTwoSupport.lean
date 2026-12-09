import Std

namespace DavenportRankTwo

abbrev Row := Nat × Nat × Nat × Nat

def getStatus (r : Row) (i : Nat) : Nat :=
  match i with
  | 0 => r.1
  | 1 => r.2.1
  | 2 => r.2.2.1
  | _ => r.2.2.2

def row (radix base extra : Nat) : Row :=
  (base/radix, base%radix, extra/radix, extra%radix)

def idx : List Nat := [0,1,2,3]

def pairs : List (Nat × Nat) := idx.flatMap fun i => idx.map fun j => (i,j)

def dstat (x y z : Nat) : Nat :=
  let t := Nat.land (Nat.land x y) z
  if t == 0 then 0 else if t == 3 then 2 else 1

def sstat (x y z : Nat) : Nat :=
  if x==0 || y==0 || z==0 then 0 else
  let n := (if x==2 then 1 else 0)+(if y==2 then 1 else 0)+(if z==2 then 1 else 0)
  if n>=2 then 0 else if n==1 then 1 else 2

-- 0: identically zero product; 1: forced nonzero; 2: unknown.
-- The all-zero-sum Walsh triples apart from 000 must vanish.
-- Every nondiagonal simultaneous-translation orbit must have sum zero.
def valid (stat : Nat → Nat → Nat → Nat) (A B C : Row) : Bool :=
  let v := fun i j k => stat (getStatus A i) (getStatus B j) (getStatus C k)
  v 0 0 0 != 0 && v 1 1 1 != 0 &&
  pairs.all (fun (i,j) => (i==0 && j==0) || v i j (Nat.xor i j) != 1) &&
  pairs.all (fun (j,k) => (j==0 && k==0) ||
    let ss := idx.map fun i => v i (Nat.xor i j) (Nat.xor i k)
    !(ss.count 1 == 1 && ss.count 2 == 0))

def dbases : List Nat := [6,7,9,11,13,14,15]
def sbases : List Nat := [4,5,7]

def baseValid (radix : Nat) (stat : Nat → Nat → Nat → Nat) (a b c : Nat) : Bool :=
  let A := row radix a 0; let B := row radix b 0; let C := row radix c 0
  let v := fun i j k => stat (getStatus A i) (getStatus B j) (getStatus C k)
  v 0 0 0 != 0 && v 1 1 1 != 0 && v 1 1 0 != 1 && v 1 0 1 != 1 && v 0 1 1 != 1

def permutations (a b c : Nat) : List (Nat × Nat × Nat) :=
  [(a,b,c),(a,c,b),(b,a,c),(b,c,a),(c,a,b),(c,b,a)]

def diagBaseAllowed (a b c : Nat) : Bool :=
  ([(6,6,6),(6,6,7),(7,7,14),(15,15,15),
    (9,9,9),(9,9,11),(11,11,13)].flatMap fun (x,y,z) => permutations x y z).contains (a,b,c)

theorem diagonal_base_classification :
  dbases.all (fun a => dbases.all (fun b => dbases.all (fun c =>
    !baseValid 4 dstat a b c || diagBaseAllowed a b c))) = true := by decide

theorem double_base_classification :
  sbases.all (fun a => sbases.all (fun b => sbases.all (fun c =>
    !baseValid 3 sstat a b c || (a==4 && b==4 && c==4)))) = true := by decide

def extras (radix : Nat) : List Nat := (List.range (radix*radix)).drop 1

def checkExtras (radix : Nat) (stat : Nat → Nat → Nat → Nat)
    (a b c : Nat) (allow : Nat → Nat → Nat → Bool) : Bool :=
  let es := extras radix
  es.all fun i => es.all fun j => es.all fun k =>
    !valid stat (row radix a i) (row radix b j) (row radix c k) || allow i j k

def axisAllowed (a b c : Nat) : Bool :=
  ([(2,2,2),(2,2,6),(8,8,8),(8,8,9)].flatMap fun (x,y,z) => permutations x y z).contains (a,b,c)

def genericAllowed (a b c : Nat) : Bool :=
  [a,b,c].all fun x => [3,12,15].contains x

def doubleAllowed (a b c : Nat) : Bool :=
  ([a,b,c].all fun x => [1,3,4].contains x) || (a==8 && b==8 && c==8)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem diagonal_axis : checkExtras 4 dstat 6 6 6 axisAllowed = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem diagonal_mixed_one : checkExtras 4 dstat 6 6 7 (fun _ _ _ => false) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem diagonal_mixed_two : checkExtras 4 dstat 7 7 14 (fun _ _ _ => false) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem diagonal_generic : checkExtras 4 dstat 15 15 15 genericAllowed = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem double_root : checkExtras 3 sstat 4 4 4 doubleAllowed = true := by decide

-- Turn the finite Boolean checks into pointwise implications.  All support
-- digits are encoded explicitly, so membership has no hidden field assumption.
theorem diagonal_base_sound (a b c : Nat)
    (ha : a ∈ dbases) (hb : b ∈ dbases) (hc : c ∈ dbases)
    (hv : baseValid 4 dstat a b c = true) : diagBaseAllowed a b c = true := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp
    diagonal_base_classification a ha) b hb) c hc
  simp [hv] at h
  exact h

theorem double_base_sound (a b c : Nat)
    (ha : a ∈ sbases) (hb : b ∈ sbases) (hc : c ∈ sbases)
    (hv : baseValid 3 sstat a b c = true) : (a==4 && b==4 && c==4)=true := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp
    double_base_classification a ha) b hb) c hc
  simp [hv] at h
  simpa using h

theorem extras_sound (radix : Nat) (stat : Nat → Nat → Nat → Nat)
    (a b c : Nat) (allow : Nat → Nat → Nat → Bool)
    (h : checkExtras radix stat a b c allow = true)
    (i j k : Nat) (hi : i ∈ extras radix) (hj : j ∈ extras radix)
    (hk : k ∈ extras radix)
    (hv : valid stat (row radix a i) (row radix b j) (row radix c k)=true) :
    allow i j k=true := by
  unfold checkExtras at h
  have h' := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp h i hi) j hj) k hk
  simp [hv] at h'
  exact h'

-- Polynomial expansions used for the row-duplicate and binary-cubic bridges.
-- These integer ring identities hold in every commutative field.
theorem two_value_triples (u v w z : Int) :
    (u+v-w-z)-(u-v-w+z)=2*(v-z) := by grind

theorem cubic_normalization (A B C D E F k l x y : Int) :
    A*(x+k*y)^3+B*(x+k*y)^2*(l*y)+C*(x+k*y)*(l*y)^2+D*(l*y)^3+
      E*(x+k*y)+F*(l*y) =
    A*x^3+(3*A*k+B*l)*x^2*y+(3*A*k*k+2*B*k*l+C*l*l)*x*y^2+
      (A*k^3+B*k*k*l+C*k*l*l+D*l^3)*y^3+E*x+(E*k+F*l)*y := by grind

#print axioms diagonal_base_classification
#print axioms double_base_classification
#print axioms diagonal_axis
#print axioms diagonal_mixed_one
#print axioms diagonal_mixed_two
#print axioms diagonal_generic
#print axioms double_root
#print axioms diagonal_base_sound
#print axioms double_base_sound
#print axioms extras_sound
#print axioms two_value_triples
#print axioms cubic_normalization

end DavenportRankTwo
