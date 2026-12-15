import RankSixCap
namespace RankSixLower

structure Rect where
  h : Nat
  c : Fin 4096

def area (r : Rect) : Nat := r.h * width r.c.val
def valid (r : Rect) : Prop := r.h ≤ cap r.c.val
def load (r : Rect) (j : Nat) : Nat := if r.c.val.testBit j then r.h else 0
def isHigh (r : Rect) : Bool := area r == 12
def isMid (r : Rect) : Bool := area r == 10
def hi (r : Rect) (j : Nat) : Nat := if isHigh r && r.c.val.testBit j then 1 else 0
def mid (r : Rect) (j : Nat) : Nat := if isMid r then load r j else 0

theorem area_cases (r : Rect) (hr : valid r) :
    area r ≤ 9 ∨ (area r = 10 ∧ 5 ≤ r.h) ∨ (area r = 12 ∧ r.h = 6 ∧ width r.c.val = 2) := by
  have hc := cap_check r.c.val r.c.isLt
  unfold valid at hr
  by_cases hw0 : width r.c.val = 0
  · simp [area,hw0]
  by_cases hw1 : width r.c.val = 1
  · have hh := Nat.le_trans hr (hc.1 hw1)
    simp [area,hw1]
    omega
  by_cases hw2 : width r.c.val = 2
  · have hh := Nat.le_trans hr (hc.2.1 hw2)
    simp [area,hw2]
    omega
  have hw3 : 3 ≤ width r.c.val := by omega
  have hm := Nat.mul_le_mul_left (width r.c.val) hr
  have hh := hc.2.2 hw3
  left
  unfold area
  rw [Nat.mul_comm]
  exact Nat.le_trans hm hh

theorem sum_map_add {α : Type} (l : List α) (f g : α → Nat) :
    (l.map (fun x => f x + g x)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_map_mul {α : Type} (l : List α) (f : α → Nat) (k : Nat) :
    (l.map (fun x => k * f x)).sum = k * (l.map f).sum := by
  induction l with
  | nil => simp
  | cons x xs ih => simp [ih,Nat.mul_add]

theorem sum_map_le {α : Type} (l : List α) (f g : α → Nat) (h : ∀ x ∈ l, f x ≤ g x) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons,List.sum_cons]
    omega

theorem sum_map_const {α : Type} (l : List α) (k : Nat) :
    (l.map (fun _ => k)).sum = l.length*k := by
  induction l with
  | nil => simp
  | cons x xs ih => simp [ih,Nat.add_mul,Nat.add_comm]

theorem sum_indicator {α : Type} (l : List α) (p : α → Bool) (k : Nat) :
    (l.map (fun x => if p x then k else 0)).sum = k * l.countP p := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    cases h:p x <;> simp [h,ih,Nat.mul_add,Nat.add_comm]

theorem sum_swap {α β : Type} (l : List α) (m : List β) (f : α → β → Nat) :
    (l.map (fun x => (m.map (f x)).sum)).sum = (m.map (fun y => (l.map (fun x => f x y)).sum)).sum := by
  induction l with
  | nil => simp only [List.map_nil,List.sum_nil]; rw [sum_map_const]; simp
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons,ih]
    rw [sum_map_add]

theorem load_sum (r : Rect) : ((List.range 12).map (load r)).sum = area r := by
  exact sum_indicator _ _ _

theorem hi_sum (r : Rect) (hr : valid r) :
    ((List.range 12).map (hi r)).sum = if isHigh r then 2 else 0 := by
  cases h : isHigh r with
  | true =>
    have ha : area r = 12 := by simpa [isHigh] using h
    have hw : width r.c.val = 2 := by
      rcases area_cases r hr with hh | hh | hh <;> omega
    have he : hi r = fun j => if r.c.val.testBit j then 1 else 0 := by
      funext j; simp [hi,h]
    rw [he,sum_indicator]
    simpa [width] using hw
  | false =>
    have he : hi r = fun _ => 0 := by funext j; simp [hi,h]
    rw [he,sum_map_const]; simp

