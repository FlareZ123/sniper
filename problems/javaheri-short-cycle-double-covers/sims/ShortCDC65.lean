import Std

namespace ShortCDC65

abbrev C := Fin 4
abbrev Sym := C × Nat
abbrev Palette := C → Nat

def mix (a b : C) : C := ⟨(a.val ^^^ b.val) % 4, Nat.mod_lt _ (by decide)⟩

def starSlots (a c : C) : List C := if c = 0 then [] else [a, mix a c]

def triFirst (m c : C) : C := mix m (if c = 1 then 2 else 1)

def triSlots (m c : C) : List C := starSlots (triFirst m c) c

def lift (p : Palette) (xs : List C) : List Sym := xs.map (fun i => (i,p i))

def star (p : Palette) (a c : C) : List Sym := lift p (starSlots a c)

def tri (p : Palette) (m c : C) : List Sym := lift p (triSlots m c)

def sd {α : Type} [DecidableEq α] (xs ys : List α) : Nat :=
  (xs.filter (fun x => !ys.contains x)).length +
  (ys.filter (fun y => !xs.contains y)).length

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 10000 in
theorem star_slots_compatible : ∀ a b c d : C, c ≠ d →
    sd (starSlots a c) (starSlots b d) = 2 := by decide

set_option maxHeartbeats 10000000 in
theorem shared_star_center : ∀ a c d i : C, c ≠ d →
    i ∈ starSlots a c → i ∈ starSlots a d → i = a := by decide

set_option maxHeartbeats 10000000 in
theorem tri_avoids_missing : ∀ m c i : C, i ∈ triSlots m c → i ≠ m := by decide

set_option maxHeartbeats 10000000 in
theorem slots_nodup : ∀ a c : C, (starSlots a c).Nodup := by decide

set_option maxHeartbeats 10000000 in
theorem slots_length : ∀ a c : C, (starSlots a c).length = (if c = 0 then 0 else 2) := by decide

theorem lift_mem_iff (xs ys : List C) (p q : Palette)
    (agree : ∀ i, i ∈ xs → i ∈ ys → p i = q i)
    (i : C) (hi : i ∈ xs) : (i,p i) ∈ lift q ys ↔ i ∈ ys := by
  constructor
  · intro h
    obtain ⟨j,hj,he⟩ := List.mem_map.mp h
    have e : j = i := congrArg Prod.fst he
    simpa [e] using hj
  · intro h
    apply List.mem_map.mpr
    exact ⟨i,h,Prod.ext rfl (agree i hi h).symm⟩

theorem diff_length_lift (xs ys : List C) (p q : Palette)
    (agree : ∀ i, i ∈ xs → i ∈ ys → p i = q i) :
    ((lift p xs).filter (fun x => !(lift q ys).contains x)).length =
      (xs.filter (fun i => !ys.contains i)).length := by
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
    split <;> (try simp only [List.length_cons]) <;> rw [ih htail]

theorem sd_lift (xs ys : List C) (p q : Palette)
    (agree : ∀ i, i ∈ xs → i ∈ ys → p i = q i) :
    sd (lift p xs) (lift q ys) = sd xs ys := by
  unfold sd
  rw [diff_length_lift xs ys p q agree,
      diff_length_lift ys xs q p (fun i hy hx => (agree i hx hy).symm)]

-- Distinct actual symbols are typed by their first component.
theorem lift_nodup (p : Palette) (xs : List C) (h : xs.Nodup) :
    (lift p xs).Nodup := by
  induction xs with
  | nil => simp [lift]
  | cons i xs ih =>
    rw [show lift p (i::xs) = (i,p i)::lift p xs from rfl, List.nodup_cons]
    have hp := List.nodup_cons.mp h
    constructor
    · intro hm
      obtain ⟨j,hj,he⟩ := List.mem_map.mp hm
      have e : j = i := congrArg Prod.fst he
      exact hp.1 (e ▸ hj)
    · exact ih hp.2

def Chart := C → List Sym

def Compatible (f g : Chart) : Prop := ∀ c d : C, c ≠ d → sd (f c) (g d) = 2

theorem same_center (p q : Palette) (a : C) (h : p a = q a) :
    Compatible (star p a) (star q a) := by
  intro c d hcd
  unfold star
  rw [sd_lift _ _ _ _ (by
    intro i hi hj
    have e := shared_star_center a c d i hcd hi hj
    simpa [e] using h)]
  exact star_slots_compatible a a c d hcd

theorem same_palette (p : Palette) (a b : C) :
    Compatible (star p a) (star p b) := by
  intro c d hcd
  unfold star
  rw [sd_lift _ _ _ _ (by intros; rfl)]
  exact star_slots_compatible a b c d hcd

theorem triangle_star (p q : Palette) (m a : C)
    (h : ∀ i : C, i ≠ m → p i = q i) :
    Compatible (tri p m) (star q a) := by
  intro c d hcd
  unfold tri star
  rw [sd_lift _ _ _ _ (by
    intro i hi hj
    exact h i (tri_avoids_missing m c i hi))]
  exact star_slots_compatible (triFirst m c) a c d hcd

theorem sd_comm {α : Type} [DecidableEq α] (xs ys : List α) : sd xs ys = sd ys xs := by
  simp [sd, Nat.add_comm]

theorem compat_symm (f g : Chart) (h : Compatible f g) : Compatible g f := by
  intro c d hcd
  rw [sd_comm]
  exact h d c (Ne.symm hcd)

-- The chart's use of the missing palette slot is irrelevant.
theorem tri_change_missing (p q : Palette) (m : C)
    (h : ∀ i : C, i ≠ m → p i = q i) : tri p m = tri q m := by
  funext c
  unfold tri lift
  apply List.map_congr_left
  intro i hi
  rw [h i (tri_avoids_missing m c i hi)]

