import Std
namespace BookCore46

-- A proper d-tuple means all entries are distinct.
def proper (xs : List Nat) : Bool := xs.Nodup

def deleteAt (xs : List Nat) (i : Nat) := xs.take i ++ xs.drop (i+1)
def projections (d : Nat) (P : List (List Nat)) :=
  ((List.range d).map fun i => (P.map fun t => deleteAt t i).eraseDups.length).sum
def support (P : List (List Nat)) := P.flatten.eraseDups.length

def box : List (List Nat) → List (List Nat)
  | [] => [[]]
  | x::xs => x.flatMap fun a => (box xs).map fun t => a::t

def colors (i d : Nat) := (List.range d).map fun x => i*d+x

def cube4 := box ((List.range 4).map fun i => colors i 4)
-- Extra last-coordinate color 3 is absent in this 33-triple face.
def face3 := (box [[0,1,2],[4,5,6],[8,9,10,11]]).filter fun t =>
  t.head! ≠ 0 || t.getLast! ≠ 11

def witness4 := cube4 ++ (face3.map fun t => t ++ [3])

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem witness4_exact : witness4.length = 289 ∧ projections 4 witness4 = 288 ∧ support witness4 = 16 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem witness4_nodup : witness4.Nodup := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem witness4_proper : witness4.all proper = true := by decide

-- Recursive ordinary cardinal/projection witness, with each coordinate
-- having its own numerical alphabet (properization is a separate argument).
def ordinary : Nat → List (List Nat)
  | 0 => [[]]
  | 1 => [[0],[1]]
  | d+2 => box (List.replicate (d+2) (List.range (d+2))) ++
      (ordinary (d+1)).map (fun t => t ++ [d+2])

theorem ordinary3 : (ordinary 3).length = 33 ∧ projections 3 (ordinary 3) = 32 := by decide

-- Arithmetic connection between a cube and the support of large slices.
theorem cube_slice_external (e extra : Nat) (he : 62 ≤ e) (hx : extra ≤ 2)
    (inside : e ≤ 48 + extra) : False := by omega

theorem budget_exact_cube (n64 slack bad : Nat) (h : slack < n64)
    (hbad : bad ≤ slack) : bad < n64 := by omega

theorem support_lower_cost (e s : Nat) (he : 289 ≤ e) (hs : 16 ≤ s) : 305 ≤ e+s := by omega

theorem exact_289 (e s : Nat) (he : 289 ≤ e) (hs : 16 ≤ s) (hcost : e+s ≤ 305) : e=289 ∧ s=16 := by omega

-- Rectangular pair support capacity for the 3-dimensional cube equality case.
theorem box64_sides (a b c : Nat) (hab : a*b = 16) (hac : a*c = 16)
    (hbc : b*c = 16) : a=4 ∧ b=4 ∧ c=4 := by
  have ha0 : a ≠ 0 := by intro h; simp [h] at hab
  have hb0 : b ≠ 0 := by intro h; simp [h] at hab
  have hbc' : b=c := Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero ha0) (hab.trans hac.symm)
  have hac' : a=c := Nat.eq_of_mul_eq_mul_right (Nat.pos_of_ne_zero hb0) (by rw [Nat.mul_comm c b]; exact hab.trans hbc.symm)
  have hab' : b=a := hbc'.trans hac'.symm
  have hsq : a*a=16 := by simpa [hab'] using hab
  have ha : a ≤ 16 := by
    have h := Nat.le_mul_of_pos_right a (Nat.pos_of_ne_zero ha0)
    omega
  have small : ∀ a : Fin 17, a.val*a.val=16 → a.val=4 := by decide
  have hf : a=4 := small ⟨a,by omega⟩ hsq
  omega

#print axioms witness4_exact
#print axioms witness4_nodup
#print axioms witness4_proper
#print axioms ordinary3
#print axioms cube_slice_external
#print axioms budget_exact_cube
#print axioms support_lower_cost
#print axioms exact_289
#print axioms box64_sides
end BookCore46
