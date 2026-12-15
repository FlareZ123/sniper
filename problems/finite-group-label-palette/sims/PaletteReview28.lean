import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace PaletteReview28

def words (xs : List Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (words xs n).flatMap fun w => xs.map fun x => x::w

def nondecreasing : List Nat → Bool
  | [] => true
  | [_] => true
  | a::b::xs => a <= b && nondecreasing (b::xs)

def codes (n : Nat) : List (List Nat) := (words (List.range 8) n).filter nondecreasing

def cavity (c bit : Nat) : Nat := (c/2 + 2*(c%2)*bit)%4

def feasible (cs bs : List Nat) (parent : Nat) : Bool :=
  (cs.zip bs).all fun (c, x) => cavity c x != (bs.sum+parent+4-x)%4

def output (cs : List Nat) (parent : Nat) : List Nat :=
  (List.range 4).filter fun r => (words [0,1] cs.length).any fun bs =>
    bs.sum%4 == r && feasible cs bs parent

def commonParity (cs : List Nat) : Bool :=
  (output cs 0).any fun r => (output cs 1).any fun s => r%2 == s%2

theorem pair_table : (codes 2).length = 36 ∧ (codes 2).all commonParity = true := by decide

theorem four_table : (codes 4).length = 330 ∧ (codes 4).all commonParity = true := by decide

theorem cubic_unique : (codes 3).length = 120 ∧
    (codes 3).filter (fun cs => (output cs 0).isEmpty) = [[1,2,2]] := by decide

def blockers (cs bs : List Nat) : List Nat :=
  (List.range cs.length).filter fun i =>
    cavity (cs[i]?.getD 0) (bs[i]?.getD 0) == (bs.sum+4-bs[i]?.getD 0)%4

theorem cubic_essential : (List.range 3).all (fun i => [0,1].all (fun x =>
    (words [0,1] 3).any (fun bs => bs[i]?.getD 2 == x && blockers [1,2,2] bs == [i]))) = true := by decide

theorem outgoing_open : output [2,2] 0 = [0] ∧ output [2,2] 1 = [2] := by decide

theorem outgoing_closed : output [1,2] 0 = [1] ∧ output [1,2] 1 = [1] := by decide

-- h=(d-p)/2, l=(k-p)/2, red=sum root boundary bits, e=p*eta.
-- This is the exact parity rearrangement after interior incidence summation.
theorem branch_parity (E h l p red S F C e : Int) :
    (E-h-l-p+S+red+F-C-e)%2=0 ↔
    (h+red-(E+C+S+F-l-p+e))%2=0 := by omega

def testerRoot (a e t : Fin 2) (x : Fin 4) : Nat :=
  (x.val + t.val + 2*((a.val+1+e.val)%2))%4

def testerLeaf (e t : Fin 2) : Nat := (t.val+2*e.val)%4

theorem tester_excludes : ∀ (a e t : Fin 2) (x : Fin 4),
    testerRoot a e t x ≠ testerLeaf e t ↔ x.val ≠ 2*((a.val+1)%2) := by decide

theorem tester_even_forces : ∀ (a e t : Fin 2) (x : Fin 4),
    x.val%2=0 → testerRoot a e t x ≠ testerLeaf e t → x.val=2*a.val := by decide

theorem tester_cover : ∀ (a t0 t1 : Fin 2) (x s : Fin 4), x.val=2*a.val →
    s.val=testerRoot a 0 t0 x ∨ s.val=(5-testerRoot a 0 t0 x)%4 ∨
    s.val=testerRoot a 1 t1 x ∨ s.val=(5-testerRoot a 1 t1 x)%4 := by decide

-- The actual neighbour residue is the cavity value PLUS the shared bit.
-- It cancels without the unnecessary exceptional complement case.
theorem leaf_shift_cancel : ∀ (a delta : Fin 4) (t : Fin 2), delta.val ≠ 0 →
    (a.val+delta.val+t.val)%4 ≠ (a.val+t.val)%4 := by decide

theorem cubic_shift : ∀ (delta : Fin 4) (t : Fin 2), delta.val ≠ 0 →
    ∃ (z0 z1 z2 : Fin 2), z0.val+z1.val+z2.val=1+t.val ∧
    (delta.val+1+t.val)%4 ≠ (3*z0.val)%4 ∧
    (delta.val+1+t.val)%4 ≠ (1+z1.val)%4 ∧
    (delta.val+1+t.val)%4 ≠ (1+z2.val)%4 := by decide

theorem relay_rigid : ∀ (b0 b1 t n : Fin 2),
    (1+b0.val+b1.val+t.val+2*n.val)%4 ≠ (t.val+2*(1-n.val))%4 ↔ b0=b1 := by decide

end PaletteReview28

#print axioms PaletteReview28.pair_table
#print axioms PaletteReview28.four_table
#print axioms PaletteReview28.cubic_unique
#print axioms PaletteReview28.cubic_essential
#print axioms PaletteReview28.outgoing_open
#print axioms PaletteReview28.outgoing_closed
#print axioms PaletteReview28.branch_parity
#print axioms PaletteReview28.tester_excludes
#print axioms PaletteReview28.tester_even_forces
#print axioms PaletteReview28.tester_cover
#print axioms PaletteReview28.leaf_shift_cancel
#print axioms PaletteReview28.cubic_shift
#print axioms PaletteReview28.relay_rigid
