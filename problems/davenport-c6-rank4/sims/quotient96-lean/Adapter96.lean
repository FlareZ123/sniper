import Quotient96
import MeetPairs79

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
