import Std

namespace HodgeCompact117
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Sheet := Fin 8
abbrev Unit8 := Fin 4

def mulVal (u : Unit8) : Nat := 2*u.val+1
def twist (u : Unit8) : Nat := if u.val = 1 || u.val = 2 then 4 else 0
def act (side : Bool) (u : Unit8) (b i : Sheet) : Sheet :=
  Fin.ofNat 8 (mulVal u*i.val + b.val + (if side then twist u else 0))
def invB (u : Unit8) (b : Sheet) : Sheet := Fin.ofNat 8 (8 - (mulVal u*b.val)%8)
def fixCount (side : Bool) (u : Unit8) (b : Sheet) : Nat :=
  ((List.finRange 8).filter (fun i => act side u b i == i)).length

theorem equal_characters : ∀ (u : Unit8) (b : Sheet), fixCount false u b = fixCount true u b := by decide

def partH (i : Sheet) : Fin 4 := #[0,1,2,1,3,1,2,1][i.val]!
def partK (i : Sheet) : Fin 4 := #[0,1,2,3,0,3,2,1][i.val]!
def part (side : Bool) (i : Sheet) : Fin 4 := if side then partK i else partH i
def orb (side : Bool) (i : Sheet) : List Sheet := (List.finRange 4).map (fun u => act side u 0 i)
theorem exact_orbits : ∀ (side : Bool) (i j : Sheet), j ∈ orb side i ↔ part side i = part side j := by decide

def v (i : Sheet) : Int := #[1,1,0,-1,1,-1,0,1][i.val]!
def z (i : Sheet) : Int := #[2,1,0,-1,2,-1,0,1][i.val]!
def sub (i j : Sheet) : Sheet := Fin.ofNat 8 (i.val+8-j.val)
theorem alternative_intertwiner : ∀ (u : Unit8) (b i j : Sheet),
    v (sub i (act false u b j)) = v (sub (act true u (invB u b) i) j) := by decide

def conv (i j : Sheet) : Int := (List.finRange 8).foldl (fun s k => s+v (sub i k)*z (sub k j)) 0
theorem alternative_inverse : ∀ (i j : Sheet), conv i j = if i=j then 8 else 0 := by decide

-- Symbols t,T,r,R,s,S,x,X respectively. r and s are involutions on sheets.
inductive Letter where | t | T | r | R | s | S | x | X deriving DecidableEq, BEq
open Letter

def step (side : Bool) (a : Letter) (i : Sheet) : Sheet := match a with
  | t => Fin.ofNat 8 (i.val+1)
  | T => Fin.ofNat 8 (i.val+7)
  | r | R => act side 1 0 i
  | s | S => act side 2 0 i
  | x | X => i

def rels : List (List Letter) := [[x,x],[r,x,R,X],[s,x,S,X],[x,t,t,x,t,t,x,t,t,x,T,T,T,T,T,T]]

def endpoint (side : Bool) (i : Sheet) (w : List Letter) : Sheet := w.foldl (fun j a => step side a j) i

theorem relators_close : ∀ (side : Bool) (i : Sheet), rels.all (fun w => endpoint side i w == i) = true := by decide

def affineRels : List (List Letter) := [[t,t,t,t,t,t,t,t],[r,r],[s,s],[r,s,R,S],[r,t,R,T,T,T],[s,t,S,t,t,t]]
theorem affine_relators_close : ∀ (side : Bool) (i : Sheet), affineRels.all (fun w => endpoint side i w == i) = true := by decide

def bit (a : Nat) (i : Sheet) : Bool := ((a / 2^i.val)%2) == 1

def eval (side : Bool) (a : Nat) (i : Sheet) (w : List Letter) : Bool :=
  (w.foldl (fun (j,p) l => (step side l j, if l == x || l == X then p != bit a j else p)) (i,false)).2

def valid (side : Bool) (a : Nat) : Bool :=
  (List.finRange 8).all (fun i => rels.all (fun w => !(eval side a i w)))

def nSolutions (side : Bool) : Nat := ((List.range 256).filter (valid side)).length

theorem compact_H_dual_count : nSolutions false = 8 := by decide
theorem compact_K_dual_count : nSolutions true = 16 := by decide

def parityRow (side : Bool) (i : Sheet) (j : Fin 4) : Nat :=
  (([0,2,4,6].filter (fun (d : Nat) => part side (Fin.ofNat 8 (i.val+d)) == j)).length)%2

theorem compact_last_rows_H : ∀ (i : Sheet) (j : Fin 4), parityRow false i j =
  (if i.val%2=0 && (j.val=0 || j.val=3) then 1 else 0) := by decide

theorem compact_last_rows_K : ∀ (i : Sheet) (j : Fin 4), parityRow true i j = 0 := by decide

def orbitParity (side : Bool) (j : Fin 4) : Nat :=
  ((List.finRange 8).filter (fun i => part side i == j)).length%2

theorem original_H_diagonal : ∀ j : Fin 4, orbitParity false j = (if j.val=0 || j.val=3 then 1 else 0) := by decide
theorem original_K_diagonal : ∀ j : Fin 4, orbitParity true j = 0 := by decide

#print axioms equal_characters
#print axioms exact_orbits
#print axioms alternative_intertwiner
#print axioms alternative_inverse
#print axioms relators_close
#print axioms affine_relators_close
#print axioms compact_H_dual_count
#print axioms compact_K_dual_count
#print axioms compact_last_rows_H
#print axioms compact_last_rows_K
#print axioms original_H_diagonal
#print axioms original_K_diagonal
end HodgeCompact117
