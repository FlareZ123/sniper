import Lean

namespace EF1Forced35

structure State (t : Nat) where
  w : Fin t → Rat
  m : Fin t → Rat
  nonneg : ∀ i, 0 ≤ m i

def gap {t : Nat} (s : State t) (j i : Fin t) : Rat := s.w j - s.w i
def Viol {t : Nat} (s : State t) (j i : Fin t) : Prop := s.w i < s.w j - s.m j
def Safe {t : Nat} (s : State t) (j : Fin t) : Prop := ∀ i, ¬ Viol s j i
def EF1 {t : Nat} (s : State t) : Prop := ∀ j, Safe s j

theorem max_left (a b : Rat) : a ≤ max a b := by
  simp only [Rat.max_def]
  split <;> grind

theorem max_right (a b : Rat) : b ≤ max a b := by
  simp only [Rat.max_def]
  split <;> grind

def addRound {t : Nat} (s : State t) (b : Fin t → Rat) : State t where
  w i := s.w i + b i
  m i := max (s.m i) (b i)
  nonneg i := Rat.le_trans (s.nonneg i) (max_left ..)

def Anti {t : Nat} (s : State t) (b : Fin t → Rat) : Prop :=
  ∀ i j, s.w i < s.w j → b j ≤ b i

def AntiExcept {t : Nat} (s : State t) (b : Fin t → Rat) (j : Fin t) : Prop :=
  ∀ i k, i ≠ j → k ≠ j → s.w i < s.w k → b k ≤ b i

