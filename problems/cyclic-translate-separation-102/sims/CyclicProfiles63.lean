import CyclicHigh6_63
set_option maxRecDepth 4096
set_option maxHeartbeats 3000000
namespace CyclicSeparation63

def countWeight (ws : List Nat) (k : Nat) := ws.countP (fun w => w == k)

-- All excess above weight two and all high points are accounted for by
-- the four possible high weights, after the previously proved bound six.
theorem histogram_high (ws : List Nat) (hb : ∀ w ∈ ws, w ≤ 6) :
    ws.countP (fun w => 3 ≤ w) = countWeight ws 3 + countWeight ws 4 +
      countWeight ws 5 + countWeight ws 6 ∧
    (ws.map (fun w => w-2)).sum = countWeight ws 3 + 2*countWeight ws 4 +
      3*countWeight ws 5 + 4*countWeight ws 6 := by
  induction ws with
  | nil => simp [countWeight]
  | cons a t ih =>
    obtain ⟨hh,he⟩ := ih (fun w hw => hb w (List.mem_cons_of_mem _ hw))
    have ha := hb a (by simp)
    have hac : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 ∨ a = 6 := by omega
    rcases hac with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      simp only [countWeight,List.countP_cons,List.map_cons,List.sum_cons] at hh he ⊢ <;>
      simp at * <;> constructor <;> omega

theorem high_bounds_general (rows : List Row) (h : Valid rows) (hh : H rows ≥ 4) :
    E rows ≤ 7 ∧ 19-S rows ≤ 3 ∧ ∀ x : Point, weight rows x ≤ 6 := by
  have hd := general_deficit rows h
  have hz := zero_count_le_one rows h.2.2
  have he := high_excess_bound (W rows)
  change H rows ≤ E rows at he
  refine ⟨by omega,by omega,?_⟩
  intro x
  apply max_weight_with_high (W rows) (weight rows x)
  · exact List.mem_map.mpr ⟨x,List.mem_finRange x,rfl⟩
  · exact hh
  · change E rows ≤ 7
    omega

theorem countWeight_zero_of_bound (ws : List Nat) (k : Nat)
    (h : ∀ w ∈ ws, w < k) : countWeight ws k = 0 := by
  apply List.countP_eq_zero.mpr
  intro a ha
  have hh := h a ha
  simp only [beq_iff_eq]
  omega

theorem countWeight_pos_of_mem (ws : List Nat) (k : Nat) (h : k ∈ ws) :
    0 < countWeight ws k := by
  by_cases hz : countWeight ws k = 0
  · have hf := List.countP_eq_zero.mp hz k h
    simp at hf
  · omega

theorem five_profile (rows : List Row) (h : Valid rows) (hh : H rows ≥ 4)
    (x : Point) (hx : weight rows x = 5) (hb : ∀ y : Point, weight rows y ≤ 5) :
    Z rows = 1 ∧ countWeight (W rows) 5 = 1 ∧
      ((countWeight (W rows) 3 = 3 ∧ countWeight (W rows) 4 = 0 ∧ S rows = 18) ∨
       (countWeight (W rows) 3 = 4 ∧ countWeight (W rows) 4 = 0 ∧ S rows = 19) ∨
       (countWeight (W rows) 3 = 2 ∧ countWeight (W rows) 4 = 1 ∧ S rows = 19)) := by
  have hd := general_deficit rows h
  have hz := zero_count_le_one rows h.2.2
  have hs := singleton_count_bound rows h
  have hw : ∀ w ∈ W rows, w ≤ 5 := by
    intro w hw
    obtain ⟨y,_,rfl⟩ := List.mem_map.mp hw
    exact hb y
  obtain ⟨hH,hE⟩ := histogram_high (W rows) (fun w hw' => Nat.le_trans (hw w hw') (by decide))
  change H rows = _ at hH
  change E rows = _ at hE
  have hc6 := countWeight_zero_of_bound (W rows) 6 (fun w hw' => Nat.lt_succ_of_le (hw w hw'))
  have hc5 := countWeight_pos_of_mem (W rows) 5 (List.mem_map.mpr ⟨x,List.mem_finRange x,hx⟩)
  omega

-- The high anchor can be normalized by a translation for any multiplicity.
theorem normalize_high (rows : List Row) (h : Valid rows) (hh : H rows ≥ 4)
    (x : Point) (m : Nat) (hx : weight rows x = m) :
    ∃ rs : List Row, Valid rs ∧ H rs ≥ 4 ∧ weight rs 0 = m ∧ (W rs).Perm (W rows) := by
  let c : Point := 0-x
  have hp := weights_shift_perm c rows
  refine ⟨rows.map (shiftRow c),⟨nodup_map_inj _ (shiftRow_inj c) _ h.1,
    by simpa using h.2.1,shift_separates c rows h.2.2⟩,?_,?_,hp⟩
  · have hh' := hp.countP_eq (fun w => 3 ≤ w)
    change H (rows.map (shiftRow c)) = H rows at hh'
    omega
  · have hw := weight_shift c rows x
    rw [add_to_zero102 x] at hw
    exact hw.trans hx

theorem canonical_star_any (rows : List Row) (h : rows.Nodup) :
    (canonicalStar rows).Sublist starRows ∧ (canonicalStar rows).length = weight rows 0 ∧
    (canonicalStar rows).Perm (rows.filter (fun r => hits r 0)) := by
  have hn : (canonicalStar rows).Nodup := List.Nodup.sublist List.filter_sublist star_nodup
  have hp : (canonicalStar rows).Perm (rows.filter (fun r => hits r 0)) := by
    apply (List.perm_ext_iff_of_nodup hn (List.Nodup.sublist List.filter_sublist h)).mpr
    intro r
    simp [canonicalStar,starRows,allRows_mem]
  refine ⟨List.filter_sublist,?_,hp⟩
  rw [hp.length_eq,←List.countP_eq_length_filter]
  rfl

#print axioms histogram_high
#print axioms high_bounds_general
#print axioms five_profile
#print axioms normalize_high
#print axioms canonical_star_any
end CyclicSeparation63
