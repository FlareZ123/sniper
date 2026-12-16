import Std

namespace MPFAllBias146

structure Triple (n : Nat) where
  row : Fin n
  a : Fin n
  b : Fin n

def endpoints {n : Nat} (ps : List (Triple n)) : List (Fin n) :=
  ps.flatMap fun p => [p.a,p.b]

def good {n : Nat} (R : List (Fin n)) (p : Triple n) : Bool :=
  decide (p.a ∉ R ∧ p.b ∉ R)

def blocker {n : Nat} (R : List (Fin n)) (p : Triple n) : Option (Fin n) :=
  if p.a ∈ R then some p.a else if p.b ∈ R then some p.b else none

theorem blockers_sublist {n : Nat} (R : List (Fin n)) (ps : List (Triple n)) :
    (ps.filterMap (blocker R)).Sublist (endpoints ps) := by
  induction ps with
  | nil => simp [endpoints]
  | cons p ps ih =>
    by_cases ha : p.a ∈ R
    · simpa [endpoints, blocker, ha] using List.Sublist.cons_cons p.a (List.Sublist.cons p.b ih)
    · by_cases hb : p.b ∈ R
      · simpa [endpoints, blocker, ha, hb] using List.Sublist.cons p.a (List.Sublist.cons_cons p.b ih)
      · simpa [endpoints, blocker, ha, hb] using List.Sublist.cons p.a (List.Sublist.cons p.b ih)

theorem blockers_subset {n : Nat} (R : List (Fin n)) (ps : List (Triple n)) :
    ps.filterMap (blocker R) ⊆ R := by
  intro v hv
  obtain ⟨p, _, hp⟩ := List.mem_filterMap.mp hv
  by_cases ha : p.a ∈ R
  · simp [blocker, ha] at hp
    simpa [← hp] using ha
  · by_cases hb : p.b ∈ R
    · simp [blocker, ha, hb] at hp
      simpa [← hp] using hb
    · simp [blocker, ha, hb] at hp

theorem good_blocker_partition {n : Nat} (R : List (Fin n)) (ps : List (Triple n)) :
    (ps.filter (good R)).length + (ps.filterMap (blocker R)).length = ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    by_cases ha : p.a ∈ R
    · simp [good, blocker, ha] at *
      omega
    · by_cases hb : p.b ∈ R
      · simp [good, blocker, ha, hb] at *
        omega
      · simp [good, blocker, ha, hb] at *
        omega

theorem good_count {n : Nat} (R : List (Fin n)) (ps : List (Triple n))
    (he : (endpoints ps).Nodup) :
    ps.length ≤ (ps.filter (good R)).length + R.length := by
  have hn := (blockers_sublist R ps).nodup he
  have hl := hn.length_le_of_subset (blockers_subset R ps)
  have hp := good_blocker_partition R ps
  omega

def remaining {n : Nat} (R : List (Fin n)) (S : List (Fin n)) : List (Fin n) :=
  S.filter fun v => decide (v ∉ R)

def support {n : Nat} (B : Fin n → Fin n → Bool) (R : List (Fin n)) (i : Fin n) : List (Fin n) :=
  remaining R ((List.finRange n).filter (B i))

def multi {n : Nat} (B : Fin n → Fin n → Bool) (R : List (Fin n)) : List (Fin n) :=
  (List.finRange n).filter fun i => decide (2 ≤ (support B R i).length)

def singleton {n : Nat} (S : List (Fin n)) : Option (Fin n) :=
  match S with
  | [v] => some v
  | _ => none

def singleRows {n : Nat} (B : Fin n → Fin n → Bool) (R : List (Fin n)) : List (Fin n) :=
  (List.finRange n).filterMap fun i => singleton (support B R i)

def nonfree {n : Nat} (B : Fin n → Fin n → Bool) (R : List (Fin n)) : List (Fin n) :=
  (remaining R (List.finRange n)).filter fun v => decide (v ∉ singleRows B R)

theorem filter_partition {V : Type} (p : V → Bool) (l : List V) :
    (l.filter p).length + (l.filter fun v => !(p v)).length = l.length := by
  induction l with
  | nil => rfl
  | cons v l ih => cases h : p v <;> simp [h] at * <;> omega

theorem remaining_count {n : Nat} (R : List (Fin n)) :
    n ≤ (remaining R (List.finRange n)).length + R.length := by
  let p : Fin n → Bool := fun v => decide (v ∉ R)
  have hp := filter_partition p (List.finRange n)
  have hn : ((List.finRange n).filter fun v => !(p v)).Nodup :=
    List.filter_sublist.nodup (List.nodup_finRange n)
  have hs : ((List.finRange n).filter fun v => !(p v)) ⊆ R := by
    intro v hv
    have hh := (List.mem_filter.mp hv).2
    simpa [p] using hh
  have hl := hn.length_le_of_subset hs
  rw [List.length_finRange] at hp
  change (remaining R (List.finRange n)).length + ((List.finRange n).filter fun v => !(p v)).length = n at hp
  omega

