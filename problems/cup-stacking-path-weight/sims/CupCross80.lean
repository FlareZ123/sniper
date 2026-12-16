import Std

namespace CupCross80

def neg (A : List Int) : List Int := A.filter (fun x => decide (x < 0))
def mid (v : Nat) (A : List Int) : List Int := A.filter (fun x => decide (0 < x ∧ x < (v : Int)))
def high (v : Nat) (A : List Int) : List Int := A.filter (fun x => decide ((v : Int) < x))
def nearOne (A : List Int) : Nat := if (1 : Int) ∈ A then 1 else 0

theorem part (A : List Int) (v : Nat) (hv : 0 < v)
    (h0 : (0 : Int) ∉ A) (hvA : (v : Int) ∉ A) :
    A.length = (neg A).length + (mid v A).length + (high v A).length := by
  induction A with
  | nil => simp [neg, mid, high]
  | cons x xs ih =>
    have hx0 : x ≠ 0 := by intro h; apply h0; simp [h]
    have hxv : x ≠ (v : Int) := by intro h; apply hvA; simp [h]
    have hxs0 : (0 : Int) ∉ xs := by intro h; exact h0 (List.mem_cons_of_mem _ h)
    have hxsv : (v : Int) ∉ xs := by intro h; exact hvA (List.mem_cons_of_mem _ h)
    have he := ih hxs0 hxsv
    by_cases hn : x < 0
    · have hm : ¬ (0 < x ∧ x < (v : Int)) := by omega
      have hh : ¬ ((v : Int) < x) := by omega
      simp [neg, mid, high, hn, hm, hh] at he ⊢
      omega
    · by_cases hm : x < (v : Int)
      · have hb : 0 < x ∧ x < (v : Int) := by omega
        have hh : ¬ ((v : Int) < x) := by omega
        simp [neg, mid, high, hn, hb, hh] at he ⊢
        omega
      · have hb : ¬ (0 < x ∧ x < (v : Int)) := by omega
        have hh : (v : Int) < x := by omega
        simp [neg, mid, high, hn, hb, hh] at he ⊢
        omega

theorem neg_le {A G : List Int} (hA : A.Nodup) (hs : A ⊆ G) :
    (neg A).length ≤ (neg G).length := by
  apply List.Nodup.length_le_of_subset (List.Nodup.sublist List.filter_sublist hA)
  intro x hx
  simp only [neg, List.mem_filter, decide_eq_true_eq] at hx ⊢
  exact ⟨hs hx.1, hx.2⟩

-- A nodup list of labels strictly between 0 and v has at most v-1 entries.
theorem interval_bound (L : List Int) (v : Nat) (hL : L.Nodup)
    (h : ∀ x ∈ L, 0 < x ∧ x < (v : Int)) : L.length ≤ v - 1 := by
  let R := (List.range (v-1)).map (fun (n : Nat) => (n : Int) + 1)
  have hsub : L ⊆ R := by
    intro x hx
    have hx' := h x hx
    simp only [R, List.mem_map, List.mem_range]
    refine ⟨(x-1).toNat, ?_, ?_⟩ <;> omega
  have hle := hL.length_le_of_subset hsub
  simpa [R] using hle

theorem middle_bound {A G : List Int} {v : Nat} (hv : 0 < v)
    (hA : A.Nodup) (hs : A ⊆ G) (hvg : (v : Int) ∈ G) :
    (mid v A).length + 2 ≤ v + nearOne G := by
  let M := mid v A
  change M.length + 2 ≤ v + nearOne G
  have hM : M.Nodup := List.Nodup.sublist List.filter_sublist hA
  have hi : ∀ x ∈ M, 0 < x ∧ x < (v : Int) := by
    intro x hx
    exact (by simpa [M, mid] using (List.mem_filter.mp hx).2)
  by_cases hone : (1 : Int) ∈ G
  · have hb := interval_bound M v hM hi
    simp [nearOne, hone]
    omega
  · have hv2 : 2 ≤ v := by
      by_cases he : v = 1
      · exact False.elim (hone (by simpa [he] using hvg))
      · omega
    have hnot : (1 : Int) ∉ M := by
      intro hm
      apply hone
      exact hs ((List.mem_filter.mp hm).1)
    have hN : ((1 : Int) :: M).Nodup := List.nodup_cons.mpr ⟨hnot, hM⟩
    have hI : ∀ x ∈ ((1 : Int) :: M), 0 < x ∧ x < (v : Int) := by
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · omega
      · exact hi x hx
    have hb := interval_bound ((1 : Int) :: M) v hN hI
    simp only [List.length_cons] at hb
    simp [nearOne, hone]
    omega

-- A is the crossing-edge subtree (-d -> v), G is the final root group.
-- Each of its v+d labels is negative, strictly between 0 and v, or >v.
-- Label v itself is in G but not A; label 0 is not in A.
theorem strengthened_crossing (A G : List Int) (v d : Nat)
    (hv : 0 < v) (hA : A.Nodup) (hs : A ⊆ G)
    (hvg : (v : Int) ∈ G) (h0 : (0 : Int) ∉ A) (hvA : (v : Int) ∉ A)
    (hlen : A.length = v + d) :
    d + 2 ≤ (neg G).length + (high v A).length + nearOne G := by
  have hp := part A v hv h0 hvA
  have hn := neg_le hA hs
  have hm := middle_bound hv hA hs hvg
  omega

-- W is the monotone Pell staircase, using only W(1)=2,W(2)=3,W(4)=4.
-- The root defect lower bound charges negative labels, their additional
-- threshold losses (at least W(k+d)-W(d)), and the distinct label 1.
-- The internal edge charges high labels; all other move defects are >=0.
theorem mixed_defect_at_least_five (A G : List Int) (v d k D : Nat)
    (W : Nat → Nat) (hmono : ∀ a b, a ≤ b → W a ≤ W b)
    (h1 : W 1 = 2) (h2 : W 2 = 3) (h4 : W 4 = 4)
    (hv : 0 < v) (hd : 0 < d) (hk : v+d < k)
    (hA : A.Nodup) (hs : A ⊆ G) (hvg : (v : Int) ∈ G)
    (h0 : (0 : Int) ∉ A) (hvA : (v : Int) ∉ A) (hlen : A.length = v+d)
    (hdefect : (neg G).length + (high v A).length + nearOne G + (W (k+d) - W d) ≤ D) :
    5 ≤ D := by
  have hc := strengthened_crossing A G v d hv hA hs hvg h0 hvA hlen
  by_cases hd1 : d = 1
  · subst d
    have hw := hmono 4 (k+1) (by omega)
    omega
  · by_cases hd2 : d = 2
    · subst d
      have hw := hmono 4 (k+2) (by omega)
      omega
    · omega

#print axioms part
#print axioms neg_le
#print axioms interval_bound
#print axioms middle_bound
#print axioms strengthened_crossing
#print axioms mixed_defect_at_least_five
end CupCross80
