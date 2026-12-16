import Std

/-! Core-only finite cardinality and characteristic-two obstruction.
The ambient incidence facts used by the paper are parameters, not axioms.
-/
namespace HyperovalParity16

-- Elementary finite-set operations on nodup lists.
section Lists
variable {α : Type} [DecidableEq α]

theorem nodup_length_eq_of_mem_iff {l r : List α}
    (hl : l.Nodup) (hr : r.Nodup)
    (h : ∀ a, a ∈ l ↔ a ∈ r) : l.length = r.length := by
  exact Nat.le_antisymm
    (hl.length_le_of_subset (fun a ha => (h a).mp ha))
    (hr.length_le_of_subset (fun a ha => (h a).mpr ha))

-- Four-element free orbits, checked without a finite-group library.
theorem four_orbit_card (f g : α → α)
    (ff : ∀ x, f (f x) = x) (gg : ∀ x, g (g x) = x)
    (fg : ∀ x, f (g x) = g (f x))
    (fn : ∀ x, f x ≠ x) (gn : ∀ x, g x ≠ x)
    (fgn : ∀ x, f x ≠ g x)
    (l : List α) (nd : l.Nodup)
    (fc : ∀ x, x ∈ l → f x ∈ l) (gc : ∀ x, x ∈ l → g x ∈ l) :
    l.length % 4 = 0 := by
  suffices H : ∀ n : Nat, ∀ L : List α, L.length = n → L.Nodup →
      (∀ x, x ∈ L → f x ∈ L) → (∀ x, x ∈ L → g x ∈ L) → n % 4 = 0 by
    exact H l.length l rfl nd fc gc
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro L hlen ndL fcl gcl
    cases L with
    | nil => simp at hlen; subst n; decide
    | cons a tail =>
      let b := f a
      let c := g a
      let d := f (g a)
      have ha : a ∈ a :: tail := by simp
      have hb : b ∈ a :: tail := fcl a ha
      have hc : c ∈ a :: tail := gcl a ha
      have hd : d ∈ a :: tail := fcl c hc
      have hba : b ≠ a := fn a
      have hca : c ≠ a := gn a
      have hbc : b ≠ c := fgn a
      have hda : d ≠ a := by
        intro h
        have hh := congrArg f h
        change f (f (g a)) = f a at hh
        rw [ff] at hh
        exact hbc hh.symm
      have hdb : d ≠ b := by
        intro h
        have hh := congrArg f h
        change f (f (g a)) = f (f a) at hh
        rw [ff, ff] at hh
        exact hca hh
      have hdc : d ≠ c := fn (g a)
      let L1 := (a :: tail).erase a
      let L2 := L1.erase b
      let L3 := L2.erase c
      let L4 := L3.erase d
      have nd1 : L1.Nodup := ndL.erase a
      have nd2 : L2.Nodup := nd1.erase b
      have nd3 : L3.Nodup := nd2.erase c
      have nd4 : L4.Nodup := nd3.erase d
      have hm1 : ∀ x, x ∈ L1 ↔ x ≠ a ∧ x ∈ a :: tail := fun _ => ndL.mem_erase_iff
      have hm2 : ∀ x, x ∈ L2 ↔ x ≠ b ∧ x ≠ a ∧ x ∈ a :: tail := by
        intro x; change x ∈ L1.erase b ↔ _; rw [nd1.mem_erase_iff, hm1]
      have hm3 : ∀ x, x ∈ L3 ↔ x ≠ c ∧ x ≠ b ∧ x ≠ a ∧ x ∈ a :: tail := by
        intro x; change x ∈ L2.erase c ↔ _; rw [nd2.mem_erase_iff, hm2]
      have hm4 : ∀ x, x ∈ L4 ↔ x ≠ d ∧ x ≠ c ∧ x ≠ b ∧ x ≠ a ∧ x ∈ a :: tail := by
        intro x; change x ∈ L3.erase d ↔ _; rw [nd3.mem_erase_iff, hm3]
      have hb1 : b ∈ L1 := (hm1 b).mpr ⟨hba, hb⟩
      have hc2 : c ∈ L2 := (hm2 c).mpr ⟨hbc.symm, hca, hc⟩
      have hd3 : d ∈ L3 := (hm3 d).mpr ⟨hdc, hdb, hda, hd⟩
      have len1 : L1.length + 1 = (a :: tail).length := by
        change ((a :: tail).erase a).length + 1 = _
        rw [List.length_erase_of_mem ha]
        have := List.length_pos_of_mem ha
        omega
      have len2 : L2.length + 1 = L1.length := by
        change (L1.erase b).length + 1 = _
        rw [List.length_erase_of_mem hb1]
        have := List.length_pos_of_mem hb1
        omega
      have len3 : L3.length + 1 = L2.length := by
        change (L2.erase c).length + 1 = _
        rw [List.length_erase_of_mem hc2]
        have := List.length_pos_of_mem hc2
        omega
      have len4 : L4.length + 1 = L3.length := by
        change (L3.erase d).length + 1 = _
        rw [List.length_erase_of_mem hd3]
        have := List.length_pos_of_mem hd3
        omega
      have f_a : f a = b := rfl
      have f_b : f b = a := ff a
      have f_c : f c = d := rfl
      have f_d : f d = c := ff c
      have g_a : g a = c := rfl
      have g_c : g c = a := gg a
      have g_b : g b = d := (fg a).symm
      have g_d : g d = b := by change g (f (g a)) = f a; rw [← fg, gg]
      have f4 : ∀ x, x ∈ L4 → f x ∈ L4 := by
        intro x hx
        obtain ⟨hxd, hxc, hxb, hxa, hxL⟩ := (hm4 x).mp hx
        apply (hm4 (f x)).mpr
        refine ⟨?_, ?_, ?_, ?_, fcl x hxL⟩
        · intro e; have h := congrArg f e; rw [ff, f_d] at h; exact hxc h
        · intro e; have h := congrArg f e; rw [ff, f_c] at h; exact hxd h
        · intro e; have h := congrArg f e; rw [ff, f_b] at h; exact hxa h
        · intro e; have h := congrArg f e; rw [ff, f_a] at h; exact hxb h
      have g4 : ∀ x, x ∈ L4 → g x ∈ L4 := by
        intro x hx
        obtain ⟨hxd, hxc, hxb, hxa, hxL⟩ := (hm4 x).mp hx
        apply (hm4 (g x)).mpr
        refine ⟨?_, ?_, ?_, ?_, gcl x hxL⟩
        · intro e; have h := congrArg g e; rw [gg, g_d] at h; exact hxb h
        · intro e; have h := congrArg g e; rw [gg, g_c] at h; exact hxa h
        · intro e; have h := congrArg g e; rw [gg, g_b] at h; exact hxd h
        · intro e; have h := congrArg g e; rw [gg, g_a] at h; exact hxc h
      have hh := ih L4.length (by omega) L4 rfl nd4 f4 g4
      omega

