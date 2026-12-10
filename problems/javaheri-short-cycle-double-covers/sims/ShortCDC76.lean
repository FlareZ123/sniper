import ShortCDC65

open ShortCDC65
namespace ShortCDC76

-- The actual cut indices projected to their four types.
def slotCut (xs ys : List C) : List C :=
  xs.filter (fun x => !ys.contains x) ++ ys.filter (fun y => !xs.contains y)

theorem filter_types (xs ys : List C) (p q : Palette)
    (agree : ∀ i, i ∈ xs → i ∈ ys → p i = q i) :
    ((lift p xs).filter (fun x => !(lift q ys).contains x)).map Prod.fst =
      xs.filter (fun i => !ys.contains i) := by
  induction xs with
  | nil => simp [lift]
  | cons i xs ih =>
    have he : (lift q ys).contains (i,p i) = ys.contains i := by
      apply Bool.eq_iff_iff.mpr
      simp only [List.contains_iff_mem]
      exact lift_mem_iff (i::xs) ys p q agree i (by simp)
    have htail : ∀ j, j ∈ xs → j ∈ ys → p j = q j := by
      intro j hj hy
      exact agree j (by simp [hj]) hy
    rw [show lift p (i::xs) = (i,p i)::lift p xs from rfl]
    rw [List.filter_cons, List.filter_cons]
    simp only [he]
    split <;> (try simp only [List.map_cons]) <;> rw [ih htail]

theorem cut_types (xs ys : List C) (p q : Palette)
    (agree : ∀ i, i ∈ xs → i ∈ ys → p i = q i) :
    (cutIndices (lift p xs) (lift q ys)).map Prod.fst = slotCut xs ys := by
  unfold cutIndices slotCut
  rw [List.map_append, filter_types xs ys p q agree,
      filter_types ys xs q p (fun i hy hx => (agree i hx hy).symm)]

-- The check is over all four-bitwise-XOR color combinations, not actual IDs.
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 10000 in
theorem slots_strong : ∀ a b c d : C, c ≠ d →
    (slotCut (starSlots a c) (starSlots b d)).Nodup ∧
    (slotCut (starSlots a c) (starSlots b d)).length = 2 := by decide

def StrongCompatible (f g : Chart) : Prop := ∀ c d : C, c ≠ d →
  ((cutIndices (f c) (g d)).map Prod.fst).Nodup ∧
  (cutIndices (f c) (g d)).length = 2

theorem star_lift_strong (p q : Palette) (a b c d : C) (hcd : c ≠ d)
    (agree : ∀ i, i ∈ starSlots a c → i ∈ starSlots b d → p i = q i) :
    ((cutIndices (star p a c) (star q b d)).map Prod.fst).Nodup ∧
    (cutIndices (star p a c) (star q b d)).length = 2 := by
  have h := cut_types (starSlots a c) (starSlots b d) p q agree
  change (cutIndices (star p a c) (star q b d)).map Prod.fst = _ at h
  have hs := slots_strong a b c d hcd
  constructor
  · rw [h]
    exact hs.1
  · have hl := congrArg List.length h
    simpa [List.length_map, hs.2] using hl

theorem same_center_strong (p q : Palette) (a : C) (h : p a = q a) :
    StrongCompatible (star p a) (star q a) := by
  intro c d hcd
  apply star_lift_strong p q a a c d hcd
  intro i hi hj
  have e := shared_star_center a c d i hcd hi hj
  simpa [e] using h

theorem same_palette_strong (p : Palette) (a b : C) :
    StrongCompatible (star p a) (star p b) := by
  intro c d hcd
  exact star_lift_strong p p a b c d hcd (by intros; rfl)

theorem triangle_star_strong (p q : Palette) (m a : C)
    (h : ∀ i : C, i ≠ m → p i = q i) :
    StrongCompatible (tri p m) (star q a) := by
  intro c d hcd
  exact star_lift_strong p q (triFirst m c) a c d hcd
    (fun i hi _ => h i (tri_avoids_missing m c i hi))

theorem triangle_self_strong (p : Palette) (m : C) :
    StrongCompatible (tri p m) (tri p m) := by
  intro c d hcd
  exact star_lift_strong p p (triFirst m c) (triFirst m d) c d hcd (by intros; rfl)

theorem replacement_cone_strong (p q : Palette) (a b m : C)
    (ham : a ≠ m) (hbm : b ≠ m)
    (h : ∀ i : C, i ≠ m → p i = q i) :
    StrongCompatible (star p a) (star p b) ∧
    StrongCompatible (star p b) (star q b) ∧
    StrongCompatible (star q b) (star q a) ∧
    StrongCompatible (star q a) (star p a) ∧
    StrongCompatible (tri p m) (star p a) ∧
    StrongCompatible (tri p m) (star p b) ∧
    StrongCompatible (tri p m) (star q a) ∧
    StrongCompatible (tri p m) (star q b) := by
  exact ⟨same_palette_strong p a b, same_center_strong p q b (h b hbm),
    same_palette_strong q b a, same_center_strong q p a (h a ham).symm,
    triangle_star_strong p p m a (by intros; rfl),
    triangle_star_strong p p m b (by intros; rfl),
    triangle_star_strong p q m a h, triangle_star_strong p q m b h⟩

