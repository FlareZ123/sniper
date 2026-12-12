import Std
set_option maxRecDepth 4096
set_option maxHeartbeats 3000000

/- Exact finite formulation of MO 515698. No Mathlib or native_decide. -/
namespace CyclicSeparation63
abbrev Point := Fin 102
abbrev Row := Bool × Point

def base : Bool → List Point
  | false => [0,1,4,43,54,71,74,85,98,100]
  | true  => [0,2,10,22,34,40,47,55,66,89]

def hits (r : Row) (x : Point) : Bool :=
  (base r.1).any (fun b => decide (b + r.2 = x))

def signature (rows : List Row) (x : Point) : List Bool :=
  rows.map (fun r => hits r x)

def Separates (rows : List Row) : Prop :=
  ∀ x y : Point, signature rows x = signature rows y → x = y

def Valid (rows : List Row) : Prop :=
  rows.Nodup ∧ rows.length = 19 ∧ Separates rows

def Original : Prop := ∃ rows : List Row, Valid rows

def uncovered (rows : List Row) (x : Point) : Prop :=
  signature rows x = List.replicate rows.length false

def ZeroFree : Prop := ∃ rows : List Row, Valid rows ∧ ∀ x, ¬ uncovered rows x

def OneZero : Prop := ∃ rows : List Row, Valid rows ∧ uncovered rows 0

theorem add_assoc102 (a b c : Point) : (a+b)+c = a+(b+c) := by
  apply Fin.ext
  simp only [Fin.val_add]
  omega

theorem add_right_inj102 (c : Point) : Function.Injective (fun a : Point => a+c) := by
  intro a b h
  have ha := a.isLt
  have hb := b.isLt
  have he := congrArg Fin.val h
  simp only [Fin.val_add] at he
  apply Fin.ext
  omega

theorem add_sub102 (a c : Point) : (a-c)+c = a := by
  apply Fin.ext
  have ha := a.isLt
  have hc := c.isLt
  simp only [Fin.val_add, Fin.val_sub]
  omega

theorem add_to_zero102 (a : Point) : a + (0-a) = 0 := by
  apply Fin.ext
  have ha := a.isLt
  simp only [Fin.val_add, Fin.val_sub]
  change (a.val + (102 - a.val + 0) % 102) % 102 = 0
  omega

def shiftRow (c : Point) (r : Row) : Row := (r.1, r.2+c)

theorem shiftRow_inj (c : Point) : Function.Injective (shiftRow c) := by
  intro a b h
  apply Prod.ext
  · have hh := congrArg (fun r : Row => r.1) h
    exact hh
  · have hh := congrArg (fun r : Row => r.2) h
    exact add_right_inj102 c hh

theorem nodup_map_inj {α β : Type} (f : α → β) (hf : Function.Injective f)
    (l : List α) (h : l.Nodup) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a t ih =>
    rw [List.nodup_cons] at h
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih h.2⟩
    intro hm
    rcases List.mem_map.mp hm with ⟨b,hb,he⟩
    exact h.1 (hf he ▸ hb)

theorem hits_shift (c : Point) (r : Row) (x : Point) :
    hits (shiftRow c r) (x+c) = hits r x := by
  unfold hits shiftRow
  apply List.any_congr rfl
  intro b
  change decide (b + (r.2+c) = x+c) = decide (b+r.2=x)
  have he : b + (r.2+c) = x+c ↔ b+r.2=x := by
    rw [←add_assoc102]
    exact ⟨fun h => add_right_inj102 c h, fun h => congrArg (fun y : Point => y+c) h⟩
  simp [he]

theorem signature_shift (c : Point) (rows : List Row) (x : Point) :
    signature (rows.map (shiftRow c)) (x+c) = signature rows x := by
  unfold signature
  rw [List.map_map]
  apply List.map_congr_left
  intro r _
  exact hits_shift c r x

theorem shift_separates (c : Point) (rows : List Row) (h : Separates rows) :
    Separates (rows.map (shiftRow c)) := by
  intro x y he
  have hx := signature_shift c rows (x-c)
  have hy := signature_shift c rows (y-c)
  rw [add_sub102] at hx hy
  have hxy : x-c = y-c := h _ _ (hx.symm.trans (he.trans hy))
  calc
    x = (x-c)+c := (add_sub102 x c).symm
    _ = (y-c)+c := congrArg (fun z : Point => z+c) hxy
    _ = y := add_sub102 y c

