import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Box58Agent37

def layers : List Nat := [
  402164291274,697347336501,503979791747,595531836028,467904439507,631607188268,
  337798633941,761712993834,373789767269,725721860506,440055060587,659456567188,
  125198231373,974313396402,224593146234,874918481541,191450168217,908061459558,
  385357541671,714154086104,487030827257,612480800518,450496175948,649015451827,
  114278417654,985233210121,219858443954,879653183821,181813399175,917698228600,
  124166875821,975344751954,230242700652,869268927123,195171825974,904339801801,
  329407877806,770103749969,365303778737,734207849038,431438868054,668072759721,
  267016316298,832495311477,266910444974,832601182801]

def cell (m i j : Nat) : Bool := m.testBit (5*j+i)
def mono (m i i' j j' : Nat) (c : Bool) : Bool :=
  (cell m i j == c) && (cell m i' j == c) &&
  (cell m i j' == c) && (cell m i' j' == c)
def slot (i i' j j' : Nat) (c : Bool) : Nat :=
  ((((i*5+i')*8+j)*8+j')*2 + if c then 1 else 0)
def layerSlots (m : Nat) : List Nat :=
  (List.range 5).flatMap fun i =>
    ((List.range 5).filter fun i' => i < i').flatMap fun i' =>
      (List.range 8).flatMap fun j =>
        ((List.range 8).filter fun j' => j < j').flatMap fun j' =>
          [false,true].filterMap fun c =>
            if mono m i i' j j' c then some (slot i i' j j' c) else none

theorem slot_mem (m i i' j j' : Nat) (c : Bool)
    (hi : i < i') (hi' : i' < 5) (hj : j < j') (hj' : j' < 8)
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

/-- Bitset checker and soundness adapted from Agents 1 and 19. -/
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

/-- No two distinct layer positions contain a common monochromatic rectangle. -/
def BoxFree (xs : List Nat) : Prop :=
  xs.Pairwise fun m n => ∀ (i i' j j' : Nat) (c : Bool),
    i < i' → i' < 5 → j < j' → j' < 8 →
    ¬ (mono m i i' j j' c = true ∧ mono n i i' j j' c = true)

theorem height46 : layers.length = 46 := by decide
theorem masks_in_range : layers.all (fun m => m < 2^40) = true := by decide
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

#print axioms height46
#print axioms masks_in_range
#print axioms min_rectangle_counts
#print axioms certificate
#print axioms grid_box_free
end Box58Agent37
