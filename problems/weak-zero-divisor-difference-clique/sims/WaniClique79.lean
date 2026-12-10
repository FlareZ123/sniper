import Std

/-! Independent full weighted support-clique calculation for Wani Q6.11.
The Boolean mask represents a subset of a fixed Fin n. No bounded n assumption.
Middle weights need only be inclusion-monotone, not multiplicative. -/
namespace WaniClique79

abbrev Mask (n : Nat) := Fin n → Bool

def sumOn (xs : List α) (f : α → Nat) : Nat :=
  (xs.map f).sum

@[simp] theorem sumOn_cons (x : α) (xs : List α) (f : α → Nat) :
    sumOn (x::xs) f = f x + sumOn xs f := rfl
@[simp] theorem sumOn_nil (f : α → Nat) : sumOn [] f = 0 := rfl

theorem sumOn_mono (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) : sumOn xs f ≤ sumOn xs g := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [sumOn, List.map_cons, List.sum_cons] at *
    omega

theorem sumOn_eq (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x = g x) : sumOn xs f = sumOn xs g := by
  exact Nat.le_antisymm (sumOn_mono xs f g (fun x hx => by simp [h x hx]))
    (sumOn_mono xs g f (fun x hx => by simp [h x hx]))

theorem sumOn_const (xs : List α) (a : Nat) : sumOn xs (fun _ => a) = xs.length * a := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih => rw [sumOn_cons, ih, List.length_cons, Nat.add_mul]; simp [Nat.add_comm]

theorem sumOn_add (xs : List α) (f g : α → Nat) :
    sumOn xs (fun x => f x + g x) = sumOn xs f + sumOn xs g := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    simp only [sumOn, List.map_cons, List.sum_cons] at *
    omega

def bit (b : Bool) : Nat := if b then 1 else 0

def card (A : Mask n) : Nat := sumOn (List.finRange n) (fun i => bit (A i))

def compl (A : Mask n) : Mask n := fun i => !(A i)

def sub (A B : Mask n) : Prop := ∀ i, A i = true → B i = true

def meets (A B : Mask n) : Prop := ∃ i, A i = true ∧ B i = true

def singleton (i : Fin n) : Mask n := fun j => decide (i = j)

def coatom (i : Fin n) : Mask n := compl (singleton i)

def middle (A : Mask n) : Prop := 2 ≤ card A ∧ card A + 2 ≤ n

def proper (A : Mask n) : Prop := 1 ≤ card A ∧ card A < n
instance (A : Mask n) : Decidable (middle A) := inferInstanceAs (Decidable (2 ≤ card A ∧ card A + 2 ≤ n))
instance (A : Mask n) : Decidable (proper A) := inferInstanceAs (Decidable (1 ≤ card A ∧ card A < n))

@[simp] theorem compl_compl (A : Mask n) : compl (compl A) = A := by
  funext i; simp [compl]

theorem card_mono {A B : Mask n} (h : sub A B) : card A ≤ card B := by
  apply sumOn_mono
  intro i hi
  cases ha : A i with
  | false => simp [bit]
  | true => simp [bit, h i ha]

theorem card_compl (A : Mask n) : card A + card (compl A) = n := by
  unfold card
  rw [← sumOn_add]
  have he : sumOn (List.finRange n) (fun x => bit (A x) + bit (compl A x)) =
      sumOn (List.finRange n) (fun _ => 1) := by
    apply sumOn_eq
    intro x hx
    cases ha : A x <;> simp [bit, compl, ha]
  rw [he, sumOn_const, List.length_finRange, Nat.mul_one]

theorem disjoint_sub_compl {A B : Mask n} (h : ¬ meets A B) : sub A (compl B) := by
  intro i ha
  cases hb : B i with
  | false => simp [compl, hb]
  | true => exact False.elim (h ⟨i, ha, hb⟩)

theorem meets_symm {A B : Mask n} (h : meets A B) : meets B A := by
  obtain ⟨i,ha,hb⟩ := h
  exact ⟨i,hb,ha⟩

theorem not_meets_compl (A : Mask n) : ¬ meets A (compl A) := by
  intro h; obtain ⟨i,ha,hb⟩ := h
  simp [compl,ha] at hb

theorem meets_of_card_sum {A B : Mask n} (h : n < card A + card B) : meets A B := by
  classical
  apply Classical.byContradiction
  intro hd
  have hm := card_mono (disjoint_sub_compl hd)
  have hc := card_compl B
  omega

