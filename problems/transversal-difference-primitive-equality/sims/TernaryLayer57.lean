import Std

namespace TernaryLayer57

-- The literal group (Z/9)^2 x Z/3, encoded in base 9,9,3.
def code (x y z : Nat) : Nat := (x % 9) * 27 + (y % 9) * 3 + z % 3
def gx (a : Nat) : Nat := a / 27 % 9
def gy (a : Nat) : Nat := a / 3 % 9
def gz (a : Nat) : Nat := a % 3
def add (a b : Nat) : Nat := code (gx a + gx b) (gy a + gy b) (gz a + gz b)
def sub (a b : Nat) : Nat := code (gx a + 9 - gx b) (gy a + 9 - gy b) (gz a + 3 - gz b)

-- Two exact layer templates. t=false means bump (1,1,2), true (1,2,2).
def bump (t : Bool) (i j : Nat) : Nat :=
  if i = 1 then (if j < (if t then 1 else 2) then 1 else 2) else 0
def shape (t : Bool) : List Nat :=
  (List.range 3).flatMap fun i => (List.range 3).map fun j => code i j (bump t i j)
def diff (a b : Bool) : List Nat :=
  ((shape a).flatMap fun x => (shape b).map fun y => sub x y).eraseDups

-- Three-bit fibre masks, indexed by horizontal displacement plus (2,2).
def tab (a b : Bool) : Array Nat :=
  if a == b then #[1,1,1,1,1, 2,6,6,6,4, 5,5,1,3,3, 2,6,6,6,4, 1,1,1,1,1]
  else if a then #[1,1,1,1,1, 2,6,6,4,4, 5,1,3,3,3, 2,6,6,4,4, 1,1,1,1,1]
  else #[1,1,1,1,1, 2,2,6,6,4, 5,5,5,1,3, 2,2,6,6,4, 1,1,1,1,1]

def cell (a b : Bool) (i j : Nat) : Nat :=
  if i < 5 && j < 5 then (tab a b)[i*5+j]! else 0

def pop3 (n : Nat) : Nat := (n.testBit 0).toNat + (n.testBit 1).toNat + (n.testBit 2).toNat
def rot3 (n z : Nat) : Nat := ((n <<< z) ||| (n >>> (3-z))) &&& 7

def lookup (a b : Bool) (x y z : Nat) : Bool :=
  (cell a b ((x+2)%9) ((y+2)%9)).testBit z

-- This checks literal membership in the difference of the nine actual points.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem table_exact : ∀ (a b : Bool) (x y : Fin 9) (z : Fin 3),
    lookup a b x.val y.val z.val = (diff a b).contains (code x.val y.val z.val) := by decide

-- Intersection count: only the 25 base horizontal cells can contribute.
def overlap (a b c : Bool) (x y z : Nat) : Nat :=
  (List.range 5).foldl (fun s i => s + (List.range 5).foldl
    (fun s' j => s' + pop3 (cell a a i j &&& rot3 (cell b c ((i+9-x)%9) ((j+9-y)%9)) z)) 0) 0

def card (a b : Bool) : Nat := (tab a b).foldl (fun s m => s+pop3 m) 0
def pairCount (a b c : Bool) (x y z : Nat) : Nat := card a a + card b c - overlap a b c x y z

-- Local curl after singleton positions are fixed. The signs are +/-1.
def sign (b : Bool) : Nat := if b then 1 else 2
def av (a b c : Bool) (j : Nat) : Nat := sign (if j = 0 then a else if j = 1 then b else c)
def tv (t u v j : Nat) : Nat := if j = 0 then t else if j = 1 then u else v

def localMixed (a b c : Bool) (t u v : Nat) : List Nat :=
  ((List.range 3).flatMap fun i => (List.range 3).map fun j =>
    let z := tv t u v j
    let h := if i = 0 then (z + av a b c ((j+1)%3))%3
      else if i = 1 then (z + 3 - av a b c j)%3 else z
    code (if i = 2 then 2 else 0) (if j = 2 then 2 else 0) h).eraseDups