-- A nodup list cut by complementary predicates is the disjoint sum of their sizes.
theorem filter_partition_length (l : List α) (p : α → Bool) :
    (l.filter p).length + (l.filter (fun x => !p x)).length = l.length := by
  induction l with
  | nil => simp
  | cons a l ih => cases h : p a <;> simp [h] at * <;> omega

end Lists

#print axioms HyperovalParity16.four_orbit_card
#print axioms HyperovalParity16.filter_partition_length

/-! Abstract additive space of exponent two.  No finite-field or incidence
    claims are hidden in the group interface. -/
class Add2 (V : Type) extends Zero V, Add V where
  assoc : ∀ a b c : V, (a + b) + c = a + (b + c)
  comm : ∀ a b : V, a + b = b + a
  zero_add : ∀ a : V, 0 + a = a
  self : ∀ a : V, a + a = 0

section Additive
variable {V : Type} [Add2 V]

instance : Std.Associative ((· + ·) : V → V → V) := ⟨Add2.assoc⟩
instance : Std.Commutative ((· + ·) : V → V → V) := ⟨Add2.comm⟩

@[simp] theorem zero_add (x : V) : 0 + x = x := Add2.zero_add x
@[simp] theorem add_zero (x : V) : x + 0 = x := by rw [Add2.comm, zero_add]
@[simp] theorem add_self (x : V) : x + x = 0 := Add2.self x
@[simp] theorem add_twice (x t : V) : (x + t) + t = x := by
  rw [Add2.assoc, add_self, add_zero]

theorem add_cancel (x y t : V) (h : x + t = y + t) : x = y := by
  have h' := congrArg (fun z => z + t) h
  simpa only [add_twice] using h'

theorem add_eq_zero_iff (x y : V) : x + y = 0 ↔ x = y := by
  constructor
  · intro h; apply add_cancel x y y; simpa only [h, add_self]
  · intro h; rw [h, add_self]