theorem card_singleton (i : Fin n) : card (singleton i) = 1 := by
  -- A Nodup list has exactly one occurrence of an included index.
  have aux : ∀ xs : List (Fin n), xs.Nodup → i ∈ xs →
      sumOn xs (fun j => bit (singleton i j)) = 1 := by
    intro xs
    induction xs with
    | nil => simp
    | cons x xs ih =>
      intro hn hm
      have hn' := List.nodup_cons.mp hn
      by_cases he : i = x
      · subst x
        have hz : sumOn xs (fun j => bit (singleton i j)) = 0 := by
          calc
            _ = sumOn xs (fun _ => 0) := by
              apply sumOn_eq
              intro j hj
              have hne : i ≠ j := by intro hh; subst j; exact hn'.1 hj
              simp [singleton,bit,hne]
            _ = 0 := by simp [sumOn_const]
        rw [sumOn_cons, hz]; simp [singleton,bit]
      · have hm' : i ∈ xs := (List.mem_cons.mp hm).resolve_left he
        have hi := ih hn'.2 hm'
        rw [sumOn_cons, hi]; simp [singleton,bit,he]
  exact aux _ (List.nodup_finRange _) (List.mem_finRange i)

theorem card_coatom (i : Fin n) : card (coatom i) + 1 = n := by
  have h := card_compl (singleton i)
  rw [card_singleton] at h
  exact Nat.add_comm _ _ ▸ h

theorem middle_compl (A : Mask n) : middle (compl A) ↔ middle A := by
  have hc := card_compl A
  unfold middle
  omega

theorem singleton_meets_iff (i : Fin n) (A : Mask n) :
    meets (singleton i) A ↔ A i = true := by
  constructor
  · intro h; obtain ⟨j,hj,ha⟩ := h
    have he : i = j := by simpa [singleton] using hj
    simpa [← he] using ha
  · intro h; exact ⟨i, by simp [singleton], h⟩

-- All masks, without quotient or fixed upper bound on n.
def extend (b : Bool) (A : Mask n) : Mask (n+1) := Fin.cases b A

def allMasks : (n : Nat) → List (Mask n)
  | 0 => [fun i => Fin.elim0 i]
  | n+1 => (allMasks n).map (extend false) ++ (allMasks n).map (extend true)

theorem mem_allMasks (A : Mask n) : A ∈ allMasks n := by
  induction n with
  | zero =>
    have h : A = (fun i => Fin.elim0 i) := by funext i; exact Fin.elim0 i
    simp [allMasks,h]
  | succ n ih =>
    have h : extend (A 0) (fun i => A i.succ) = A := by
      funext i
      refine Fin.cases ?_ (fun j => ?_) i <;> rfl
    have hm := ih (fun i => A i.succ)
    unfold allMasks
    cases hz : A 0 with
    | false => exact List.mem_append.mpr (Or.inl (List.mem_map.mpr ⟨_,hm,hz ▸ h⟩))
    | true => exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨_,hm,hz ▸ h⟩))

theorem map_nodup_of_inj (f : α → β) (hf : ∀ a b, f a = f b → a = b)
    (xs : List α) (hn : xs.Nodup) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hx,ht⟩ := List.nodup_cons.mp hn
    apply List.nodup_cons.mpr
    refine ⟨?_,ih ht⟩
    intro hm
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
    exact hx (hf y x he ▸ hy)

theorem extend_inj (b : Bool) (A B : Mask n) (h : extend b A = extend b B) : A = B := by
  funext i
  exact congrFun h i.succ

theorem allMasks_nodup (n : Nat) : (allMasks n).Nodup := by
  induction n with
  | zero => simp [allMasks]
  | succ n ih =>
    rw [allMasks,List.nodup_append]
    refine ⟨map_nodup_of_inj _ (extend_inj false) _ ih,
      map_nodup_of_inj _ (extend_inj true) _ ih, ?_⟩
    intro a ha b hb he
    obtain ⟨A,hA,hAa⟩ := List.mem_map.mp ha
    obtain ⟨B,hB,hBb⟩ := List.mem_map.mp hb
    have hf : extend false A = extend true B := hAa.trans (he.trans hBb.symm)
    have h := congrFun hf 0
    simp [extend] at h

-- Exactly one representative of each middle complementary pair: the side containing h.
def reps (h : Fin n) : List (Mask n) :=
  (allMasks n).filter (fun A => decide (middle A) && A h)