theorem mid_sum (r : Rect) : ((List.range 12).map (mid r)).sum = if isMid r then 10 else 0 := by
  cases h : isMid r with
  | true =>
    have ha : area r = 10 := by simpa [isMid] using h
    have he : mid r = load r := by funext j; simp [mid,h]
    rw [he,load_sum]; exact ha
  | false =>
    have he : mid r = fun _ => 0 := by funext j; simp [mid,h]
    rw [he,sum_map_const]; simp


def colLoad (L : List Rect) (j : Nat) : Nat := (L.map (fun r => load r j)).sum
def highCount (L : List Rect) (j : Nat) : Nat := (L.map (fun r => hi r j)).sum
def midLoad (L : List Rect) (j : Nat) : Nat := (L.map (fun r => mid r j)).sum
def highs (L : List Rect) : Nat := L.countP isHigh
def mids (L : List Rect) : Nat := L.countP isMid
def totalArea (L : List Rect) : Nat := (L.map area).sum

theorem one_col_ineq (r : Rect) (hr : valid r) (j : Nat) :
    6 * hi r j + mid r j ≤ load r j := by
  rcases area_cases r hr with h | h | h
  · have hh : isHigh r = false := by simp [isHigh]; omega
    have hm : isMid r = false := by simp [isMid]; omega
    simp [hi,mid,hh,hm]
  · have hh : isHigh r = false := by simp [isHigh,h.1]
    have hm : isMid r = true := by simp [isMid,h.1]
    simp [hi,mid,hh,hm]
  · have hh : isHigh r = true := by simp [isHigh,h.1]
    have hm : isMid r = false := by simp [isMid,h.1]
    cases hb : r.c.val.testBit j <;> simp [hi,mid,load,hh,hm,hb,h.2.1]

theorem col_ineq (L : List Rect) (hv : ∀ r ∈ L, valid r) (j : Nat) :
    6 * highCount L j + midLoad L j ≤ colLoad L j := by
  have h := sum_map_le L (fun r => 6 * hi r j + mid r j) (fun r => load r j) (fun r hr => one_col_ineq r (hv r hr) j)
  rw [sum_map_add,sum_map_mul] at h
  exact h

theorem one_mid_zero_or_big (r : Rect) (hr : valid r) (j : Nat) :
    mid r j = 0 ∨ 5 ≤ mid r j := by
  cases hm : isMid r with
  | false => simp [mid,hm]
  | true =>
    have ha : area r = 10 := by simpa [isMid] using hm
    have hh : 5 ≤ r.h := by rcases area_cases r hr with h | h | h <;> omega
    cases hb : r.c.val.testBit j <;> simp [mid,hm,load,hb,hh]

theorem mid_zero_or_big (L : List Rect) (hv : ∀ r ∈ L, valid r) (j : Nat) :
    midLoad L j = 0 ∨ 5 ≤ midLoad L j := by
  induction L with
  | nil => simp [midLoad]
  | cons r rs ih =>
    have h := one_mid_zero_or_big r (hv r (by simp)) j
    have h' := ih (fun r hr => hv r (by simp [hr]))
    simp only [midLoad,List.map_cons,List.sum_cons] at h' ⊢
    omega

theorem col_budget (L : List Rect) (hv : ∀ r ∈ L, valid r) (j : Nat)
    (hb : colLoad L j ≤ 10) : midLoad L j + 10 * highCount L j ≤ 10 := by
  have h := col_ineq L hv j
  have hm := mid_zero_or_big L hv j
  omega

theorem highs_sum (L : List Rect) (hv : ∀ r ∈ L, valid r) :
    ((List.range 12).map (highCount L)).sum = 2 * highs L := by
  unfold highCount highs
  rw [← sum_swap]
  have he : L.map (fun r => ((List.range 12).map (hi r)).sum) = L.map (fun r => if isHigh r then 2 else 0) :=
    List.map_congr_left (fun r hr => hi_sum r (hv r hr))
  rw [he,sum_indicator]

