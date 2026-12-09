import Std

/-! Core certificates for the marker-diagonal packing theorem. No Mathlib,
no external oracle. The words-to-intervals and descendant-counting reduction
is proved separately in the manuscript. -/
namespace MarkerDiagonal4

private theorem in_range {x l n : Nat} :
    x ∈ List.range' l n ↔ l ≤ x ∧ x < l + n := by
  rw [List.mem_range']
  simp only [Nat.one_mul]
  constructor
  · rintro ⟨i, hi, rfl⟩
    omega
  · intro h
    exact ⟨x-l, by omega, by omega⟩

def points (r : Nat) (ss : List Nat) : List Nat :=
  ss.flatMap (fun s => List.range' s r)

def DisjointRuns (r : Nat) (ss : List Nat) : Prop :=
  ss.Pairwise (fun s t => s+r ≤ t ∨ t+r ≤ s)

theorem points_length (r : Nat) (ss : List Nat) :
    (points r ss).length = ss.length * r := by
  induction ss with
  | nil => simp [points]
  | cons s ss ih =>
    simp only [points, List.flatMap_cons, List.length_append, List.length_range', List.length_cons]
    change r + (points r ss).length = (ss.length+1)*r
    rw [ih, Nat.add_mul, Nat.one_mul, Nat.add_comm]

theorem points_nodup (r : Nat) (ss : List Nat) (hd : DisjointRuns r ss) :
    (points r ss).Nodup := by
  induction ss with
  | nil => simp [points]
  | cons s ss ih =>
    rw [DisjointRuns, List.pairwise_cons] at hd
    change (List.range' s r ++ points r ss).Nodup
    apply List.nodup_append.mpr
    refine ⟨List.nodup_range', ih hd.2, ?_⟩
    intro x hx y hy he
    subst y
    have hx' := in_range.mp hx
    obtain ⟨t, ht, hxt⟩ := List.mem_flatMap.mp hy
    have hxt' := in_range.mp hxt
    have h := hd.1 t ht
    omega

/-- A disjoint family of length-r integer intervals in an interval of H slots. -/
theorem run_capacity (r l H : Nat) (ss : List Nat)
    (hd : DisjointRuns r ss)
    (hc : ∀ s ∈ ss, l ≤ s ∧ s+r ≤ l+H) : ss.length*r ≤ H := by
  have sub : ∀ x ∈ points r ss, x ∈ List.range' l H := by
    intro x hx
    obtain ⟨s, hs, hxs⟩ := List.mem_flatMap.mp hx
    have h1 := hc s hs
    have h2 := in_range.mp hxs
    exact in_range.mpr (by omega)
  have cap := List.Nodup.length_le_of_subset (points_nodup r ss hd) sub
  rw [points_length, List.length_range'] at cap
  exact cap

/-- Saturation leaves a gap only at a residue in the leftover t slots. -/
theorem full_column_gap (r H q t x c : Nat)
    (ht : t<r) (hH : H=r*q+t)
    (hc : c≤q) (hleft : r*c≤x) (hright : r*(q-c)≤H-x-1)
    (hx : x<H) : x % r < t := by
  have hsplit : r*(q-c)+r*c=r*q := by
    rw [← Nat.mul_add]
    congr 1
    omega
  have hg : x-r*c<t := by omega
  have hg2 : x-r*c<r := by omega
  have he : x = (x-r*c)+r*c := by omega
  calc
    x%r = ((x-r*c)+r*c)%r := congrArg (· % r) he
    _ = (x-r*c)%r := Nat.add_mul_mod_self_left _ _ _
    _ = x-r*c := Nat.mod_eq_of_lt hg2
    _ < t := hg

/-- Equal residues within a half-open interval of length m identify a point. -/
theorem nearby_residue_eq (m x y : Nat)
    (hxy : x≤y) (hshort : y<x+m) (hmod : x%m=y%m) : x=y := by
  have hd := Nat.mod_add_div x m
  have hd' := Nat.mod_add_div y m
  have hdiv : x/m≤y/m := Nat.div_le_div_right hxy
  by_cases heq : x/m=y/m
  · rw [heq, hmod] at hd
    omega
  · have hmul := Nat.mul_le_mul_left m (show x/m+1≤y/m by omega)
    rw [Nat.mul_add, Nat.mul_one] at hmul
    omega

/-- All occupied cells on a diagonal have the same h+i, not just modulo m. -/
theorem diagonal_sum_eq (m r h i h' i' : Nat)
    (_hr : r≤m) (hi : i<r) (hi' : i'<r)
    (hh : r≤h) (hh' : r≤h') (hm : h<m) (hm' : h'<m)
    (he : (h+i)%m=(h'+i')%m) : h+i=h'+i' := by
  rcases Nat.le_total (h+i) (h'+i') with hle | hle
  · exact nearby_residue_eq m _ _ hle (by omega) he
  · exact (nearby_residue_eq m _ _ hle (by omega) he.symm).symm

/-- Distinct columns on one diagonal have distinct leftover-slot residues. -/
theorem diagonal_remainders (l r h i h' i' : Nat)
    (hi : i<r) (hi' : i'<r) (hl : l≤h) (hl' : l≤h')
    (he : h+i=h'+i') (hne : i≠i') : (h-l)%r≠(h'-l)%r := by
  intro hmod
  rcases Nat.le_total h h' with hh | hh
  · have hh' := nearby_residue_eq r (h-l) (h'-l) (by omega) (by omega) hmod
    exact hne (by omega)
  · have hh' := nearby_residue_eq r (h'-l) (h-l) (by omega) (by omega) hmod.symm
    exact hne (by omega)

/-- Base slots from different column/rank pairs are distinct. -/
theorem base_injective (r i j i' j' : Nat) (hr : 0<r)
    (hi : i<r) (hi' : i'<r) (he : i+r*j=i'+r*j') : i=i' ∧ j=j' := by
  have hh := congrArg (· % r) he
  rw [Nat.add_mul_mod_self_left, Nat.add_mul_mod_self_left,
    Nat.mod_eq_of_lt hi, Nat.mod_eq_of_lt hi'] at hh
  subst i'
  have hm : r*j=r*j' := by omega
  exact ⟨rfl, Nat.eq_of_mul_eq_mul_left hr hm⟩

/-- Count a list of labels mapped injectively to the H slots. -/
theorem slot_count {α : Type} (ls : List α) (f : α → Nat) (H : Nat)
    (hn : ls.Nodup) (hinj : ∀ a ∈ ls, ∀ b ∈ ls, f a=f b → a=b)
    (hb : ∀ a ∈ ls, f a<H) : ls.length≤H := by
  have hn' : (ls.map f).Nodup := by
    induction ls with
    | nil => simp
    | cons a as ih =>
      rw [List.nodup_cons] at hn
      rw [List.map_cons, List.nodup_cons]
      constructor
      · intro h
        obtain ⟨b, hb', he⟩ := List.mem_map.mp h
        have hab := hinj a (by simp) b (by simp [hb']) he.symm
        subst b
        exact hn.1 hb'
      · exact ih hn.2 (fun a ha b hb' he => hinj a (by simp [ha]) b (by simp [hb']) he)
          (fun a ha => hb a (by simp [ha]))
  have hs : ∀ a ∈ ls.map f, a ∈ List.range H := by
    intro a ha
    obtain ⟨b, hb', he⟩ := List.mem_map.mp ha
    subst a
    exact List.mem_range.mpr (hb b hb')
  have hc := List.Nodup.length_le_of_subset hn' hs
  simpa using hc

inductive Demand where
  | regular : Nat → Nat → Demand
  | leftover : Nat → Nat → Demand
  deriving DecidableEq

def slot (r q l : Nat) : Demand → Nat
  | .regular i j => i+r*j
  | .leftover _ h => r*q+(h-l)%r

/-- The complete injection used in the full-component case. A regular label
corresponds to an interval or a nonsaturated uncovered column; each leftover
label corresponds to a saturated uncovered column. The bounds on each label
are supplied by run_capacity and full_column_gap. -/
theorem full_slots_bound (ls : List Demand) (r q t l diag : Nat)
    (hr : 0<r) (hn : ls.Nodup)
    (hreg : ∀ i j, .regular i j ∈ ls → i<r ∧ j<q)
    (hgap : ∀ i h, .leftover i h ∈ ls → i<r ∧ l≤h ∧ h+i=diag ∧ (h-l)%r<t) :
    ls.length≤r*q+t := by
  apply slot_count ls (slot r q l) (r*q+t) hn
  · intro a ha b hb he
    cases a with
    | regular i j =>
      have ha' := hreg i j ha
      cases b with
      | regular i' j' =>
        have hb' := hreg i' j' hb
        have hs := base_injective r i j i' j' hr ha'.1 hb'.1 he
        rw [hs.1, hs.2]
      | leftover i' h' =>
        have hmul := Nat.mul_le_mul_left r (show j+1≤q by omega)
        rw [Nat.mul_add, Nat.mul_one] at hmul
        simp [slot] at he
        omega
    | leftover i h =>
      have ha' := hgap i h ha
      cases b with
      | regular i' j' =>
        have hb' := hreg i' j' hb
        have hmul := Nat.mul_le_mul_left r (show j'+1≤q by omega)
        rw [Nat.mul_add, Nat.mul_one] at hmul
        simp [slot] at he
        omega
      | leftover i' h' =>
        have hb' := hgap i' h' hb
        by_cases hi : i=i'
        · have hh : h=h' := by omega
          rw [hi, hh]
        · have hne := diagonal_remainders l r h i h' i' ha'.1 hb'.1 ha'.2.1 hb'.2.1 (by omega) hi
          simp [slot] at he
          omega
  · intro a ha
    cases a with
    | regular i j =>
      have h := hreg i j ha
      have hmul := Nat.mul_le_mul_left r (show j+1≤q by omega)
      rw [Nat.mul_add, Nat.mul_one] at hmul
      simp [slot]
      omega
    | leftover i h =>
      have h := hgap i h ha
      simp [slot]
      omega

/-- In a truncated component every demand receives a regular (column,rank)
label with i+r*j at most N-l. -/
theorem truncated_slots_bound (ls : List (Nat×Nat)) (r X : Nat)
    (hr : 0<r) (hn : ls.Nodup)
    (hb : ∀ z ∈ ls, z.1<r ∧ z.1+r*z.2≤X) : ls.length≤X+1 := by
  apply slot_count ls (fun z => z.1+r*z.2) (X+1) hn
  · intro a ha b hb' he
    have h := base_injective r a.1 a.2 b.1 b.2 hr (hb a ha).1 (hb b hb').1 he
    exact Prod.ext h.1 h.2
  · intro a ha
    have h := (hb a ha).2
    omega


private theorem split_count (ss : List Nat) (r h : Nat) (hr : 0<r)
    (hgap : ∀ s ∈ ss, s+r≤h ∨ h<s) :
    (ss.filter (fun s => decide (s+r≤h))).length +
    (ss.filter (fun s => decide (h<s))).length = ss.length := by
  induction ss with
  | nil => simp
  | cons s ss ih =>
    have he := ih (fun a ha => hgap a (by simp [ha]))
    rcases hgap s (by simp) with hs | hs
    · have hnot : ¬ h<s := by omega
      simp [hs, hnot]
      omega
    · have hnot : ¬ s+r≤h := by omega
      simp [hs, hnot]
      omega

/-- The arithmetic gap bound follows from actual disjoint interval lists,
not an assumed count of intervals on either side. -/
theorem saturated_interval_gap (r l q t h : Nat) (ss : List Nat)
    (hr : 0<r) (ht : t<r) (hd : DisjointRuns r ss)
    (hc : ∀ s ∈ ss, l≤s ∧ s+r≤l+r*q+t)
    (hn : ss.length=q) (hl : l≤h) (hh : h<l+r*q+t)
    (hgap : ∀ s ∈ ss, s+r≤h ∨ h<s) : (h-l)%r<t := by
  let before := ss.filter (fun s => decide (s+r≤h))
  let after := ss.filter (fun s => decide (h<s))
  have hs : before.length+after.length=q := by
    change (ss.filter _).length+(ss.filter _).length=q
    rw [← hn]
    exact split_count ss r h hr hgap
  have hb : before.length*r≤h-l := by
    apply run_capacity r l (h-l) before (hd.filter _)
    intro s hm
    have he := List.mem_filter.mp hm
    have ha := hc s he.1
    have hr := of_decide_eq_true he.2
    omega
  have ha : after.length*r≤(l+r*q+t)-(h+1) := by
    apply run_capacity r (h+1) ((l+r*q+t)-(h+1)) after (hd.filter _)
    intro s hm
    have he := List.mem_filter.mp hm
    have ha := hc s he.1
    have hr := of_decide_eq_true he.2
    omega
  apply full_column_gap r (r*q+t) q t (h-l) before.length ht rfl (by omega)
  · rwa [Nat.mul_comm]
  · have hq : q-before.length=after.length := by omega
    rw [hq, Nat.mul_comm]
    omega
  · omega

/-- For a column at a truncated diagonal, all intervals strictly before
its cell fit in the preceding h-l slots. Intervals counted as hits are
unique by disjointness. -/
theorem truncated_before_capacity (r l h : Nat) (ss : List Nat)
    (_hr : 0<r) (hl : l≤h) (hd : DisjointRuns r ss)
    (hc : ∀ s ∈ ss, l≤s ∧ s≤h) :
    (ss.filter (fun s => decide (s+r≤h))).length*r≤h-l := by
  apply run_capacity r l (h-l) _ (hd.filter _)
  intro s hm
  have he := List.mem_filter.mp hm
  have ha := hc s he.1
  have hr := of_decide_eq_true he.2
  omega

theorem hit_unique (r h : Nat) (ss : List Nat) (hd : DisjointRuns r ss) :
    (ss.filter (fun s => decide (s≤h ∧ h<s+r))).length≤1 := by
  have hd' := hd.filter (fun s => decide (s≤h ∧ h<s+r))
  generalize he : ss.filter (fun s => decide (s≤h ∧ h<s+r)) = fs at hd' ⊢
  cases fs with
  | nil => simp
  | cons s fs =>
    cases fs with
    | nil => simp
    | cons t fs =>
      have hs : s ∈ ss.filter (fun s => decide (s≤h ∧ h<s+r)) := by rw [he]; simp
      have ht : t ∈ ss.filter (fun s => decide (s≤h ∧ h<s+r)) := by rw [he]; simp
      have hs' := of_decide_eq_true (List.mem_filter.mp hs).2
      have ht' := of_decide_eq_true (List.mem_filter.mp ht).2
      have hdis := (List.pairwise_cons.mp hd').1 t (by simp)
      omega

private theorem cut_count (ss : List Nat) (r h : Nat)
    (hc : ∀ s ∈ ss, s≤h) :
    (ss.filter (fun s => decide (s+r≤h))).length +
    (ss.filter (fun s => decide (s≤h ∧ h<s+r))).length = ss.length := by
  induction ss with
  | nil => simp
  | cons s ss ih =>
    have hs := hc s (by simp)
    have hi := ih (fun a ha => hc a (by simp [ha]))
    by_cases he : s+r≤h
    · have hnot : ¬ (s≤h ∧ h<s+r) := by omega
      simp only [List.filter_cons, he, hnot, decide_true, decide_false, Bool.false_eq_true, ite_true, ite_false, List.length_cons]
      omega
    · have hh : s≤h ∧ h<s+r := by omega
      simp only [List.filter_cons, he, hh, and_self, decide_true, decide_false, Bool.false_eq_true, ite_true, ite_false, List.length_cons]
      omega

/-- The actual number of truncated demands in a column is intervals plus
one if its diagonal cell is uncovered. Its highest assigned slot fits. -/
theorem truncated_column_slots (r l h i : Nat) (ss : List Nat)
    (hr : 0<r) (hl : l≤h) (_hi : i<r) (hd : DisjointRuns r ss)
    (hc : ∀ s ∈ ss, l≤s ∧ s≤h) :
    let hit := (ss.filter (fun s => decide (s≤h ∧ h<s+r))).length
    ∀ j < ss.length+1-hit, i+r*j ≤ h-l+i := by
  dsimp
  intro j hj
  have hs := cut_count ss r h (fun s hm => (hc s hm).2)
  have cap := truncated_before_capacity r l h ss hr hl hd hc
  have hj' : j≤(ss.filter (fun s => decide (s+r≤h))).length := by omega
  have hm := Nat.mul_le_mul_left r hj'
  rw [Nat.mul_comm] at cap
  omega

/-- A retained terminal interval covering the cell is active at its quotient. -/
theorem retained_hit_active (m r h s k t i : Nat)
    (hr : r≤m) (_hs : s≤h) (hh : h<s+r)
    (hret : s+i+t*m≤h+i+k*m) : t≤k := by
  by_cases he : t≤k
  · exact he
  · have hm := Nat.mul_le_mul_right m (show k+1≤t by omega)
    rw [Nat.add_mul, Nat.one_mul] at hm
    omega

#print axioms run_capacity
#print axioms saturated_interval_gap
#print axioms diagonal_sum_eq
#print axioms full_slots_bound
#print axioms truncated_slots_bound
#print axioms truncated_column_slots
#print axioms hit_unique
#print axioms retained_hit_active

end MarkerDiagonal4
