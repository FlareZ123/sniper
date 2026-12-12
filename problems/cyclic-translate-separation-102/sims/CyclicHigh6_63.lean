import CyclicSeparation63
set_option maxRecDepth 4096
set_option maxHeartbeats 3000000
namespace CyclicSeparation63

def Z (rows : List Row) := (W rows).countP (fun w => w == 0)

theorem singleton_count_bound (rows : List Row) (h : Valid rows) : S rows ≤ 19 := by
  unfold S W
  rw [List.countP_map,List.countP_eq_length_filter]
  simpa [Function.comp_def,h.2.1] using singleton_bound rows h.2.2

theorem zero_count_le_one (rows : List Row) (h : Separates rows) : Z rows ≤ 1 := by
  unfold Z W
  rw [List.countP_map,List.countP_eq_length_filter]
  let l := points.filter (fun x => weight rows x == 0)
  change l.length ≤ 1
  have hn : l.Nodup := List.Nodup.sublist List.filter_sublist (List.nodup_finRange 102)
  cases hl : l with
  | nil => simp
  | cons a t =>
    have ha : a ∈ l := by simp [hl]
    have hwa : weight rows a = 0 := by
      simpa using (List.mem_filter.mp ha).2
    have hs : l ⊆ [a] := by
      intro x hx
      have hw : weight rows x = 0 := by simpa using (List.mem_filter.mp hx).2
      have he := at_most_one_uncovered rows h x a
        ((uncovered_iff_zero rows x).mpr hw) ((uncovered_iff_zero rows a).mpr hwa)
      simp [he]
    simpa [hl] using List.Nodup.length_le_of_subset hn hs

theorem general_deficit (rows : List Row) (h : Valid rows) :
    E rows + (19 - S rows) = 5 + 2 * Z rows := by
  have hs := singleton_count_bound rows h
  have hz := zero_count_le_one rows h.2.2
  have hc := complementary_count (W rows)
  change C rows + Z rows = (W rows).length at hc
  have hl : (W rows).length = 102 := by simp [W,points]
  have hw : (W rows).sum = 190 := by unfold W; rw [total_weight,h.2.1]
  have hi := count_identity (W rows)
  change (W rows).sum + S rows = 2*C rows + E rows at hi
  omega

theorem nat_sum_perm {l t : List Nat} (h : l.Perm t) : l.sum = t.sum := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [ih]
  | swap a b t => simp [Nat.add_left_comm]
  | trans _ _ ih ih' => exact ih.trans ih'

theorem tight_high (ws : List Nat)
    (h : (ws.map (fun w => w-2)).sum = ws.countP (fun w => 3 ≤ w)) :
    ∀ a ∈ ws, a ≤ 3 := by
  induction ws with
  | nil => simp
  | cons a t ih =>
    have hh := high_excess_bound t
    simp only [List.map_cons,List.sum_cons,List.countP_cons] at h
    have ha : a ≤ 3 := by by_cases h3 : 3 ≤ a <;> simp [h3] at h <;> omega
    have ht : (t.map (fun w => w-2)).sum = t.countP (fun w => 3 ≤ w) := by
      by_cases h3 : 3 ≤ a <;> simp [h3] at h <;> omega
    intro b hb
    rcases List.mem_cons.mp hb with he | hm
    · simpa [he] using ha
    · exact ih ht b hm

theorem six_profile_list (ws : List Nat) (h6 : 6 ∈ ws)
    (hH : 4 ≤ ws.countP (fun w => 3 ≤ w))
    (hE : (ws.map (fun w => w-2)).sum ≤ 7) :
    (ws.map (fun w => w-2)).sum = 7 ∧
    ws.countP (fun w => w == 6) = 1 ∧
    ws.countP (fun w => w == 3) = 3 ∧
    ∀ w ∈ ws, w = 6 ∨ w ≤ 3 := by
  let t := ws.erase 6
  have hp : ws.Perm (6::t) := List.perm_cons_erase h6
  have he := nat_sum_perm (hp.map (fun w => w-2))
  simp only [List.map_cons,List.sum_cons] at he
  have hh := hp.countP_eq (fun w => 3 ≤ w)
  simp at hh
  have hte := high_excess_bound t
  have htt : (t.map (fun w => w-2)).sum = t.countP (fun w => 3 ≤ w) := by omega
  have ht := tight_high t htt
  have hc6 := hp.countP_eq (fun w => w == 6)
  have h0 : t.countP (fun w => w == 6) = 0 := by
    apply List.countP_eq_zero.mpr
    intro a ha
    have hle := ht a ha
    simp only [beq_iff_eq]
    omega
  have hc3 := hp.countP_eq (fun w => w == 3)
  have h3 : t.countP (fun w => w == 3) = t.countP (fun w => 3 ≤ w) := by
    apply List.countP_congr
    intro a ha
    have hle := ht a ha
    simp only [beq_iff_eq,decide_eq_true_eq]
    omega
  refine ⟨by omega,?_,?_,?_⟩
  · simp [h0] at hc6; exact hc6
  · simp [h3] at hc3; omega
  · intro w hw
    rcases List.mem_cons.mp (hp.mem_iff.mp hw) with h | h
    · exact Or.inl h
    · exact Or.inr (ht w h)