theorem mids_sum (L : List Rect) :
    ((List.range 12).map (midLoad L)).sum = 10 * mids L := by
  unfold midLoad mids
  rw [← sum_swap]
  have he : L.map (fun r => ((List.range 12).map (mid r)).sum) = L.map (fun r => if isMid r then 10 else 0) :=
    List.map_congr_left (fun r _ => mid_sum r)
  rw [he,sum_indicator]

theorem area_total_col (L : List Rect) :
    ((List.range 12).map (colLoad L)).sum = totalArea L := by
  unfold colLoad totalArea
  rw [← sum_swap]
  have he : L.map (fun r => ((List.range 12).map (load r)).sum) = L.map area :=
    List.map_congr_left (fun r _ => load_sum r)
  rw [he]

theorem count_budget (L : List Rect) (hv : ∀ r ∈ L, valid r)
    (hb : ∀ j ∈ List.range 12, colLoad L j ≤ 10) : mids L + 2 * highs L ≤ 12 := by
  have h := sum_map_le (List.range 12) (fun j => midLoad L j + 10 * highCount L j) (fun _ => 10) (fun j hj => col_budget L hv j (hb j hj))
  rw [sum_map_add,sum_map_mul,mids_sum,highs_sum L hv,sum_map_const] at h
  simp at h
  omega

theorem one_area_bound (r : Rect) (hr : valid r) :
    area r ≤ 9 + (if isHigh r then 3 else 0) + (if isMid r then 1 else 0) := by
  rcases area_cases r hr with h | h | h
  · omega
  · simp [isHigh,isMid,h.1]
  · simp [isHigh,isMid,h.1]

theorem total_area_bound (L : List Rect) (hv : ∀ r ∈ L, valid r) :
    totalArea L ≤ 9 * L.length + 3 * highs L + mids L := by
  have h := sum_map_le L area (fun r => 9 + (if isHigh r then 3 else 0) + (if isMid r then 1 else 0)) (fun r hr => one_area_bound r (hv r hr))
  rw [sum_map_add,sum_map_add,sum_map_const,sum_indicator,sum_indicator] at h
  unfold totalArea highs mids
  omega

-- All actual rectangle partitions induce summaries satisfying these hypotheses.
theorem at_least_twelve (L : List Rect) (hv : ∀ r ∈ L, valid r)
    (hb : ∀ j ∈ List.range 12, colLoad L j = 10) : 12 ≤ L.length := by
  have hbudget := count_budget L hv (fun j hj => Nat.le_of_eq (hb j hj))
  have harea := total_area_bound L hv
  have htotal : totalArea L = 120 := by
    rw [← area_total_col]
    have he : (List.range 12).map (colLoad L) = (List.range 12).map (fun _ => 10) := List.map_congr_left hb
    rw [he,sum_map_const]
    decide
  omega

#print axioms at_least_twelve

-- Literal matrix rows are distinct and each of the twelve columns has ten ones.
theorem rows_nodup : rows.Nodup := by decide +kernel
theorem col_ten_fin : ∀ j : Fin 12, rows.countP (fun u => u.testBit j.val) = 10 := by decide +kernel

def contain (u : Nat) (c : Fin 4096) : Prop := ∀ j ∈ List.range 12, c.val.testBit j = true → u.testBit j = true

theorem contain_mask (u : Nat) (c : Fin 4096) (h : contain u c) : u &&& c.val = c.val := by
  apply Nat.eq_of_testBit_eq
  intro j
  rw [Nat.testBit_and]
  cases hb : c.val.testBit j with
  | false => simp
  | true =>
    have hj : j < 12 := by
      by_cases hj : j < 12
      · exact hj
      · have hp : 2^12 ≤ 2^j := Nat.pow_le_pow_right (by decide) (by omega)
        have hc : c.val < 2^j := Nat.lt_of_lt_of_le c.isLt hp
        have hf := Nat.testBit_lt_two_pow hc
        simp_all
    simp [h j (List.mem_range.mpr hj) hb]

structure ActualRect where
  rs : List Nat
  c : Fin 4096

def covers (r : ActualRect) (u j : Nat) : Bool := r.rs.contains u && r.c.val.testBit j
def summary (r : ActualRect) : Rect := ⟨r.rs.length,r.c⟩