theorem mem_reps {h : Fin n} {A : Mask n} : A ∈ reps h ↔ middle A ∧ A h = true := by
  simp [reps, List.mem_filter, mem_allMasks]

theorem reps_nodup (h : Fin n) : (reps h).Nodup :=
  List.Nodup.sublist List.filter_sublist (allMasks_nodup _)

-- Lexicographic rule for any inclusion-monotone weight.
def wins (w : Mask n → Nat) (h : Fin n) (A : Mask n) : Prop :=
  w (compl A) < w A ∨
    (w A = w (compl A) ∧ (card (compl A) < card A ∨
      (card A = card (compl A) ∧ A h = true)))

theorem wins_compl (w : Mask n → Nat) (h : Fin n) (A : Mask n) :
    wins w h A ↔ ¬ wins w h (compl A) := by
  unfold wins
  rw [compl_compl]
  cases ha : A h <;> simp [compl,ha] <;> omega

theorem wins_ge {w : Mask n → Nat} {h : Fin n} {A : Mask n}
    (hw : wins w h A) : w (compl A) ≤ w A := by
  unfold wins at hw; omega

theorem wins_card_ge {w : Mask n → Nat} {h : Fin n} {A : Mask n}
    (hw : wins w h A) (he : w A = w (compl A)) : card (compl A) ≤ card A := by
  unfold wins at hw; omega

theorem winners_meet (w : Mask n → Nat) (mono : ∀ A B, sub A B → w A ≤ w B)
    (h : Fin n) (A B : Mask n) (ha : wins w h A) (hb : wins w h B) : meets A B := by
  classical
  apply Classical.byContradiction
  intro hd
  have hab := disjoint_sub_compl hd
  have hba : sub B (compl A) := disjoint_sub_compl (fun hx => hd (meets_symm hx))
  have h1 := mono A _ hab
  have h2 := mono B _ hba
  have h3 := wins_ge ha
  have h4 := wins_ge hb
  have heA : w A = w (compl A) := by omega
  have heB : w B = w (compl B) := by omega
  have h5 := wins_card_ge ha heA
  have h6 := wins_card_ge hb heB
  have h7 := card_mono hab
  have h8 := card_mono hba
  have hcA : card A = card (compl A) := by omega
  have hcB : card B = card (compl B) := by omega
  have hx : A h = true := by simpa [wins,heA,hcA] using ha
  have hy : B h = true := by simpa [wins,heB,hcB] using hb
  exact hd ⟨h,hx,hy⟩

-- Multiplicative field weights are a special case, with no numerical restrictions beyond positivity.
def productWeight (a : Fin n → Nat) (A : Mask n) : Nat :=
  ((List.finRange n).map (fun i => if A i then a i else 1)).prod