theorem at_most_one_uncovered (rows : List Row) (h : Separates rows)
    (x y : Point) (hx : uncovered rows x) (hy : uncovered rows y) : x = y :=
  h x y (hx.trans hy.symm)

theorem normalize_one_zero (rows : List Row) (h : Valid rows) (x : Point)
    (hx : uncovered rows x) : OneZero := by
  let c : Point := 0-x
  refine ⟨rows.map (shiftRow c), ⟨nodup_map_inj _ (shiftRow_inj c) _ h.1,
    by simpa using h.2.1, shift_separates c rows h.2.2⟩, ?_⟩
  unfold uncovered at hx ⊢
  have hs := signature_shift c rows x
  have hz : x+c = 0 := add_to_zero102 x
  rw [hz] at hs
  rw [hs, List.length_map]
  exact hx

theorem exact_split : Original ↔ ZeroFree ∨ OneZero := by
  constructor
  · intro ⟨rows,h⟩
    by_cases hz : ∃ x : Point, uncovered rows x
    · rcases hz with ⟨x,hx⟩
      exact Or.inr (normalize_one_zero rows h x hx)
    · exact Or.inl ⟨rows,h,fun x hx => hz ⟨x,hx⟩⟩
  · intro h
    rcases h with ⟨rows,h,_⟩ | ⟨rows,h,_⟩ <;> exact ⟨rows,h⟩

theorem literal_separation (rows : List Row) : Separates rows ↔
    ∀ x y : Point, x ≠ y → ∃ r ∈ rows, hits r x ≠ hits r y := by
  constructor
  · intro h x y hne
    by_cases hn : ∃ r ∈ rows, hits r x ≠ hits r y
    · exact hn
    · exfalso
      have he : ∀ r ∈ rows, hits r x = hits r y := by
        intro r hr
        by_cases hrr : hits r x = hits r y
        · exact hrr
        · exact False.elim (hn ⟨r,hr,hrr⟩)
      exact hne (h x y (List.map_eq_map_iff.mpr he))
  · intro h x y he
    by_cases hne : x = y
    · exact hne
    · obtain ⟨r,hr,hd⟩ := h x y hne
      exact False.elim (hd (List.map_eq_map_iff.mp he r hr))

-- Finite incidence accounting (no external theorem assumptions).
def weight (rows : List Row) (x : Point) : Nat :=
  rows.countP (fun r => hits r x)

def points : List Point := List.finRange 102

def rowPoints (r : Row) : List Point := (base r.1).map (fun b => b+r.2)

theorem rowPoints_nodup (r : Row) : (rowPoints r).Nodup := by
  unfold rowPoints
  apply nodup_map_inj _ (add_right_inj102 r.2)
  cases r.1 <;> decide

theorem rowPoints_length (r : Row) : (rowPoints r).length = 10 := by
  unfold rowPoints
  rw [List.length_map]
  cases r.1 <;> decide

theorem hits_iff_mem (r : Row) (x : Point) : hits r x = true ↔ x ∈ rowPoints r := by
  unfold hits rowPoints
  rw [List.any_eq_true, List.mem_map]
  simp

theorem row_weight (r : Row) : points.countP (hits r) = 10 := by
  rw [List.countP_eq_length_filter]
  have hn : (points.filter (hits r)).Nodup :=
    List.Nodup.sublist List.filter_sublist (List.nodup_finRange 102)
  have hs : points.filter (hits r) ⊆ rowPoints r := by
    intro x hx
    exact (hits_iff_mem r x).mp (List.mem_filter.mp hx).2
  have ht : rowPoints r ⊆ points.filter (hits r) := by
    intro x hx
    exact List.mem_filter.mpr ⟨List.mem_finRange x,(hits_iff_mem r x).mpr hx⟩
  have h1 := List.Nodup.length_le_of_subset hn hs
  have h2 := List.Nodup.length_le_of_subset (rowPoints_nodup r) ht
  rw [rowPoints_length] at h1 h2
  omega

theorem sum_count (l : List Point) (r : Row) (w : Point → Nat) :
    (l.map (fun x => w x + if hits r x then 1 else 0)).sum =
      (l.map w).sum + l.countP (hits r) := by
  induction l with
  | nil => simp
  | cons x t ih =>
    simp only [List.map_cons, List.sum_cons, List.countP_cons, ih]
    omega

