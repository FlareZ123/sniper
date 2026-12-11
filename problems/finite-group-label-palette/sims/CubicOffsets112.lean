import Std

/-! Kernel-checked local tables for the arbitrary-offset cubic palette theorem.
The arbitrary-order cut geometry and the larger C++ triangle census are separate. -/

def xor (a b : Nat) : Nat := (a+b)%2

def types : List Nat := List.range 2

def residues : List Nat := List.range 4

def bools3 : List (Nat × Nat × Nat) :=
  types.flatMap fun a => types.flatMap fun b => types.map fun c => (a,b,c)

def triples4 : List (Nat × Nat × Nat) :=
  residues.flatMap fun a => residues.flatMap fun b => residues.map fun c => (a,b,c)

def target (c b f q : Nat) : Nat := (xor c f + 2*xor c q + 4-b)%4

def predicted (c b f q : Nat) : Nat :=
  let r := target c b 0 0
  xor (r%2) f + 2*xor (xor (r/2) q) (f*(b%2))

theorem residue_response :
  (types.all fun c => residues.all fun b => types.all fun f => types.all fun q =>
    target c b f q == predicted c b f q) = true := by decide

def phase (p q : Nat) (r : Nat × Nat × Nat) (e : Nat × Nat × Nat) : Bool :=
  let n1 := (r.1+2*q)%4
  let n2 := (r.2.1+2*q)%4
  let n3 := (r.2.2+2*q)%4
  e.1+e.2.1+e.2.2 == 1-p+2*q &&
  decide (e.1 ≤ n1 ∧ n1 ≤ e.1+2 ∧ e.2.1 ≤ n2 ∧ n2 ≤ e.2.1+2 ∧ e.2.2 ≤ n3 ∧ n3 ≤ e.2.2+2)

def connected (p : Nat) (r : Nat × Nat × Nat) : Bool :=
  types.any fun q => bools3.any fun e => phase p q r e

def split (p : Nat) (r : Nat × Nat × Nat) (P : Nat) : Bool :=
  types.any fun q => bools3.any fun e =>
    phase p q r e &&
    let k1 := (r.1+2*q)%4-e.1
    let k2 := (r.2.1+2*q)%4-e.2.1
    let k3 := (r.2.2+2*q)%4-e.2.2
    (k1 == 1 || k2 == 1 || k3 == 1 || ((k1+k2+k3)/2)%2 == P)

def ordered (r : Nat × Nat × Nat) : Bool := decide (r.1 ≤ r.2.1 ∧ r.2.1 ≤ r.2.2)

def rigid (p : Nat) (r : Nat × Nat × Nat) : Bool :=
  if p == 0 then r == (2,3,3) else r == (2,2,3)

def expected (p : Nat) (r : Nat × Nat × Nat) (P : Nat) : Bool :=
  if rigid p r then false else
  if p == 0 then
    if r == (0,2,3) || r == (3,3,3) then P == 0 else
    if r == (1,3,3) || r == (2,2,3) then P == 1 else true
  else
    if r == (0,2,2) || r == (2,3,3) then P == 0 else
    if r == (1,2,3) || r == (2,2,2) then P == 1 else true

theorem connected_star_table :
  (types.all fun p => triples4.all fun r =>
    !ordered r || (connected p r == !rigid p r)) = true := by decide

theorem separated_star_table :
  (types.all fun p => triples4.all fun r => types.all fun P =>
    !ordered r || (split p r P == expected p r P)) = true := by decide

theorem boundary_high_opposite :
  (types.all fun t => types.all fun s => types.all fun q =>
    xor (xor t s) q != xor (xor t q) (1-s)) = true := by decide

theorem twin_port :
  (types.all fun s =>
    let uHigh := xor (xor s 1) (1-s)
    uHigh == 0 && xor 0 1 == 1) = true := by decide

theorem noncrossing_threecuts (a b c d e f : Nat)
    (h1 : a+b+c ≥ 3) (h2 : a+d+e ≥ 3)
    (h3 : b+d+f ≥ 3) (h4 : c+e+f ≥ 3)
    (h5 : b+c+d+e=3) (h6 : a+c+d+f=3) : False := by omega

#print axioms residue_response
#print axioms connected_star_table
#print axioms separated_star_table
#print axioms boundary_high_opposite
#print axioms twin_port
#print axioms noncrossing_threecuts