theorem prod_mono (xs : List α) (f g : α → Nat) (h : ∀ x ∈ xs, f x ≤ g x) :
    (xs.map f).prod ≤ (xs.map g).prod := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons,List.prod_cons]
    exact Nat.mul_le_mul (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

theorem productWeight_mono (a : Fin n → Nat) (ha : ∀ i, 1 ≤ a i) :
    ∀ A B : Mask n, sub A B → productWeight a A ≤ productWeight a B := by
  intro A B hs
  apply prod_mono
  intro i hi
  cases hA : A i with
  | false => cases hB : B i <;> simp [ha i]
  | true => simp [hs i hA]


-- A selected support family, and its maximum available number of clique vertices.
abbrev Family (n : Nat) := Mask n → Bool

def clique (F : Family n) : Prop :=
  (∀ A, F A = true → proper A) ∧
  (∀ A B, F A = true → F B = true → meets A B)

def take (F : Family n) (A : Mask n) (v : Nat) : Nat := if F A then v else 0

def cost (w : Mask n → Nat) (h : Fin n) (F : Family n) : Nat :=
  sumOn (List.finRange n) (fun i => take F (singleton i) (w (singleton i))) +
  sumOn (List.finRange n) (fun i => take F (coatom i) 1) +
  sumOn (reps h) (fun A => take F A (w A) + take F (compl A) (w (compl A)))

def star (i : Fin n) : Family n := fun A => decide (proper A) && A i

def S (w : Mask n → Nat) (h i : Fin n) : Nat := cost w h (star i)

def M (w : Mask n → Nat) (h : Fin n) : Nat := n + sumOn (reps h) (fun A => max (w A) (w (compl A)))

theorem star_clique (i : Fin n) : clique (star i) := by
  constructor
  · intro A hA; exact (Bool.and_eq_true_iff.mp hA).1 |> of_decide_eq_true
  · intro A B hA hB
    exact ⟨i,(Bool.and_eq_true_iff.mp hA).2,(Bool.and_eq_true_iff.mp hB).2⟩

theorem take_mono (F G : Family n) (A : Mask n) (v : Nat)
    (h : F A = true → G A = true) : take F A v ≤ take G A v := by
  cases hF : F A with
  | false => simp [take,hF]
  | true => simp [take,hF,h hF]

theorem cost_mono (w : Mask n → Nat) (h : Fin n) (F G : Family n)
    (hFG : ∀ A, F A = true → G A = true) : cost w h F ≤ cost w h G := by
  unfold cost
  apply Nat.add_le_add
  · apply Nat.add_le_add
    · exact sumOn_mono _ _ _ (fun i _ => take_mono F G _ _ (hFG _))
    · exact sumOn_mono _ _ _ (fun i _ => take_mono F G _ _ (hFG _))
  · apply sumOn_mono
    intro A hA
    exact Nat.add_le_add (take_mono F G _ _ (hFG _)) (take_mono F G _ _ (hFG _))

theorem clique_with_singleton_bound (w : Mask n → Nat) (h i : Fin n) (F : Family n)
    (hc : clique F) (hi : F (singleton i) = true) : cost w h F ≤ S w h i := by
  apply cost_mono
  intro A hA
  have hm := (singleton_meets_iff i A).mp (hc.2 _ _ hi hA)
  exact Bool.and_eq_true_iff.mpr ⟨decide_eq_true (hc.1 A hA), hm⟩

theorem complementary_pair_bound (F : Family n) (hc : clique F) (A : Mask n) (u v : Nat) :
    take F A u + take F (compl A) v ≤ max u v := by
  cases hA : F A <;> cases hB : F (compl A)
  · simp [take,hA,hB]
  · simpa [take,hA,hB] using Nat.le_max_right u v
  · simpa [take,hA,hB] using Nat.le_max_left u v
  · exact False.elim (not_meets_compl A (hc.2 _ _ hA hB))

theorem clique_without_singleton_bound (w : Mask n → Nat) (h : Fin n) (F : Family n)
    (hc : clique F) (hs : ∀ i, F (singleton i) = false) : cost w h F ≤ M w h := by
  have h0 : sumOn (List.finRange n) (fun i => take F (singleton i) (w (singleton i))) = 0 := by
    calc
      _ = sumOn (List.finRange n) (fun _ => 0) := by
        apply sumOn_eq
        intro i hi; simp [take,hs i]
      _ = 0 := by simp [sumOn_const]
  have h1 : sumOn (List.finRange n) (fun i => take F (coatom i) 1) ≤ n := by
    calc
      _ ≤ sumOn (List.finRange n) (fun _ => 1) := by
        apply sumOn_mono
        intro i hi; cases hh : F (coatom i) <;> simp [take,hh]
      _ = n := by simp [sumOn_const]
  have h2 := sumOn_mono (reps h)
    (fun A => take F A (w A) + take F (compl A) (w (compl A)))
    (fun A => max (w A) (w (compl A)))
    (fun A _ => complementary_pair_bound F hc A (w A) (w (compl A)))
  unfold cost M
  omega

instance (w : Mask n → Nat) (h : Fin n) (A : Mask n) : Decidable (wins w h A) :=
  inferInstanceAs (Decidable (w (compl A) < w A ∨
    (w A = w (compl A) ∧ (card (compl A) < card A ∨
      (card A = card (compl A) ∧ A h = true)))))

-- Select all coatoms and the winning side of every middle pair.
def majority (w : Mask n → Nat) (h : Fin n) : Family n := fun A =>
  decide (card A + 1 = n ∨ (middle A ∧ wins w h A))

theorem majority_iff (w : Mask n → Nat) (h : Fin n) (A : Mask n) :
    majority w h A = true ↔ card A + 1 = n ∨ (middle A ∧ wins w h A) := by
  simp [majority]

theorem majority_clique (w : Mask n → Nat) (mono : ∀ A B, sub A B → w A ≤ w B)
    (h : Fin n) (hn : 3 ≤ n) : clique (majority w h) := by
  constructor
  · intro A hA
    have hh := (majority_iff w h A).mp hA
    unfold proper
    rcases hh with hh | ⟨hm,_⟩
    · omega
    · unfold middle at hm; omega
  · intro A B hA hB
    rcases (majority_iff w h A).mp hA with ha | ⟨hma,hwa⟩
    · rcases (majority_iff w h B).mp hB with hb | ⟨hmb,hwb⟩
      · apply meets_of_card_sum; omega
      · unfold middle at hmb; apply meets_of_card_sum; omega
    · rcases (majority_iff w h B).mp hB with hb | ⟨hmb,hwb⟩
      · unfold middle at hma; apply meets_of_card_sum; omega
      · exact winners_meet w mono h A B hwa hwb

theorem majority_singleton (w : Mask n → Nat) (h i : Fin n) (hn : 3 ≤ n) :
    majority w h (singleton i) = false := by
  simp [majority,middle,card_singleton]; omega

theorem majority_coatom (w : Mask n → Nat) (h i : Fin n) :
    majority w h (coatom i) = true := by
  exact (majority_iff w h _).mpr (Or.inl (card_coatom i))

theorem majority_middle (w : Mask n → Nat) (h : Fin n) (A : Mask n) (hm : middle A) :
    majority w h A = true ↔ wins w h A := by
  rw [majority_iff]
  have hne : card A + 1 ≠ n := by unfold middle at hm; omega
  simp [hne, hm]

theorem majority_pair (w : Mask n → Nat) (h : Fin n) (A : Mask n) (hm : middle A) :
    take (majority w h) A (w A) + take (majority w h) (compl A) (w (compl A)) =
      max (w A) (w (compl A)) := by
  have hmc := (middle_compl A).mpr hm
  by_cases hw : wins w h A
  · have hA := (majority_middle w h A hm).mpr hw
    have hB : majority w h (compl A) = false := by
      cases hh : majority w h (compl A)
      · rfl
      · exact False.elim ((wins_compl w h A).mp hw ((majority_middle w h _ hmc).mp hh))
    simp [take,hA,hB,Nat.max_eq_left (wins_ge hw)]
  · have hc : wins w h (compl A) := by
      apply Classical.byContradiction
      intro hc
      exact hw ((wins_compl w h A).mpr hc)
    have hB := (majority_middle w h _ hmc).mpr hc
    have hA : majority w h A = false := by
      cases hh : majority w h A
      · rfl
      · exact False.elim (hw ((majority_middle w h A hm).mp hh))
    have he := wins_ge hc
    rw [compl_compl] at he
    simp [take,hA,hB,Nat.max_eq_right he]

theorem majority_cost (w : Mask n → Nat) (h : Fin n) (hn : 3 ≤ n) :
    cost w h (majority w h) = M w h := by
  have h0 : sumOn (List.finRange n) (fun i => take (majority w h) (singleton i) (w (singleton i))) = 0 := by
    calc
      _ = sumOn (List.finRange n) (fun _ => 0) := by
        apply sumOn_eq
        intro i hi; simp [take,majority_singleton w h i hn]
      _ = 0 := by simp [sumOn_const]
  have h1 : sumOn (List.finRange n) (fun i => take (majority w h) (coatom i) 1) = n := by
    calc
      _ = sumOn (List.finRange n) (fun _ => 1) := by
        apply sumOn_eq
        intro i hi; simp [take,majority_coatom]
      _ = n := by simp [sumOn_const]
  have h2 := sumOn_eq (reps h)
    (fun A => take (majority w h) A (w A) + take (majority w h) (compl A) (w (compl A)))
    (fun A => max (w A) (w (compl A)))
    (fun A hA => majority_pair w h A (mem_reps.mp hA).1)
  unfold cost M
  omega

-- The exact maximum over stars and the singleton-free family, for arbitrary n.
def maxList (xs : List Nat) : Nat := xs.foldr max 0

theorem le_maxList_of_mem {x : Nat} {xs : List Nat} (h : x ∈ xs) : x ≤ maxList xs := by
  induction xs with
  | nil => simp at h
  | cons y ys ih =>
    rcases List.mem_cons.mp h with he | hm
    · subst y; exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih hm) (Nat.le_max_right _ _)

