import Lean

/-!
Exact subset-sum support in the cyclic quotient C16.

For an active order-16 character, the value -1 cannot occur. Up to sign,
nonzero values therefore lie in {1,3,5,7}, {2,6}, or {4}. Replacing one
summand a by -a translates the subset-sum support: toggle membership of that
summand in every subset. Thus these representatives cover every case.

A support is encoded by a 16-bit mask. Adding a summand r replaces A by
A union (A+r). The recurrence below enumerates every possible support for
u odd, v order-8, and w order-4 values.
-/

def maskLimit : Nat := 65536

def orBitsAux : Nat -> Nat -> Nat -> Nat
  | 0, _, _ => 0
  | n+1, a, b =>
      let x := a % 2
      let y := b % 2
      (x + y - x*y) + 2 * orBitsAux n (a/2) (b/2)

def or16 (a b : Nat) : Nat := orBitsAux 16 a b

def rot16 (mask r : Nat) : Nat :=
  ((mask * 2^r) % maskLimit) + mask / 2^(16-r)

def addResidue (mask r : Nat) : Nat := or16 mask (rot16 mask r)

def advance (states residues : List Nat) : List Nat :=
  (states.flatMap (fun s => residues.map (addResidue s))).eraseDups

def iterate (n : Nat) (f : List Nat -> List Nat) (x : List Nat) : List Nat :=
  match n with
  | 0 => x
  | k+1 => iterate k f (f x)

def reachable16 (u v w : Nat) : List Nat :=
  let s1 := iterate u (fun s => advance s [1,3,5,7]) [1]
  let s2 := iterate v (fun s => advance s [2,6]) s1
  iterate w (fun s => advance s [4]) s2

def canonical16 (u v w : Nat) : Nat :=
  let s1 := iterate u (fun s => advance s [1]) [1]
  let s2 := iterate v (fun s => advance s [2]) s1
  let s3 := iterate w (fun s => advance s [4]) s2
  s3.headD 0

def popcountAux : Nat -> Nat -> Nat
  | 0, _ => 0
  | n+1, x => x % 2 + popcountAux n (x/2)

def popcount16 (x : Nat) : Nat := popcountAux 16 x

def minPopcount (xs : List Nat) : Nat :=
  (xs.map popcount16).foldl Nat.min 100

def q8Even (v w : Nat) : Nat :=
  if v = 0 then min 4 (w+1) else min 8 (v+1+2*w)

def q16Formula (u v w : Nat) : Nat :=
  if u = 0 then q8Even v w
  else if u = 1 then 2 * q8Even v w
  else if u = 2 then
    if v = 0 then 3 * min 4 (w+1) else min 16 (3+2*v+4*w)
  else min 16 (1+u+2*v+4*w)

def checkQ16 : Bool :=
  (List.range 20).all (fun u =>
    (List.range 12).all (fun v =>
      (List.range 9).all (fun w =>
        minPopcount (reachable16 u v w) == q16Formula u v w)))

def checkCanonical : Bool :=
  (List.range 20).all (fun u =>
    (List.range 12).all (fun v =>
      (List.range 9).all (fun w =>
        popcount16 (canonical16 u v w) == q16Formula u v w)))

theorem q16_table_verified : checkQ16 = true := by decide

theorem q16_bound_sharp : checkCanonical = true := by decide

#print axioms q16_table_verified
#print axioms q16_bound_sharp
