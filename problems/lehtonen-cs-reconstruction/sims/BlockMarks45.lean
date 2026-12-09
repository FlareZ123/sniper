import Std

/-! All-size marked-block coherence for the strong higher-block reconstruction theorem.
The hypotheses are the literal equal-type incidence conditions on all b-subsets. -/
namespace BlockMarks45

private def uniq {α : Type} [DecidableEq α] : List α → List α
  | [] => []
  | x :: xs => if x ∈ xs then uniq xs else x :: uniq xs

private theorem uniq_spec {α : Type} [DecidableEq α] (l : List α) :
    (uniq l).Nodup ∧ (uniq l).length ≤ l.length ∧ ∀ x, x ∈ uniq l ↔ x ∈ l := by
  induction l with
  | nil => simp [uniq]
  | cons a l ih =>
    obtain ⟨hn,hl,hm⟩ := ih
    by_cases h : a ∈ l
    · simp only [uniq, h, ite_true, List.length_cons]
      refine ⟨hn, by omega, ?_⟩
      intro x
      rw [hm, List.mem_cons]
      constructor
      · exact Or.inr
      · rintro (rfl | hx)
        · exact h
        · exact hx
    · simp only [uniq, h, ite_false, List.nodup_cons, List.length_cons, List.mem_cons]
      exact ⟨⟨fun ha => h ((hm a).mp ha), hn⟩, by omega, fun x => or_congr Iff.rfl (hm x)⟩

/-- Extend any list of at most b required points to a duplicate-free b-list inside the available set. -/
theorem extend_list {α : Type} [DecidableEq α] {req avail : List α} {b : Nat}
    (havail : avail.Nodup) (hsize : b ≤ avail.length)
    (hreq : req.length ≤ b) (hsub : req ⊆ avail) :
    ∃ l : List α, l.Nodup ∧ l.length = b ∧ req ⊆ l ∧ l ⊆ avail := by
  let r := uniq req
  obtain ⟨hrn, hrl, hrm⟩ := uniq_spec req
  have hrsub : r ⊆ avail := fun {_} hx => hsub ((hrm _).mp hx)
  let rest := avail.filter (fun x => decide (x ∉ r))
  have hrest : ∀ x, x ∈ rest ↔ x ∈ avail ∧ x ∉ r := by
    intro x
    simp [rest]
  have hcovered : avail ⊆ r ++ rest := by
    intro x hx
    rw [List.mem_append]
    by_cases hm : x ∈ r
    · exact Or.inl hm
    · exact Or.inr ((hrest x).mpr ⟨hx,hm⟩)
  have hlen := havail.length_le_of_subset hcovered
  rw [List.length_append] at hlen
  have hrle : r.length ≤ b := Nat.le_trans hrl hreq
  have htake : b-r.length ≤ rest.length := by omega
  let tail := rest.take (b-r.length)
  have htail : tail.Nodup := (List.take_sublist _ _).nodup ((List.filter_sublist).nodup havail)
  have htsub : tail ⊆ rest := List.take_subset _ _
  refine ⟨r ++ tail, ?_, ?_, ?_, ?_⟩
  · apply List.nodup_append.mpr
    refine ⟨hrn, htail, ?_⟩
    intro x hx y hy he
    subst y
    exact ((hrest x).mp (htsub hy)).2 hx
  · simp [tail, List.length_take, Nat.min_eq_left htake]
    omega
  · intro x hx
    exact List.mem_append.mpr (Or.inl ((hrm x).mpr hx))
  · intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · exact hrsub hx
    · exact ((hrest x).mp (htsub hx)).1

structure Block (n b : Nat) where
  elems : List (Fin n)
  nodup : elems.Nodup
  length_eq : elems.length = b

instance {n b : Nat} : Membership (Fin n) (Block n b) := ⟨fun I x => x ∈ I.elems⟩

private theorem mem_def {n b : Nat} {I : Block n b} {x : Fin n} : x ∈ I ↔ x ∈ I.elems := Iff.rfl

def Meets {n b : Nat} (I J : Block n b) : Prop := ∃ x, x ∈ I ∧ x ∈ J

def Apart {n b : Nat} (I J : Block n b) : Prop := ∀ x, x ∈ I → x ∉ J

def Coherent {n b : Nat} (q : Block n b → Fin n) : Prop :=
  (∀ I J, Apart I J → (q I ∈ J ↔ q J ∈ I)) ∧
  (∀ I J, Meets I J → ((q I ∈ I ∨ q I ∈ J) ↔ (q J ∈ I ∨ q J ∈ J)))