theorem maxList_mem_of_ne_nil (xs : List Nat) (hn : xs ≠ []) : maxList xs ∈ xs := by
  induction xs with
  | nil => contradiction
  | cons x xs ih =>
    cases xs with
    | nil => simp [maxList]
    | cons y ys =>
      have hm := ih (by simp)
      change max x (maxList (y::ys)) ∈ x::y::ys
      rw [Nat.max_def]
      split
      · exact List.mem_cons.mpr (Or.inr hm)
      · simp

def formula (w : Mask n → Nat) (h : Fin n) : Nat :=
  maxList (M w h :: (List.finRange n).map (S w h))

theorem weighted_clique_formula (w : Mask n → Nat) (mono : ∀ A B, sub A B → w A ≤ w B)
    (h : Fin n) (hn : 3 ≤ n) :
    (∀ F : Family n, clique F → cost w h F ≤ formula w h) ∧
    (∃ F : Family n, clique F ∧ cost w h F = formula w h) := by
  constructor
  · intro F hc
    by_cases hs : ∃ i, F (singleton i) = true
    · obtain ⟨i,hi⟩ := hs
      exact Nat.le_trans (clique_with_singleton_bound w h i F hc hi)
        (le_maxList_of_mem (List.mem_cons.mpr (Or.inr (List.mem_map.mpr ⟨i,List.mem_finRange i,rfl⟩))))
    · have hfalse : ∀ i, F (singleton i) = false := by
        intro i
        cases hh : F (singleton i)
        · rfl
        · exact False.elim (hs ⟨i,hh⟩)
      exact Nat.le_trans (clique_without_singleton_bound w h F hc hfalse)
        (le_maxList_of_mem (by simp))
  · have hm : formula w h ∈ M w h :: (List.finRange n).map (S w h) :=
      maxList_mem_of_ne_nil _ (by simp)
    rcases List.mem_cons.mp hm with he | hs
    · exact ⟨majority w h,majority_clique w mono h hn,(majority_cost w h hn).trans he.symm⟩
    · obtain ⟨i,hi,he⟩ := List.mem_map.mp hs
      exact ⟨star i,star_clique i,he⟩

