import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Box67Agent19

def layers : List Nat := [
  816366114214,1552964277067,2584365839755,
  917174922342,1330241774428,2671663987804,
  917620595339,1320460600746,2656626956081,
  796293186794,1526494816049,2573059693197,
  1936338508454,3407693333331,2916906514865,
  1938940912843,3413296178573,2946992592077,
  770817485477,1572600660709,2557231588081,
  1945193878264,3381407608362,2910063658789,
  914235223601,1358763362957,2664182695160,
  1947962412133,3391104656120,2906813459996,
  776798120357,1565156496092,2572914617427,
  3868912932266,3869071005451,3888247412107,
  934988559068,1351240477798,2664279745381,
  914704873814,1366279371094,2664186296662,
  3889415152357,
  1985102113099,3413003777421,2901123683542,
  1936901954666,3428010600203,2898664822172,
  796472347027,1557750667704,2588094291475]

def cell (m i j : Nat) : Bool := m.testBit (6*j+i)
def mono (m i i' j j' : Nat) (c : Bool) : Bool :=
  (cell m i j == c) && (cell m i' j == c) &&
  (cell m i j' == c) && (cell m i' j' == c)
def slot (i i' j j' : Nat) (c : Bool) : Nat :=
  ((((i*6+i')*7+j)*7+j')*2 + if c then 1 else 0)
def layerSlots (m : Nat) : List Nat :=
  (List.range 6).flatMap fun i =>
    ((List.range 6).filter fun i' => i < i').flatMap fun i' =>
      (List.range 7).flatMap fun j =>
        ((List.range 7).filter fun j' => j < j').flatMap fun j' =>
          [false,true].filterMap fun c =>
            if mono m i i' j j' c then some (slot i i' j j' c) else none

theorem slot_mem (m i i' j j' : Nat) (c : Bool)
    (hi : i < i') (hi' : i' < 6) (hj : j < j') (hj' : j' < 7)
    (h : mono m i i' j j' c = true) : slot i i' j j' c ∈ layerSlots m := by
  unfold layerSlots
  apply List.mem_flatMap.mpr
  refine ⟨i, List.mem_range.mpr (by omega), ?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨i', List.mem_filter.mpr ⟨List.mem_range.mpr hi', by simpa using hi⟩, ?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨j, List.mem_range.mpr (by omega), ?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨j', List.mem_filter.mpr ⟨List.mem_range.mpr hj', by simpa using hj⟩, ?_⟩
  apply List.mem_filterMap.mpr
  refine ⟨c, by cases c <;> simp, ?_⟩
  simp [h]

/-- Bitset certificate checker and soundness, adapted from Agent1's box_layer_agent1.lean. -/
def uniqueSlots (seen : Nat) : List Nat → Bool
  | [] => true
  | x :: xs => !(seen.testBit x) && uniqueSlots (seen ||| (1 <<< x)) xs

theorem uniqueSlots_sound (seen : Nat) (xs : List Nat)
    (h : uniqueSlots seen xs = true) : xs.Nodup ∧ ∀ x ∈ xs, seen.testBit x = false := by
  induction xs generalizing seen with
  | nil => simp
  | cons a xs ih =>
    simp only [uniqueSlots, Bool.and_eq_true, Bool.not_eq_true'] at h
    have H := ih (seen ||| (1 <<< a)) h.2
    have absent : a ∉ xs := by
      intro ha
      have bad := H.2 a ha
      simp [Nat.testBit_or, Nat.testBit_shiftLeft] at bad
    refine ⟨List.nodup_cons.mpr ⟨absent, H.1⟩, ?_⟩
    intro x hx
    rcases List.mem_cons.mp hx with he | hm
    · simpa [he] using h.1
    · have hbit := H.2 x hm
      simp only [Nat.testBit_or] at hbit
      cases hs : seen.testBit x <;> simp_all

theorem slot_nodup_pairwise (xs : List Nat) (h : (xs.flatMap layerSlots).Nodup) :
    xs.Pairwise (fun a b => ∀ s, s ∈ layerSlots a → s ∉ layerSlots b) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.flatMap_cons, List.nodup_append] at h
    apply List.pairwise_cons.mpr
    refine ⟨?_, ih h.2.1⟩
    intro b hb s hs hsb
    have hm : s ∈ xs.flatMap layerSlots := List.mem_flatMap.mpr ⟨b,hb,hsb⟩
    exact h.2.2 s hs s hm rfl

/-- The actual no-box property: no two distinct layer positions can contain
    the same monochromatic rectangle, with arbitrary colour and row/column pair. -/
def BoxFree (xs : List Nat) : Prop :=
  xs.Pairwise fun m n => ∀ (i i' j j' : Nat) (c : Bool),
    i < i' → i' < 6 → j < j' → j' < 7 →
    ¬ (mono m i i' j j' c = true ∧ mono n i i' j j' c = true)

theorem height52 : layers.length = 52 := by decide
theorem masks_in_range : layers.all (fun m => m < 2^42) = true := by decide
theorem min_rectangle_counts : layers.all (fun m => (layerSlots m).length == 12) = true := by decide
theorem certificate : uniqueSlots 0 (layers.flatMap layerSlots) = true := by decide
theorem distinct_slots : (layers.flatMap layerSlots).Nodup :=
  (uniqueSlots_sound 0 _ certificate).1

theorem grid_box_free : BoxFree layers := by
  unfold BoxFree
  apply (slot_nodup_pairwise layers distinct_slots).imp
  intro m n h i i' j j' c hi hi' hj hj' both
  exact h _ (slot_mem m i i' j j' c hi hi' hj hj' both.1)
    (slot_mem n i i' j j' c hi hi' hj hj' both.2)

#print axioms height52
#print axioms masks_in_range
#print axioms min_rectangle_counts
#print axioms certificate
#print axioms grid_box_free
end Box67Agent19
