import Std

namespace Cheeger98Director

-- Ten true-twin classes: a 14-clique hub, then three 7+1+20 petals.
def cap (i : Fin 10) : Nat := if i.val = 0 then 14 else
  match (i.val-1)%3 with | 0 => 7 | 1 => 1 | _ => 20

def count (m : BitVec 10) (i : Fin 10) : Nat := if m.getLsbD i.val then cap i else 0

def cross (s t a b : Nat) : Nat := a*(t-b)+b*(s-a)

def cut (u a b c d e f g h i : Nat) : Nat :=
  u*(14-u) + (a+b+c)*(28-(a+b+c)) + (d+e+f)*(28-(d+e+f)) + (g+h+i)*(28-(g+h+i)) +
  cross 7 7 a d + cross 7 7 a g + cross 7 7 d g +
  cross 14 8 u (a+b) + cross 14 8 u (d+e) + cross 14 8 u (g+h)

def size (v : Fin 10 → Nat) : Nat := v 0+v 1+v 2+v 3+v 4+v 5+v 6+v 7+v 8+v 9

def cutV (v : Fin 10 → Nat) : Nat := cut (v 0) (v 1) (v 2) (v 3) (v 4) (v 5) (v 6) (v 7) (v 8) (v 9)

def good (v : Fin 10 → Nat) : Bool :=
  decide (size v ≤ 49 → 15*size v ≤ 2*cutV v ∧ 23*v 0 ≤ cutV v)

-- All corners, and all boundary points with one noncorner class.
def corner (m : BitVec 10) : Bool := good (count m)

def boundary (m : BitVec 10) (j : Fin 10) : Bool :=
  let q := size (count m)
  let r := 49-q
  if q ≤ 49 ∧ count m j = 0 ∧ r ≤ cap j then
    good (fun i => if i=j then r else count m i)
  else true

-- Use finite blocks to keep kernel reduction memory bounded.
def checkBlock (hi : Fin 32) : Bool :=
  (List.range 32).all fun lo =>
    let m : BitVec 10 := BitVec.ofNat 10 (32*hi.val+lo)
    corner m && (List.finRange 10).all (boundary m)

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem block_checks : ∀ hi : Fin 32, checkBlock hi = true := by decide

theorem all_boundaries (m : BitVec 10) : corner m = true ∧ ∀ j : Fin 10, boundary m j = true := by
  have hlt : m.toNat < 1024 := m.toFin.isLt
  let hi : Fin 32 := ⟨m.toNat/32, by omega⟩
  let lo := m.toNat%32
  have hlo : lo ∈ List.range 32 := List.mem_range.mpr (Nat.mod_lt _ (by decide))
  have he : BitVec.ofNat 10 (32*hi.val+lo) = m := by
    apply BitVec.eq_of_toNat_eq
    rw [BitVec.toNat_ofNat]
    have hd := Nat.div_add_mod m.toNat 32
    dsimp [hi,lo]
    rw [hd]
    exact Nat.mod_eq_of_lt hlt
  have hb := List.all_eq_true.mp (block_checks hi) lo hlo
  rw [he] at hb
  obtain ⟨hc,hd⟩ := (Bool.and_eq_true _ _).mp hb
  exact ⟨hc,fun j => List.all_eq_true.mp hd j (List.mem_finRange j)⟩

-- These are concrete equality / tight-set witnesses.
theorem petal_ratio : cut 0 7 1 20 0 0 0 0 0 0 = 210 := by decide
theorem tight1 : cut 14 7 1 20 0 0 0 0 0 0 = 322 := by decide
theorem tight2 : cut 14 0 0 0 7 1 20 0 0 0 = 322 := by decide
theorem tight3 : cut 14 0 0 0 0 0 0 7 1 20 = 322 := by decide
theorem strict_improvement : 322*2*105 = 92*(49*15) ∧ 92*10 < 9*105 := by decide

#print axioms block_checks
#print axioms all_boundaries
#print axioms petal_ratio
#print axioms tight1
#print axioms tight2
#print axioms tight3
#print axioms strict_improvement
end Cheeger98Director
