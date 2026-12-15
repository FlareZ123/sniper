import Quotient96
import MeetPairs79
import SortedMeet65

namespace Adapter96
open Quotient96

theorem total_eq (l : List V) : Quotient96.total l=MeetPairs79.total l := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [Quotient96.total,MeetPairs79.total,ih]; rfl

theorem sublist_sum {s l : List V} (h : s.Sublist l) :
    total s ∈ MeetPairs79.sums l := by
  induction h with
  | slnil => simp [total,MeetPairs79.sums,zero,MeetPairs79.zero]
  | cons a h ih => exact List.mem_append.mpr (Or.inl ih)
  | cons_cons a h ih => exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨_,ih,rfl⟩))

theorem sublist_nonempty_sum {s l : List V} (h : s.Sublist l) (hn : s≠[]) :
    total s ∈ MeetPairs79.nonemptySums l := by
  induction h with
  | slnil => contradiction
  | cons a h ih => exact List.mem_append.mpr (Or.inl (ih hn))
  | cons_cons a h ih => exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨_,sublist_sum h,rfl⟩))

theorem good_to_fullGood {l : List V} {Fbad : V → Prop} (hg : MeetPairs79.Good l Fbad) :
    FullGood Fbad l := by
  intro s hsub hn hbad
  have h := hg (total s) (sublist_nonempty_sum hsub hn)
  rcases hbad with hz | hf
  · exact h.1 hz
  · exact h.2 hf

-- The exact terminal theorem on the former representation follows without
-- requiring any additional arithmetic or assumptions about equal labels.
theorem transfer (D : List V) (Fbad : V → Prop) (S : V)
    (exclude : ∀ l : List V, l.length=13 → (∀ x∈l,x∈D) → total l=S → FullGood Fbad l → False)
    (l : List V) (hl : l.length=13) (hD : ∀ x∈l,x∈D)
    (ht : MeetPairs79.total l=S) (hg : MeetPairs79.Good l Fbad) : False :=
  exclude l hl hD ((total_eq l).trans ht) (good_to_fullGood hg)

#print axioms transfer
end Adapter96

-- Every subset-sum witness is an indexed sublist, including the empty sum.
-- This is the converse of sublist_sum above and prevents a representation
-- mismatch between the original Good predicate and the certificate calculus.
theorem sums_sublist {l : List V} {x : V} (hx : x ∈ MeetPairs79.sums l) :
    ∃ s : List V, s.Sublist l ∧ MeetPairs79.total s = x := by
  induction l generalizing x with
  | nil =>
    have hx0 : x = MeetPairs79.zero := by simpa [MeetPairs79.sums] using hx
    subst x
    exact ⟨[], List.Sublist.slnil, rfl⟩
  | cons a l ih =>
    simp only [MeetPairs79.sums, List.mem_append, List.mem_map] at hx
    rcases hx with hx | ⟨w, hw, hwx⟩
    · obtain ⟨s, hs, ht⟩ := ih hx
      exact ⟨s, List.Sublist.cons a hs, ht⟩
    · obtain ⟨s, hs, ht⟩ := ih hw
      refine ⟨a::s, List.Sublist.cons_cons a hs, ?_⟩
      simpa [MeetPairs79.total, ht] using hwx

theorem nonempty_sum_sublist {l : List V} {x : V}
    (hx : x ∈ MeetPairs79.nonemptySums l) :
    ∃ s : List V, s.Sublist l ∧ s ≠ [] ∧ MeetPairs79.total s = x := by
  induction l generalizing x with
  | nil => simp [MeetPairs79.nonemptySums] at hx
  | cons a l ih =>
    simp only [MeetPairs79.nonemptySums, List.mem_append, List.mem_map] at hx
    rcases hx with hx | ⟨w, hw, hwx⟩
    · obtain ⟨s, hs, hn, ht⟩ := ih hx
      exact ⟨s, List.Sublist.cons a hs, hn, ht⟩
    · obtain ⟨s, hs, ht⟩ := sums_sublist hw
      refine ⟨a::s, List.Sublist.cons_cons a hs, by simp, ?_⟩
      simpa [MeetPairs79.total, ht] using hwx

theorem fullGood_to_good {l : List V} {Fbad : V → Prop}
    (hg : FullGood Fbad l) : MeetPairs79.Good l Fbad := by
  intro x hx
  obtain ⟨s, hs, hn, ht⟩ := nonempty_sum_sublist hx
  have hsum : total s = x := by
    calc
      total s = MeetPairs79.total s := total_eq s
      _ = x := ht
  have hsafe := hg s hs hn
  have hgood : total s ≠ zero ∧ ¬ Fbad (total s) := by
    constructor
    · intro hz
      exact hsafe (Or.inl hz)
    · intro hf
      exact hsafe (Or.inr hf)
  rw [hsum] at hgood
  exact hgood

theorem good_iff_fullGood {l : List V} {Fbad : V → Prop} :
    MeetPairs79.Good l Fbad ↔ FullGood Fbad l :=
  ⟨good_to_fullGood, fullGood_to_good⟩

theorem exclusion_iff {D : List V} {Fbad : V → Prop} {S : V} :
    (∀ l : List V, l.length=13 → (∀ x∈l, x∈D) → total l=S →
      MeetPairs79.Good l Fbad → False) ↔
    (∀ l : List V, l.length=13 → (∀ x∈l, x∈D) → total l=S →
      FullGood Fbad l → False) := by
  constructor
  · intro h l hl hD ht hg
    exact h l hl hD ht (fullGood_to_good hg)
  · intro h l hl hD ht hg
    exact h l hl hD ht (good_to_fullGood hg)

theorem exclude_implies_sorted_no_survivor
    (D : List V) (F : V → Bool) (S : V) (hF0 : F zero = false)
    (hExcl : ∀ l : List V, l.length=13 → (∀ x∈l, x∈D) →
      total l=S → FullGood (fun x => F x = true) l → False) :
    SortedMeet65.survivor D F S = false := by
  cases hs : SortedMeet65.survivor D F S with
  | false => rfl
  | true =>
    obtain ⟨l, hl, hD, ht, hg⟩ :=
      (SortedMeet65.survivor_iff D F S hF0).1 hs
    exact False.elim (hExcl l hl hD ht (good_to_fullGood hg))

#print axioms sums_sublist
#print axioms nonempty_sum_sublist
#print axioms fullGood_to_good
#print axioms good_iff_fullGood
#print axioms exclusion_iff
#print axioms exclude_implies_sorted_no_survivor

end Adapter96