theorem field_weight_clique_formula (a : Fin n → Nat) (ha : ∀ i, 1 ≤ a i)
    (h : Fin n) (hn : 3 ≤ n) :
    (∀ F : Family n, clique F → cost (productWeight a) h F ≤ formula (productWeight a) h) ∧
    (∃ F : Family n, clique F ∧ cost (productWeight a) h F = formula (productWeight a) h) :=
  weighted_clique_formula _ (productWeight_mono a ha) h hn


-- Formal fidelity of the grouped support enumeration: no missing or repeated support.
theorem sumOn_ge_at (xs : List α) (f : α → Nat) (i : α) (hi : i ∈ xs) :
    f i ≤ sumOn xs f := by
  induction xs with
  | nil => simp at hi
  | cons x xs ih =>
    rcases List.mem_cons.mp hi with he | hm
    · subst x; simp
    · have h := ih hm; rw [sumOn_cons]; omega

theorem sumOn_ge_two (xs : List α) (f : α → Nat) (i j : α) (hne : i ≠ j)
    (hi : i ∈ xs) (hj : j ∈ xs) : f i + f j ≤ sumOn xs f := by
  induction xs with
  | nil => simp at hi
  | cons x xs ih =>
    rw [sumOn_cons]
    rcases List.mem_cons.mp hi with he | hm
    · subst x
      have hj' : j ∈ xs := (List.mem_cons.mp hj).resolve_left (Ne.symm hne)
      have h := sumOn_ge_at xs f j hj'
      omega
    · rcases List.mem_cons.mp hj with he | hm'
      · subst x
        have h := sumOn_ge_at xs f i hm
        omega
      · have h := ih hm hm'; omega

theorem sumOn_pos_exists (xs : List α) (f : α → Nat) (h : 0 < sumOn xs f) :
    ∃ i ∈ xs, 0 < f i := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    rw [sumOn_cons] at h
    by_cases hx : 0 < f x
    · exact ⟨x, by simp, hx⟩
    · have hp : 0 < sumOn xs f := by omega
      obtain ⟨i,hi,hpi⟩ := ih hp
      exact ⟨i,by simp [hi],hpi⟩

