import Std

/-! Literal rank-pair linear extensions for the dual of the source snake.
    Rank i has labels 2*i, 2*i+1. A true boundary means the next odd
    label depends on the old even label; a false boundary depends on old odd.
    The even label always depends on both old labels. -/
namespace SnakeExtension107

def A (i : Nat) := 2*i
def B (i : Nat) := 2*i+1

def Covers (turn : Nat → Bool) (lo hi : Nat) (p : Nat → Nat) : Prop :=
  ∀ i, lo ≤ i → i+1 < hi →
    p (A i) < p (A (i+1)) ∧ p (B i) < p (A (i+1)) ∧
    p (if turn i then A i else B i) < p (B (i+1))

def Block (p : Nat → Nat) (lo mid hi : Nat) : Prop :=
  ∀ x y, 2*lo ≤ x → x < 2*mid → 2*mid ≤ y → y < 2*hi → p x < p y

theorem prior_before_A {turn lo hi p} (h : Covers turn lo hi p) :
    ∀ j i, lo ≤ i → i < j → j < hi →
      p (A i) < p (A j) ∧ p (B i) < p (A j) := by
  intro j
  induction j with
  | zero => intro i hl hij; omega
  | succ j ih =>
    intro i hl hij hj
    by_cases e : i = j
    · subst i
      exact ⟨(h j hl hj).1, (h j hl hj).2.1⟩
    · have hlt : i < j := by omega
      have prev := ih i hl hlt (by omega)
      have nxt := (h j (by omega) hj).1
      exact ⟨Nat.lt_trans prev.1 nxt, Nat.lt_trans prev.2 nxt⟩

theorem turn_anchor {turn lo hi p} (h : Covers turn lo hi p) {k : Nat}
    (hk : lo ≤ k) (ht : turn k = true) :
    ∀ j, k < j → j < hi →
      p (A k) < p (A j) ∧ p (A k) < p (B j) := by
  intro j
  induction j with
  | zero => intro hkj; omega
  | succ j ih =>
    intro hkj hj
    by_cases e : k = j
    · subst j
      have z := h k hk hj
      simpa [ht] using And.intro z.1 z.2.2
    · have prev := ih (by omega) (by omega)
      have z := h j (by omega) hj
      refine ⟨Nat.lt_trans prev.1 z.1, ?_⟩
      cases e2 : turn j with
      | false => exact Nat.lt_trans prev.2 (by simpa [e2] using z.2.2)
      | true => exact Nat.lt_trans prev.1 (by simpa [e2] using z.2.2)

theorem label_cases (x : Nat) : x = A (x/2) ∨ x = B (x/2) := by
  unfold A B
  omega

theorem prior_label_before_A {turn lo hi p} (h : Covers turn lo hi p)
    {k x : Nat} (hl : 2*lo ≤ x) (hx : x < 2*k) (hk : k < hi) :
    p x < p (A k) := by
  have t := prior_before_A h k (x/2) (by omega) (by omega) hk
  rcases label_cases x with e | e
  · rw [e]; exact t.1
  · rw [e]; exact t.2

theorem turn_anchor_label {turn lo hi p} (h : Covers turn lo hi p) {k y : Nat}
    (hk : lo ≤ k) (ht : turn k = true) (hy : 2*(k+1) ≤ y) (hh : y < 2*hi) :
    p (A k) < p y := by
  have t := turn_anchor h hk ht (y/2) (by omega) (by omega)
  rcases label_cases y with e | e
  · rw [e]; exact t.1
  · rw [e]; exact t.2

