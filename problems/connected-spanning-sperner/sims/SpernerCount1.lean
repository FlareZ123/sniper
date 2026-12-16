import SpernerLiteral1
namespace Sperner1
open List
set_option maxHeartbeats 0
set_option maxRecDepth 10000

/- Cartesian-product enumeration, with all weights proved via kernel evaluation. -/
def configs {α : Type} : List (List α) → List (List α)
  | [] => [[]]
  | cs::rest => cs.flatMap (fun b => (configs rest).map (List.cons b))

theorem mem_configs_cons {α : Type} (b : α) (bs : List α) (cs : List α) (rest : List (List α)) :
    b::bs ∈ configs (cs::rest) ↔ b ∈ cs ∧ bs ∈ configs rest := by
  simp only [configs, List.mem_flatMap, List.mem_map, List.cons.injEq]
  constructor
  · rintro ⟨a, ha, t, ht, rfl, rfl⟩
    exact ⟨ha, ht⟩
  · rintro ⟨hb, ht⟩
    exact ⟨b, hb, bs, ht, rfl, rfl⟩

theorem nodup_configs {α : Type} (blocks : List (List α))
    (h : ∀ cs ∈ blocks, cs.Nodup) : (configs blocks).Nodup := by
  induction blocks with
  | nil => simp [configs]
  | cons cs rest ih =>
    have hc := h cs (by simp)
    have hr := ih (fun xs hx => h xs (by simp [hx]))
    unfold configs
    change List.Pairwise (· ≠ ·) _
    rw [List.pairwise_flatMap]
    constructor
    · intro a ha
      exact List.Pairwise.map (List.cons a) (fun u v hne he => hne (List.cons.inj he).2) hr
    · exact hc.imp (fun hne u hu v hv he => by
        rcases List.mem_map.mp hu with ⟨x, _, rfl⟩
        rcases List.mem_map.mp hv with ⟨y, _, rfl⟩
        exact hne (List.cons.inj he).1)

def splitBits {α : Type} : List Nat → List α → List (List α)
  | [], _ => []
  | n::ns, l => l.take n :: splitBits ns (l.drop n)

theorem split_flatten {α : Type} (l : List (List α)) : splitBits (l.map List.length) l.flatten = l := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    simp only [List.map_cons, List.flatten_cons, splitBits]
    rw [List.take_append_of_le_length (Nat.le_refl _), List.take_length,
        List.drop_append_of_le_length (Nat.le_refl _), List.drop_length, List.nil_append, ih]

theorem flatten_split {α : Type} (ns : List Nat) (l : List α) (h : ns.sum = l.length) :
    (splitBits ns l).flatten = l := by
  induction ns generalizing l with
  | nil =>
    have : l = [] := List.length_eq_zero_iff.mp (by simpa using h.symm)
    subst l; rfl
  | cons n ns ih =>
    simp only [List.sum_cons] at h
    simp only [splitBits, List.flatten_cons]
    rw [ih (l.drop n) (by rw [List.length_drop]; omega), List.take_append_drop]

def Lengths {α : Type} : List (List (List α)) → List Nat → Prop
  | [], [] => True
  | cs::rest, n::ns => (∀ b ∈ cs, b.length = n) ∧ Lengths rest ns
  | _, _ => False

theorem configs_lengths {α : Type} (blocks : List (List (List α))) (ns : List Nat)
    (h : Lengths blocks ns)
    (l : List (List α)) (hl : l ∈ configs blocks) : l.map List.length = ns := by
  induction blocks generalizing l ns with
  | nil =>
    cases ns with
    | nil => simp [configs] at hl; subst l; rfl
    | cons => exact False.elim h
  | cons cs rest ih =>
    cases ns with
    | nil => exact False.elim h
    | cons n ns =>
      have h' : (∀ b ∈ cs, b.length = n) ∧ Lengths rest ns := h
      cases l with
      | nil => simp [configs, List.mem_flatMap, List.mem_map] at hl
      | cons b bs =>
        obtain ⟨hb, hbs⟩ := (mem_configs_cons b bs _ _).mp hl
        simp [h'.1 b hb, ih ns h'.2 bs hbs]

-- All local admissible deletion choices, in groups of increasing local rank.
def ch22 : List (List Bool) :=
  [[false, false, false, false],
   [false, false, false, true],
   [false, false, true, false],
   [false, true, false, false],
   [true, false, false, false],
   [false, true, false, true],
   [false, true, true, false],
   [true, false, false, true],
   [true, false, true, false]]

theorem mem_ch22 : ∀ x0 x1 x2 x3 : Bool,
    [x0, x1, x2, x3] ∈ ch22 ↔ Good2 x0 x1 ∧ Good2 x2 x3 := by
  intro x0 x1 x2 x3
  cases x0 <;> cases x1 <;> cases x2 <;> cases x3 <;> simp [ch22,Good2,Good3]

