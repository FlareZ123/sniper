import Std

namespace MeteredSparseSwap2

-- All positions are positive; the pair is (arrival time, parked position).
def step (n meter time pref : Nat) (history : List (Nat × Nat)) : Option (List (Nat × Nat)) :=
  let active := history.filter (fun z => time - z.1 <= meter)
  match ((List.range n).map (· + 1)).find? (fun x => pref <= x && !(active.any (fun z => z.2 == x))) with
  | none => none
  | some x => some ((time,x)::active)

def countContent (n meter : Nat) (times : List Nat) (a b c : Nat)
    (history : List (Nat × Nat) := []) : Nat :=
  match times with
  | [] => if a+b+c == 0 then 1 else 0
  | k::ks =>
    let x := if a > 0 then
      match step n meter k 1 history with
      | none => 0
      | some h => countContent n meter ks (a-1) b c h
      else 0
    let y := if b > 0 then
      match step n meter k 2 history with
      | none => 0
      | some h => countContent n meter ks a (b-1) c h
      else 0
    let z := if c > 0 then
      match step n meter k 3 history with
      | none => 0
      | some h => countContent n meter ks a b (c-1) h
      else 0
    x+y+z

def countWeighted (n meter : Nat) (times : List Nat) (w : List Nat)
    (history : List (Nat × Nat) := []) : Nat :=
  match times with
  | [] => 1
  | k::ks => (w.zipIdx).foldl (fun acc (weight, i) =>
      if weight == 0 then acc else
      match step n meter k (i+1) history with
      | none => acc
      | some h => acc + weight * countWeighted n meter ks w h) 0

def firstTimes : List Nat := [0,1,2,5,6,8,10,11,12,13]
def secondTimes : List Nat := [0,1,2,3,6,10,12,13,15]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem first_content_counts :
    countContent 4 2 firstTimes 7 2 1 = 359 ∧
    countContent 4 3 firstTimes 7 2 1 = 360 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem second_content_counts :
    countContent 4 3 secondTimes 1 6 2 = 88 ∧
    countContent 4 4 secondTimes 1 6 2 = 92 ∧
    countContent 4 3 secondTimes 1 7 1 = 28 ∧
    countContent 4 4 secondTimes 1 7 1 = 30 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem sparse_weighted_reversal :
    countWeighted 4 3 secondTimes [1,10,1,0] = 1426244196 ∧
    countWeighted 4 4 secondTimes [1,10,1,0] = 1432893684 := by decide

-- A raised preference that does not exceed the old first vacancy keeps the
-- literal first-free outcome. This is the penultimate-car bridge.
def FirstFree (n : Nat) (occupied : Nat → Prop) (p x : Nat) : Prop :=
  p ≤ x ∧ x ≤ n ∧ ¬ occupied x ∧ ∀ z, p ≤ z → z < x → occupied z

theorem firstFree_raise {n p x p' : Nat} {O : Nat → Prop}
    (h : FirstFree n O p x) (h1 : p ≤ p') (h2 : p' ≤ x) :
    FirstFree n O p' x := by
  exact ⟨h2,h.2.1,h.2.2.1,fun z hz hzx => h.2.2.2 z (Nat.le_trans h1 hz) hzx⟩

-- If the final smaller-meter blocker is at the top site, the swapped lower
-- preference parks immediately at the site just below it.
theorem swapped_final_success (r : Nat) : FirstFree (r+1) (fun z => z=r+1) r r := by
  refine ⟨Nat.le_refl _,Nat.le_succ _,?_,?_⟩
  · omega
  · intro z hz hzr; omega

-- The still-active larger-meter matching token at the top site makes the
-- raised penultimate preference fail, regardless of other active cars.
theorem swapped_larger_failure {r : Nat} {O : Nat → Prop} (htop : O (r+1)) :
    ¬ ∃ x, FirstFree (r+1) O (r+1) x := by
  intro h
  obtain ⟨x,hx⟩ := h
  have he : x=r+1 := Nat.le_antisymm hx.2.1 hx.1
  exact hx.2.2.1 (he ▸ htop)

-- Literal arithmetic needed for the unbounded adjacent sparse time lifts.
theorem adjacent_lift3 (d gap : Nat) (hd : 0 < d) :
    (gap*d ≤ 3*d-1 ↔ gap ≤ 2) ∧ (gap*d ≤ 3*d ↔ gap ≤ 3) := by
  constructor
  · constructor
    · intro h; by_cases hn : gap ≤ 2
      · exact hn
      · have hg : 3 ≤ gap := by omega
        have := Nat.mul_le_mul_right d hg
        omega
    · intro h; have := Nat.mul_le_mul_right d h; omega
  · constructor
    · intro h; by_cases hn : gap ≤ 3
      · exact hn
      · have hg : 4 ≤ gap := by omega
        have := Nat.mul_le_mul_right d hg
        omega
    · exact fun h => Nat.mul_le_mul_right d h

theorem adjacent_lift4 (d gap : Nat) (hd : 0 < d) :
    (gap*d ≤ 4*d-1 ↔ gap ≤ 3) ∧ (gap*d ≤ 4*d ↔ gap ≤ 4) := by
  constructor
  · constructor
    · intro h; by_cases hn : gap ≤ 3
      · exact hn
      · have hg : 4 ≤ gap := by omega
        have := Nat.mul_le_mul_right d hg
        omega
    · intro h; have := Nat.mul_le_mul_right d h; omega
  · constructor
    · intro h; by_cases hn : gap ≤ 4
      · exact hn
      · have hg : 5 ≤ gap := by omega
        have := Nat.mul_le_mul_right d hg
        omega
    · exact fun h => Nat.mul_le_mul_right d h

#print axioms first_content_counts
#print axioms second_content_counts
#print axioms sparse_weighted_reversal
#print axioms firstFree_raise
#print axioms swapped_final_success
#print axioms swapped_larger_failure
#print axioms adjacent_lift3
#print axioms adjacent_lift4

end MeteredSparseSwap2
