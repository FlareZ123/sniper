import ParkingExact67

namespace Parking67
set_option maxHeartbeats 3000000

/-- Luck at the last request in an actual chronological run. -/
theorem fhmsMask_append (fs pre post : List Nat) :
    fhmsMask fs (pre++post)=fhmsMask fs pre ++ fhmsMask (run fs pre) post := by
  induction pre generalizing fs with
  | nil => simp [fhmsMask,run_nil]
  | cons p ps ih => simp [fhmsMask,run_cons,ih]

/-- The AFM reversed-unlucky bits are literally the complement of reversed
    chronological lucky bits in the finite line with slot 1 unavailable. -/
theorem afm_literal_reverse (m : Nat) (ps : List Nat) :
    afmReverseUnlucky m ps.reverse = ((fhmsMask (realSpaces m) ps).reverse.map not) := by
  have h : ∀ qs : List Nat, afmReverseUnlucky m qs = ((fhmsMask (realSpaces m) qs.reverse).reverse.map not) := by
    intro qs
    induction qs with
    | nil => rfl
    | cons p qs ih =>
      rw [List.reverse_cons,fhmsMask_append,List.reverse_append,List.map_append]
      simp [afmReverseUnlucky,fhmsMask,ih]
  simpa using h ps.reverse

theorem ypf_reverse {u : Nat → Nat} {n : Nat} {ps : List Nat} :
    YPF u n ps.reverse ↔ YPF u n ps := by
  simp [YPF,low,List.countP_reverse]

theorem yWords_reverse_perm (u : Nat → Nat) (n : Nat) :
    ((yWords u n).map List.reverse).Perm (yWords u n) := by
  have hn := yWords_nodup u n
  have hr := nodup_map_inj hn (fun a b h => List.reverse_inj.mp h)
  apply (List.perm_ext_iff_of_nodup hr hn).mpr
  intro a
  constructor
  · intro hm
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hm
    exact mem_yWords.mpr (ypf_reverse.mpr (mem_yWords.mp hb))
  · intro hm
    exact List.mem_map.mpr ⟨a.reverse,mem_yWords.mpr (ypf_reverse.mpr (mem_yWords.mp hm)),List.reverse_reverse _⟩

/-- Direct literal equation (5.1): both words are chronological; on the AFM
    side, reverse the lucky bits and complement them. No hidden reindexing. -/
theorem AFM_FHMS_literal_5_1 {u : Nat → Nat} (hu : Grows u) (n : Nat) (target : List Bool) :
    (yWords u n).countP (fun ps => fhmsMask ((spaces n).map u) ps == target) =
    (yWords u n).countP (fun ps => ((fhmsMask (realSpaces (u n)) ps).reverse.map not) == target) := by
  rw [AFM_FHMS_exact_distribution hu n target]
  have he := (yWords_reverse_perm u n).countP_eq (fun ps => afmReverseUnlucky (u n) ps == target)
  rw [List.countP_map] at he
  rw [←he]
  apply List.countP_congr
  intro ps hm
  simp [afm_literal_reverse]

theorem AFM_FHMS_literal_positive_vector (y : List Nat) (hp : ∀ a∈y, 1≤a) (target : List Bool) :
    (yWords (ends y) y.length).countP (fun ps => fhmsMask ((spaces y.length).map (ends y)) ps == target) =
    (yWords (ends y) y.length).countP (fun ps => ((fhmsMask (realSpaces (ends y y.length)) ps).reverse.map not) == target) :=
  AFM_FHMS_literal_5_1 (ends_grow y hp) y.length target

#print axioms AFM_FHMS_literal_5_1
#print axioms AFM_FHMS_literal_positive_vector
end Parking67