/-- General block extension: the allowed list is given explicitly. -/
theorem extend_block {n b : Nat} {req avail : List (Fin n)}
    (hn : avail.Nodup) (hs : b ≤ avail.length) (hr : req.length ≤ b)
    (hsub : req ⊆ avail) : ∃ I : Block n b,
      req ⊆ I.elems ∧ I.elems ⊆ avail := by
  obtain ⟨l,hl,hb,h1,h2⟩ := extend_list hn hs hr hsub
  exact ⟨⟨l,hl,hb⟩,h1,h2⟩

/-- Any at most b required points avoiding c extend to a b-block avoiding c. -/
theorem extend_avoid_one {n b : Nat} (hsize : b+1 ≤ n) (req : List (Fin n))
    (hr : req.length ≤ b) {c : Fin n} (hc : c ∉ req) :
    ∃ I : Block n b, req ⊆ I.elems ∧ c ∉ I := by
  let avail := (List.finRange n).erase c
  have hn := (List.nodup_finRange n).erase c
  have hl : avail.length = n-1 := by
    simp [avail, List.length_erase_of_mem (List.mem_finRange c)]
  have hs : b ≤ avail.length := by omega
  have hsub : req ⊆ avail := by
    intro x hx
    apply (List.nodup_finRange n).mem_erase_iff.mpr
    exact ⟨fun he => hc (he ▸ hx),List.mem_finRange x⟩
  obtain ⟨I,h1,h2⟩ := extend_block hn hs hr hsub
  exact ⟨I,h1,fun h => ((List.nodup_finRange n).mem_erase_iff.mp (h2 h)).1 rfl⟩

/-- A disjoint b-block containing any specified outside point exists at n>=2b. -/
theorem disjoint_block {n b : Nat} (hsize : 2*b ≤ n) (hb : 1 ≤ b)
    (I : Block n b) (c : Fin n) (hc : c ∉ I) :
    ∃ J : Block n b, Apart I J ∧ c ∈ J := by
  let avail := (List.finRange n).filter (fun x => decide (x ∉ I.elems))
  have hn : avail.Nodup := List.filter_sublist.nodup (List.nodup_finRange n)
  have hm : ∀ x : Fin n, x ∈ avail ↔ x ∉ I := by
    intro x
    simp [avail, mem_def, List.mem_finRange]
  have hcovered : List.finRange n ⊆ I.elems ++ avail := by
    intro x _
    rw [List.mem_append]
    by_cases h : x ∈ I
    · exact Or.inl h
    · exact Or.inr ((hm x).mpr h)
  have hlen := (List.nodup_finRange n).length_le_of_subset hcovered
  rw [List.length_finRange,List.length_append,I.length_eq] at hlen
  have hs : b ≤ avail.length := by omega
  have hr : ([c] : List (Fin n)).length ≤ b := by simpa using hb
  have hsub : [c] ⊆ avail := by
    intro x hx
    have he := List.eq_of_mem_singleton hx
    subst x
    exact (hm c).mpr hc
  obtain ⟨J,h1,h2⟩ := extend_block hn hs hr hsub
  refine ⟨J, ?_, h1 List.mem_cons_self⟩
  intro x hi hj
  exact (hm x).mp (h2 hj) hi