theorem len_ch22 : ∀ l ∈ ch22, List.length l = 4 := by
  intro l h
  simp only [ch22, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

def ch23 : List (List Bool) :=
  [[false, false, false, false, false],
   [false, false, false, false, true],
   [false, false, false, true, false],
   [false, false, true, false, false],
   [false, true, false, false, false],
   [true, false, false, false, false],
   [false, true, false, false, true],
   [false, true, false, true, false],
   [false, true, true, false, false],
   [true, false, false, false, true],
   [true, false, false, true, false],
   [true, false, true, false, false]]

theorem mem_ch23 : ∀ x0 x1 x2 x3 x4 : Bool,
    [x0, x1, x2, x3, x4] ∈ ch23 ↔ Good2 x0 x1 ∧ Good3 x2 x3 x4 := by
  intro x0 x1 x2 x3 x4
  cases x0 <;> cases x1 <;> cases x2 <;> cases x3 <;> cases x4 <;> simp [ch23,Good2,Good3]

theorem len_ch23 : ∀ l ∈ ch23, List.length l = 5 := by
  intro l h
  simp only [ch23, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

def ch33 : List (List Bool) :=
  [[false, false, false, false, false, false],
   [false, false, false, false, false, true],
   [false, false, false, false, true, false],
   [false, false, false, true, false, false],
   [false, false, true, false, false, false],
   [false, true, false, false, false, false],
   [true, false, false, false, false, false],
   [false, false, true, false, false, true],
   [false, false, true, false, true, false],
   [false, false, true, true, false, false],
   [false, true, false, false, false, true],
   [false, true, false, false, true, false],
   [false, true, false, true, false, false],
   [true, false, false, false, false, true],
   [true, false, false, false, true, false],
   [true, false, false, true, false, false]]

theorem mem_ch33 : ∀ x0 x1 x2 x3 x4 x5 : Bool,
    [x0, x1, x2, x3, x4, x5] ∈ ch33 ↔ Good3 x0 x1 x2 ∧ Good3 x3 x4 x5 := by
  intro x0 x1 x2 x3 x4 x5
  cases x0 <;> cases x1 <;> cases x2 <;> cases x3 <;> cases x4 <;> cases x5 <;> simp [ch33,Good2,Good3]

theorem len_ch33 : ∀ l ∈ ch33, List.length l = 6 := by
  intro l h
  simp only [ch33, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl


def closing : List (List Bool) := [[false], [true]]
def blocks : List (List (List Bool)) := [ch22,ch23,ch23,ch23,ch33,closing]
def sizes : List Nat := [4,5,5,5,6,1]

theorem all_nodup : ∀ cs ∈ blocks, cs.Nodup := by
  intro cs h
  simp only [blocks,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl <;> decide

theorem all_lengths : Lengths blocks sizes := by
  unfold blocks sizes
  exact ⟨len_ch22,len_ch23,len_ch23,len_ch23,len_ch33,(by
    intro b hb
    simp only [closing,List.mem_cons,List.not_mem_nil,or_false] at hb
    rcases hb with rfl|rfl <;> rfl), trivial⟩

def decode (d : Del) : List (List Bool) := splitBits sizes (List.ofFn d)
def encode (l : List (List Bool)) : Del := fun e => l.flatten[e.val]!

theorem encode_decode (d : Del) : encode (decode d) = d := by
  funext e
  unfold encode decode
  rw [flatten_split sizes (List.ofFn d) (by simp [sizes])]
  rw [List.getElem!_eq_getElem?_getD, List.getElem?_eq_getElem (by simp), Option.getD_some, List.getElem_ofFn]

theorem decode_encode (l : List (List Bool)) (h : l ∈ configs blocks) : decode (encode l) = l := by
  have hs := configs_lengths blocks sizes all_lengths l h
  have hl : l.flatten.length = 26 := by rw [List.length_flatten,hs]; rfl
  have hb : List.ofFn (encode l) = l.flatten := by
    apply List.ext_getElem (by simp [hl])
    intro i hi hj
    simp only [List.getElem_ofFn, encode, List.getElem!_eq_getElem?_getD,
      List.getElem?_eq_getElem hj, Option.getD_some]
  unfold decode
  rw [hb, ← hs, split_flatten]

theorem decode_explicit (d : Del) : decode d = [[d 0,d 1,d 2,d 3],[d 4,d 5,d 6,d 7,d 8],
    [d 9,d 10,d 11,d 12,d 13],[d 14,d 15,d 16,d 17,d 18],[d 19,d 20,d 21,d 22,d 23,d 24],[d 25]] := by
  rfl

theorem mem_closing (b : Bool) : [b] ∈ closing := by cases b <;> decide

theorem decode_mem_iff (d : Del) : decode d ∈ configs blocks ↔
    Good2 (d 0) (d 1) ∧ Good2 (d 2) (d 3) ∧
    Good2 (d 4) (d 5) ∧ Good3 (d 6) (d 7) (d 8) ∧
    Good2 (d 9) (d 10) ∧ Good3 (d 11) (d 12) (d 13) ∧
    Good2 (d 14) (d 15) ∧ Good3 (d 16) (d 17) (d 18) ∧
    Good3 (d 19) (d 20) (d 21) ∧ Good3 (d 22) (d 23) (d 24) := by
  rw [decode_explicit]
  unfold blocks
  simp only [mem_configs_cons,mem_ch22,mem_ch23,mem_ch33,mem_closing, and_true, and_assoc]
  simp [configs]


def rankCfg (l : List (List Bool)) : Nat := l.flatten.countP id
def cutWeight (b : List Bool) : Nat := if b.length = 1 then b.countP id else if b.countP id = 2 then 1 else 0
def cutCfg (l : List (List Bool)) : Nat := (l.map cutWeight).sum
def rankDel (d : Del) : Nat := (List.finRange 26).countP d

theorem map_finRange_eq_ofFn {α : Type} {n : Nat} (f : Fin n → α) :
    (List.finRange n).map f = List.ofFn f := by
  apply List.ext_getElem (by simp)
  intro i hi hj
  simp only [List.getElem_map,List.getElem_finRange,List.getElem_ofFn]
  congr 1

theorem count_ofFn {n : Nat} (f : Fin n → Bool) :
    (List.ofFn f).countP id = (List.finRange n).countP f := by
  rw [← map_finRange_eq_ofFn,List.countP_map]
  rfl

theorem rank_decode (d : Del) : rankCfg (decode d) = rankDel d := by
  unfold rankCfg decode rankDel
  rw [flatten_split sizes (List.ofFn d) (by simp [sizes]), count_ofFn]

theorem count_le_one_iff {α : Type} (l : List α) (h : l.Nodup) (p : α → Bool) :
    l.countP p ≤ 1 ↔ ∀ i ∈ l, ∀ j ∈ l, i ≠ j → p i = true → p j = true → False := by
  induction l with
  | nil => simp
  | cons a t ih =>
    obtain ⟨hn,ht⟩ := List.nodup_cons.mp h
    rw [List.countP_cons]
    cases ha : p a with
    | false =>
      simp only [Bool.false_eq_true,if_false,Nat.add_zero]
      rw [ih ht]
      constructor
      · intro hh i hi j hj hij hpi hpj
        rcases List.mem_cons.mp hi with rfl|hi
        · rw [ha] at hpi; contradiction
        rcases List.mem_cons.mp hj with rfl|hj
        · rw [ha] at hpj; contradiction
        exact hh i hi j hj hij hpi hpj
      · intro hh i hi j hj hij hpi hpj
        exact hh i (List.mem_cons_of_mem _ hi) j (List.mem_cons_of_mem _ hj) hij hpi hpj
    | true =>
      simp only [ha, if_true]
      have he : t.countP p + 1 ≤ 1 ↔ t.countP p = 0 := by omega
      rw [he,List.countP_eq_zero]
      constructor
      · intro hh i hi j hj hij hpi hpj
        rcases List.mem_cons.mp hi with rfl|hi
        · rcases List.mem_cons.mp hj with rfl|hj
          · exact hij rfl
          · exact hh j hj hpj
        · exact hh i hi hpi
      · intro hh j hj hpj
        exact hh a (by simp) j (List.mem_cons_of_mem _ hj) (fun he => hn (he ▸ hj)) ha hpj

theorem noTwo_count (s : Fin 6 → Bool) : NoTwo s ↔ (List.finRange 6).countP s ≤ 1 := by
  rw [count_le_one_iff _ (by decide)]
  unfold NoTwo
  constructor
  · intro h i _ j _ hij hi hj; exact h i j hij hi hj
  · intro h i j hij hi hj; exact h i (List.mem_finRange i) j (List.mem_finRange j) hij hi hj

theorem cut22_weight : ∀ x0 x1 x2 x3 : Bool,
    Good2 x0 x1 → Good2 x2 x3 →
    cutWeight [x0, x1, x2, x3] =
      (if (Cut2 x0 x1 && Cut2 x2 x3) = true then 1 else 0) := by
  intro x0 x1 x2 x3
  cases x0 <;> cases x1 <;> cases x2 <;> cases x3 <;> simp [cutWeight, Good2, Good3, Cut2, Cut3, List.countP_cons]
theorem cut23_weight : ∀ x0 x1 x2 x3 x4 : Bool,
    Good2 x0 x1 → Good3 x2 x3 x4 →
    cutWeight [x0, x1, x2, x3, x4] =
      (if (Cut2 x0 x1 && Cut3 x2 x3 x4) = true then 1 else 0) := by
  intro x0 x1 x2 x3 x4
  cases x0 <;> cases x1 <;> cases x2 <;> cases x3 <;> cases x4 <;> simp [cutWeight, Good2, Good3, Cut2, Cut3, List.countP_cons]
theorem cut33_weight : ∀ x0 x1 x2 x3 x4 x5 : Bool,
    Good3 x0 x1 x2 → Good3 x3 x4 x5 →
    cutWeight [x0, x1, x2, x3, x4, x5] =
      (if (Cut3 x0 x1 x2 && Cut3 x3 x4 x5) = true then 1 else 0) := by
  intro x0 x1 x2 x3 x4 x5
  cases x0 <;> cases x1 <;> cases x2 <;> cases x3 <;> cases x4 <;> cases x5 <;> simp [cutWeight, Good2, Good3, Cut2, Cut3, List.countP_cons]

theorem cut_closing (b : Bool) : cutWeight [b] = (if b = true then 1 else 0) := by cases b <;> rfl

theorem cut_decode (d : Del) (h : decode d ∈ configs blocks) :
    cutCfg (decode d) = (List.finRange 6).countP (sideCut d) := by
  obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7,h8,h9⟩ := (decode_mem_iff d).mp h
  rw [decode_explicit,cutCfg]
  simp only [List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
  rw [cut22_weight _ _ _ _ h0 h1,cut23_weight _ _ _ _ _ h2 h3,
    cut23_weight _ _ _ _ _ h4 h5,cut23_weight _ _ _ _ _ h6 h7,
    cut33_weight _ _ _ _ _ _ h8 h9,cut_closing]
  rw [← count_ofFn]
  change _ = ([ (Cut2 (d 0) (d 1)) && (Cut2 (d 2) (d 3)),
      (Cut2 (d 4) (d 5)) && (Cut3 (d 6) (d 7) (d 8)),
      (Cut2 (d 9) (d 10)) && (Cut3 (d 11) (d 12) (d 13)),
      (Cut2 (d 14) (d 15)) && (Cut3 (d 16) (d 17) (d 18)),
      (Cut3 (d 19) (d 20) (d 21)) && (Cut3 (d 22) (d 23) (d 24)),
      d 25] : List Bool).countP id
  simp only [List.countP_cons,List.countP_nil,id_eq]
  omega

theorem connected_iff_config (d : Del) : Connected d ↔
    decode d ∈ configs blocks ∧ cutCfg (decode d) ≤ 1 := by
  rw [connected_iff_good]
  constructor
  · intro h
    obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,hcut⟩ := h
    have hm := (decode_mem_iff d).mpr ⟨h0,h1,h2,h3,h4,h5,h6,h7,h8,h9⟩
    exact ⟨hm,by rw [cut_decode d hm]; exact (noTwo_count _).mp hcut⟩
  · rintro ⟨hm,hc⟩
    obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7,h8,h9⟩ := (decode_mem_iff d).mp hm
    exact ⟨h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,(noTwo_count _).mpr (by rwa [← cut_decode d hm])⟩


-- Exact cardinalities, by a small weighted dynamic program (no native evaluation).
abbrev Stat := Nat × Nat
abbrev Weights := List (Stat × Nat)
def localStat (b : List Bool) : Stat := (b.countP id,cutWeight b)
def weightExpand (ws : Weights) : List Stat := ws.flatMap fun p => List.replicate p.2 p.1

def wCount : List Weights → Nat → Nat → Nat
  | [], r, c => if r = 0 ∧ c = 0 then 1 else 0
  | ws::rest, r, c =>
    (ws.map fun p => p.2 * (if p.1.1 ≤ r ∧ p.1.2 ≤ c then wCount rest (r-p.1.1) (c-p.1.2) else 0)).sum

def WeightSpec : List (List (List Bool)) → List Weights → Prop
  | [], [] => True
  | cs::rest, ws::wr => cs.map localStat = weightExpand ws ∧ WeightSpec rest wr
  | _, _ => False

theorem weight_sum (ws : Weights) (f : Stat → Nat) :
    ((weightExpand ws).map f).sum = (ws.map fun p => p.2 * f p.1).sum := by
  induction ws with
  | nil => rfl
  | cons p rest ih =>
    change ((List.replicate p.2 p.1 ++ weightExpand rest).map f).sum = _
    simp [List.map_append,List.sum_append,List.map_replicate,List.sum_replicate_nat,ih]

theorem rank_cons (b : List Bool) (l : List (List Bool)) :
    rankCfg (b::l) = b.countP id + rankCfg l := by simp [rankCfg]

theorem cut_cons (b : List Bool) (l : List (List Bool)) :
    cutCfg (b::l) = cutWeight b + cutCfg l := by simp [cutCfg]

theorem count_exact (bs : List (List (List Bool))) (ws : List Weights) (h : WeightSpec bs ws) (r c : Nat) :
    (configs bs).countP (fun l => decide (rankCfg l = r ∧ cutCfg l = c)) = wCount ws r c := by
  induction bs generalizing ws r c with
  | nil =>
    cases ws with
    | nil =>
      simp [configs,rankCfg,cutCfg,wCount,List.countP_cons]
      by_cases hr : r = 0 <;> by_cases hc : c = 0 <;> simp_all <;> omega
    | cons => exact False.elim h
  | cons b rest ih =>
    cases ws with
    | nil => exact False.elim h
    | cons w wr =>
      have h' : b.map localStat = weightExpand w ∧ WeightSpec rest wr := h
      let g : Stat → Nat := fun s => if s.1 ≤ r ∧ s.2 ≤ c then wCount wr (r-s.1) (c-s.2) else 0
      unfold configs wCount
      rw [List.countP_flatMap]
      have hm : b.map ((fun l => List.countP (fun l => decide (rankCfg l = r ∧ cutCfg l = c)) l) ∘
          fun x => (configs rest).map (List.cons x)) = b.map (g ∘ localStat) := by
        apply List.map_congr_left
        intro x hx
        simp only [Function.comp_apply, List.countP_map]
        unfold g localStat
        by_cases hc : x.countP id ≤ r ∧ cutWeight x ≤ c
        · rw [if_pos hc,← ih wr h'.2 (r-x.countP id) (c-cutWeight x)]
          apply List.countP_congr
          intro l hl
          simp only [Function.comp_apply,decide_eq_true_eq,rank_cons,cut_cons]
          omega
        · rw [if_neg hc]
          apply List.countP_eq_zero.mpr
          intro l hl
          simp only [Function.comp_apply,decide_eq_true_eq,rank_cons,cut_cons]
          omega
      rw [hm,← List.map_map,h'.1,weight_sum]

theorem count_union_cut (l : List (List (List Bool))) (r : Nat) :
    l.countP (fun z => decide (rankCfg z = r ∧ cutCfg z ≤ 1)) =
      l.countP (fun z => decide (rankCfg z = r ∧ cutCfg z = 0)) +
      l.countP (fun z => decide (rankCfg z = r ∧ cutCfg z = 1)) := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    simp only [List.countP_cons,decide_eq_true_eq,ih]
    by_cases hr : rankCfg a = r <;> by_cases h0 : cutCfg a = 0 <;> by_cases h1 : cutCfg a = 1 <;>
      simp_all <;> omega

def w22 : Weights := [((0,0),1),((1,0),4),((2,1),4)]
def w23 : Weights := [((0,0),1),((1,0),5),((2,1),6)]
def w33 : Weights := [((0,0),1),((1,0),6),((2,1),9)]
def wClose : Weights := [((0,0),1),((1,1),1)]
def weights : List Weights := [w22,w23,w23,w23,w33,wClose]

theorem spec22 : ch22.map localStat = weightExpand w22 := by decide
theorem spec23 : ch23.map localStat = weightExpand w23 := by decide
theorem spec33 : ch33.map localStat = weightExpand w33 := by decide
theorem specClose : closing.map localStat = weightExpand wClose := by decide
theorem weights_correct : WeightSpec blocks weights := by
  exact ⟨spec22,spec23,spec23,spec23,spec33,specClose,trivial⟩

def blocksFor (b : Bool) : List (List (List Bool)) := [ch22,ch23,ch23,ch23,ch33,[[b]]]
def weightsFor (b : Bool) : List Weights := [w22,w23,w23,w23,w33,[(localStat [b],1)]]
theorem weightsFor_correct (b : Bool) : WeightSpec (blocksFor b) (weightsFor b) := by
  exact ⟨spec22,spec23,spec23,spec23,spec33,rfl,trivial⟩

theorem decode_mem_for (d : Del) (b : Bool) :
    decode d ∈ configs (blocksFor b) ↔ decode d ∈ configs blocks ∧ d 25 = b := by
  rw [decode_explicit]
  unfold blocksFor blocks
  simp only [mem_configs_cons,mem_closing, and_assoc]
  simp [configs]


def BlockSubset {α : Type} : List (List α) → List (List α) → Prop
  | [], [] => True
  | a::as, b::bs => (∀ x ∈ a, x ∈ b) ∧ BlockSubset as bs
  | _, _ => False

theorem configs_subset {α : Type} (a b : List (List α)) (h : BlockSubset a b) :
    ∀ l ∈ configs a, l ∈ configs b := by
  induction a generalizing b with
  | nil => cases b with
    | nil => exact fun _ h => h
    | cons => exact False.elim h
  | cons a as ih =>
    cases b with
    | nil => exact False.elim h
    | cons b bs =>
      have h' : (∀ x ∈ a, x ∈ b) ∧ BlockSubset as bs := h
      intro l hl
      cases l with
      | nil => simp [configs,List.mem_flatMap,List.mem_map] at hl
      | cons x xs =>
        obtain ⟨hx,hxs⟩ := (mem_configs_cons x xs _ _).mp hl
        exact (mem_configs_cons x xs _ _).mpr ⟨h'.1 x hx, ih bs h'.2 xs hxs⟩

theorem blocksFor_subset (b : Bool) : BlockSubset (blocksFor b) blocks := by
  exact ⟨(fun _ h => h),(fun _ h => h),(fun _ h => h),(fun _ h => h),(fun _ h => h),
    (by
      intro x hx
      have he : x = [b] := by simpa using hx
      subst x
      exact mem_closing b),trivial⟩

theorem configsFor_subset (b : Bool) (l : List (List Bool)) (h : l ∈ configs (blocksFor b)) :
    l ∈ configs blocks := configs_subset _ _ (blocksFor_subset b) l h

theorem all_nodup_for (b : Bool) : ∀ cs ∈ blocksFor b, cs.Nodup := by
  intro cs h
  simp only [blocksFor,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl <;> (try decide)
  simp

theorem encoded_nodup (l : List (List (List Bool))) (h : l.Nodup)
    (hs : ∀ c ∈ l, c ∈ configs blocks) : (l.map encode).Nodup := by
  change List.Pairwise (· ≠ ·) (l.map encode)
  rw [List.pairwise_map]
  apply h.imp_of_mem
  intro a b ha hb hne he
  apply hne
  rw [← decode_encode a (hs a ha), ← decode_encode b (hs b hb), he]

def levelCfg (bs : List (List (List Bool))) (k : Nat) : List (List (List Bool)) :=
  (configs bs).filter (fun l => decide (rankCfg l = k ∧ cutCfg l ≤ 1))
def levelDels (k : Nat) : List Del := (levelCfg blocks k).map encode
def levelFor (b : Bool) (k : Nat) : List Del := (levelCfg (blocksFor b) k).map encode

theorem level_nodup (k : Nat) : (levelDels k).Nodup := by
  apply encoded_nodup
  · exact (nodup_configs blocks all_nodup).filter _
  · intro l hl; exact (List.mem_filter.mp hl).1

theorem levelFor_nodup (b : Bool) (k : Nat) : (levelFor b k).Nodup := by
  apply encoded_nodup
  · exact (nodup_configs (blocksFor b) (all_nodup_for b)).filter _
  · intro l hl; exact configsFor_subset b l (List.mem_filter.mp hl).1

theorem mem_level_iff (d : Del) (k : Nat) : d ∈ levelDels k ↔ Connected d ∧ rankDel d = k := by
  unfold levelDels levelCfg
  rw [List.mem_map]
  constructor
  · rintro ⟨l,hl,rfl⟩
    obtain ⟨hc,hs⟩ := List.mem_filter.mp hl
    have hs' := of_decide_eq_true hs
    rw [connected_iff_config,decode_encode l hc,← rank_decode,decode_encode l hc]
    exact ⟨⟨hc,hs'.2⟩,hs'.1⟩
  · rintro ⟨hc,hr⟩
    obtain ⟨hm,hs⟩ := (connected_iff_config d).mp hc
    refine ⟨decode d, List.mem_filter.mpr ⟨hm,?_⟩,encode_decode d⟩
    exact decide_eq_true ⟨by rwa [rank_decode],hs⟩

theorem mem_levelFor_iff (d : Del) (b : Bool) (k : Nat) :
    d ∈ levelFor b k ↔ Connected d ∧ rankDel d = k ∧ d 25 = b := by
  unfold levelFor levelCfg
  rw [List.mem_map]
  constructor
  · rintro ⟨l,hl,rfl⟩
    obtain ⟨hc,hs⟩ := List.mem_filter.mp hl
    have hs' := of_decide_eq_true hs
    have hsub := configsFor_subset b l hc
    have hd := decode_encode l hsub
    have hlast : encode l 25 = b := ((decode_mem_for (encode l) b).mp (by rwa [hd])).2
    rw [connected_iff_config,hd,← rank_decode,hd]
    exact ⟨⟨hsub,hs'.2⟩,hs'.1,hlast⟩
  · rintro ⟨hc,hr,he⟩
    obtain ⟨hm,hs⟩ := (connected_iff_config d).mp hc
    refine ⟨decode d,List.mem_filter.mpr ⟨(decode_mem_for d b).mpr ⟨hm,he⟩,?_⟩,encode_decode d⟩
    exact decide_eq_true ⟨by rwa [rank_decode],hs⟩

theorem level_length (k : Nat) : (levelDels k).length = wCount weights k 0 + wCount weights k 1 := by
  unfold levelDels levelCfg
  rw [List.length_map,← List.countP_eq_length_filter,count_union_cut,
    count_exact blocks weights weights_correct k 0,count_exact blocks weights weights_correct k 1]

theorem levelFor_length (b : Bool) (k : Nat) : (levelFor b k).length = wCount (weightsFor b) k 0 + wCount (weightsFor b) k 1 := by
  unfold levelFor levelCfg
  rw [List.length_map,← List.countP_eq_length_filter,count_union_cut,
    count_exact (blocksFor b) (weightsFor b) (weightsFor_correct b) k 0,
    count_exact (blocksFor b) (weightsFor b) (weightsFor_correct b) k 1]

-- The exact level cardinalities are obtained from the independently proved recurrence.
def expectedLevel (k : Nat) : Nat := ([1,26,305,2099,8842,20995,21300] : List Nat)[k]!
def expectedA (k : Nat) : Nat := ([1,25,280,1850,7607,17945,18300] : List Nat)[k]!
def expectedB (k : Nat) : Nat := ([0,1,25,249,1235,3050,3000] : List Nat)[k]!

theorem weighted_table : ∀ k : Fin 27, wCount weights k.val 0 + wCount weights k.val 1 = expectedLevel k.val := by decide

theorem weighted_table_A : ∀ k : Fin 27, wCount (weightsFor false) k.val 0 + wCount (weightsFor false) k.val 1 = expectedA k.val := by decide

theorem weighted_table_B : ∀ k : Fin 27, wCount (weightsFor true) k.val 0 + wCount (weightsFor true) k.val 1 = expectedB k.val := by decide

theorem rank_le (d : Del) : rankDel d ≤ 26 := by
  unfold rankDel
  simpa using (List.countP_le_length (l := List.finRange 26) (p := d))

theorem level_length_table (k : Nat) : (levelDels k).length = expectedLevel k := by
  by_cases hk : k < 27
  · rw [level_length]; exact weighted_table ⟨k,hk⟩
  · have hn : levelDels k = [] := by
      cases he : levelDels k with
      | nil => rfl
      | cons d t =>
        have hm : d ∈ levelDels k := by simp [he]
        have hr := (mem_level_iff d k).mp hm
        have hl := rank_le d
        omega
    rw [hn]
    unfold expectedLevel
    rw [List.getElem!_eq_getElem?_getD,List.getElem?_eq_none (by simp; omega)]
    rfl

theorem levelFor_length_table (b : Bool) (k : Nat) : (levelFor b k).length = if b then expectedB k else expectedA k := by
  by_cases hk : k < 27
  · rw [levelFor_length]
    cases b
    · exact weighted_table_A ⟨k,hk⟩
    · exact weighted_table_B ⟨k,hk⟩
  · have hn : levelFor b k = [] := by
      cases he : levelFor b k with
      | nil => rfl
      | cons d t =>
        have hm : d ∈ levelFor b k := by simp [he]
        have hr := (mem_levelFor_iff d b k).mp hm
        have hl := rank_le d
        omega
    rw [hn]
    cases b <;> simp only [Bool.false_eq_true,ite_false,ite_true,expectedA,expectedB,List.length_nil] <;>
      rw [List.getElem!_eq_getElem?_getD,List.getElem?_eq_none (by simp; omega)]
    all_goals rfl


-- Monotonicity and the actual mixed-rank antichain, with no numerical assumptions.
def DSub (d e : Del) : Prop := ∀ i, d i = true → e i = true
def Incomp (d e : Del) : Prop := ¬ DSub d e ∧ ¬ DSub e d

theorem sub_rank_le (d e : Del) (h : DSub d e) : rankDel d ≤ rankDel e :=
  List.countP_mono_left (fun i _ => h i)

theorem count_mono_eq {α : Type} (l : List α) (p q : α → Bool)
    (hm : ∀ i ∈ l, p i = true → q i = true) (he : l.countP p = l.countP q) :
    ∀ i ∈ l, p i = q i := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ht : ∀ i ∈ t, p i = true → q i = true := fun i hi => hm i (List.mem_cons_of_mem _ hi)
    have hle := List.countP_mono_left ht
    have ha := hm a (by simp)
    rw [List.countP_cons,List.countP_cons] at he
    have haq : p a = q a := by
      cases hp : p a <;> cases hq : q a <;> simp_all <;> omega
    have hte : t.countP p = t.countP q := by rw [haq] at he; omega
    intro i hi
    rcases List.mem_cons.mp hi with rfl|hi
    · exact haq
    · exact ih ht hte i hi

theorem sub_eq_of_rank (d e : Del) (h : DSub d e) (hr : rankDel d = rankDel e) : d = e := by
  funext i
  exact count_mono_eq (List.finRange 26) d e (fun j _ => h j) hr i (List.mem_finRange i)

theorem same_rank_incomp (d e : Del) (hne : d ≠ e) (hr : rankDel d = rankDel e) : Incomp d e :=
  ⟨fun h => hne (sub_eq_of_rank d e h hr),fun h => hne (sub_eq_of_rank e d h hr.symm).symm⟩

theorem levelFor_incomp (b : Bool) (k : Nat) : (levelFor b k).Pairwise Incomp := by
  apply (levelFor_nodup b k).imp_of_mem
  intro d e hd he hne
  exact same_rank_incomp d e hne (((mem_levelFor_iff d b k).mp hd).2.1.trans ((mem_levelFor_iff e b k).mp he).2.1.symm)

def mixedAntichain : List Del := levelFor true 5 ++ levelFor false 6

theorem mixed_incomp : mixedAntichain.Pairwise Incomp := by
  unfold mixedAntichain
  rw [List.pairwise_append]
  refine ⟨levelFor_incomp true 5,levelFor_incomp false 6,?_⟩
  intro d hd e he
  obtain ⟨_,hrd,hdd⟩ := (mem_levelFor_iff d true 5).mp hd
  obtain ⟨_,hre,hde⟩ := (mem_levelFor_iff e false 6).mp he
  constructor
  · intro h
    have := h 25 hdd
    rw [hde] at this
    exact Bool.false_ne_true this
  · intro h
    have := sub_rank_le e d h
    omega

theorem mixed_connected (d : Del) (h : d ∈ mixedAntichain) : Connected d := by
  change d ∈ levelFor true 5 ++ levelFor false 6 at h
  rcases List.mem_append.mp h with h|h
  · exact ((mem_levelFor_iff d true 5).mp h).1
  · exact ((mem_levelFor_iff d false 6).mp h).1

theorem mixed_length : mixedAntichain.length = 21350 := by
  unfold mixedAntichain
  rw [List.length_append,levelFor_length_table,levelFor_length_table]
  decide

theorem level_bound (k : Nat) : (levelDels k).length ≤ 21300 := by
  rw [level_length_table]
  by_cases hk : k < 7
  · have hh : ∀ j : Fin 7, expectedLevel j.val ≤ 21300 := by decide
    exact hh ⟨k,hk⟩
  · unfold expectedLevel
    rw [List.getElem!_eq_getElem?_getD,List.getElem?_eq_none (by simp; omega)]
    decide

-- A finite undirected graph's ordinary path-connectivity interpretation.
def Adjacent (d : Del) (u v : Fin 21) : Prop := ∃ e : Fin 26, d e = false ∧
  ((edgeEnds e = (u,v)) ∨ (edgeEnds e = (v,u)))

inductive Reach (d : Del) : Fin 21 → Fin 21 → Prop
  | refl (a : Fin 21) : Reach d a a
  | tail {a b c : Fin 21} : Reach d a b → Adjacent d b c → Reach d a c

theorem adjacent_const (d : Del) (c : Color)
    (h : ∀ e : Fin 26, d e = false → c (edgeEnds e).1 = c (edgeEnds e).2)
    (u v : Fin 21) (ha : Adjacent d u v) : c u = c v := by
  obtain ⟨e,he,hp|hp⟩ := ha
  · simpa [hp] using h e he
  · symm; simpa [hp] using h e he

theorem reach_const (d : Del) (c : Color)
    (h : ∀ e : Fin 26, d e = false → c (edgeEnds e).1 = c (edgeEnds e).2)
    (u v : Fin 21) (hr : Reach d u v) : c u = c v := by
  induction hr with
  | refl => rfl
  | tail _ ha ih => exact ih.trans (adjacent_const d c h _ _ ha)

theorem connected_iff_reach (d : Del) : Connected d ↔ ∀ v : Fin 21, Reach d 0 v := by
  constructor
  · intro h v
    classical
    let c : Color := fun v => if Reach d 0 v then false else true
    have he : ∀ e : Fin 26, d e = false → c (edgeEnds e).1 = c (edgeEnds e).2 := by
      intro e hed
      have hab : Adjacent d (edgeEnds e).1 (edgeEnds e).2 := ⟨e,hed,Or.inl (by cases edgeEnds e; rfl)⟩
      have hba : Adjacent d (edgeEnds e).2 (edgeEnds e).1 := ⟨e,hed,Or.inr (by cases edgeEnds e; rfl)⟩
      by_cases hr : Reach d 0 (edgeEnds e).1
      · have hr' := Reach.tail hr hab
        simp [c,hr,hr']
      · have hr' : ¬ Reach d 0 (edgeEnds e).2 := fun hh => hr (Reach.tail hh hba)
        simp [c,hr,hr']
    apply Classical.byContradiction
    intro hn
    have hh := h c he v
    have h0 : Reach d 0 0 := Reach.refl 0
    simp [c,hn,h0] at hh
  · intro hr c he v
    exact (reach_const d c he 0 v (hr v)).symm

-- Complement reverses the order. The final theorem is about included edges,
-- not merely a surrogate tuple poset or a rank-polynomial inequality.
def compl (d : Del) : Del := fun e => !d e

theorem compl_invol (d : Del) : compl (compl d) = d := by
  funext i; simp [compl]

theorem compl_inj (a b : Del) (h : compl a = compl b) : a = b := by
  rw [← compl_invol a,← compl_invol b,h]

theorem compl_sub_rev (a b : Del) (h : DSub (compl a) (compl b)) : DSub b a := by
  intro i hi
  have hh := h i
  cases ha : a i <;> simp [compl,ha,hi] at hh ⊢

theorem incomp_compl (a b : Del) (h : Incomp a b) : Incomp (compl a) (compl b) :=
  ⟨fun hs => h.2 (compl_sub_rev a b hs),fun hs => h.1 (compl_sub_rev b a hs)⟩

theorem rank_compl_add (d : Del) : rankDel d + rankDel (compl d) = 26 := by
  have h := List.length_eq_countP_add_countP d (l := List.finRange 26)
  unfold rankDel compl
  rw [List.length_finRange] at h
  have hh : (List.finRange 26).countP (fun a => decide ¬d a = true) =
      (List.finRange 26).countP (fun a => !d a) := by
    apply List.countP_congr
    intro x _
    cases d x <;> decide
  rw [hh] at h
  omega

def SpanningConnected (g : Del) : Prop := ∀ v : Fin 21, Reach (compl g) 0 v

def spanningAntichain : List Del := mixedAntichain.map compl

theorem spanning_incomp : spanningAntichain.Pairwise Incomp := by
  exact mixed_incomp.map compl incomp_compl

theorem spanning_connected (g : Del) (hg : g ∈ spanningAntichain) : SpanningConnected g := by
  obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hg
  unfold SpanningConnected
  rw [compl_invol]
  exact (connected_iff_reach d).mp (mixed_connected d hd)

theorem spanning_length : spanningAntichain.length = 21350 := by
  rw [spanningAntichain,List.length_map,mixed_length]

-- A list of distinct elements contained in another list cannot be longer.
theorem nodup_subset_length {α : Type} [BEq α] [LawfulBEq α] (l m : List α)
    (hn : l.Nodup) (hs : ∀ x ∈ l, x ∈ m) : l.length ≤ m.length := by
  induction l generalizing m with
  | nil => simp
  | cons a t ih =>
    obtain ⟨ha,ht⟩ := List.nodup_cons.mp hn
    have ham : a ∈ m := hs a (by simp)
    have hsub : ∀ x ∈ t, x ∈ m.erase a := by
      intro x hx
      have hne : x ≠ a := fun h => ha (h ▸ hx)
      exact List.mem_erase_of_ne hne |>.mpr (hs x (List.mem_cons_of_mem _ hx))
    have hlen := ih (m.erase a) ht hsub
    rw [List.length_erase_of_mem ham] at hlen
    have hpos : 0 < m.length := by cases m <;> simp_all
    simp only [List.length_cons]
    omega

theorem any_spanning_level_bound (k : Nat) (L : List Del) (hn : L.Nodup)
    (hs : ∀ g ∈ L, SpanningConnected g ∧ rankDel g = k) : L.length ≤ 21300 := by
  classical
  have hmap : (L.map compl).Nodup := by
    exact hn.map compl (fun a b hne h => hne (compl_inj a b h))
  have hsub : ∀ d ∈ L.map compl, d ∈ levelDels (26-k) := by
    intro d hd
    obtain ⟨g,hg,rfl⟩ := List.mem_map.mp hd
    obtain ⟨hc,hr⟩ := hs g hg
    exact (mem_level_iff (compl g) (26-k)).mpr ⟨(connected_iff_reach (compl g)).mpr hc,by
      have := rank_compl_add g
      omega⟩
  have h := nodup_subset_length (L.map compl) (levelDels (26-k)) hmap hsub
  rw [List.length_map] at h
  exact Nat.le_trans h (level_bound (26-k))

/-- A literal 21-vertex simple undirected graph refutes the fixed-host
Sperner assertion: 21350 mutually incomparable connected spanning edge sets,
while every distinct list from any one rank has size at most 21300. -/
theorem smith_tomon_Q22_counterexample :
    (∀ v : Fin 21, Reach (fun _ => false) 0 v) ∧
    ∃ A : List Del, A.Pairwise Incomp ∧ (∀ g ∈ A, SpanningConnected g) ∧
      A.length = 21350 ∧
      ∀ k : Nat, ∀ L : List Del, L.Nodup →
        (∀ g ∈ L, SpanningConnected g ∧ rankDel g = k) → L.length < A.length := by
  constructor
  · apply (connected_iff_reach _).mp
    apply (connected_iff_good _).mpr
    unfold Good
    simp only [Good2,Good3,Bool.false_eq_true,and_self,not_false_eq_true,true_and]
    unfold NoTwo
    decide
  · refine ⟨spanningAntichain,spanning_incomp,spanning_connected,spanning_length,?_⟩
    intro k L hn hs
    have h := any_spanning_level_bound k L hn hs
    rw [spanning_length]
    omega

#print axioms connected_iff_config
#print axioms count_exact
#print axioms level_nodup
#print axioms mem_level_iff
#print axioms level_length_table
#print axioms levelFor_length_table
#print axioms mixed_incomp
#print axioms mixed_length
#print axioms connected_iff_reach
#print axioms spanning_incomp
#print axioms any_spanning_level_bound
#print axioms smith_tomon_Q22_counterexample
end Sperner1