theorem translate_ne (x t : V) (ht : t ≠ 0) : x + t ≠ x := by
  intro h; apply ht
  have h' : t + x = 0 + x := by simpa only [Add2.comm t x, zero_add] using h
  exact add_cancel t 0 x h'

theorem translate_distinct (x s t : V) (hst : s ≠ t) : x + s ≠ x + t := by
  intro h; apply hst
  exact add_cancel s t x (by simpa only [Add2.comm s x, Add2.comm t x] using h)

/-- The literal common-neighbor set of 0 and p in the direction Cayley graph. -/
def Common (N : V → Prop) (p z : V) : Prop := N z ∧ N (z + p)

theorem common_translate {N : V → Prop} {p z : V} (h : Common N p z) :
    Common N p (z + p) := by
  exact ⟨h.2, by simpa only [add_twice] using h.1⟩

/-- Intersection of a common-neighbor set with its translate. -/
def Inter (N : V → Prop) (p t z : V) : Prop := Common N p z ∧ Common N p (z + t)

theorem inter_translate_p {N : V → Prop} {p t z : V} (h : Inter N p t z) :
    Inter N p t (z + p) := by
  refine ⟨common_translate h.1, ?_⟩
  have h' := common_translate h.2
  have eq : (z + p) + t = (z + t) + p := by ac_rfl
  rw [eq]; exact h'

theorem inter_translate_t {N : V → Prop} {p t z : V} (h : Inter N p t z) :
    Inter N p t (z + t) := by
  exact ⟨h.2, by simpa only [add_twice] using h.1⟩

theorem inter_card_multiple_four [DecidableEq V] (N : V → Prop) (p t : V)
    (hp : p ≠ 0) (ht : t ≠ 0) (hpt : p ≠ t)
    (l : List V) (nd : l.Nodup) (mem : ∀ z, z ∈ l ↔ Inter N p t z) :
    l.length % 4 = 0 := by
  apply four_orbit_card (fun z => z + p) (fun z => z + t)
    (fun z => add_twice z p) (fun z => add_twice z t)
    (fun z => by ac_rfl)
    (fun z => translate_ne z p hp) (fun z => translate_ne z t ht)
    (fun z => translate_distinct z p t hpt) l nd
  · intro z hz; exact (mem _).mpr (inter_translate_p ((mem _).mp hz))
  · intro z hz; exact (mem _).mpr (inter_translate_t ((mem _).mp hz))