def Persistent {t : Nat} (s s' : State t) : Prop :=
  ∀ j i, Viol s' j i → Viol s j i ∧ gap s' j i ≤ gap s j i

def Progress {t : Nat} (s s' : State t) : Prop :=
  Persistent s s' ∧ ∃ j i, Viol s j i ∧ (¬ Viol s' j i ∨ gap s' j i ≤ gap s j i - 1)

theorem self_safe {t : Nat} (s : State t) (i : Fin t) : ¬ Viol s i i := by
  have h := s.nonneg i
  unfold Viol
  grind

theorem gap_pos {t : Nat} {s : State t} {j i : Fin t} (h : Viol s j i) : 0 < gap s j i := by
  have hm := s.nonneg j
  unfold Viol at h
  unfold gap
  grind

-- A greedy pair persists even when a third agent is forced out of order.
theorem pair_persistent {t : Nat} (s : State t) (b : Fin t → Rat) (j i : Fin t)
    (hb : 0 ≤ b i) (ha : s.w i < s.w j → b j ≤ b i)
    (hv : Viol (addRound s b) j i) : Viol s j i ∧ gap (addRound s b) j i ≤ gap s j i := by
  have hmax1 : s.m j ≤ max (s.m j) (b j) := max_left ..
  have hmax2 : b j ≤ max (s.m j) (b j) := max_right ..
  simp only [Viol, gap, addRound] at hv ⊢
  have hw : s.w i < s.w j := by grind
  have hh := ha hw
  grind

theorem greedy_persistent {t : Nat} (s : State t) (b : Fin t → Rat)
    (hb : ∀ i, 0 ≤ b i) (ha : Anti s b) : Persistent s (addRound s b) := by
  intro j i hv
  exact pair_persistent s b j i (hb i) (ha i j) hv

-- Forced donor j is highest among all unsafe donors, not necessarily
-- highest among all loads. The poorest recipient i remains no richer than j.
theorem forced_persistent {t : Nat} (s : State t) (b : Fin t → Rat) (j i : Fin t)
    (hb : ∀ a, 0 ≤ b a) (hv : Viol s j i)
    (hmin : ∀ a, s.w i ≤ s.w a)
    (hcheap : ∀ a, b j ≤ b a)
    (hanti : AntiExcept s b j)
    (hhigh : ∀ a, (∃ z, Viol s a z) → s.w a ≤ s.w j)
    (hspan : b i - b j ≤ gap s j i) : Persistent s (addRound s b) := by
  have hij : i ≠ j := by
    intro h
    subst i
    exact self_safe s j hv
  have horder : (addRound s b).w i ≤ (addRound s b).w j := by
    simp only [addRound, gap] at hspan ⊢
    grind
  intro a z hnew
  by_cases haj : a = j
  · subst a
    exact pair_persistent s b j z (hb z) (fun _ => hcheap z) hnew
  · by_cases hzj : z = j
    · subst z
      -- No new violation can target the forced donor.
      exfalso
      by_cases hunsafe : ∃ z, Viol s a z
      · have hwa := hhigh a hunsafe
        have hb0 := hb j
        have hm : b a ≤ max (s.m a) (b a) := max_right ..
        simp only [Viol, addRound] at hnew
        grind
      · have hv' : Viol (addRound s b) a i := by
          unfold Viol at hnew ⊢
          grind
        have hold := (pair_persistent s b a i (hb i) (hanti i a hij haj) hv').1
        exact hunsafe ⟨i, hold⟩
    · exact pair_persistent s b a z (hb z) (hanti z a hzj haj) hnew

-- Normalized spread >=1 means D has been scaled to 1.
theorem forced_progress {t : Nat} (s : State t) (b : Fin t → Rat) (j i : Fin t)
    (hb : ∀ a, 0 ≤ b a) (hv : Viol s j i)
    (hmin : ∀ a, s.w i ≤ s.w a) (hcheap : ∀ a, b j ≤ b a)
    (hanti : AntiExcept s b j)
    (hhigh : ∀ a, (∃ z, Viol s a z) → s.w a ≤ s.w j)
    (hspan : b i - b j ≤ gap s j i) (hspread : 1 ≤ b i - b j) :
    Progress s (addRound s b) := by
  refine ⟨forced_persistent s b j i hb hv hmin hcheap hanti hhigh hspan, j, i, hv, Or.inr ?_⟩
  simp only [gap, addRound]
  grind

-- A sufficiently large maximum bead in an ordinary greedy round kills
-- an old violation targeting the poorest recipient.
theorem large_progress {t : Nat} (s : State t) (b : Fin t → Rat) (j i : Fin t)
    (hb : ∀ a, 0 ≤ b a) (ha : Anti s b) (hv : Viol s j i)
    (hlarge : gap s j i ≤ b i) : Progress s (addRound s b) := by
  refine ⟨greedy_persistent s b hb ha, j, i, hv, Or.inl ?_⟩
  have hm : b j ≤ max (s.m j) (b j) := max_right ..
  simp only [Viol, addRound, gap] at hlarge ⊢
  grind

-- Exact integer potential, normalized by positive D beforehand.
instance {t : Nat} (s : State t) (j i : Fin t) : Decidable (Viol s j i) :=
  inferInstanceAs (Decidable (s.w i < s.w j - s.m j))

noncomputable def cost {t : Nat} (s : State t) (j i : Fin t) : Nat :=
  if Viol s j i then (gap s j i).ceil.toNat else 0

theorem ceil_mono {a b : Rat} (h : a ≤ b) : a.ceil ≤ b.ceil :=
  Rat.ceil_le_iff.mpr (Rat.le_trans h Rat.le_ceil)

theorem cost_positive {t : Nat} {s : State t} {j i : Fin t} (h : Viol s j i) : 0 < cost s j i := by
  have hp := gap_pos h
  have hc : 0 < (gap s j i).ceil := by
    exact Rat.lt_ceil_iff.mpr (by simpa only [Rat.intCast_zero] using hp)
  simp only [cost, ite_eq_left h]
  omega

theorem cost_nonincrease {t : Nat} {s s' : State t} (h : Persistent s s') (j i : Fin t) :
    cost s' j i ≤ cost s j i := by
  by_cases hn : Viol s' j i
  · obtain ⟨ho, hg⟩ := h j i hn
    simp only [cost, ite_eq_left hn, ite_eq_left ho]
    exact Int.toNat_le_toNat (ceil_mono hg)
  · simp [cost, hn]

theorem cost_decrease {t : Nat} {s s' : State t} {j i : Fin t}
    (ho : Viol s j i) (hd : ¬ Viol s' j i ∨ gap s' j i ≤ gap s j i - 1) :
    cost s' j i < cost s j i := by
  by_cases hn : Viol s' j i
  · have hg := hd.resolve_left (fun h => h hn)
    have hgap : gap s' j i + 1 ≤ gap s j i := by grind
    have hc := ceil_mono hgap
    rw [Rat.ceil_add_one] at hc
    have hp := cost_positive hn
    simp only [cost, ite_eq_left hn, ite_eq_left ho] at hp ⊢
    omega
  · have hp := cost_positive ho
    simpa [cost, hn] using hp

theorem sum_map_le {α : Type} (l : List α) (f g : α → Nat) (h : ∀ a ∈ l, f a ≤ g a) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem sum_map_lt {α : Type} (l : List α) (f g : α → Nat) (h : ∀ a ∈ l, f a ≤ g a)
    (a : α) (ha : a ∈ l) (hst : f a < g a) : (l.map f).sum < (l.map g).sum := by
  induction l with
  | nil => simp at ha
  | cons b l ih =>
    have hb := h b (by simp)
    have hl : ∀ x ∈ l, f x ≤ g x := fun x hx => h x (by simp [hx])
    simp only [List.mem_cons] at ha
    simp only [List.map_cons, List.sum_cons]
    rcases ha with he | hm
    · subst b
      have hh := sum_map_le l f g hl
      omega
    · have hh := ih hl hm
      omega

def pairs (t : Nat) : List (Fin t × Fin t) :=
  (List.finRange t).flatMap (fun j => (List.finRange t).map (fun i => (j,i)))

theorem pair_mem {t : Nat} (j i : Fin t) : (j,i) ∈ pairs t := by
  unfold pairs
  apply List.mem_flatMap.mpr
  refine ⟨j, by simp, ?_⟩
  exact List.mem_map.mpr ⟨i, by simp, rfl⟩

noncomputable def potential {t : Nat} (s : State t) : Nat :=
  ((pairs t).map (fun p => cost s p.1 p.2)).sum

theorem potential_progress {t : Nat} {s s' : State t} (h : Progress s s') : potential s' < potential s := by
  obtain ⟨hp, j, i, ho, hd⟩ := h
  unfold potential
  exact sum_map_lt (pairs t) _ _ (fun p _ => cost_nonincrease hp p.1 p.2) (j,i) (pair_mem j i) (cost_decrease ho hd)

theorem potential_zero_EF1 {t : Nat} (s : State t) (h : potential s = 0) : EF1 s := by
  intro j i hv
  have hp := cost_positive hv
  have hsum : ([(j,i)].map (fun p => cost s p.1 p.2)).sum ≤ potential s := by
    unfold potential
    -- the pair occurs in the complete finite list; its cost is at most the sum.
    have hm := pair_mem j i
    let f : Fin t × Fin t → Nat := fun p => cost s p.1 p.2
    have aux : ∀ (l : List (Fin t × Fin t)), (j,i) ∈ l → f (j,i) ≤ (l.map f).sum := by
      intro l hl
      induction l with
      | nil => simp at hl
      | cons a l ih =>
        simp only [List.mem_cons] at hl
        simp only [List.map_cons, List.sum_cons]
        rcases hl with he | ht
        · subst a
          omega
        · have hh := ih ht
          omega
    simpa [f] using aux (pairs t) hm
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero] at hsum
  omega

-- Any sequence of progressing rounds has length at most its initial budget.
theorem trace_budget {t : Nat} (f : Nat → State t)
    (n : Nat) (h : ∀ k, k < n → Progress (f k) (f (k+1))) : potential (f n) + n ≤ potential (f 0) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hp := ih (fun k hk => h k (by omega))
    have hh := potential_progress (h n (by omega))
    omega

-- High-gap violations in one band. G is its upper bound, B its lower bound.
def High {t : Nat} (s : State t) (B : Rat) (j i : Fin t) : Prop :=
  Viol s j i ∧ B < gap s j i

def Row {t : Nat} (s : State t) (B : Rat) (j : Fin t) : Prop := ∃ i, High s B j i
def Col {t : Nat} (s : State t) (B : Rat) (i : Fin t) : Prop := ∃ j, High s B j i

theorem high_persistent {t : Nat} {s s' : State t} (hp : Persistent s s') (B : Rat)
    {j i : Fin t} (h : High s' B j i) : High s B j i := by
  obtain ⟨hv, hg⟩ := hp j i h.1
  have hh := h.2
  exact ⟨hv, by grind⟩

-- If the band is above half the maximum gap, donors and recipients are disjoint.
theorem band_separate {t : Nat} (s : State t) (B G : Rat) (j i a z : Fin t)
    (hv : Viol s j i) (hmin : ∀ a, s.w i ≤ s.w a)
    (hhigh : ∀ a, (∃ z, Viol s a z) → s.w a ≤ s.w j)
    (hG : ∀ a z, Viol s a z → gap s a z ≤ G) (hband : G ≤ B+B)
    (hr : Row s B a) (hc : Col s B z) : s.w z < s.w a := by
  obtain ⟨x, hx, hgx⟩ := hr
  obtain ⟨y, hy, hgy⟩ := hc
  have hxi := hmin x
  have hyj := hhigh y ⟨z, hy⟩
  have hji := hG j i hv
  unfold gap at hgx hgy hji
  grind

-- Half-unit band: forced allocation eliminates a complete old row or column.
theorem band_forced {t : Nat} (s : State t) (b : Fin t → Rat) (j i : Fin t) (B G : Rat)
    (hb : ∀ a, 0 ≤ b a) (hv : High s B j i)
    (hmin : ∀ a, s.w i ≤ s.w a) (hcheap : ∀ a, b j ≤ b a)
    (hanti : AntiExcept s b j)
    (hhigh : ∀ a, (∃ z, Viol s a z) → s.w a ≤ s.w j)
    (hspan : b i - b j ≤ gap s j i) (hspread : 1 ≤ b i - b j)
    (hG : ∀ a z, Viol s a z → gap s a z ≤ G)
    (hband : G ≤ B+B) (hwidth : G ≤ B+1/2) :
    Persistent s (addRound s b) ∧ (¬ Row (addRound s b) B j ∨ ¬ Col (addRound s b) B i) := by
  have hp := forced_persistent s b j i hb hv.1 hmin hcheap hanti hhigh hspan
  refine ⟨hp, ?_⟩
  by_cases h : ∃ a, a ≠ j ∧ Row s B a ∧ b i+b j < b a+b a
  · obtain ⟨a, haj, ha, ham⟩ := h
    apply Or.inl
    rintro ⟨z, hz⟩
    have hzold := high_persistent hp B hz
    have hzj : z ≠ j := by
      intro he
      subst z
      exact self_safe (addRound s b) j hz.1
    have hsep := band_separate s B G j i a z hv.1 hmin hhigh hG hband ha ⟨j,hzold⟩
    have hbza := hanti z a hzj haj hsep
    have hbound := hG j z hzold.1
    have hg := hz.2
    simp only [gap, addRound] at hg hbound
    grind
  · apply Or.inr
    rintro ⟨a, ha⟩
    have haold := high_persistent hp B ha
    have hmid : b a+b a ≤ b i+b j := by
      by_cases haj : a = j
      · subst a
        grind
      · have hn : ¬ (b i+b j < b a+b a) := fun hm => h ⟨a, haj, ⟨i,haold⟩, hm⟩
        grind
    have hbound := hG a i haold.1
    have hg := ha.2
    simp only [gap, addRound] at hg hbound
    grind

-- In the large-spread branch every violation against the poorest recipient disappears.
theorem large_column {t : Nat} (s : State t) (b : Fin t → Rat) (j i : Fin t)
    (hb : ∀ a, 0 ≤ b a) (ha : Anti s b)
    (hhigh : ∀ a, (∃ z, Viol s a z) → s.w a ≤ s.w j)
    (hlarge : gap s j i ≤ b i) :
    Persistent s (addRound s b) ∧ ∀ a, ¬ Viol (addRound s b) a i := by
  have hp := greedy_persistent s b hb ha
  refine ⟨hp, ?_⟩
  intro a hv
  have hold := (hp a i hv).1
  have hwa := hhigh a ⟨i, hold⟩
  have hm := max_right (s.m a) (b a)
  simp only [Viol, addRound, gap] at hv hlarge
  grind

noncomputable def bandCost {t : Nat} (s : State t) (B : Rat) (a : Fin t) : Nat := by
  classical
  exact (if Row s B a then 1 else 0) + (if Col s B a then 1 else 0)

noncomputable def bandCount {t : Nat} (s : State t) (B : Rat) : Nat :=
  ((List.finRange t).map (bandCost s B)).sum

theorem row_persistent {t : Nat} {s s' : State t} (hp : Persistent s s') (B : Rat) (a : Fin t)
    (h : Row s' B a) : Row s B a := by
  obtain ⟨i, hi⟩ := h
  exact ⟨i, high_persistent hp B hi⟩

theorem col_persistent {t : Nat} {s s' : State t} (hp : Persistent s s') (B : Rat) (a : Fin t)
    (h : Col s' B a) : Col s B a := by
  obtain ⟨j, hj⟩ := h
  exact ⟨j, high_persistent hp B hj⟩

theorem bandCost_nonincrease {t : Nat} {s s' : State t} (hp : Persistent s s') (B : Rat) (a : Fin t) :
    bandCost s' B a ≤ bandCost s B a := by
  classical
  have hr := row_persistent hp B a
  have hc := col_persistent hp B a
  unfold bandCost
  split <;> split <;> split <;> split <;> grind

theorem bandCost_decrease_row {t : Nat} {s s' : State t} (hp : Persistent s s') (B : Rat) (a : Fin t)
    (ho : Row s B a) (hn : ¬ Row s' B a) : bandCost s' B a < bandCost s B a := by
  classical
  have hc := col_persistent hp B a
  simp only [bandCost, hn, ho, ↓reduceIte]
  split <;> split <;> grind

theorem bandCost_decrease_col {t : Nat} {s s' : State t} (hp : Persistent s s') (B : Rat) (a : Fin t)
    (ho : Col s B a) (hn : ¬ Col s' B a) : bandCost s' B a < bandCost s B a := by
  classical
  have hr := row_persistent hp B a
  simp only [bandCost, hn, ho, ↓reduceIte]
  split <;> split <;> grind

theorem bandCount_progress {t : Nat} {s s' : State t} (hp : Persistent s s') (B : Rat) (j i : Fin t)
    (hv : High s B j i) (hgone : ¬ Row s' B j ∨ ¬ Col s' B i) : bandCount s' B < bandCount s B := by
  unfold bandCount
  rcases hgone with hr | hc
  · exact sum_map_lt (List.finRange t) _ _ (fun a _ => bandCost_nonincrease hp B a) j (by simp)
      (bandCost_decrease_row hp B j ⟨i,hv⟩ hr)
  · exact sum_map_lt (List.finRange t) _ _ (fun a _ => bandCost_nonincrease hp B a) i (by simp)
      (bandCost_decrease_col hp B i ⟨j,hv⟩ hc)

theorem bandCount_bound {t : Nat} (s : State t) (B : Rat)
    (hsep : ∀ a, Row s B a → ¬ Col s B a) : bandCount s B ≤ t := by
  classical
  have h := sum_map_le (List.finRange t) (bandCost s B) (fun _ => 1) (fun a _ => by
    have hh := hsep a
    unfold bandCost
    split <;> split <;> grind)
  have hs : ∀ (l : List (Fin t)), (l.map (fun _ => (1 : Nat))).sum = l.length := by
    intro l
    induction l with
    | nil => simp
    | cons a l ih => simp [ih]; omega
  rw [hs, List.length_finRange] at h
  exact h

theorem sum_mem_le {α : Type} (l : List α) (f : α → Nat) (a : α) (ha : a ∈ l) :
    f a ≤ (l.map f).sum := by
  induction l with
  | nil => simp at ha
  | cons x l ih =>
    simp only [List.mem_cons] at ha
    simp only [List.map_cons, List.sum_cons]
    rcases ha with he | ht
    · subst x
      omega
    · have h := ih ht
      omega

theorem sum_two_mem_le {α : Type} (l : List α) (f : α → Nat) (a b : α) (ha : a ∈ l) (hb : b ∈ l)
    (hab : a ≠ b) : f a + f b ≤ (l.map f).sum := by
  induction l with
  | nil => simp at ha
  | cons x l ih =>
    simp only [List.mem_cons] at ha hb
    simp only [List.map_cons, List.sum_cons]
    rcases ha with ha | ha
    · subst x
      have hh := sum_mem_le l f b (hb.resolve_left (fun h => hab h.symm))
      omega
    · rcases hb with hb | hb
      · subst x
        have hh := sum_mem_le l f a ha
        omega
      · have hh := ih ha hb
        omega

theorem high_pair_count {t : Nat} (s : State t) (B : Rat) (j i : Fin t) (h : High s B j i) :
    2 ≤ bandCount s B := by
  classical
  have hj : Row s B j := ⟨i,h⟩
  have hi : Col s B i := ⟨j,h⟩
  have hne : j ≠ i := by
    intro hh
    subst i
    exact self_safe s j h.1
  have hj1 : 1 ≤ bandCost s B j := by simp [bandCost,hj]
  have hi1 : 1 ≤ bandCost s B i := by simp [bandCost,hi]
  have hsum := sum_two_mem_le (List.finRange t) (bandCost s B) j i (by simp) (by simp) hne
  unfold bandCount
  omega

-- At most t-1 band-progressing rounds are needed when the initial band count is at most t.
theorem band_trace {t : Nat} (B : Rat) (f : Nat → State t) (n : Nat)
    (h : ∀ k, k < n → bandCount (f (k+1)) B < bandCount (f k) B) :
    bandCount (f n) B + n ≤ bandCount (f 0) B := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h0 := ih (fun k hk => h k (by omega))
    have h1 := h n (by omega)
    omega

theorem band_finished {t : Nat} (B : Rat) (f : Nat → State t)
    (h0 : bandCount (f 0) B ≤ t)
    (h : ∀ k, k < t-1 → bandCount (f (k+1)) B < bandCount (f k) B) :
    ∀ j i, ¬ High (f (t-1)) B j i := by
  intro j i hv
  have hcnt := high_pair_count (f (t-1)) B j i hv
  have htr := band_trace B f (t-1) h
  omega

#print axioms forced_persistent
#print axioms forced_progress
#print axioms large_progress
#print axioms potential_progress
#print axioms potential_zero_EF1
#print axioms trace_budget
#print axioms band_separate
#print axioms band_forced
#print axioms large_column
#print axioms bandCount_progress
#print axioms bandCount_bound
#print axioms band_finished
end EF1Forced35