theorem six_profile (rows : List Row) (h : Valid rows) (hH : H rows ≥ 4)
    (x : Point) (hx : weight rows x = 6) :
    E rows = 7 ∧ S rows = 19 ∧ Z rows = 1 ∧
    (W rows).countP (fun w => w == 6) = 1 ∧
    (W rows).countP (fun w => w == 3) = 3 ∧
    ∀ y : Point, weight rows y = 6 ∨ weight rows y ≤ 3 := by
  have hd := general_deficit rows h
  have hz := zero_count_le_one rows h.2.2
  have hs := singleton_count_bound rows h
  have he : E rows ≤ 7 := by omega
  have hm : 6 ∈ W rows := List.mem_map.mpr ⟨x,List.mem_finRange x,hx⟩
  obtain ⟨he7,h6,h3,hrest⟩ := six_profile_list (W rows) hm hH he
  change E rows = 7 at he7
  refine ⟨he7,by omega,by omega,h6,h3,?_⟩
  intro y
  exact hrest _ (List.mem_map.mpr ⟨y,List.mem_finRange y,rfl⟩)

theorem weight_shift (c : Point) (rows : List Row) (x : Point) :
    weight (rows.map (shiftRow c)) (x+c) = weight rows x := by
  rw [←signature_weight, signature_shift, signature_weight]

theorem point_shift_perm (c : Point) : (points.map (fun x => x+c)).Perm points := by
  apply (List.perm_ext_iff_of_nodup
    (nodup_map_inj _ (add_right_inj102 c) _ (List.nodup_finRange 102))
    (List.nodup_finRange 102)).mpr
  intro a
  constructor
  · intro _; exact List.mem_finRange a
  · intro _; exact List.mem_map.mpr ⟨a-c,List.mem_finRange _,add_sub102 a c⟩

theorem weights_shift_perm (c : Point) (rows : List Row) :
    (W (rows.map (shiftRow c))).Perm (W rows) := by
  have hp := (point_shift_perm c).map (weight (rows.map (shiftRow c)))
  rw [List.map_map] at hp
  have he : (points.map ((weight (rows.map (shiftRow c))) ∘ (fun x => x+c))) = W rows := by
    apply List.map_congr_left
    intro x _
    exact weight_shift c rows x
  rw [he] at hp
  exact hp.symm

theorem normalize_six (rows : List Row) (h : Valid rows) (hH : H rows ≥ 4)
    (x : Point) (hx : weight rows x = 6) :
    ∃ rs : List Row, Valid rs ∧ H rs ≥ 4 ∧ weight rs 0 = 6 := by
  let c : Point := 0-x
  refine ⟨rows.map (shiftRow c),⟨nodup_map_inj _ (shiftRow_inj c) _ h.1,
    by simpa using h.2.1,shift_separates c rows h.2.2⟩,?_,?_⟩
  · have hh := (weights_shift_perm c rows).countP_eq (fun w => 3 ≤ w)
    change H (rows.map (shiftRow c)) = H rows at hh
    omega
  · have hw := weight_shift c rows x
    rw [add_to_zero102 x] at hw
    exact hw.trans hx

def starRows : List Row := allRows.filter (fun r => hits r 0)
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exact_star_codes : starRows.map rowCode =
    [0,2,4,17,28,31,48,59,98,101,102,115,138,149,157,164,170,182,194,202] := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem star_nodup : starRows.Nodup := by decide

def canonicalStar (rows : List Row) : List Row := starRows.filter (fun r => rows.contains r)

theorem canonical_star (rows : List Row) (h : rows.Nodup) (h6 : weight rows 0 = 6) :
    (canonicalStar rows).Sublist starRows ∧ (canonicalStar rows).length = 6 ∧
    (canonicalStar rows).Perm (rows.filter (fun r => hits r 0)) := by
  have hn : (canonicalStar rows).Nodup := List.Nodup.sublist List.filter_sublist star_nodup
  have hp : (canonicalStar rows).Perm (rows.filter (fun r => hits r 0)) := by
    apply (List.perm_ext_iff_of_nodup hn (List.Nodup.sublist List.filter_sublist h)).mpr
    intro r
    simp [canonicalStar,starRows,allRows_mem]
  refine ⟨List.filter_sublist,?_,hp⟩
  rw [hp.length_eq,←List.countP_eq_length_filter]
  exact h6

#print axioms general_deficit
#print axioms six_profile_list
#print axioms six_profile
#print axioms normalize_six
#print axioms exact_star_codes
#print axioms canonical_star
end CyclicSeparation63
