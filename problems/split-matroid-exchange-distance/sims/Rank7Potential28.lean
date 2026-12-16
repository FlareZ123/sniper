import Std

namespace Rank7Potential28
set_option maxHeartbeats 0
set_option maxRecDepth 10000
abbrev State := Nat → Nat
-- Row bitsets on six moving labels and a single private filler (label 6).
def color (a : Nat) : Nat := if a<6 then a%3 else 1
def labels (p : Nat) : List Nat := (List.range 7).filter (fun a => p.testBit a)
def validRow (i p : Nat) : Bool :=
  (labels p).length == (if i=0 then 4 else 3) &&
  ((labels p).filter (fun a => color a == (i+1)%3)).length <= (if i=0 then 1 else 0)
def masks (i : Nat) : List Nat := (List.range 128).filter (validRow i)

def weight (i p : Nat) : Nat :=
  if i=0 then (if p=57 then 2 else if [15,29,43,45,46,53,60,77,105].contains p then 1 else 0)
  else if i=1 then (if p=26 then 1 else 0)
  else if i=2 then (if p=52 then 1 else 0)
  else if i=3 then (if p=41 then 2 else if [13,44].contains p then 1 else 0)
  else if i=4 then (if [19,25,26].contains p then 1 else 0)
  else if i=5 then (if [38,50,52].contains p then 1 else 0)
  else 0

def change (p a b : Nat) : Nat := Nat.xor p (2^a+2^b)
def permitted (i j p q a b : Nat) : Bool :=
  !(p.testBit 6 && q.testBit 6) && p.testBit a && !q.testBit a && q.testBit b && !p.testBit b &&
  validRow i (change p a b) && validRow j (change q a b)
def checkPair (i j : Nat) : Bool :=
  (masks i).all fun p => (masks j).all fun q => (labels p).all fun a => (labels q).all fun b =>
    if permitted i j p q a b then
      weight i p + weight j q <= weight i (change p a b) + weight j (change q a b) + 1
    else true

-- All 15 row pairs, all locally feasible masks and all actual label swaps.
-- The certificate checks every possible local move, not just reachable ones.
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pair01 : checkPair 0 1 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pair02 : checkPair 0 2 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pair03 : checkPair 0 3 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pair04 : checkPair 0 4 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pair05 : checkPair 0 5 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pair12 : checkPair 1 2 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pair13 : checkPair 1 3 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pair14 : checkPair 1 4 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pair15 : checkPair 1 5 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pair23 : checkPair 2 3 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pair24 : checkPair 2 4 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pair25 : checkPair 2 5 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pair34 : checkPair 3 4 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pair35 : checkPair 3 5 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pair45 : checkPair 4 5 = true := by decide

theorem pair_certificate {i j : Nat} (hij : i<j) (hj : j<6) : checkPair i j = true := by
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
  have hj' : j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 := by omega
  rcases hi with rfl|rfl|rfl|rfl|rfl
  · rcases hj' with rfl|rfl|rfl|rfl|rfl
    · exact pair01
    · exact pair02
    · exact pair03
    · exact pair04
    · exact pair05
  · rcases hj' with rfl|rfl|rfl|rfl|rfl
    · omega
    · exact pair12
    · exact pair13
    · exact pair14
    · exact pair15
  · rcases hj' with rfl|rfl|rfl|rfl|rfl
    · omega
    · omega
    · exact pair23
    · exact pair24
    · exact pair25
  · rcases hj' with rfl|rfl|rfl|rfl|rfl
    · omega
    · omega
    · omega
    · exact pair34
    · exact pair35
  · rcases hj' with rfl|rfl|rfl|rfl|rfl
    · omega
    · omega
    · omega
    · omega
    · exact pair45

theorem local_bound {i j p q a b : Nat} (hij : i<j) (hj : j<6)
    (hp : p<128) (hq : q<128) (hvp : validRow i p = true) (hvq : validRow j q = true)
    (ha : a<7) (hb : b<7) (hl : permitted i j p q a b = true) :
    weight i p + weight j q ≤ weight i (change p a b) + weight j (change q a b) + 1 := by
  have h := pair_certificate hij hj
  unfold checkPair at h
  have mp : p ∈ masks i := List.mem_filter.mpr ⟨List.mem_range.mpr hp,hvp⟩
  have mq : q ∈ masks j := List.mem_filter.mpr ⟨List.mem_range.mpr hq,hvq⟩
  have hbits : p.testBit a = true ∧ q.testBit b = true := by
    simp [permitted,Bool.and_eq_true] at hl
    exact ⟨hl.1.1.1.1.1.2,hl.1.1.1.2⟩
  have ma : a ∈ labels p := List.mem_filter.mpr ⟨List.mem_range.mpr ha,hbits.1⟩
  have mb : b ∈ labels q := List.mem_filter.mpr ⟨List.mem_range.mpr hb,hbits.2⟩
  have h' := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp h p mp) q mq) a ma) b mb
  simpa [hl] using h'