/-- There is a b-block avoiding two specified distinct points. -/
theorem avoid_two {n b : Nat} (hsize : b+2 ≤ n) {a c : Fin n} (hac : a ≠ c) :
    ∃ L : Block n b, a ∉ L ∧ c ∉ L := by
  let first := (List.finRange n).erase a
  let avail := first.erase c
  have hnf : first.Nodup := (List.nodup_finRange n).erase a
  have hna : avail.Nodup := hnf.erase c
  have hc : c ∈ first := (List.nodup_finRange n).mem_erase_iff.mpr ⟨Ne.symm hac,List.mem_finRange c⟩
  have hlen : avail.length = n-2 := by
    simp [avail, List.length_erase_of_mem hc, first, List.length_erase_of_mem (List.mem_finRange a)]
    omega
  have hs : b ≤ avail.length := by omega
  obtain ⟨L,_,hsub⟩ := extend_block (req:=[]) hna hs (by simp) (by simp)
  refine ⟨L, ?_, ?_⟩
  · intro ha
    exact ((List.nodup_finRange n).mem_erase_iff.mp (hnf.mem_erase_iff.mp (hsub ha)).2).1 rfl
  · intro hc'
    exact (hnf.mem_erase_iff.mp (hsub hc')).1 rfl

/-- Coherence forces every mark to belong to its own block for b>=3 and n>=2b.
All finite-set existence claims in the analytic proof are established above. -/
theorem all_marks_good {n b : Nat} (hb : 3 ≤ b) (hn : 2*b ≤ n)
    (q : Block n b → Fin n) (hco : Coherent q) : ∀ I, q I ∈ I := by
  intro I
  apply Classical.byContradiction
  intro hbad
  let c := q I
  have hcI : c ∉ I := hbad
  obtain ⟨J,hdis,hcJ⟩ := disjoint_block hn (by omega) I c hcI
  let a := q J
  have haI : a ∈ I := (hco.1 I J hdis).mp hcJ
  have haJ : a ∉ J := hdis a haI
  have hac : a ≠ c := fun he => hcI (he ▸ haI)
  have hgood : ∀ K : Block n b, a ∈ K → c ∈ K → q K ∈ K := by
    intro K haK hcK
    have h1 := (hco.2 I K ⟨a,haI,haK⟩).mp (Or.inr hcK)
    have h2 := (hco.2 J K ⟨c,hcJ,hcK⟩).mp (Or.inr haK)
    rcases h1 with h1 | h1
    · rcases h2 with h2 | h2
      · exact False.elim (hdis (q K) h1 h2)
      · exact h2
    · exact h1
  have hab : ∀ H : Block n b, a ∈ H → c ∉ H → q H = c := by
    intro H haH hcH
    have hbadH : ¬(q H ∈ I ∨ q H ∈ H) := by
      intro h
      rcases (hco.2 I H ⟨a,haI,haH⟩).mpr h with h | h
      · exact hcI h
      · exact hcH h
    have hqH : q H ∉ H := fun h => hbadH (Or.inr h)
    apply Classical.byContradiction
    intro hne
    have hqa : q H ≠ a := fun he => hqH (he.symm ▸ haH)
    obtain ⟨K,hsub,hqK⟩ := extend_avoid_one (n:=n) (b:=b) (by omega)
      [a,c] (by simp; omega) (c:=q H) (by simp [hqa,hne])
    have haK : a ∈ K := hsub (by simp)
    have hcK : c ∈ K := hsub (by simp)
    have h := (hco.2 K H ⟨a,haK,haH⟩).mp (Or.inl (hgood K haK hcK))
    exact h.elim hqK hqH
  have hcb : ∀ H : Block n b, c ∈ H → a ∉ H → q H = a := by
    intro H hcH haH
    have hbadH : ¬(q H ∈ J ∨ q H ∈ H) := by
      intro h
      rcases (hco.2 J H ⟨c,hcJ,hcH⟩).mpr h with h | h
      · exact haJ h
      · exact haH h
    have hqH : q H ∉ H := fun h => hbadH (Or.inr h)
    apply Classical.byContradiction
    intro hne
    have hqc : q H ≠ c := fun he => hqH (he.symm ▸ hcH)
    obtain ⟨K,hsub,hqK⟩ := extend_avoid_one (n:=n) (b:=b) (by omega)
      [a,c] (by simp; omega) (c:=q H) (by simp [hqc,hne])
    have haK : a ∈ K := hsub (by simp)
    have hcK : c ∈ K := hsub (by simp)
    have h := (hco.2 K H ⟨c,hcK,hcH⟩).mp (Or.inl (hgood K haK hcK))
    exact h.elim hqK hqH
  obtain ⟨L,haL,hcL⟩ := avoid_two (n:=n) (b:=b) (by omega) hac
  have hLne : L.elems ≠ [] := by
    intro he
    have hl := L.length_eq
    rw [he,List.length_nil] at hl
    omega
  obtain ⟨x,hxL⟩ := List.exists_mem_of_ne_nil L.elems hLne
  have hxLc : x ≠ c := fun he => hcL (he ▸ hxL)
  have hxLa : x ≠ a := fun he => haL (he ▸ hxL)
  have hqLc : q L = c := by
    apply Classical.byContradiction
    intro hy
    obtain ⟨H,hsub,hcH⟩ := extend_avoid_one (n:=n) (b:=b) (by omega)
      [a,q L,x] (by simp; omega) (c:=c) (by simp [Ne.symm hac, Ne.symm hy, Ne.symm hxLc])
    have haH : a ∈ H := hsub (by simp)
    have hyH : q L ∈ H := hsub (by simp)
    have hxH : x ∈ H := hsub (by simp)
    have h := (hco.2 H L ⟨x,hxH,hxL⟩).mpr (Or.inl hyH)
    rw [hab H haH hcH] at h
    exact h.elim hcH hcL
  obtain ⟨H,hsub,haH⟩ := extend_avoid_one (n:=n) (b:=b) (by omega)
    [c,x] (by simp; omega) (c:=a) (by simp [hac, Ne.symm hxLa])
  have hcH : c ∈ H := hsub (by simp)
  have hxH : x ∈ H := hsub (by simp)
  have h := (hco.2 H L ⟨x,hxH,hxL⟩).mpr (Or.inl (hqLc.symm ▸ hcH))
  rw [hcb H hcH haH] at h
  exact h.elim haH haL

#print axioms extend_list
#print axioms extend_block
#print axioms extend_avoid_one
#print axioms disjoint_block
#print axioms avoid_two
#print axioms all_marks_good
end BlockMarks45