theorem singleton_of_card_one (A : Mask n) (h : card A = 1) : ∃ i, A = singleton i := by
  have hp : 0 < card A := by omega
  obtain ⟨i,hi,hpi⟩ := sumOn_pos_exists (List.finRange n) (fun i => bit (A i)) hp
  have hAi : A i = true := by cases hh : A i <;> simp [bit,hh] at hpi ⊢
  refine ⟨i,?_⟩
  funext j
  by_cases he : i = j
  · subst j; simp [singleton,hAi]
  · have hAj : A j = false := by
      cases hj : A j
      · rfl
      · have htwo := sumOn_ge_two (List.finRange n) (fun i => bit (A i)) i j he
          (List.mem_finRange i) (List.mem_finRange j)
        have htwo' : 2 ≤ card A := by simpa [bit,hAi,hj,card] using htwo
        omega
    simp [singleton,he,hAj]

theorem coatom_of_card (A : Mask n) (h : card A + 1 = n) : ∃ i, A = coatom i := by
  have hc := card_compl A
  have he : card (compl A) = 1 := by omega
  obtain ⟨i,hi⟩ := singleton_of_card_one _ he
  refine ⟨i,?_⟩
  have heq := congrArg compl hi
  simpa [coatom] using heq

theorem singleton_inj (i j : Fin n) (h : singleton i = singleton j) : i = j := by
  have hh := congrFun h i
  simpa [singleton,eq_comm] using hh

theorem coatom_inj (i j : Fin n) (h : coatom i = coatom j) : i = j := by
  apply singleton_inj
  have hh := congrArg compl h
  simpa [coatom] using hh

theorem compl_inj (A B : Mask n) (h : compl A = compl B) : A = B := by
  simpa using congrArg compl h

def classes (h : Fin n) : List (Mask n) :=
  ((List.finRange n).map singleton ++ (List.finRange n).map coatom) ++
    (reps h ++ (reps h).map compl)

theorem classes_mem_iff (h : Fin n) (hn : 3 ≤ n) (A : Mask n) :
    A ∈ classes h ↔ proper A := by
  simp only [classes,List.mem_append,List.mem_map,mem_reps]
  constructor
  · intro hm
    rcases hm with (⟨i,hi,he⟩ | ⟨i,hi,he⟩) | (⟨hm,hA⟩ | ⟨B,hB,he⟩)
    · subst A; simp [proper,card_singleton]; omega
    · subst A; have h := card_coatom i; unfold proper; omega
    · unfold middle at hm; unfold proper; omega
    · subst A
      have hm := (middle_compl B).mpr hB.1
      unfold middle at hm; unfold proper; omega
  · intro hp
    by_cases hs : card A = 1
    · obtain ⟨i,hi⟩ := singleton_of_card_one _ hs
      exact Or.inl (Or.inl ⟨i,List.mem_finRange i,hi.symm⟩)
    · by_cases hc : card A + 1 = n
      · obtain ⟨i,hi⟩ := coatom_of_card _ hc
        exact Or.inl (Or.inr ⟨i,List.mem_finRange i,hi.symm⟩)
      · have hm : middle A := by unfold middle; unfold proper at hp; omega
        cases ha : A h
        · refine Or.inr (Or.inr ⟨compl A,?_,compl_compl A⟩)
          exact ⟨(middle_compl A).mpr hm,by simp [compl,ha]⟩
        · exact Or.inr (Or.inl ⟨hm,rfl⟩)

theorem classes_nodup (h : Fin n) (hn : 3 ≤ n) : (classes h).Nodup := by
  unfold classes
  rw [List.nodup_append,List.nodup_append,List.nodup_append]
  refine ⟨⟨map_nodup_of_inj _ singleton_inj _ (List.nodup_finRange _),
    map_nodup_of_inj _ coatom_inj _ (List.nodup_finRange _),?_⟩,
    ⟨reps_nodup h,map_nodup_of_inj _ compl_inj _ (reps_nodup h),?_⟩,?_⟩
  · intro A hA B hB he
    obtain ⟨i,hi,hia⟩ := List.mem_map.mp hA
    obtain ⟨j,hj,hjb⟩ := List.mem_map.mp hB
    have heq : singleton i = coatom j := hia.trans (he.trans hjb.symm)
    have heq' := congrArg card heq
    rw [card_singleton] at heq'
    have hc := card_coatom j
    omega
  · intro A hA B hB he
    obtain ⟨C,hC,hCB⟩ := List.mem_map.mp hB
    have ha := (mem_reps.mp hA).2
    have hc := (mem_reps.mp hC).2
    have hh := congrFun (he.trans hCB.symm) h
    simp [compl,ha,hc] at hh
  · intro A hA B hB he
    have hlo : card A = 1 ∨ card A + 1 = n := by
      rcases List.mem_append.mp hA with hs | hc
      · obtain ⟨i,hi,heq⟩ := List.mem_map.mp hs
        rw [← heq]; exact Or.inl (card_singleton i)
      · obtain ⟨i,hi,heq⟩ := List.mem_map.mp hc
        rw [← heq]; exact Or.inr (card_coatom i)
    have hmid : middle B := by
      rcases List.mem_append.mp hB with hm | hc
      · exact (mem_reps.mp hm).1
      · obtain ⟨C,hC,heq⟩ := List.mem_map.mp hc
        rw [← heq]; exact (middle_compl C).mpr (mem_reps.mp hC).1
    subst B
    unfold middle at hmid
    rcases hlo with hlo | hlo <;> omega