def update (s : State) (i j a b : Nat) : State := fun k =>
  if k=i then change (s i) a b else if k=j then change (s j) a b else s k

def Step (s t : State) : Prop := ∃ i j a b, i<j ∧ j<6 ∧ a<7 ∧ b<7 ∧
  s i<128 ∧ s j<128 ∧ validRow i (s i)=true ∧ validRow j (s j)=true ∧
  permitted i j (s i) (s j) a b=true ∧ t=update s i j a b

def potential (s : State) : Nat := weight 0 (s 0)+weight 1 (s 1)+weight 2 (s 2)+
  weight 3 (s 3)+weight 4 (s 4)+weight 5 (s 5)

theorem step_bound {s t : State} (h : Step s t) : potential s ≤ potential t+1 := by
  obtain ⟨i,j,a,b,hij,hj,ha,hb,hp,hq,hvp,hvq,hl,rfl⟩ := h
  have hloc := local_bound hij hj hp hq hvp hvq ha hb hl
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
  have hj' : j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 := by omega
  rcases hi with rfl|rfl|rfl|rfl|rfl
  · rcases hj' with rfl|rfl|rfl|rfl|rfl
    · simp only [potential,update,ite_true,ite_false,Nat.reduceEqDiff]; omega
    · simp only [potential,update,ite_true,ite_false,Nat.reduceEqDiff]; omega
    · simp only [potential,update,ite_true,ite_false,Nat.reduceEqDiff]; omega
    · simp only [potential,update,ite_true,ite_false,Nat.reduceEqDiff]; omega
    · simp only [potential,update,ite_true,ite_false,Nat.reduceEqDiff]; omega
  · rcases hj' with rfl|rfl|rfl|rfl|rfl
    · omega
    · simp only [potential,update,ite_true,ite_false,Nat.reduceEqDiff]; omega
    · simp only [potential,update,ite_true,ite_false,Nat.reduceEqDiff]; omega
    · simp only [potential,update,ite_true,ite_false,Nat.reduceEqDiff]; omega
    · simp only [potential,update,ite_true,ite_false,Nat.reduceEqDiff]; omega
  · rcases hj' with rfl|rfl|rfl|rfl|rfl
    · omega
    · omega
    · simp only [potential,update,ite_true,ite_false,Nat.reduceEqDiff]; omega
    · simp only [potential,update,ite_true,ite_false,Nat.reduceEqDiff]; omega
    · simp only [potential,update,ite_true,ite_false,Nat.reduceEqDiff]; omega
  · rcases hj' with rfl|rfl|rfl|rfl|rfl
    · omega
    · omega
    · omega
    · simp only [potential,update,ite_true,ite_false,Nat.reduceEqDiff]; omega
    · simp only [potential,update,ite_true,ite_false,Nat.reduceEqDiff]; omega
  · rcases hj' with rfl|rfl|rfl|rfl|rfl
    · omega
    · omega
    · omega
    · omega
    · simp only [potential,update,ite_true,ite_false,Nat.reduceEqDiff]; omega

inductive Walk : Nat → State → State → Prop where
| nil (s : State) : Walk 0 s s
| snoc {n s t v} : Walk n s t → Step t v → Walk (n+1) s v

theorem walk_bound {n : Nat} {s t : State} (p : Walk n s t) : potential s ≤ potential t+n := by
  induction p with
  | nil s => simp
  | snoc _ h ih => have h' := step_bound h; omega

def X : State := fun i => [77,26,52,41,19,38].getD i 0
def Y : State := fun i => [108,25,50,37,11,22].getD i 0

theorem endpoints : potential X=7 ∧ potential Y=0 := by decide

theorem no_path_six {n : Nat} (hn : n≤6) : ¬Walk n X Y := by
  intro p
  have hb := walk_bound p
  have hx := endpoints.1
  have hy := endpoints.2
  omega

#print axioms pair_certificate
#print axioms local_bound
#print axioms step_bound
#print axioms walk_bound
#print axioms no_path_six
end Rank7Potential28