theorem singleton_multi_count {n : Nat} (S : Fin n → List (Fin n)) (l : List (Fin n)) :
    (l.filterMap fun i => singleton (S i)).length +
      (l.filter fun i => decide (2 ≤ (S i).length)).length ≤ l.length := by
  induction l with
  | nil => simp
  | cons i l ih =>
    cases h : S i with
    | nil => simp [h, singleton] at *; omega
    | cons a rest =>
      cases rest with
      | nil => simp [h, singleton] at *; omega
      | cons b tail => simp [h, singleton] at *; omega

theorem nonfree_plus_single {n : Nat} (B : Fin n → Fin n → Bool) (R : List (Fin n)) :
    (remaining R (List.finRange n)).length ≤ (nonfree B R).length + (singleRows B R).length := by
  let l := remaining R (List.finRange n)
  let p : Fin n → Bool := fun v => decide (v ∉ singleRows B R)
  have hp := filter_partition p l
  have hn : l.Nodup := List.filter_sublist.nodup (List.nodup_finRange n)
  have hn' : (l.filter fun v => !(p v)).Nodup := List.filter_sublist.nodup hn
  have hs : (l.filter fun v => !(p v)) ⊆ singleRows B R := by
    intro v hv
    have hh := (List.mem_filter.mp hv).2
    simpa [p] using hh
  have hl := hn'.length_le_of_subset hs
  change l.length ≤ (l.filter p).length + (singleRows B R).length
  omega

theorem good_support_multi {n : Nat} (B : Fin n → Fin n → Bool) (R : List (Fin n))
    (p : Triple n) (hg : good R p = true) (ha : B p.row p.a = true)
    (hb : B p.row p.b = true) (hab : p.a ≠ p.b) : p.row ∈ multi B R := by
  have hnot : p.a ∉ R ∧ p.b ∉ R := by simpa [good] using hg
  have h1 : p.a ∈ support B R p.row := by
    simp [support, remaining, ha, hnot.1, List.mem_finRange]
  have h2 : p.b ∈ support B R p.row := by
    simp [support, remaining, hb, hnot.2, List.mem_finRange]
  have hn : ([p.a,p.b] : List (Fin n)).Nodup := by simp [hab]
  have hs : [p.a,p.b] ⊆ support B R p.row := by
    intro v hv
    simp at hv
    rcases hv with hv | hv <;> simp_all
  have hl := hn.length_le_of_subset hs
  simp [multi, List.mem_finRange]
  simpa using hl

theorem good_rows_in_multi {n : Nat} (B : Fin n → Fin n → Bool) (R : List (Fin n))
    (ps : List (Triple n)) (hr : (ps.map Triple.row).Nodup)
    (hpair : ∀ p ∈ ps, B p.row p.a = true ∧ B p.row p.b = true ∧ p.a ≠ p.b) :
    (ps.filter (good R)).length ≤ (multi B R).length := by
  have hs : ((ps.filter (good R)).map Triple.row).Sublist (ps.map Triple.row) :=
    List.filter_sublist.map _
  have hn := hs.nodup hr
  have hm : (ps.filter (good R)).map Triple.row ⊆ multi B R := by
    intro i hi
    obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hi
    obtain ⟨hp', hg⟩ := List.mem_filter.mp hp
    obtain ⟨ha,hb,hab⟩ := hpair p hp'
    exact good_support_multi B R p hg ha hb hab
  simpa using hn.length_le_of_subset hm

-- Literal residual non-singleton bound for a packing of distinct generator rows
-- and pairwise disjoint endpoints, with arbitrary Boolean B and row error mask R.
theorem residual_nonfree_lower {n : Nat} (B : Fin n → Fin n → Bool) (R : List (Fin n))
    (ps : List (Triple n)) (hr : (ps.map Triple.row).Nodup)
    (he : (endpoints ps).Nodup)
    (hpair : ∀ p ∈ ps, B p.row p.a = true ∧ B p.row p.b = true ∧ p.a ≠ p.b) :
    ps.length ≤ (nonfree B R).length + 2*R.length := by
  have h1 := good_count R ps he
  have h2 := good_rows_in_multi B R ps hr hpair
  have h3 := singleton_multi_count (support B R) (List.finRange n)
  have h4 : (singleRows B R).length + (multi B R).length ≤ n := by
    simpa [singleRows, multi, List.length_finRange] using h3
  have h5 := nonfree_plus_single B R
  have h6 := remaining_count R
  omega

theorem singleton_some_iff {n : Nat} (S : List (Fin n)) (v : Fin n) :
    singleton S = some v ↔ S = [v] := by
  cases S with
  | nil => simp [singleton]
  | cons a rest =>
    cases rest with
    | nil => simp [singleton]
    | cons b tail => simp [singleton]

theorem support_mem {n : Nat} (B : Fin n → Fin n → Bool) (R : List (Fin n))
    (i v : Fin n) : v ∈ support B R i ↔ B i v = true ∧ v ∉ R := by
  simp [support, remaining, List.mem_finRange, and_comm]