def localV (a b c : Bool) (t u v : Nat) : List Nat :=
  ((List.range 3).flatMap fun i => (List.range 3).map fun j =>
    let z := tv t u v j
    let h := if i = 1 then (z + av a b c ((j+1)%3) + 3 - av a b c j)%3 else z
    code 0 (if j = 2 then 2 else 0) h).eraseDups

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem local_classification : ∀ (a b c : Bool) (t u v : Fin 3),
    (t.val+u.val+v.val)%3 = 0 → (localMixed a b c t.val u.val v.val).length ≤ 5 →
    t = u ∧ u = v ∧ a ≠ c ∧ (localMixed a b c t.val u.val v.val).length = 5 ∧
    (localV a b c t.val u.val v.val).length = 4 := by decide

def canonicalMixed (a b : Bool) (t : Nat) := localMixed (!a) b a t t t

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem local_compatibility : ∀ (a b c d : Bool) (t u : Fin 3),
    ((canonicalMixed a b t.val ++ canonicalMixed c d u.val).eraseDups).length ≤ 5 →
    t = u ∧ a = c := by decide

-- The three-bit rotation is exactly cyclic translation in the third coordinate.
theorem rot_exact : ∀ (m : Fin 8) (z k : Fin 3),
    (rot3 m.val z.val).testBit k.val = m.val.testBit ((k.val+3-z.val)%3) := by decide

theorem cards_exact : ∀ (a b : Bool), card a b = (diff a b).length := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem pair_row0 : ∀ (b c : Bool) (y : Fin 9) (z : Fin 2),
    47 ≤ pairCount false b c 0 y.val (z.val + 1) := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem pair_row1 : ∀ (b c : Bool) (y : Fin 9) (z : Fin 2),
    47 ≤ pairCount false b c 1 y.val (z.val + 1) := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem pair_row2 : ∀ (b c : Bool) (y : Fin 9) (z : Fin 2),
    47 ≤ pairCount false b c 2 y.val (z.val + 1) := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem pair_row3 : ∀ (b c : Bool) (y : Fin 9) (z : Fin 2),
    47 ≤ pairCount false b c 3 y.val (z.val + 1) := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem pair_row4 : ∀ (b c : Bool) (y : Fin 9) (z : Fin 2),
    47 ≤ pairCount false b c 4 y.val (z.val + 1) := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem pair_row5 : ∀ (b c : Bool) (y : Fin 9) (z : Fin 2),
    47 ≤ pairCount false b c 5 y.val (z.val + 1) := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem pair_row6 : ∀ (b c : Bool) (y : Fin 9) (z : Fin 2),
    47 ≤ pairCount false b c 6 y.val (z.val + 1) := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem pair_row7 : ∀ (b c : Bool) (y : Fin 9) (z : Fin 2),
    47 ≤ pairCount false b c 7 y.val (z.val + 1) := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem pair_row8 : ∀ (b c : Bool) (y : Fin 9) (z : Fin 2),
    47 ≤ pairCount false b c 8 y.val (z.val + 1) := by decide

theorem pair_lower (a b c : Bool) (x y : Fin 9) (z : Fin 2) :
    47 ≤ pairCount a b c x.val y.val (z.val+1) := by
  have hx : x.val = 0 ∨ x.val = 1 ∨ x.val = 2 ∨ x.val = 3 ∨ x.val = 4 ∨
    x.val = 5 ∨ x.val = 6 ∨ x.val = 7 ∨ x.val = 8 := by omega
  have H : ∀ (i j k : Nat) (b c : Bool), pairCount a b c i j k = pairCount false b c i j k := by
    intro i j k b c
    cases a <;> rfl
  rw [H]
  rcases hx with h|h|h|h|h|h|h|h|h <;> rw [h]
  · exact pair_row0 b c y z
  · exact pair_row1 b c y z
  · exact pair_row2 b c y z
  · exact pair_row3 b c y z
  · exact pair_row4 b c y z
  · exact pair_row5 b c y z
  · exact pair_row6 b c y z
  · exact pair_row7 b c y z
  · exact pair_row8 b c y z

#print axioms table_exact
#print axioms local_classification
#print axioms local_compatibility
#print axioms rot_exact
#print axioms cards_exact
#print axioms pair_lower
end TernaryLayer57