-- Every unordered refined edge may be traversed in either direction.
theorem strong_symm (f g : Chart) (h : StrongCompatible f g) : StrongCompatible g f := by
  intro c d hcd
  have h' := h d c hcd.symm
  unfold cutIndices at *
  simp only [List.map_append, List.nodup_append, List.length_append] at *
  refine ⟨⟨h'.1.2.1, h'.1.1, ?_⟩, ?_⟩
  · intro a ha b hb he
    exact h'.1.2.2 b hb a ha he.symm
  · omega

-- On outer-boundary edges, a nonzero color also uses two distinct types.
theorem lift_types (p : Palette) (xs : List C) : (lift p xs).map Prod.fst = xs := by
  induction xs with
  | nil => rfl
  | cons i xs ih => simp [lift, List.map_map, Function.comp_def]

theorem valid_types (f : Chart) (hf : ValidChart f) (c : C) :
    ((f c).map Prod.fst).Nodup := by
  cases hf with
  | star p a => simp [star, lift_types, slots_nodup]
  | tri p m => simp [tri, lift_types, triSlots, slots_nodup]

-- Conditional labeling theorem includes the four-family constraint, not merely
-- two distinct IDs per edge. A pair of IDs of the same type is disallowed.
theorem typed_labels {V : Type} (adj : V → V → Prop) (boundary : V → Prop)
    (c : V → C) (chart : V → Chart)
    (proper : ∀ u v, adj u v → c u ≠ c v)
    (valid : ∀ u, ValidChart (chart u))
    (compatible : ∀ u v, adj u v → StrongCompatible (chart u) (chart v))
    (boundary_nonzero : ∀ u, boundary u → c u ≠ 0) :
    ∃ label : V → List Sym,
      (∀ u, (label u).Nodup ∧ (label u).length = (if c u = 0 then 0 else 2)) ∧
      (∀ u v, adj u v → ((cutIndices (label u) (label v)).map Prod.fst).Nodup ∧
          (cutIndices (label u) (label v)).length = 2) ∧
      (∀ u, boundary u → ((label u).map Prod.fst).Nodup ∧ (label u).length = 2) := by
  refine ⟨fun u => chart u (c u), fun u => valid_size _ (valid u) _, ?_, ?_⟩
  · intro u v huv
    exact compatible u v huv _ _ (proper u v huv)
  · intro u hu
    refine ⟨valid_types _ (valid u) _, ?_⟩
    rw [(valid_size _ (valid u) _).2]
    simp [boundary_nonzero u hu]

-- For any finite cyclic list of face wedges, crossings of a fixed face set
-- have even parity, including a repeated wedge or the two ends of a loop.
def changes (a : Bool) (xs : List Bool) (b : Bool) : Nat :=
  match xs with
  | [] => if a = b then 0 else 1
  | x :: rest => (if a = x then 0 else 1) + changes x rest b

theorem changes_parity (a : Bool) (xs : List Bool) (b : Bool) :
    changes a xs b % 2 = if a = b then 0 else 1 := by
  induction xs generalizing a with
  | nil => cases a <;> cases b <;> decide
  | cons x xs ih =>
    simp only [changes]
    have h := ih x
    cases a <;> cases x <;> cases b <;> simp_all <;> omega

theorem cyclic_even (a : Bool) (xs : List Bool) : changes a xs a % 2 = 0 := by
  simpa using changes_parity a xs a

-- Exact coverage of the seven original triangle regions, using any
-- nonnegative integer barycentric weights and their common denominator.
def core (a b c : Nat) := a+b+c ≤ 4*a ∧ a+b+c ≤ 4*b ∧ a+b+c ≤ 4*c
def corner (a b c : Nat) := 2*b ≤ a ∧ 2*c ≤ a
def strip (a b c : Nat) := 4*c ≤ a+b+c ∧ a ≤ 2*b ∧ b ≤ 2*a

theorem seven_regions (a b c : Nat) :
    core a b c ∨ corner a b c ∨ corner b c a ∨ corner c a b ∨
    strip a b c ∨ strip b c a ∨ strip c a b := by
  unfold core corner strip
  omega

-- A max-degree K ball is bounded by the walk count in the proof. This
-- scalar recurrence avoids division or K=1 special cases.
def ballBound (K : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => 1 + K * ballBound K n

theorem ballBound_le (K n : Nat) : ballBound K n ≤ (K+1)^(n+1) := by
  induction n with
  | zero => simp [ballBound]
  | succ n ih =>
    rw [ballBound, Nat.pow_succ]
    have h := Nat.mul_le_mul_left K ih
    have hp : 1 ≤ (K+1)^(n+1) := Nat.one_le_pow _ _ (by omega)
    rw [Nat.mul_add, Nat.mul_one]
    rw [Nat.mul_comm ((K+1)^(n+1)) K]
    omega

#print axioms filter_types
#print axioms cut_types
#print axioms slots_strong
#print axioms star_lift_strong
#print axioms same_center_strong
#print axioms same_palette_strong
#print axioms triangle_star_strong
#print axioms triangle_self_strong
#print axioms replacement_cone_strong
#print axioms strong_symm
#print axioms valid_types
#print axioms typed_labels
#print axioms cyclic_even
#print axioms seven_regions
#print axioms ballBound_le
end ShortCDC76