-- A palette replacement quadrilateral can be coned by the common triangle.
-- The four corners and cone edges are all verified, with no restriction on
-- actual palette IDs; distinct tags ensure distinct symbols.
theorem replacement_cone (p q : Palette) (a b m : C)
    (ham : a ≠ m) (hbm : b ≠ m)
    (h : ∀ i : C, i ≠ m → p i = q i) :
    Compatible (star p a) (star p b) ∧
    Compatible (star p b) (star q b) ∧
    Compatible (star q b) (star q a) ∧
    Compatible (star q a) (star p a) ∧
    Compatible (tri p m) (star p a) ∧
    Compatible (tri p m) (star p b) ∧
    Compatible (tri p m) (star q a) ∧
    Compatible (tri p m) (star q b) := by
  exact ⟨same_palette p a b, same_center p q b (h b hbm),
    same_palette q b a, same_center q p a (h a ham).symm,
    triangle_star p p m a (by intros; rfl),
    triangle_star p p m b (by intros; rfl),
    triangle_star p q m a h, triangle_star p q m b h⟩

theorem chart_size (p : Palette) (a c : C) :
    (star p a c).Nodup ∧ (star p a c).length = (if c = 0 then 0 else 2) ∧
    (tri p a c).Nodup ∧ (tri p a c).length = (if c = 0 then 0 else 2) := by
  refine ⟨lift_nodup _ _ (slots_nodup a c), ?_,
      lift_nodup _ _ (slots_nodup (triFirst a c) c), ?_⟩
  · simp [star, lift, slots_length]
  · simp [tri, lift, triSlots, slots_length]

-- Compatibility also holds when both endpoints round to the same chart.
theorem triangle_self (p : Palette) (m : C) : Compatible (tri p m) (tri p m) := by
  intro c d hcd
  unfold tri
  rw [sd_lift _ _ _ _ (by intros; rfl)]
  exact star_slots_compatible (triFirst m c) (triFirst m d) c d hcd

inductive ValidChart : Chart → Prop
  | star (p : Palette) (a : C) : ValidChart (ShortCDC65.star p a)
  | tri (p : Palette) (m : C) : ValidChart (ShortCDC65.tri p m)

theorem valid_size (f : Chart) (hf : ValidChart f) (c : C) :
    (f c).Nodup ∧ (f c).length = (if c = 0 then 0 else 2) := by
  cases hf with
  | star p a => exact ⟨(chart_size p a c).1, (chart_size p a c).2.1⟩
  | tri p m => exact (chart_size p m c).2.2

-- Literal list of cut indices on a dual edge. No duplicate symbols and
-- membership is precisely XOR of the two face memberships.
def cutIndices (xs ys : List Sym) : List Sym :=
  xs.filter (fun x => !ys.contains x) ++ ys.filter (fun y => !xs.contains y)

theorem cut_length (xs ys : List Sym) : (cutIndices xs ys).length = sd xs ys := by
  simp [cutIndices, sd]

theorem cut_mem (xs ys : List Sym) (i : Sym) :
    i ∈ cutIndices xs ys ↔ (i ∈ xs ∧ i ∉ ys) ∨ (i ∈ ys ∧ i ∉ xs) := by
  simp [cutIndices, List.mem_filter]

theorem cut_nodup (xs ys : List Sym) (hx : xs.Nodup) (hy : ys.Nodup) :
    (cutIndices xs ys).Nodup := by
  unfold cutIndices
  apply List.nodup_append.mpr
  refine ⟨List.Nodup.sublist List.filter_sublist hx,
    List.Nodup.sublist List.filter_sublist hy, ?_⟩
  intro a ha b hb he
  subst b
  have ha' := List.mem_filter.mp ha
  have hb' := List.mem_filter.mp hb
  have hn : a ∉ ys := by
    intro h
    simp at ha'
    exact ha'.2 h
  exact hn hb'.1

-- After the analytic nerve rounding, this is the exact face-labelling
-- statement needed to translate symbols into primal even subgraphs.
theorem chart_labels {V : Type} (adj : V → V → Prop) (boundary : V → Prop)
    (c : V → C) (chart : V → Chart)
    (proper : ∀ u v, adj u v → c u ≠ c v)
    (valid : ∀ u, ValidChart (chart u))
    (compatible : ∀ u v, adj u v → Compatible (chart u) (chart v))
    (boundary_nonzero : ∀ u, boundary u → c u ≠ 0) :
    ∃ label : V → List Sym,
      (∀ u, (label u).Nodup ∧ (label u).length = (if c u = 0 then 0 else 2)) ∧
      (∀ u v, adj u v → (cutIndices (label u) (label v)).Nodup ∧
          (cutIndices (label u) (label v)).length = 2) ∧
      (∀ u, boundary u → (label u).length = 2) := by
  refine ⟨fun u => chart u (c u), fun u => valid_size _ (valid u) _, ?_, ?_⟩
  · intro u v huv
    refine ⟨cut_nodup _ _ (valid_size _ (valid u) _).1 (valid_size _ (valid v) _).1, ?_⟩
    rw [cut_length]
    exact compatible u v huv _ _ (proper u v huv)
  · intro u hu
    rw [(valid_size _ (valid u) _).2]
    simp [boundary_nonzero u hu]

#print axioms star_slots_compatible
#print axioms same_center
#print axioms same_palette
#print axioms triangle_star
#print axioms tri_change_missing
#print axioms replacement_cone
#print axioms chart_size
#print axioms triangle_self
#print axioms cut_mem
#print axioms cut_nodup
#print axioms chart_labels

end ShortCDC65
