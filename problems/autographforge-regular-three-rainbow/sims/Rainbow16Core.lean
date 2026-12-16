import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace Rainbow16

-- The literal bipartite graph: 16 residues and two centers on each shore.
abbrev Shore := Fin 18
abbrev Mask := BitVec 18
def shifts : List Nat := [2,4,5,9,11,13,14]
def lr (i j : Shore) : Bool :=
  if i.val < 16 then
    if j.val < 16 then shifts.contains ((j.val + 16 - i.val) % 16)
    else j.val = 16 + i.val / 8
  else if j.val < 16 then i.val = 16 + j.val / 8
  else false

def neigh (right : Bool) (i : Shore) : Mask :=
  (List.finRange 18).foldl (fun m j =>
    if (if right then lr j i else lr i j) then m ||| (1 <<< j.val) else m) 0

def pop (m : Mask) : Nat := m.cpop.toNat

theorem neigh_bit : ∀ (right : Bool) (i j : Shore),
    (neigh right i).getLsbD j.val = (if right then lr j i else lr i j) := by decide

theorem degree8 : ∀ (right : Bool) (i : Shore), pop (neigh right i) = 8 := by decide

theorem twinfree : ∀ (right : Bool) (i j : Shore), i ≠ j → neigh right i ≠ neigh right j := by decide

def centersMask : Mask := (1 <<< 16) ||| (1 <<< 17)

theorem centers_efficient : ∀ (right : Bool) (i : Shore),
    pop (neigh right i &&& centersMask) = (if i.val < 16 then 1 else 0) := by decide

def pairMask (i j : Shore) : Mask := (1 <<< i.val) ||| (1 <<< j.val)
def missing (right : Bool) (i j : Shore) : Mask := ~~~ (neigh right i ||| neigh right j)

def pairData (right : Bool) : List (Mask × Mask) :=
  (List.finRange 18).flatMap (fun i => (List.finRange 18).filterMap (fun j =>
    if i.val < j.val then some (pairMask i j, missing right i j) else none))

def check2 (right : Bool) : Bool :=
  let ps := pairData right
  ps.all (fun a => ps.all (fun b => a.1 &&& b.1 != 0 || pop (a.2 ||| b.2) >= 6))

def check3 (right : Bool) : Bool :=
  let ps := (pairData right).filter (fun a => pop a.2 <= 7)
  ps.all (fun a => ps.all (fun b =>
    if a.1 &&& b.1 != 0 || pop (a.2 ||| b.2) >= 8 then true
    else ps.all (fun c => ((a.1 ||| b.1) &&& c.1 != 0) || pop (a.2 ||| b.2 ||| c.2) >= 8)))

theorem pairData_card : ∀ right : Bool, (pairData right).length = 153 := by decide


-- Literal graph colorings on 36 vertices, ordered L then R.
abbrev V := Fin 36
def adj (u v : V) : Bool :=
  if u.val < 18 then
    if v.val < 18 then false else lr (Fin.ofNat 18 u.val) (Fin.ofNat 18 v.val)
  else if v.val < 18 then lr (Fin.ofNat 18 v.val) (Fin.ofNat 18 u.val) else false

def rainbow (classes : List (List V)) : Bool :=
  let chosen := classes.flatten
  (chosen.eraseDups.length == chosen.length) &&
  (List.finRange 36).all (fun v => chosen.contains v || classes.all (fun c => c.any (adj v)))

theorem symmetry : ∀ u v : V, adj u v = adj v u := by decide
theorem loopless : ∀ v : V, adj v v = false := by decide
theorem actual_degree : ∀ v : V, ((List.finRange 36).filter (adj v)).length = 8 := by decide

def colors2 : List (List V) := [[6,12,24,30],[0,5,13,20,31,32]]
def colors3 : List (List V) := [[3,8,18,29],[4,10,22,27,28],[1,12,15,20,33]]

theorem literal_upper2 : rainbow colors2 = true ∧ colors2.flatten.length = 10 := by decide
theorem literal_upper3 : rainbow colors3 = true ∧ colors3.flatten.length = 14 := by decide

-- Rank arithmetic: u=8-rank; the mandatory nonzero orthogonal subspace
-- contributes 2^u-1 points but only u independent directions.
theorem rank_bound_fin : ∀ r : Fin 9, 8-r.val ≤ r.val →
    7 ≤ 2^(8-r.val)-1 + (r.val-(8-r.val)) := by decide

theorem symplectic_dom_bound (r w : Nat) (hr : r ≤ 8)
    (hu : 8-r ≤ r) (hc : 2^(8-r)-1 + (r-(8-r)) ≤ w) : 7 ≤ w := by
  have h := rank_bound_fin ⟨r, by omega⟩ hu
  change 7 ≤ 2^(8-r)-1 + (r-(8-r)) at h
  omega

def absent (a : Nat) : Nat := 2^(8-a)-1

theorem deficit7_fin : ∀ a b c : Fin 8,
    a.val+b.val+c.val=7 → 157 ≤ absent a.val+absent b.val+absent c.val := by decide

theorem deficit8_fin : ∀ a b c : Fin 9,
    a.val+b.val+c.val=8 → 125 ≤ absent a.val+absent b.val+absent c.val := by decide

theorem deficit7 (a b c : Nat) (h : a+b+c=7) :
    157 ≤ absent a+absent b+absent c := by
  exact deficit7_fin ⟨a,by omega⟩ ⟨b,by omega⟩ ⟨c,by omega⟩ h

theorem deficit8 (a b c : Nat) (h : a+b+c=8) :
    125 ≤ absent a+absent b+absent c := by
  exact deficit8_fin ⟨a,by omega⟩ ⟨b,by omega⟩ ⟨c,by omega⟩ h

theorem lift_gap (a b c w z total : Nat) (hw : 7 ≤ w) (hs : a+b+c=w)
    (hd : absent a+absent b+absent c ≤ z+3*w)
    (ht : z+130*w ≤ total) : 1046 ≤ total := by
  by_cases h7 : w=7
  · have h := deficit7 a b c (by omega)
    omega
  by_cases h8 : w=8
  · have h := deficit8 a b c (by omega)
    omega
  omega

theorem lift_r2_lower (w : Nat) (h : 2*(33660-w) ≤ 130*w) : 510 ≤ w := by omega

theorem lift_numbers : 33660 = 132*255 ∧ 2*510 < 1046 := by decide

#print axioms neigh_bit
#print axioms degree8
#print axioms twinfree
#print axioms centers_efficient
#print axioms pairData_card
#print axioms symmetry
#print axioms loopless
#print axioms actual_degree
#print axioms literal_upper2
#print axioms literal_upper3
#print axioms symplectic_dom_bound
#print axioms deficit7
#print axioms deficit8
#print axioms lift_gap
#print axioms lift_r2_lower
#print axioms lift_numbers
end Rainbow16
