import Std

namespace LimitedLiteral11

-- A literal 16-vertex simple undirected graph, not just a bitmask predicate.
abbrev V := Fin 16
abbrev Subset := V → Bool

def vertices : List V := List.finRange 16

def rows : List Nat :=
  [0x417c, 0xb4c4, 0x710b, 0xab05, 0x4e61, 0xaa91, 0x5193, 0x9362,
   0x50cd, 0x8cb8, 0x7a12, 0xa638, 0x45c6, 0x8c2e, 0x1555, 0x2aaa]

def adj (v u : V) : Bool := rows[v.val]!.testBit u.val

def card (D : Subset) : Nat := vertices.countP D

def degree (v : V) : Nat := vertices.countP (adj v)

def dominates (D : Subset) : Prop :=
  ∀ v : V, D v = false → ∃ u : V, D u = true ∧ adj v u = true

def limited (k : Nat) (D : Subset) : Prop :=
  dominates D ∧ ∀ v : V, D v = true →
    vertices.countP (fun u => !D u && adj v u) ≤ k

def domB (D : Subset) : Bool :=
  vertices.all (fun v => D v || vertices.any (fun u => D u && adj v u))

def limB (k : Nat) (D : Subset) : Bool :=
  domB D && vertices.all (fun v => !D v || decide
    (vertices.countP (fun u => !D u && adj v u) ≤ k))

theorem domB_iff (D : Subset) : domB D = true ↔ dominates D := by
  simp only [domB, List.all_eq_true, List.any_eq_true, Bool.or_eq_true,
    Bool.and_eq_true, dominates, vertices, List.mem_finRange, true_implies,
    true_and]
  constructor
  · intro h v hv
    rcases h v with ht | hE
    · simp [hv] at ht
    · exact hE
  · intro h v
    cases hv : D v with
    | false => exact Or.inr (h v hv)
    | true => exact Or.inl rfl

