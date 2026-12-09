import Std
namespace C4MultiColor92

structure Table where
  k : Nat
  r : List Nat
  s : List Nat
  u : List Nat
  v : List Nat

def bit (m : Nat) (i : Fin 8) : Bool := (m / 2^i.val) % 2 == 1
def weight (m : Nat) : Nat := (List.finRange 8).countP (bit m)
def idx (a b : Fin 8) : Nat := 8*a.val+b.val

def proper (a b c d : Fin 8) : Prop := a≠b ∧ b≠c ∧ c≠d ∧ d≠a

def legal (w : Table) : Prop :=
  (∀ b d : Fin 8, w.u[idx b d]! < 256 ∧ w.v[idx b d]! < 256 ∧
    weight w.u[idx b d]! ≤ 2 ∧ weight w.v[idx b d]! ≤ 2 ∧
    bit w.u[idx b d]! b = false ∧ bit w.u[idx b d]! d = false ∧
    bit w.v[idx b d]! b = false ∧ bit w.v[idx b d]! d = false) ∧
  (∀ a c : Fin 8, a.val < w.k →
    w.r[idx a c]! < 256 ∧ w.s[idx a c]! < 256 ∧
    weight w.r[idx a c]! = (if a=c then 5 else 4) ∧
    weight w.s[idx a c]! = (if a=c then 5 else 4) ∧
    bit w.r[idx a c]! a = false ∧ bit w.r[idx a c]! c = false ∧
    bit w.s[idx a c]! a = false ∧ bit w.s[idx a c]! c = false)

def wins (w : Table) : Prop :=
  ∀ a b c d : Fin 8, a.val < w.k → proper a b c d →
    bit w.u[idx b d]! a = true ∨ bit w.v[idx b d]! c = true ∨
    bit w.r[idx a c]! b = false ∨ bit w.s[idx a c]! d = false

def total (w : Table) : Nat := (w.u.map weight).sum

def w2 : Table := ⟨2,
 [186,240,178,240,198,156,180,120,184,241,177,240,228,156,180,120],
 [182,180,240,180,106,156,180,106,240,244,240,240,105,153,180,105],
 [0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,3,3,2,3,0,0,1,0,3,3,2,3,0,0,0,0,0,3,2,0,0,0,1,0,3,3,2,3],
 [6,12,10,6,6,6,6,6,12,17,9,17,5,5,20,5,48,17,96,48,96,80,17,96,160,129,33,160,33,129,129,33,160,129,66,160,3,3,132,3,144,129,66,144,3,3,132,3,144,144,10,144,10,3,144,10,48,17,66,48,3,3,20,3]⟩

def w3 : Table := ⟨3,
 [218,156,154,150,170,154,154,58,216,157,153,149,201,153,153,57,216,153,155,225,163,153,153,58],
 [182,240,178,178,166,154,178,58,60,109,225,165,45,29,45,45,184,216,217,209,232,154,154,57],
 [2,0,2,6,4,2,4,4,0,1,0,4,1,1,0,1,0,0,0,0,0,0,0,0,2,1,2,6,5,3,0,5,2,1,2,6,5,3,0,5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,1,2,6,5,3,4,5],
 [12,96,10,6,34,18,6,12,132,5,17,160,132,144,20,20,10,9,10,3,10,10,3,10,132,96,17,160,33,129,6,5,132,96,3,160,33,129,6,12,136,144,144,144,136,144,24,24,24,5,17,17,9,17,9,9,12,96,17,33,33,17,6,12]⟩

def w4 : Table := ⟨4,
 [62,120,58,178,106,154,58,58,60,124,57,180,77,156,60,60,58,120,59,178,43,154,58,58,54,116,99,182,39,150,54,54],
 [158,120,58,114,46,154,58,58,172,109,57,101,45,141,45,45,210,201,217,209,195,209,177,113,198,197,210,214,198,71,166,102],
 [0,0,0,0,0,0,0,0,4,9,8,1,5,1,12,12,2,8,10,2,0,2,8,8,6,1,2,3,5,3,4,4,6,9,10,3,5,3,12,12,6,9,10,3,5,3,12,12,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
 [20,20,18,20,6,20,20,20,36,17,17,5,12,192,9,33,34,9,3,3,9,192,10,33,6,17,17,6,5,192,3,33,34,5,3,6,12,192,10,33,6,17,17,6,12,192,10,3,18,20,18,18,6,18,6,6,40,40,40,33,40,9,40,40]⟩

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem two_legal : legal w2 := by unfold legal; decide
theorem three_legal : legal w3 := by unfold legal; decide
theorem four_legal : legal w4 := by unfold legal; decide

theorem two_wins : wins w2 := by unfold wins proper; decide
theorem three_wins : wins w3 := by unfold wins proper; decide
theorem four_wins : wins w4 := by unfold wins proper; decide

theorem totals : total w2 = 28 ∧ total w3 = 47 ∧ total w4 = 64 := by decide

#print axioms two_legal
#print axioms three_legal
#print axioms four_legal
#print axioms two_wins
#print axioms three_wins
#print axioms four_wins
#print axioms totals
end C4MultiColor92