/-- Incidence obstruction after saturated Hall overlap and endpoint coverage.
The input `axis` is the GQ line property for the two distinct nonzero
multiples x and a of the first free direction.  `indep` is independence of
common centers of nonadjacent points.  `cover` is the actual deleted-point
matching coverage; it is not assumed to be a property of arbitrary hyperovals. -/
theorem parity_obstruction [DecidableEq V] (N : V → Prop) (x y a P p : V)
    (hp : p = a + y) (hp0 : p ≠ 0)
    (htx : P + x ≠ 0) (hty : P + y ≠ 0)
    (hpx : p ≠ P + x) (hpy : p ≠ P + y)
    (hP : Common N p P) (hy : Common N p y)
    (indep : ∀ z, Common N p z → z ≠ P → ¬ N (z + P))
    (axis : ∀ z, N (z + x) → N (z + a) → z = 0 ∨ N z)
    (cover : ∀ z, Common N p z → z ≠ y →
      N (z + (P + x)) ∨ N (z + (P + y)))
    (l : List V) (nd : l.Nodup) (mem : ∀ z, z ∈ l ↔ Common N p z)
    (hmod : l.length % 4 = 2) : False := by
  classical
  -- A p-pair cannot be covered in opposite directions away from P.
  have cross : ∀ z, Common N p z → z ≠ P →
      N (z + (P + x)) → ¬ N ((z + p) + (P + y)) := by
    intro z hz hne hx hh
    have hx' : N ((z + P) + x) := by simpa only [Add2.assoc] using hx
    have eq : (z + p) + (P + y) = (z + P) + a := by
      rw [hp]
      calc
        (z + (a + y)) + (P + y) = ((z + P) + a) + (y + y) := by ac_rfl
        _ = (z + P) + a := by simp
    rw [eq] at hh
    rcases axis (z + P) hx' hh with hzero | hn
    · exact hne ((add_eq_zero_iff z P).mp hzero)
    · exact indep z hz hne hn
  -- The four special elements are in the Y-intersection.
  have YP : Inter N p (P + y) P := by
    refine ⟨hP, ?_⟩
    have eq : P + (P + y) = y := by
      rw [← Add2.assoc, add_self, zero_add]
    rw [eq]; exact hy
  have Yy : Inter N p (P + y) y := by
    refine ⟨hy, ?_⟩
    have eq : y + (P + y) = P := by
      calc y + (P + y) = P + (y + y) := by ac_rfl
           _ = P := by simp
    rw [eq]; exact hP
  have YPp := inter_translate_p YP
  have Yyp := inter_translate_p Yy
  -- Every p-pair is covered by one whole translated intersection.
  have partition_cover : ∀ z, Common N p z →
      Inter N p (P + x) z ∨ Inter N p (P + y) z := by
    intro z hz
    by_cases h1 : z = P
    · right; simpa only [h1] using YP
    by_cases h2 : z = P + p
    · right; simpa only [h2] using YPp
    by_cases h3 : z = y
    · right; simpa only [h3] using Yy
    by_cases h4 : z = y + p
    · right; simpa only [h4] using Yyp
    have hz' := common_translate hz
    have hneP : z + p ≠ P := by
      intro h; have h' := congrArg (fun w => w + p) h
      exact h2 (by simpa only [add_twice] using h')
    have hney : z + p ≠ y := by
      intro h; have h' := congrArg (fun w => w + p) h
      exact h4 (by simpa only [add_twice] using h')
    rcases cover z hz h3 with hx | hY
    · rcases cover (z + p) hz' hney with hx' | hY'
      · left; refine ⟨hz, hx, ?_⟩
        have eq : (z + (P + x)) + p = (z + p) + (P + x) := by ac_rfl
        rwa [eq]
      · exact False.elim (cross z hz h1 hx hY')
    · rcases cover (z + p) hz' hney with hx' | hY'
      · have hY'' : N (((z + p) + p) + (P + y)) := by simpa only [add_twice] using hY
        exact False.elim (cross (z + p) hz' hneP hx' hY'')
      · right; refine ⟨hz, hY, ?_⟩
        have eq : (z + (P + y)) + p = (z + p) + (P + y) := by ac_rfl
        rwa [eq]
  -- The two intersections are disjoint, including the special elements.
  have partition_disjoint : ∀ z, Inter N p (P + x) z →
      ¬ Inter N p (P + y) z := by
    intro z hx hY
    by_cases h : z = P
    · have hxp := inter_translate_p hx
      have hyp := inter_translate_p hY
      have hne : z + p ≠ P := by rw [h]; exact translate_ne P p hp0
      exact cross (z + p) hxp.1 hne hxp.2.1
        (by simpa only [add_twice] using hY.2.1)
    · exact cross z hx.1 h hx.2.1 (inter_translate_p hY).2.1
  let pred : V → Bool := fun z => decide (Inter N p (P + x) z)
  let lx := l.filter pred
  let ly := l.filter (fun z => !pred z)
  have ndx : lx.Nodup := List.Sublist.nodup List.filter_sublist nd
  have ndy : ly.Nodup := List.Sublist.nodup List.filter_sublist nd
  have mx : ∀ z, z ∈ lx ↔ Inter N p (P + x) z := by
    intro z; change z ∈ l.filter pred ↔ _
    rw [List.mem_filter]
    simp only [pred, decide_eq_true_eq]
    constructor
    · exact And.right
    · intro h; exact ⟨(mem _).mpr h.1, h⟩
  have my : ∀ z, z ∈ ly ↔ Inter N p (P + y) z := by
    intro z; change z ∈ l.filter (fun z => !pred z) ↔ _
    rw [List.mem_filter]
    simp only [pred, Bool.not_eq_true', decide_eq_false_iff_not]
    constructor
    · intro h; rcases partition_cover z ((mem z).mp h.1) with hx | hy
      · exact False.elim (h.2 hx)
      · exact hy
    · intro h; exact ⟨(mem _).mpr h.1, fun hx => partition_disjoint z hx h⟩
  have modx := inter_card_multiple_four N p (P + x) hp0 htx hpx lx ndx mx
  have mody := inter_card_multiple_four N p (P + y) hp0 hty hpy ly ndy my
  have len : lx.length + ly.length = l.length := filter_partition_length l pred
  omega

end Additive
end HyperovalParity16
#print axioms HyperovalParity16.inter_card_multiple_four
#print axioms HyperovalParity16.parity_obstruction
