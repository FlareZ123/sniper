import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Box68Agent37

def layers : List Nat := [
  32603982177513,187337638844173,86944540421418,60793807468198,57700105742129,
  217474399101801,168920213309225,188141363160873,86425603726620,124985323583914,
  185642021893767,231330606918733,32136501815962,182285681666701,168445877005609,
  183934451742490,85539862518170,168075650480817,229209849308006,218159771239644,
  34197831534227,59155416787539,167621641751123,219085536873066,115711354895466,
  180822061930164,218350178443725,126072547646727,60022496905863,125801540201555,
  85495193852529,170514124489562,115287225443572,230643676647921,169971308237674,
  126084456072870,33701152242100,117266324992500,116975223640540,87164922042780,
  58526023225820,182127890471303,187543441456244,126553805869556,188337292891335,
  32587440626790]

def cell (m i j : Nat) : Bool := m.testBit (6*j+i)
def mono (m i i' j j' : Nat) (c : Bool) : Bool :=
  (cell m i j == c) && (cell m i' j == c) &&
  (cell m i j' == c) && (cell m i' j' == c)
def slot (i i' j j' : Nat) (c : Bool) : Nat :=
  ((((i*6+i')*8+j)*8+j')*2 + if c then 1 else 0)
def layerSlots (m : Nat) : List Nat :=
  (List.range 6).flatMap fun i =>
    ((List.range 6).filter fun i' => i < i').flatMap fun i' =>
      (List.range 8).flatMap fun j =>
        ((List.range 8).filter fun j' => j < j').flatMap fun j' =>
          [false,true].filterMap fun c =>
            if mono m i i' j j' c then some (slot i i' j j' c) else none

theorem slot_mem (m i i' j j' : Nat) (c : Bool)
    (hi : i < i') (hi' : i' < 6) (hj : j < j') (hj' : j' < 8)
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
    i < i' → i' < 6 → j < j' → j' < 8 →
    ¬ (mono m i i' j j' c = true ∧ mono n i i' j j' c = true)

theorem height46 : layers.length = 46 := by decide
theorem masks_in_range : layers.all (fun m => m < 2^48) = true := by decide
theorem min_rectangle_counts : layers.all (fun m => (layerSlots m).length == 18) = true := by decide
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
end Box68Agent37
