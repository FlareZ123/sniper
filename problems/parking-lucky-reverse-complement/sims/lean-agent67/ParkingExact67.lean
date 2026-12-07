import ParkingCount67

namespace Parking67
set_option maxHeartbeats 3000000

/-- Keep words with the specified first bit and erase that bit. -/
def splitMasks (b : Bool) : List (List Bool) → List (List Bool)
  | [] => []
  | []::xs => splitMasks b xs
  | (c::cs)::xs => if c=b then cs::splitMasks b xs else splitMasks b xs

theorem contained_true_split (xs : List (List Bool)) (bs : List Bool) :
    xs.countP (contained (true::bs)) = (splitMasks true xs).countP (contained bs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases x with
    | nil => simp [contained,splitMasks,List.countP_cons,ih]
    | cons b cs => cases b <;> simp [contained,splitMasks,List.countP_cons,ih]

theorem contained_false_split (xs : List (List Bool)) (bs : List Bool) :
    xs.countP (contained (false::bs)) = (splitMasks true xs).countP (contained bs) + (splitMasks false xs).countP (contained bs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases x with
    | nil => simp [contained,splitMasks,List.countP_cons,ih]
    | cons b cs => cases b <;> simp [contained,splitMasks,List.countP_cons,ih] <;> omega

theorem exact_split (xs : List (List Bool)) (b : Bool) (bs : List Bool) :
    xs.countP (fun x => x == b::bs) = (splitMasks b xs).countP (fun x => x == bs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases x with
    | nil => simp [splitMasks,List.countP_cons,ih]
    | cons c cs => cases b <;> cases c <;> simp [splitMasks,List.countP_cons,ih]

theorem contained_nil_eq (xs : List (List Bool)) :
    xs.countP (contained [])=xs.countP (fun x => x == []) := by
  apply List.countP_congr
  intro x hx
  cases x <;> simp [contained]

/-- Boolean-lattice inversion, by partition at the first bit; works with multiplicities. -/
theorem exact_from_containment (xs ys : List (List Bool))
    (h : ∀ bs, xs.countP (contained bs)=ys.countP (contained bs)) (target : List Bool) :
    xs.countP (fun x => x == target)=ys.countP (fun x => x == target) := by
  induction target generalizing xs ys with
  | nil => rw [←contained_nil_eq,←contained_nil_eq]; exact h []
  | cons b bs ih =>
    rw [exact_split,exact_split]
    apply ih
    intro ms
    have ht := h (true::ms)
    rw [contained_true_split,contained_true_split] at ht
    have hf := h (false::ms)
    rw [contained_false_split,contained_false_split] at hf
    cases b with
    | true => exact ht
    | false => omega

/-- Conjecture 5.1, equation (5.1), at the level of exact finite protocol distributions.
    On the right the request word is in reverse chronological order, so its mask is
    the complement of the reverse of the actual chronological AFM lucky mask. -/
theorem AFM_FHMS_exact_distribution {u : Nat → Nat} (hu : Grows u) (n : Nat) (target : List Bool) :
    (yWords u n).countP (fun ps => fhmsMask ((spaces n).map u) ps == target) =
    (yWords u n).countP (fun ps => afmReverseUnlucky (u n) ps == target) := by
  let xs := (yWords u n).map (fhmsMask ((spaces n).map u))
  let ys := (yWords u n).map (afmReverseUnlucky (u n))
  have he : ∀ bs, xs.countP (contained bs)=ys.countP (contained bs) := by
    intro bs
    simpa [xs,ys,List.countP_map,Function.comp_def] using containment_counts hu n bs
  simpa [xs,ys,List.countP_map,Function.comp_def] using exact_from_containment xs ys he target

/-- Cumulative endpoints from an arbitrary finite vector of positive block sizes;
    outside the vector use further unit blocks to get a total natural function. -/
def ends (y : List Nat) : Nat → Nat
  | 0 => 0
  | k+1 => ends y k + y[k]?.getD 1

theorem ends_grow (y : List Nat) (hp : ∀ a∈y, 1≤a) : Grows (ends y) := by
  refine ⟨rfl,?_⟩
  intro i
  have h : 1≤y[i]?.getD 1 := by
    by_cases hi : i<y.length
    · rw [List.getElem?_eq_getElem hi]; exact hp _ (List.getElem_mem hi)
    · rw [List.getElem?_eq_none_iff.mpr (by omega)]; decide
  simp only [ends]
  omega

theorem AFM_FHMS_conjecture_5_1 (y : List Nat) (hp : ∀ a∈y, 1≤a) (target : List Bool) :
    (yWords (ends y) y.length).countP (fun ps => fhmsMask ((spaces y.length).map (ends y)) ps == target) =
    (yWords (ends y) y.length).countP (fun ps => afmReverseUnlucky (ends y y.length) ps == target) :=
  AFM_FHMS_exact_distribution (ends_grow y hp) y.length target

#print axioms exact_from_containment
#print axioms AFM_FHMS_exact_distribution
#print axioms AFM_FHMS_conjecture_5_1
end Parking67