theorem support_nodup {n : Nat} (B : Fin n → Fin n → Bool) (R : List (Fin n))
    (i : Fin n) : (support B R i).Nodup := by
  exact List.filter_sublist.nodup (List.filter_sublist.nodup (List.nodup_finRange n))

theorem singleRows_mem {n : Nat} (B : Fin n → Fin n → Bool) (R : List (Fin n))
    (v : Fin n) : v ∈ singleRows B R ↔ ∃ i, support B R i = [v] := by
  simp [singleRows, List.mem_filterMap, singleton_some_iff, List.mem_finRange]

theorem nonfree_mem {n : Nat} (B : Fin n → Fin n → Bool) (R : List (Fin n))
    (v : Fin n) : v ∈ nonfree B R ↔ v ∉ R ∧ ∀ i, support B R i ≠ [v] := by
  simp [nonfree, remaining, List.mem_finRange, singleRows_mem, and_comm]

def product {n : Nat} (B C : Fin n → Fin n → Bool) (i j : Fin n) : Nat :=
  ((List.finRange n).filter fun w => B i w && C w j).length

-- A correct binary product column is a disjoint union of the selected
-- residual generator supports.  No Boolean-OR product assumption is used.
theorem distinct_selected_disjoint {n : Nat} (B C : Fin n → Fin n → Bool)
    (R : List (Fin n)) (j a b : Fin n) (hab : a ≠ b)
    (hSym : ∀ i v, B i v = B v i)
    (ha : C a j = true) (hb : C b j = true)
    (hcorrect : ∀ v, v ∉ R → product B C v j ≤ 1) :
    ∀ v, v ∈ support B R a → v ∉ support B R b := by
  intro v hva hvb
  obtain ⟨hva',hvr⟩ := (support_mem B R a v).mp hva
  obtain ⟨hvb',_⟩ := (support_mem B R b v).mp hvb
  have h1 : B v a = true := by rw [hSym v a]; exact hva'
  have h2 : B v b = true := by rw [hSym v b]; exact hvb'
  have hn : ([a,b] : List (Fin n)).Nodup := by simp [hab]
  have hs : [a,b] ⊆ (List.finRange n).filter (fun w => B v w && C w j) := by
    intro w hw
    simp at hw
    rcases hw with rfl | rfl <;> simp [List.mem_finRange, h1, h2, ha, hb]
  have hl := hn.length_le_of_subset hs
  have hbad := hcorrect v hvr
  simp [product] at hbad
  simp at hl
  omega

theorem selected_union_iff_positive {n : Nat} (B C : Fin n → Fin n → Bool)
    (R : List (Fin n)) (v j : Fin n) (hv : v ∉ R)
    (hSym : ∀ i w, B i w = B w i) :
    (∃ w, C w j = true ∧ v ∈ support B R w) ↔ 0 < product B C v j := by
  constructor
  · intro ⟨w,hc,hs⟩
    have hb := (support_mem B R w v).mp hs
    have hb' : B v w = true := by rw [hSym v w]; exact hb.1
    have hm : w ∈ (List.finRange n).filter (fun w => B v w && C w j) := by
      simp [List.mem_finRange, hb', hc]
    unfold product
    exact List.length_pos_iff.mpr (by intro h; rw [h] at hm; simp at hm)
  · intro hp
    unfold product at hp
    let L := (List.finRange n).filter (fun w => B v w && C w j)
    have hne : L ≠ [] := List.length_pos_iff.mp hp
    cases hL : L with
    | nil => exact False.elim (hne hL)
    | cons w tail =>
      have hm : w ∈ L := by simp [hL]
      have hw := (List.mem_filter.mp hm).2
      have hw' : B v w = true ∧ C w j = true := by simpa using hw
      refine ⟨w, hw'.2, (support_mem B R w v).mpr ⟨?_,hv⟩⟩
      rw [hSym w v]; exact hw'.1

inductive Class where | X | Y | Z deriving DecidableEq

theorem cross_orientation (a b : Class)
    (hX : ¬ (a = .X ∧ b = .X)) (hY : ¬ (a = .Y ∧ b = .Y)) :
    (a ≠ .X ∧ b ≠ .Y) ∨ (b ≠ .X ∧ a ≠ .Y) := by
  cases a <;> cases b <;> simp_all

#print axioms blockers_sublist
#print axioms blockers_subset
#print axioms good_blocker_partition
#print axioms good_count
#print axioms filter_partition
#print axioms remaining_count
#print axioms singleton_multi_count
#print axioms nonfree_plus_single
#print axioms good_support_multi
#print axioms good_rows_in_multi
#print axioms residual_nonfree_lower
#print axioms support_nodup
#print axioms nonfree_mem
#print axioms distinct_selected_disjoint
#print axioms selected_union_iff_positive
#print axioms cross_orientation

end MPFAllBias146