-- Actual rectangles are arbitrary sets of rows and columns; the list of
-- rectangles covers every one exactly once and every zero zero times.
def Partition (L : List ActualRect) : Prop :=
    (∀ r ∈ L, r.rs.Nodup ∧ r.rs ⊆ rows) ∧
    (∀ u ∈ rows, ∀ j ∈ List.range 12, L.countP (fun r => covers r u j) = if u.testBit j then 1 else 0)

theorem partition_valid (L : List ActualRect) (hp : Partition L) (r : ActualRect) (hr : r ∈ L) : valid (summary r) := by
  have hsub : r.rs ⊆ rows.filter (fun u => u &&& r.c.val == r.c.val) := by
    intro u hu
    have hu' := (hp.1 r hr).2 hu
    apply List.mem_filter.mpr
    refine ⟨hu', ?_⟩
    apply beq_iff_eq.mpr
    apply contain_mask
    intro j hj hbit
    have hcov : covers r u j = true := by simp [covers,hu,hbit]
    have hpos : 0 < L.countP (fun q => covers q u j) := List.countP_pos_iff.mpr ⟨r,hr,hcov⟩
    rw [hp.2 u hu' j hj] at hpos
    cases hb : u.testBit j <;> simp_all
  unfold valid summary cap
  rw [List.countP_eq_length_filter]
  exact (hp.1 r hr).1.length_le_of_subset hsub

theorem rect_row_count (r : ActualRect) (hn : r.rs.Nodup) (hs : r.rs ⊆ rows) :
    rows.countP (fun u => r.rs.contains u) = r.rs.length := by
  rw [List.countP_eq_length_filter]
  have hd : (rows.filter (fun u => r.rs.contains u)).Nodup := List.Nodup.sublist List.filter_sublist rows_nodup
  apply List.Perm.length_eq
  apply (List.perm_ext_iff_of_nodup hd hn).mpr
  intro u
  simp only [List.mem_filter,List.contains_iff_mem]
  exact ⟨fun h => h.2, fun h => ⟨hs h,h⟩⟩

theorem rect_load_from_cells (r : ActualRect) (hn : r.rs.Nodup) (hs : r.rs ⊆ rows) (j : Nat) :
    (rows.map (fun u => if covers r u j then 1 else 0)).sum = load (summary r) j := by
  rw [sum_indicator]
  cases hbit : r.c.val.testBit j with
  | false => simp [covers,load,summary,hbit]
  | true =>
    simp [covers,load,summary,hbit]
    exact rect_row_count r hn hs

theorem partition_col_load (L : List ActualRect) (hp : Partition L) (j : Nat) (hj : j ∈ List.range 12) :
    colLoad (L.map summary) j = 10 := by
  unfold colLoad
  simp only [List.map_map,Function.comp_def]
  have he : L.map (fun r => load (summary r) j) = L.map (fun r => (rows.map (fun u => if covers r u j then 1 else 0)).sum) :=
    List.map_congr_left (fun r hr => (rect_load_from_cells r (hp.1 r hr).1 (hp.1 r hr).2 j).symm)
  rw [he,sum_swap]
  have he' : rows.map (fun u => (L.map (fun r => if covers r u j then 1 else 0)).sum) = rows.map (fun u => if u.testBit j then 1 else 0) := by
    apply List.map_congr_left
    intro u hu
    rw [sum_indicator,Nat.one_mul,hp.2 u hu j hj]
  rw [he',sum_indicator,Nat.one_mul]
  exact col_ten_fin ⟨j,List.mem_range.mp hj⟩

theorem signed_triple_partition_lower_bound (L : List ActualRect) (hp : Partition L) : 12 ≤ L.length := by
  have h := at_least_twelve (L.map summary) (by
    intro q hq
    obtain ⟨r,hr,he⟩ := List.mem_map.mp hq
    rw [← he]
    exact partition_valid L hp r hr) (partition_col_load L hp)
  simpa using h

#print axioms signed_triple_partition_lower_bound
end RankSixLower