theorem limB_iff (k : Nat) (D : Subset) : limB k D = true ↔ limited k D := by
  simp only [limB, Bool.and_eq_true, domB_iff, List.all_eq_true,
    vertices, List.mem_finRange, true_implies, Bool.or_eq_true,
    Bool.not_eq_true', limited]
  constructor
  · intro ⟨hd,h⟩
    refine ⟨hd, ?_⟩
    intro v hv
    rcases h v with hf | hc
    · simp [hv] at hf
    · exact of_decide_eq_true hc
  · intro ⟨hd,h⟩
    refine ⟨hd, ?_⟩
    intro v
    cases hv : D v with
    | false => exact Or.inl rfl
    | true => exact Or.inr (decide_eq_true (h v hv))

def fromMask (w : Nat) : Subset := fun v => w.testBit v.val

theorem mask_surjective (D : Subset) : ∃ w : Nat, w < 65536 ∧ fromMask w = D := by
  let b : BitVec 16 := BitVec.cast (List.length_ofFn) (BitVec.ofBoolListLE (List.ofFn D))
  refine ⟨b.toNat, b.isLt, ?_⟩
  funext v
  change b.getLsbD v.val = D v
  dsimp only [b]
  rw [BitVec.getLsbD_cast, BitVec.getLsbD_ofBoolListLE,
    List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (by simp [v.isLt]),
    Option.getD_some, List.getElem_ofFn]

theorem loopless : ∀ v : V, adj v v = false := by decide

theorem symmetric : ∀ v u : V, adj v u = adj u v := by decide

theorem regular : ∀ v : V, degree v = 7 := by decide

-- Paths of length at most three suffice for connectedness.
theorem connected : ∀ v u : V, v = u ∨ adj v u = true ∨
    (∃ w : V, adj v w = true ∧ adj w u = true) ∨
    (∃ w z : V, adj v w = true ∧ adj w z = true ∧ adj z u = true) := by decide

def twoCenters : Subset := fromMask 0xc000

theorem centers_dominate : dominates twoCenters := by
  apply (domB_iff _).1
  decide

theorem centers_card : card twoCenters = 2 := by decide

def witness13 : Subset := fromMask 0xfff8

theorem witness_limited : limited 2 witness13 := by
  apply (limB_iff _ _).1
  decide

theorem witness_card : card witness13 = 13 := by decide

-- Exact population count and a mathematically proved low-bit deletion.
def pop : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, w => w % 2 + pop n (w/2)

theorem pop_zero (n : Nat) : pop n 0 = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [pop, ih]

theorem pop_eq_count (n w : Nat) : pop n w =
    (List.finRange n).countP (fun i => w.testBit i.val) := by
  induction n generalizing w with
  | zero => simp [pop]
  | succ n ih =>
    rw [pop, List.finRange_succ, List.countP_cons, List.countP_map, ih]
    have he : (fun i : Fin n => w.testBit i.succ.val) =
        (fun i : Fin n => (w/2).testBit i.val) := by
      funext i
      exact Nat.testBit_succ w i.val
    change w % 2 + List.countP (fun i : Fin n => (w/2).testBit i.val) (List.finRange n) =
      List.countP (fun i : Fin n => w.testBit i.succ.val) (List.finRange n) +
        (if w.testBit 0 then 1 else 0)
    rw [he, Nat.testBit_zero]
    by_cases hm : w % 2 = 1 <;> simp [hm] <;> omega

def clearOne (w : Nat) : Nat := w &&& (w-1)

def clearN : Nat → Nat → Nat
  | 0, w => w
  | n+1, w => clearN n (clearOne w)

theorem clearOne_le (w : Nat) : clearOne w ≤ w := Nat.and_le_left

theorem pop_clear (n w : Nat) (hw : w < 2^n) :
    pop n (clearOne w) = pop n w - 1 := by
  induction n generalizing w with
  | zero => simp [pop]
  | succ n ih =>
    by_cases h0 : w = 0
    · simp [h0, clearOne, pop_zero]
    have hd : w/2 < 2^n := by
      rw [Nat.pow_succ] at hw
      omega
    have hc : (w &&& (w-1)) % 2 = 0 := by
      have hn : ¬ (w &&& (w-1)) % 2 = 1 := by
        rw [Nat.and_mod_two_eq_one]
        omega
      omega
    simp only [pop, clearOne, hc, Nat.and_div_two, Nat.zero_add]
    by_cases hm : w % 2 = 1
    · have he : (w-1)/2 = w/2 := by omega
      rw [he, Nat.and_self, hm]
      omega
    · have he : (w-1)/2 = w/2-1 := by omega
      have hm0 : w % 2 = 0 := by omega
      rw [he, hm0, Nat.zero_add]
      exact ih (w/2) hd

theorem pop_eq_zero_iff (n w : Nat) (hw : w < 2^n) : pop n w = 0 ↔ w = 0 := by
  induction n generalizing w with
  | zero => simp [pop] at *; omega
  | succ n ih =>
    have hd : w/2 < 2^n := by
      rw [Nat.pow_succ] at hw
      omega
    rw [pop, Nat.add_eq_zero_iff, ih (w/2) hd]
    omega

theorem clearN_le (r w : Nat) : clearN r w ≤ w := by
  induction r generalizing w with
  | zero => exact Nat.le_refl w
  | succ r ih => exact Nat.le_trans (ih (clearOne w)) (clearOne_le w)

theorem pop_clearN (r n w : Nat) (hw : w < 2^n) :
    pop n (clearN r w) = pop n w - r := by
  induction r generalizing w with
  | zero => simp [clearN]
  | succ r ih =>
    rw [clearN, ih (clearOne w) (Nat.lt_of_le_of_lt (clearOne_le w) hw), pop_clear n w hw]
    omega

theorem clearN_zero_iff (r n w : Nat) (hw : w < 2^n) :
    clearN r w = 0 ↔ pop n w ≤ r := by
  rw [← pop_eq_zero_iff n (clearN r w) (Nat.lt_of_le_of_lt (clearN_le r w) hw),
    pop_clearN r n w hw]
  omega

-- The mask predicates are equivalent to the literal graph predicates above.
def comp (w : Nat) : Nat := 65535 ^^^ w

theorem comp_lt (w : Nat) (hw : w < 65536) : comp w < 65536 :=
  Nat.xor_lt_two_pow (by decide : 65535 < 2^16) hw

theorem comp_bit (w : Nat) (v : V) : (comp w).testBit v.val = !w.testBit v.val := by
  have hm : (65535 : Nat).testBit v.val = true := by
    calc
      (65535 : Nat).testBit v.val = decide (v.val < 16) := Nat.testBit_two_pow_sub_one 16 v.val
      _ = true := decide_eq_true v.isLt
  rw [comp, Nat.testBit_xor, hm]
  cases w.testBit v.val <;> rfl

theorem card_mask (w : Nat) : card (fromMask w) = pop 16 w := by
  exact (pop_eq_count 16 w).symm

theorem card_complement (w : Nat) : card (fromMask w) + pop 16 (comp w) = 16 := by
  rw [pop_eq_count, card]
  have he : List.countP (fun i : V => (comp w).testBit i.val) vertices =
      List.countP (fun i : V => !fromMask w i) vertices := by
    apply List.countP_congr
    intro i hi
    rw [comp_bit]
    rfl
  rw [← show vertices = List.finRange 16 from rfl, he]
  exact (List.length_eq_countP_add_countP (fromMask w) (l := vertices)).symm

theorem andNonzero_iff (a w : Nat) (hw : w < 65536) :
    (a &&& w != 0) = true ↔ ∃ u : V, a.testBit u.val = true ∧ w.testBit u.val = true := by
  constructor
  · intro hn
    apply Classical.byContradiction
    intro hc
    have he : a &&& w = 0 := by
      apply Nat.eq_of_testBit_eq
      intro i
      rw [Nat.testBit_and, Nat.zero_testBit]
      by_cases hi : i < 16
      · cases ha : a.testBit i <;> cases hd : w.testBit i <;> simp
        exact (hc ⟨⟨i,hi⟩,ha,hd⟩).elim
      · have hb : w < 2^i := Nat.lt_of_lt_of_le hw (Nat.pow_le_pow_right (n := 2) (by decide) (by omega : 16 ≤ i))
        rw [Nat.testBit_lt_two_pow hb]
        simp
    simp [he] at hn
  · rintro ⟨u,ha,hw'⟩
    apply bne_iff_ne.mpr
    intro h
    have he := congrArg (fun z : Nat => z.testBit u.val) h
    change (a &&& w).testBit u.val = (0 : Nat).testBit u.val at he
    rw [Nat.testBit_and, Nat.zero_testBit, ha, hw'] at he
    contradiction

def domFast (w : Nat) : Bool :=
  vertices.all (fun v => w.testBit v.val || (rows[v.val]! &&& w != 0))

def capFast (w : Nat) : Bool :=
  vertices.all (fun v => !w.testBit v.val || (clearN 2 (rows[v.val]! &&& comp w) == 0))

def limFast (w : Nat) : Bool := capFast w && domFast w

theorem domFast_eq (w : Nat) (hw : w < 65536) : domFast w = domB (fromMask w) := by
  unfold domFast domB
  apply List.all_congr rfl
  intro v
  have he : (rows[v.val]! &&& w != 0) =
      vertices.any (fun u => fromMask w u && adj v u) := by
    apply Bool.eq_iff_iff.mpr
    rw [andNonzero_iff _ _ hw, List.any_eq_true]
    simp [vertices, fromMask, adj, and_comm]
  rw [he]
  rfl

theorem outside_count (w : Nat) (v : V) :
    pop 16 (rows[v.val]! &&& comp w) =
      vertices.countP (fun u => !fromMask w u && adj v u) := by
  rw [pop_eq_count]
  apply List.countP_congr
  intro u hu
  rw [Nat.testBit_and, comp_bit]
  simp [adj, fromMask, Bool.and_comm]

theorem capFast_eq (w : Nat) (hw : w < 65536) : capFast w =
    vertices.all (fun v => !fromMask w v || decide
      (vertices.countP (fun u => !fromMask w u && adj v u) ≤ 2)) := by
  unfold capFast
  apply List.all_congr rfl
  intro v
  have hlt : rows[v.val]! &&& comp w < 2^16 :=
    Nat.lt_of_le_of_lt Nat.and_le_right (comp_lt w hw)
  have he : (clearN 2 (rows[v.val]! &&& comp w) == 0) =
      decide (vertices.countP (fun u => !fromMask w u && adj v u) ≤ 2) := by
    apply Bool.eq_iff_iff.mpr
    rw [beq_iff_eq, clearN_zero_iff 2 16 _ hlt, outside_count]
    simp
  rw [he]
  rfl

theorem limFast_eq (w : Nat) (hw : w < 65536) : limFast w = limB 2 (fromMask w) := by
  rw [limFast, limB, capFast_eq w hw, domFast_eq w hw, Bool.and_comm]

-- All 65,536 subsets are checked via kernel reduction. Short-circuit the
-- expensive graph predicates when the corresponding cardinality is sufficient.
def maskCheck (w : Nat) : Bool :=
  (clearN 1 w != 0 || !domFast w) &&
    (clearN 3 (comp w) == 0 || !limFast w)

def powCheck : Nat → Nat → Bool
  | 0, w => maskCheck w
  | n+1, w => powCheck n w && powCheck n (w + 2^n)

theorem pow_get (n w i : Nat) (hi : i < 2^n) (h : powCheck n w = true) :
    maskCheck (w+i) = true := by
  induction n generalizing w i with
  | zero =>
    have he : i = 0 := by omega
    simpa [he, powCheck] using h
  | succ n ih =>
    simp only [powCheck, Bool.and_eq_true] at h
    rw [Nat.pow_succ] at hi
    by_cases hlt : i < 2^n
    · exact ih w i hlt h.1
    · have hlt' : i - 2^n < 2^n := by omega
      have hh := ih (w+2^n) (i-2^n) hlt' h.2
      rw [show w + 2^n + (i - 2^n) = w + i by omega] at hh
      exact hh

set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem block_0 : powCheck 12 0 = true := by decide
theorem block_1 : powCheck 12 4096 = true := by decide
theorem block_2 : powCheck 12 8192 = true := by decide
theorem block_3 : powCheck 12 12288 = true := by decide
theorem block_4 : powCheck 12 16384 = true := by decide
theorem block_5 : powCheck 12 20480 = true := by decide
theorem block_6 : powCheck 12 24576 = true := by decide
theorem block_7 : powCheck 12 28672 = true := by decide
theorem block_8 : powCheck 12 32768 = true := by decide
theorem block_9 : powCheck 12 36864 = true := by decide
theorem block_10 : powCheck 12 40960 = true := by decide
theorem block_11 : powCheck 12 45056 = true := by decide
theorem block_12 : powCheck 12 49152 = true := by decide
theorem block_13 : powCheck 12 53248 = true := by decide
theorem block_14 : powCheck 12 57344 = true := by decide
theorem block_15 : powCheck 12 61440 = true := by decide

theorem each_mask (w : Nat) (hw : w < 65536) : maskCheck w = true := by
  by_cases h0 : w < 4096
  · have h := pow_get 12 0 w (by omega) block_0
    simpa only [Nat.zero_add] using h
  by_cases h1 : w < 8192
  · have h := pow_get 12 4096 (w - 4096) (by omega) block_1
    rw [show 4096 + (w - 4096) = w by omega] at h
    exact h
  by_cases h2 : w < 12288
  · have h := pow_get 12 8192 (w - 8192) (by omega) block_2
    rw [show 8192 + (w - 8192) = w by omega] at h
    exact h
  by_cases h3 : w < 16384
  · have h := pow_get 12 12288 (w - 12288) (by omega) block_3
    rw [show 12288 + (w - 12288) = w by omega] at h
    exact h
  by_cases h4 : w < 20480
  · have h := pow_get 12 16384 (w - 16384) (by omega) block_4
    rw [show 16384 + (w - 16384) = w by omega] at h
    exact h
  by_cases h5 : w < 24576
  · have h := pow_get 12 20480 (w - 20480) (by omega) block_5
    rw [show 20480 + (w - 20480) = w by omega] at h
    exact h
  by_cases h6 : w < 28672
  · have h := pow_get 12 24576 (w - 24576) (by omega) block_6
    rw [show 24576 + (w - 24576) = w by omega] at h
    exact h
  by_cases h7 : w < 32768
  · have h := pow_get 12 28672 (w - 28672) (by omega) block_7
    rw [show 28672 + (w - 28672) = w by omega] at h
    exact h
  by_cases h8 : w < 36864
  · have h := pow_get 12 32768 (w - 32768) (by omega) block_8
    rw [show 32768 + (w - 32768) = w by omega] at h
    exact h
  by_cases h9 : w < 40960
  · have h := pow_get 12 36864 (w - 36864) (by omega) block_9
    rw [show 36864 + (w - 36864) = w by omega] at h
    exact h
  by_cases h10 : w < 45056
  · have h := pow_get 12 40960 (w - 40960) (by omega) block_10
    rw [show 40960 + (w - 40960) = w by omega] at h
    exact h
  by_cases h11 : w < 49152
  · have h := pow_get 12 45056 (w - 45056) (by omega) block_11
    rw [show 45056 + (w - 45056) = w by omega] at h
    exact h
  by_cases h12 : w < 53248
  · have h := pow_get 12 49152 (w - 49152) (by omega) block_12
    rw [show 49152 + (w - 49152) = w by omega] at h
    exact h
  by_cases h13 : w < 57344
  · have h := pow_get 12 53248 (w - 53248) (by omega) block_13
    rw [show 53248 + (w - 53248) = w by omega] at h
    exact h
  by_cases h14 : w < 61440
  · have h := pow_get 12 57344 (w - 57344) (by omega) block_14
    rw [show 57344 + (w - 57344) = w by omega] at h
    exact h
  have h := pow_get 12 61440 (w - 61440) (by omega) block_15
  rw [show 61440 + (w - 61440) = w by omega] at h
  exact h

theorem dom_lower (D : Subset) (h : dominates D) : 2 ≤ card D := by
  obtain ⟨w, hw, hD⟩ := mask_surjective D
  subst D
  have hd : domFast w = true := by
    rw [domFast_eq w hw]
    exact (domB_iff _).2 h
  have hh := each_mask w hw
  simp only [maskCheck, Bool.and_eq_true] at hh
  have hm := hh.1
  rw [hd] at hm
  simp only [Bool.not_true, Bool.or_false] at hm
  have hn := bne_iff_ne.mp hm
  have hp : ¬ pop 16 w ≤ 1 := fun hh => hn ((clearN_zero_iff 1 16 w hw).2 hh)
  rw [card_mask]
  omega

theorem lim_lower (D : Subset) (h : limited 2 D) : 13 ≤ card D := by
  obtain ⟨w, hw, hD⟩ := mask_surjective D
  subst D
  have hd : limFast w = true := by
    rw [limFast_eq w hw]
    exact (limB_iff _ _).2 h
  have hh := each_mask w hw
  simp only [maskCheck, Bool.and_eq_true] at hh
  have hm := hh.2
  rw [hd] at hm
  simp only [Bool.not_true, Bool.or_false] at hm
  have hp := (clearN_zero_iff 3 16 (comp w) (comp_lt w hw)).1 (beq_iff_eq.mp hm)
  have he := card_complement w
  omega

def minimum (P : Subset → Prop) (a : Nat) : Prop :=
  (∃ D : Subset, P D ∧ card D = a) ∧ (∀ D : Subset, P D → a ≤ card D)

theorem vertex_enumeration : vertices.Nodup ∧ vertices.length = 16 ∧
    ∀ v : V, v ∈ vertices := by decide

theorem domination_number : minimum dominates 2 :=
  ⟨⟨twoCenters, centers_dominate, centers_card⟩,dom_lower⟩

theorem limited_domination_number : minimum (limited 2) 13 :=
  ⟨⟨witness13,witness_limited,witness_card⟩,lim_lower⟩

-- Exact source disproof, including every graph hypothesis and both minima.
-- The source asks gamma_k^L <= (Delta-k+1)*gamma, 1 <= k < Delta.
theorem original_counterexample :
    (∀ v : V, adj v v = false) ∧
    (∀ v u : V, adj v u = adj u v) ∧
    (∀ v u : V, v = u ∨ adj v u = true ∨
      (∃ w : V, adj v w = true ∧ adj w u = true) ∨
      (∃ w z : V, adj v w = true ∧ adj w z = true ∧ adj z u = true)) ∧
    (∀ v : V, degree v = 7) ∧
    minimum dominates 2 ∧ minimum (limited 2) 13 ∧
    3 ≤ (16 : Nat) ∧ 1 ≤ (2 : Nat) ∧ 2 < (7 : Nat) ∧
    13 > ((7 : Nat) - 2 + 1) * 2 :=
  ⟨loopless,symmetric,connected,regular,domination_number,
    limited_domination_number,by decide,by decide,by decide,by decide⟩

#print axioms original_counterexample
#print axioms vertex_enumeration
#print axioms each_mask
#print axioms clearN_zero_iff
end LimitedLiteral11