def capacity (w : Mask n → Nat) (A : Mask n) : Nat :=
  if card A + 1 = n then 1 else w A

theorem sumOn_append (xs ys : List α) (f : α → Nat) :
    sumOn (xs++ys) f = sumOn xs f + sumOn ys f := by
  simp [sumOn,List.sum_append]

theorem sumOn_map (xs : List α) (f : α → β) (g : β → Nat) :
    sumOn (xs.map f) g = sumOn xs (fun x => g (f x)) := by
  simp [sumOn,List.map_map,Function.comp_def]

theorem grouped_cost_eq_raw (w : Mask n → Nat) (h : Fin n) (F : Family n) (hn : 3 ≤ n) :
    cost w h F = sumOn (classes h) (fun A => take F A (capacity w A)) := by
  simp only [cost,classes,sumOn_append,sumOn_map]
  rw [sumOn_add]
  have h0 : sumOn (List.finRange n) (fun i => take F (singleton i) (w (singleton i))) =
      sumOn (List.finRange n) (fun i => take F (singleton i) (capacity w (singleton i))) := by
    apply sumOn_eq
    intro i hi
    have he : 1+1 ≠ n := by omega
    simp [capacity,card_singleton,he]
  have h1 : sumOn (List.finRange n) (fun i => take F (coatom i) 1) =
      sumOn (List.finRange n) (fun i => take F (coatom i) (capacity w (coatom i))) := by
    apply sumOn_eq
    intro i hi
    simp [capacity,card_coatom]
  have h2 : sumOn (reps h) (fun A => take F A (w A)) =
      sumOn (reps h) (fun A => take F A (capacity w A)) := by
    apply sumOn_eq
    intro A hA
    have hm := (mem_reps.mp hA).1
    have he : card A + 1 ≠ n := by unfold middle at hm; omega
    simp [capacity,he]
  have h3 : sumOn (reps h) (fun A => take F (compl A) (w (compl A))) =
      sumOn (reps h) (fun A => take F (compl A) (capacity w (compl A))) := by
    apply sumOn_eq
    intro A hA
    have hm := (middle_compl A).mpr (mem_reps.mp hA).1
    have he : card (compl A) + 1 ≠ n := by unfold middle at hm; omega
    simp [capacity,he]
  omega

-- Final proposition written against the ordinary one-term-per-proper-support objective.
theorem field_weight_literal_support_formula (a : Fin n → Nat) (ha : ∀ i, 1 ≤ a i)
    (h : Fin n) (hn : 3 ≤ n) :
    (∀ F : Family n, clique F →
      sumOn (classes h) (fun A => take F A (capacity (productWeight a) A)) ≤ formula (productWeight a) h) ∧
    (∃ F : Family n, clique F ∧
      sumOn (classes h) (fun A => take F A (capacity (productWeight a) A)) = formula (productWeight a) h) := by
  obtain ⟨hub,⟨F,hF,he⟩⟩ := field_weight_clique_formula a ha h hn
  constructor
  · intro G hG
    rw [← grouped_cost_eq_raw _ _ _ hn]
    exact hub G hG
  · exact ⟨F,hF,(grouped_cost_eq_raw _ _ _ hn).symm.trans he⟩

#print axioms winners_meet
#print axioms allMasks_nodup
#print axioms classes_mem_iff
#print axioms classes_nodup
#print axioms grouped_cost_eq_raw
#print axioms majority_clique
#print axioms majority_cost
#print axioms weighted_clique_formula
#print axioms field_weight_literal_support_formula

end WaniClique79