/-! If the first edge of the final run is a turn, the only older label
which can interleave with the new ranks is the odd label B k of the shared
rank. If interleaving occurs, the preceding k ranks form an exact block. -/
theorem exact_turn_cut {turn lo hi p} (h : Covers turn lo hi p) {k : Nat}
    (hl : lo ≤ k) (hh : k+1 < hi) (ht : turn k = true) :
    Block p lo (k+1) hi ∨
    (Block p lo k hi ∧ ¬ Block p k (k+1) hi) := by
  by_cases hs : Block p lo (k+1) hi
  · exact Or.inl hs
  · right
    simp only [Block, Classical.not_forall, Nat.not_lt] at hs
    obtain ⟨x,y,hxl,hx,hy,hyh,hnot⟩ := hs
    have ya := turn_anchor_label h hl ht hy hyh
    have xeq : x = B k := by
      by_cases hn : x = B k
      · exact hn
      exfalso
      have hxa : x ≤ A k := by unfold A B at *; omega
      rcases Nat.lt_or_eq_of_le hxa with hlt | heq
      · have xa := prior_label_before_A h hxl (by simpa [A] using hlt) (by omega)
        omega
      · rw [heq] at hnot
        omega
    subst x
    constructor
    · intro u v hul hu hv hvh
      have ua := prior_label_before_A h hul hu (by omega)
      by_cases ev : v = B k
      · rw [ev]; omega
      · by_cases av : v = A k
        · simpa [av] using ua
        · have hv' : 2*(k+1) ≤ v := by unfold A B at *; omega
          exact Nat.lt_trans ua (turn_anchor_label h hl ht hv' hvh)
    · intro hc
      exact (Nat.not_lt_of_ge hnot) (hc (B k) y (by simp [B]) (by simp [B]; omega) hy hyh)

def Ext (turn : Nat → Bool) (lo hi : Nat) (xs : List Nat) : Prop :=
  xs.Nodup ∧ (∀ x, x ∈ xs ↔ 2*lo ≤ x ∧ x < 2*hi) ∧
  Covers turn lo hi xs.idxOf

def low (k : Nat) (xs : List Nat) := xs.filter (fun x => decide (x < k))
def high (k : Nat) (xs : List Nat) := xs.filter (fun x => decide (k ≤ x))

theorem partition_order {k : Nat} {xs : List Nat} (hn : xs.Nodup)
    (hb : ∀ x ∈ xs, ∀ y ∈ xs, x < k → k ≤ y → xs.idxOf x < xs.idxOf y) :
    xs = low k xs ++ high k xs := by
  induction xs with
  | nil => simp [low, high]
  | cons a xs ih =>
    have hna := (List.nodup_cons.mp hn).1
    have hnr := (List.nodup_cons.mp hn).2
    by_cases ha : a < k
    · have hrest : ∀ x ∈ xs, ∀ y ∈ xs, x < k → k ≤ y → xs.idxOf x < xs.idxOf y := by
        intro x hx y hy hxl hyl
        have ax : a ≠ x := fun e => hna (e ▸ hx)
        have ay : a ≠ y := fun e => hna (e ▸ hy)
        have t := hb x (by simp [hx]) y (by simp [hy]) hxl hyl
        simp [List.idxOf_cons, ax, ay] at t
        omega
      have eq := ih hnr hrest
      simp only [low, high, List.filter_cons, decide_eq_true_eq]
      simp [ha, Nat.not_le_of_lt ha]
      exact eq
    · have hlarge : ∀ x ∈ xs, k ≤ x := by
        intro x hx
        by_cases hxl : x < k
        · have ax : a ≠ x := fun e => hna (e ▸ hx)
          have t := hb x (by simp [hx]) a (by simp) hxl (by omega)
          simp [List.idxOf_cons, ax] at t
        · omega
      have el : low k xs = [] := by
        apply List.filter_eq_nil_iff.mpr
        intro x hx
        simp [Nat.not_lt_of_ge (hlarge x hx)]
      have eh : high k xs = xs := by
        apply List.filter_eq_self.mpr
        intro x hx
        simp [hlarge x hx]
      have hak : k ≤ a := by omega
      simp [low, high, ha, hak]
      change a :: xs = low k xs ++ a :: high k xs
      rw [el, eh]
      rfl

theorem block_partition {turn lo mid hi xs} (he : Ext turn lo hi xs)
    (hb : Block xs.idxOf lo mid hi) : xs = low (2*mid) xs ++ high (2*mid) xs := by
  apply partition_order he.1
  intro x hx y hy hxl hyl
  exact hb x y ((he.2.1 x).mp hx).1 hxl hyl ((he.2.1 y).mp hy).2

theorem ext_mem {turn lo hi xs} (he : Ext turn lo hi xs) (x : Nat) :
    x ∈ xs ↔ 2*lo ≤ x ∧ x < 2*hi := he.2.1 x

theorem idx_left {l r : List Nat} {x y : Nat} (hx : x ∈ l) (hy : y ∈ l) :
    (l++r).idxOf x < (l++r).idxOf y ↔ l.idxOf x < l.idxOf y := by
  simp [List.idxOf_append, hx, hy]

theorem idx_right {l r : List Nat} {x y : Nat} (hx : x ∉ l) (hy : y ∉ l) :
    (l++r).idxOf x < (l++r).idxOf y ↔ r.idxOf x < r.idxOf y := by
  simp [List.idxOf_append, hx, hy]

theorem idx_cross {l r : List Nat} {x y : Nat} (hx : x ∈ l) (hy : y ∉ l) :
    (l++r).idxOf x < (l++r).idxOf y := by
  simp [List.idxOf_append, hx, hy]
  have t := List.idxOf_lt_length_of_mem hx
  omega

theorem ext_block_parts {turn lo mid hi xs} (hl : lo ≤ mid) (hh : mid ≤ hi)
    (he : Ext turn lo hi xs) (hb : Block xs.idxOf lo mid hi) :
    Ext turn lo mid (low (2*mid) xs) ∧ Ext turn mid hi (high (2*mid) xs) := by
  let l := low (2*mid) xs
  let r := high (2*mid) xs
  have eq : xs = l++r := block_partition he hb
  have hn := he.1
  rw [eq, List.nodup_append] at hn
  have lm (x : Nat) : x ∈ l ↔ 2*lo ≤ x ∧ x < 2*mid := by
    change x ∈ low (2*mid) xs ↔ _
    simp [low, ext_mem he]; omega
  have rm (x : Nat) : x ∈ r ↔ 2*mid ≤ x ∧ x < 2*hi := by
    change x ∈ high (2*mid) xs ↔ _
    simp [high, ext_mem he]; omega
  have hc := he.2.2
  rw [eq] at hc
  constructor
  · refine ⟨hn.1, lm, ?_⟩
    intro i hil hih
    have meml (x : Nat) (hx : 2*lo ≤ x) (hy : x < 2*mid) : x ∈ l := (lm x).mpr ⟨hx,hy⟩
    have ha : A i ∈ l := meml _ (by unfold A; omega) (by unfold A; omega)
    have hb' : B i ∈ l := meml _ (by unfold B; omega) (by unfold B; omega)
    have han : A (i+1) ∈ l := meml _ (by unfold A; omega) (by unfold A; omega)
    have hbn : B (i+1) ∈ l := meml _ (by unfold B; omega) (by unfold B; omega)
    have t := hc i hil (by omega)
    refine ⟨(idx_left ha han).mp t.1, (idx_left hb' han).mp t.2.1, ?_⟩
    cases e : turn i with
    | true => simpa [e] using (idx_left ha hbn).mp (by simpa [e] using t.2.2)
    | false => simpa [e] using (idx_left hb' hbn).mp (by simpa [e] using t.2.2)
  · refine ⟨hn.2.1, rm, ?_⟩
    intro i hil hih
    have notl (x : Nat) (hx : 2*mid ≤ x) : x ∉ l := by
      intro hm; have t := (lm x).mp hm; omega
    have ha : A i ∉ l := notl _ (by unfold A; omega)
    have hb' : B i ∉ l := notl _ (by unfold B; omega)
    have han : A (i+1) ∉ l := notl _ (by unfold A; omega)
    have hbn : B (i+1) ∉ l := notl _ (by unfold B; omega)
    have t := hc i (by omega) hih
    refine ⟨(idx_right ha han).mp t.1, (idx_right hb' han).mp t.2.1, ?_⟩
    cases e : turn i with
    | true => simpa [e] using (idx_right ha hbn).mp (by simpa [e] using t.2.2)
    | false => simpa [e] using (idx_right hb' hbn).mp (by simpa [e] using t.2.2)

theorem append_block {turn lo mid hi l r}
    (he : Ext turn lo mid l) (_hf : Ext turn mid hi r) :
    Block (l++r).idxOf lo mid hi := by
  intro x y hxl hxm hym hyh
  have hx : x ∈ l := (ext_mem he x).mpr ⟨hxl,hxm⟩
  have hy : y ∉ l := fun h => by have t := (ext_mem he y).mp h; omega
  exact idx_cross hx hy

theorem ext_append {turn lo mid hi l r} (hl : lo ≤ mid) (hh : mid ≤ hi)
    (he : Ext turn lo mid l) (hf : Ext turn mid hi r) : Ext turn lo hi (l++r) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [List.nodup_append]
    refine ⟨he.1,hf.1,?_⟩
    intro x hx y hy e
    have h1 := (ext_mem he x).mp hx
    have h2 := (ext_mem hf y).mp hy
    omega
  · intro x
    simp only [List.mem_append, ext_mem he, ext_mem hf]
    omega
  · intro i hil hih
    have ha := append_block he hf
    by_cases hpre : i+1 < mid
    · have t := he.2.2 i hil hpre
      have meml (x : Nat) (hx : 2*lo ≤ x) (hy : x < 2*mid) : x ∈ l := (ext_mem he x).mpr ⟨hx,hy⟩
      have a : A i ∈ l := meml _ (by unfold A; omega) (by unfold A; omega)
      have b : B i ∈ l := meml _ (by unfold B; omega) (by unfold B; omega)
      have c : A (i+1) ∈ l := meml _ (by unfold A; omega) (by unfold A; omega)
      have d : B (i+1) ∈ l := meml _ (by unfold B; omega) (by unfold B; omega)
      refine ⟨(idx_left a c).mpr t.1, (idx_left b c).mpr t.2.1, ?_⟩
      cases e : turn i with
      | true => simpa [e] using (idx_left a d).mpr (by simpa [e] using t.2.2)
      | false => simpa [e] using (idx_left b d).mpr (by simpa [e] using t.2.2)
    · by_cases hpost : mid ≤ i
      · have t := hf.2.2 i hpost hih
        have notl (x : Nat) (hx : 2*mid ≤ x) : x ∉ l := fun h => by have z := (ext_mem he x).mp h; omega
        have a : A i ∉ l := notl _ (by unfold A; omega)
        have b : B i ∉ l := notl _ (by unfold B; omega)
        have c : A (i+1) ∉ l := notl _ (by unfold A; omega)
        have d : B (i+1) ∉ l := notl _ (by unfold B; omega)
        refine ⟨(idx_right a c).mpr t.1, (idx_right b c).mpr t.2.1, ?_⟩
        cases e : turn i with
        | true => simpa [e] using (idx_right a d).mpr (by simpa [e] using t.2.2)
        | false => simpa [e] using (idx_right b d).mpr (by simpa [e] using t.2.2)
      · have eq : mid = i+1 := by omega
        subst mid
        have cross (x y : Nat) (h1 : 2*lo ≤ x) (h2 : x < 2*(i+1)) (h3 : 2*(i+1) ≤ y) (h4 : y < 2*hi) := ha x y h1 h2 h3 h4
        refine ⟨cross _ _ (by unfold A; omega) (by unfold A; omega) (by unfold A; omega) (by unfold A; omega),
          cross _ _ (by unfold B; omega) (by unfold B; omega) (by unfold A; omega) (by unfold A; omega), ?_⟩
        cases e : turn i with
        | true => simp only [ite_true]; exact cross _ _ (by unfold A; omega) (by unfold A; omega) (by unfold B; omega) (by unfold B; omega)
        | false => simp only [Bool.false_eq_true, ite_false]; exact cross _ _ (by unfold B; omega) (by unfold B; omega) (by unfold B; omega) (by unfold B; omega)

#print axioms prior_before_A
#print axioms turn_anchor
#print axioms label_cases
#print axioms prior_label_before_A
#print axioms turn_anchor_label
#print axioms exact_turn_cut
#print axioms partition_order
#print axioms block_partition
#print axioms ext_block_parts
#print axioms append_block
#print axioms ext_append


theorem suffix_block_iff {turn lo k hi l r}
    (hk : lo ≤ k) (he : Ext turn lo k l) (_hf : Ext turn k hi r) :
    Block (l++r).idxOf lo (k+1) hi ↔ Block r.idxOf k (k+1) hi := by
  have notl (x : Nat) (hx : 2*k ≤ x) : x ∉ l := by
    intro hm
    have t := (ext_mem he x).mp hm
    omega
  constructor
  · intro h x y hxl hxm hym hyh
    exact (idx_right (notl x hxl) (notl y (by omega))).mp
      (h x y (by omega) hxm hym hyh)
  · intro h x y hxl hxm hym hyh
    by_cases hlt : x < 2*k
    · exact idx_cross ((ext_mem he x).mpr ⟨hxl,hlt⟩) (notl y (by omega))
    · exact (idx_right (notl x (by omega)) (notl y (by omega))).mpr
        (h x y (by omega) hxm hym hyh)

theorem append_filters {turn lo mid hi l r}
    (he : Ext turn lo mid l) (hf : Ext turn mid hi r) :
    low (2*mid) (l++r) = l ∧ high (2*mid) (l++r) = r := by
  have ll : low (2*mid) l = l := by
    apply List.filter_eq_self.mpr
    intro x hx
    simp [(ext_mem he x).mp hx |>.2]
  have lr : low (2*mid) r = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro x hx
    simp [Nat.not_lt_of_ge ((ext_mem hf x).mp hx).1]
  have hl : high (2*mid) l = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro x hx
    simp [Nat.not_le_of_lt ((ext_mem he x).mp hx).2]
  have hr : high (2*mid) r = r := by
    apply List.filter_eq_self.mpr
    intro x hx
    simp [(ext_mem hf x).mp hx |>.1]
  constructor
  · unfold low at ll lr ⊢
    rw [List.filter_append]
    rw [ll,lr,List.append_nil]
  · unfold high at hl hr ⊢
    rw [List.filter_append]
    rw [hl,hr,List.nil_append]

def Separated (turn : Nat → Bool) (lo k hi : Nat) (xs : List Nat) : Prop :=
  ∃ l r, Ext turn lo (k+1) l ∧ Ext turn (k+1) hi r ∧ xs = l++r

def Interleaved (turn : Nat → Bool) (lo k hi : Nat) (xs : List Nat) : Prop :=
  ∃ l r, Ext turn lo k l ∧ Ext turn k hi r ∧
    ¬ Block r.idxOf k (k+1) hi ∧ xs = l++r

theorem ext_turn_decomp {turn lo k hi xs} (hl : lo ≤ k)
    (hh : k+1 < hi) (ht : turn k = true) :
    Ext turn lo hi xs ↔ Separated turn lo k hi xs ∨ Interleaved turn lo k hi xs := by
  constructor
  · intro he
    rcases exact_turn_cut he.2.2 hl hh ht with hb | ⟨hb,hn⟩
    · left
      have t := ext_block_parts (mid := k+1) (by omega) (by omega) he hb
      exact ⟨_,_,t.1,t.2,block_partition he hb⟩
    · right
      have t := ext_block_parts (mid := k) hl (by omega) he hb
      have eq := block_partition he hb
      refine ⟨_,_,t.1,t.2,?_,eq⟩
      intro h
      rw [eq] at hn
      apply hn
      intro x y h1 h2 h3 h4
      exact ((suffix_block_iff hl t.1 t.2).mpr h) x y (by omega) h2 h3 h4
  · intro h
    rcases h with ⟨l,r,he,hf,rfl⟩ | ⟨l,r,he,hf,_,rfl⟩
    · exact ext_append (by omega) (by omega) he hf
    · exact ext_append hl (by omega) he hf

theorem separated_iff_block {turn lo k hi xs} (hl : lo ≤ k) (hh : k+1 < hi)
    (he : Ext turn lo hi xs) :
    Separated turn lo k hi xs ↔ Block xs.idxOf lo (k+1) hi := by
  constructor
  · intro h
    obtain ⟨l,r,h1,h2,rfl⟩ := h
    exact append_block h1 h2
  · intro hb
    have t := ext_block_parts (mid := k+1) (by omega) (by omega) he hb
    exact ⟨_,_,t.1,t.2,block_partition he hb⟩

theorem disjoint_decomp {turn lo k hi xs} (hl : lo ≤ k)
    (hs : Separated turn lo k hi xs) (hi' : Interleaved turn lo k hi xs) : False := by
  obtain ⟨l,r,h1,h2,hxs⟩ := hs
  have hb : Block xs.idxOf lo (k+1) hi := hxs ▸ append_block h1 h2
  obtain ⟨l',r',h1',h2',hn,hxs'⟩ := hi'
  rw [hxs'] at hb
  exact hn ((suffix_block_iff hl h1' h2').mp hb)

def descents : List Nat → Nat
  | [] => 0
  | [_] => 0
  | x :: y :: xs => (if y < x then 1 else 0) + descents (y :: xs)

theorem descents_append_of_order (l r : List Nat)
    (h : ∀ x ∈ l, ∀ y ∈ r, x < y) :
    descents (l++r) = descents l + descents r := by
  induction l with
  | nil => simp [descents]
  | cons x l ih =>
    cases l with
    | nil =>
      cases r with
      | nil => simp [descents]
      | cons y ys =>
        have e : ¬ y < x := Nat.not_lt_of_ge (Nat.le_of_lt (h x (by simp) y (by simp)))
        simp [descents,e]
    | cons y ys =>
      have hr : ∀ u ∈ y::ys, ∀ v ∈ r, u < v := by
        intro u hu v hv
        exact h u (by simp [hu]) v hv
      have eq := ih hr
      change (if y < x then 1 else 0) + descents ((y::ys)++r) =
        (if y < x then 1 else 0) + descents (y::ys) + descents r
      rw [eq, Nat.add_assoc]

theorem ext_append_weight {turn lo mid hi l r}
    (he : Ext turn lo mid l) (hf : Ext turn mid hi r) :
    descents (l++r) = descents l + descents r := by
  apply descents_append_of_order
  intro x hx y hy
  have a := (ext_mem he x).mp hx
  have b := (ext_mem hf y).mp hy
  omega

#print axioms suffix_block_iff
#print axioms append_filters
#print axioms ext_turn_decomp
#print axioms separated_iff_block
#print axioms disjoint_decomp
#print axioms descents_append_of_order
#print axioms ext_append_weight

end SnakeExtension107