theorem total_weight (rows : List Row) : (points.map (weight rows)).sum = 10*rows.length := by
  induction rows with
  | nil =>
    have hz : ∀ l : List Point, (l.map (weight [])).sum = 0 := by
      intro l; induction l with
      | nil => rfl
      | cons x t ih => simp [weight, ih]
    simpa using hz points
  | cons r t ih =>
    have h : (points.map (weight (r::t))).sum =
        (points.map (fun x => weight t x + if hits r x then 1 else 0)).sum := by
      apply congrArg List.sum
      apply List.map_congr_left
      intro x _
      exact List.countP_cons
    rw [h, sum_count, row_weight, ih, List.length_cons]
    omega

-- All possible singleton signatures of a prescribed length.
def singletonSignatures : Nat → List (List Bool)
  | 0 => []
  | n+1 => (true :: List.replicate n false) ::
      (singletonSignatures n).map (fun s => false :: s)

theorem singletonSignatures_length (n : Nat) : (singletonSignatures n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [singletonSignatures, ih]

theorem weight_zero_replicate (s : List Bool) :
    s.countP id = 0 ↔ s = List.replicate s.length false := by
  induction s with
  | nil => simp
  | cons b t ih =>
    rw [List.countP_cons, List.length_cons, List.replicate_succ]
    cases b <;> simp [ih]

theorem singleton_mem (s : List Bool) (h : s.countP id = 1) :
    s ∈ singletonSignatures s.length := by
  induction s with
  | nil => simp at h
  | cons b t ih =>
    cases b with
    | false =>
      have ht : t.countP id = 1 := by simpa [List.countP_cons] using h
      simp only [List.length_cons, singletonSignatures, List.mem_cons]
      exact Or.inr (List.mem_map.mpr ⟨t,ih ht,rfl⟩)
    | true =>
      have ht : t.countP id = 0 := by
        rw [List.countP_cons] at h
        simp only [id_eq, ite_true] at h
        omega
      simp only [List.length_cons, singletonSignatures, List.mem_cons]
      exact Or.inl (congrArg (fun t => true::t) ((weight_zero_replicate t).mp ht))

theorem signature_weight (rows : List Row) (x : Point) :
    (signature rows x).countP id = weight rows x := by
  simp [signature, weight, List.countP_map, Function.comp_def]

theorem singleton_bound (rows : List Row) (h : Separates rows) :
    (points.filter (fun x => weight rows x == 1)).length ≤ rows.length := by
  let l := points.filter (fun x => weight rows x == 1)
  have hl : l.Nodup := List.Nodup.sublist List.filter_sublist (List.nodup_finRange 102)
  have hn := nodup_map_inj (signature rows) (fun {a b} hxy => h a b hxy) l hl
  have hs : l.map (signature rows) ⊆ singletonSignatures rows.length := by
    intro s hm
    rcases List.mem_map.mp hm with ⟨x,hx,he⟩
    subst s
    have hw : weight rows x = 1 := by
      simpa using (List.mem_filter.mp hx).2
    have hs := singleton_mem (signature rows x) (by rwa [signature_weight])
    simpa [signature] using hs
  have hle := List.Nodup.length_le_of_subset hn hs
  rw [List.length_map, singletonSignatures_length] at hle
  exact hle

theorem uncovered_iff_zero (rows : List Row) (x : Point) :
    uncovered rows x ↔ weight rows x = 0 := by
  unfold uncovered
  rw [← signature_weight, weight_zero_replicate]
  simp [signature]

theorem normalized_zero_count (rows : List Row) (h : Separates rows)
    (hz : uncovered rows 0) : (points.filter (fun x => weight rows x == 0)).length = 1 := by
  let l := points.filter (fun x => weight rows x == 0)
  have hn : l.Nodup := List.Nodup.sublist List.filter_sublist (List.nodup_finRange 102)
  have hs : l ⊆ [0] := by
    intro x hx
    have hw : weight rows x = 0 := by simpa using (List.mem_filter.mp hx).2
    have he := at_most_one_uncovered rows h x 0 ((uncovered_iff_zero rows x).mpr hw) hz
    simp [he]
  have ht : ([0] : List Point) ⊆ l := by
    intro x hx
    have he : x=0 := List.eq_of_mem_singleton hx
    subst x
    exact List.mem_filter.mpr ⟨List.mem_finRange _,by simpa using (uncovered_iff_zero rows 0).mp hz⟩
  have h1 := List.Nodup.length_le_of_subset hn hs
  have h2 := List.Nodup.length_le_of_subset (by decide : ([0] : List Point).Nodup) ht
  change l.length ≤ 1 at h1
  change 1 ≤ l.length at h2
  exact Nat.le_antisymm h1 h2

-- Algebra of the total excess. Counts are all over the exact 102 points.
def W (rows : List Row) := points.map (weight rows)
def C (rows : List Row) := (W rows).countP (fun w => w > 0)
def S (rows : List Row) := (W rows).countP (fun w => w == 1)
def E (rows : List Row) := ((W rows).map (fun w => w-2)).sum

theorem local_weight_identity (a : Nat) :
    a + (if a == 1 then 1 else 0) = 2*(if a>0 then 1 else 0) + (a-2) := by
  by_cases h0 : a = 0
  · simp [h0]
  · by_cases h1 : a = 1
    · simp [h1]
    · have hp : a > 0 := by omega
      simp [h1,hp]
      omega

theorem count_identity (ws : List Nat) :
    ws.sum + ws.countP (fun w => w == 1) =
      2 * ws.countP (fun w => w > 0) + (ws.map (fun w => w-2)).sum := by
  induction ws with
  | nil => simp
  | cons a t ih =>
    simp only [List.sum_cons, List.countP_cons, List.map_cons]
    have ha := local_weight_identity a
    simp only [beq_iff_eq, decide_eq_true_eq] at ha ⊢
    omega

theorem complementary_count (ws : List Nat) :
    ws.countP (fun w => w > 0) + ws.countP (fun w => w == 0) = ws.length := by
  induction ws with
  | nil => rfl
  | cons a t ih =>
    simp only [List.countP_cons, List.length_cons]
    by_cases ha : a = 0
    · simp [ha] at *; omega
    · have hp : a > 0 := by omega
      simp [ha,hp] at *; omega

theorem normalized_deficit (rows : List Row) (h : Valid rows) (hz : uncovered rows 0) :
    E rows + (19 - S rows) = 7 := by
  have hS : S rows ≤ 19 := by
    unfold S W
    rw [List.countP_map, List.countP_eq_length_filter]
    simpa [Function.comp_def,h.2.1] using singleton_bound rows h.2.2
  have hC : C rows = 101 := by
    have hc := complementary_count (W rows)
    have hz1 := normalized_zero_count rows h.2.2 hz
    have hw : (W rows).countP (fun w => w == 0) = 1 := by
      unfold W
      rw [List.countP_map,List.countP_eq_length_filter]
      exact hz1
    have hl : (W rows).length = 102 := by simp [W,points]
    unfold C
    omega
  have hs : (W rows).sum = 190 := by
    unfold W
    rw [total_weight,h.2.1]
  have hi := count_identity (W rows)
  change (W rows).sum + S rows = 2*C rows + E rows at hi
  omega

-- Distinct labels really are distinct translated subsets.
-- Only 4*102 relative comparisons are needed; the universal check short-circuits
-- at a distinguishing point when the two relative rows differ.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem relative_rows_distinct : ∀ a b : Bool, ∀ t : Point,
    (∀ x : Point, hits (a,0) x = hits (b,t) x) → a=b ∧ t=0 := by decide

theorem row_hits_injective (r s : Row)
    (he : ∀ x : Point, hits r x = hits s x) : r = s := by
  let c : Point := 0-r.2
  have hr : r.2+c = 0 := add_to_zero102 r.2
  have hrel : ∀ x : Point, hits (r.1,0) x = hits (s.1,s.2+c) x := by
    intro x
    have h1 := hits_shift c r (x-c)
    have h2 := hits_shift c s (x-c)
    rw [add_sub102] at h1 h2
    change hits (r.1,r.2+c) x = hits r (x-c) at h1
    change hits (s.1,s.2+c) x = hits s (x-c) at h2
    rw [hr] at h1
    exact h1.trans ((he (x-c)).trans h2.symm)
  obtain ⟨hb,ht⟩ := relative_rows_distinct r.1 s.1 (s.2+c) hrel
  apply Prod.ext
  · exact hb
  · exact add_right_inj102 c (hr.trans ht.symm)

def allRows : List Row := (points.map (fun x => (false,x))) ++ (points.map (fun x => (true,x)))
def allowedRows : List Row := allRows.filter (fun r => !(hits r 0))
def rootRows : List Row := allowedRows.filter (fun r => hits r 32)
def rowCode (r : Row) : Nat := (if r.1 then 102 else 0)+r.2.val

theorem allRows_mem (r : Row) : r ∈ allRows := by
  rcases r with ⟨b,x⟩
  cases b <;> simp [allRows,points,List.mem_finRange]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exact_root_codes : rootRows.map rowCode =
    [32,34,36,49,60,63,80,91,112,124,132,134,147,181,189,196] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exact_allowed_count : allowedRows.length = 184 := by decide

theorem uncovered_rows (rows : List Row) (x : Point) (h : uncovered rows x) :
    ∀ r ∈ rows, hits r x = false := by
  intro r hr
  unfold uncovered signature at h
  have hmap : rows.map (fun r => hits r x) = rows.map (fun _ => false) := by
    rw [h]
    exact List.map_const.symm
  exact List.map_eq_map_iff.mp hmap r hr

theorem normalized_rows_allowed (rows : List Row) (hz : uncovered rows 0) :
    ∀ r ∈ rows, r ∈ allowedRows := by
  intro r hr
  exact List.mem_filter.mpr ⟨allRows_mem r, by simp [uncovered_rows rows 0 hz r hr]⟩

theorem normalized_root_exists (rows : List Row) (h : Valid rows) (hz : uncovered rows 0) :
    ∃ r ∈ rows, r ∈ rootRows := by
  have hsep := literal_separation rows |>.mp h.2.2
  obtain ⟨r,hr,hd⟩ := hsep 0 32 (by decide)
  have hfalse := uncovered_rows rows 0 hz r hr
  have htrue : hits r 32 = true := by
    rw [hfalse] at hd
    cases hq : hits r 32 <;> simp_all
  exact ⟨r,hr,List.mem_filter.mpr ⟨normalized_rows_allowed rows hz r hr,htrue⟩⟩

def H (rows : List Row) := (W rows).countP (fun w => 3 ≤ w)

theorem high_excess_bound (ws : List Nat) :
    ws.countP (fun w => 3 ≤ w) ≤ (ws.map (fun w => w-2)).sum := by
  induction ws with
  | nil => simp
  | cons a t ih =>
    simp only [List.countP_cons,List.map_cons,List.sum_cons]
    by_cases h : a >= 3 <;> simp [h] <;> omega

theorem max_weight_with_high (ws : List Nat) (a : Nat) (ha : a ∈ ws)
    (hH : 4 ≤ ws.countP (fun w => 3 ≤ w))
    (hE : (ws.map (fun w => w-2)).sum ≤ 7) : a ≤ 6 := by
  have hb : ∀ (ls : List Nat), a ∈ ls → a >= 3 →
      ls.countP (fun w => 3 ≤ w) + (a-3) ≤ (ls.map (fun w => w-2)).sum := by
    intro ls hmem hhigh
    induction ls with
    | nil => simp at hmem
    | cons b t ih =>
      simp only [List.mem_cons] at hmem
      simp only [List.countP_cons,List.map_cons,List.sum_cons]
      rcases hmem with he | ht
      · subst b
        have ht := high_excess_bound t
        simp [hhigh]
        omega
      · have ht' := ih ht
        by_cases h : b >= 3 <;> simp [h] <;> omega
  by_cases hh : a >= 3
  · have hi := hb ws ha hh
    omega
  · omega

theorem normalized_high_bounds (rows : List Row) (h : Valid rows) (hz : uncovered rows 0)
    (hH : H rows >= 4) :
    19 - S rows ≤ 3 ∧ E rows ≤ 7 ∧ ∀ x : Point, weight rows x ≤ 6 := by
  have he := normalized_deficit rows h hz
  have hh := high_excess_bound (W rows)
  change H rows ≤ E rows at hh
  refine ⟨by omega,by omega,?_⟩
  intro x
  apply max_weight_with_high (W rows) (weight rows x)
  · exact List.mem_map.mpr ⟨x,List.mem_finRange x,rfl⟩
  · exact hH
  · change E rows ≤ 7
    omega

#print axioms exact_split
#print axioms literal_separation
#print axioms total_weight
#print axioms singleton_bound
#print axioms normalized_deficit
#print axioms row_hits_injective
#print axioms exact_root_codes
#print axioms exact_allowed_count
#print axioms normalized_root_exists
#print axioms normalized_high_bounds
end CyclicSeparation63
