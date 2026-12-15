
import Std
set_option warningAsError true
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 1000000

namespace SignedSlice76

variable {α β : Type} [DecidableEq α]

def sumOn (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum

theorem sumOn_add (xs : List α) (f g : α → Nat) :
    sumOn xs (fun x => f x + g x) = sumOn xs f + sumOn xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [sumOn, ih, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]
    unfold sumOn at ih
    omega

theorem sumOn_congr (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x = g x) : sumOn xs f = sumOn xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [sumOn, List.map_cons, List.sum_cons]
    rw [h x (by simp)]
    have hh := ih (fun y hy => h y (by simp [hy]))
    simpa [sumOn] using congrArg (fun z => g x + z) hh

theorem sumOn_const (xs : List α) (c : Nat) :
    sumOn xs (fun _ => c) = c * xs.length := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    simp [sumOn] at ih ⊢
    rw [ih, Nat.mul_succ, Nat.add_comm]

theorem sumOn_mul (xs : List α) (c : Nat) (f : α → Nat) :
    sumOn xs (fun x => c * f x) = c * sumOn xs f := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    simp [sumOn] at ih ⊢
    rw [ih, Nat.mul_add]

theorem sumOn_filter (xs : List α) (b : α → Bool) (f : α → Nat) :
    sumOn (xs.filter b) f = sumOn xs (fun x => if b x then f x else 0) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases h : b x <;> simp [sumOn, h] at ih ⊢ <;> omega

theorem countP_sumOn (xs : List α) (b : α → Bool) :
    (xs.filter b).length = sumOn xs (fun x => if b x then 1 else 0) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases h : b x <;> simp [sumOn,h] at ih ⊢ <;> omega

theorem sumOn_delta (xs : List α) (a : α) (c : Nat)
    (hn : xs.Nodup) (hm : a ∈ xs) :
    sumOn xs (fun x => if x = a then c else 0) = c := by
  induction xs with
  | nil => simp at hm
  | cons x xs ih =>
    have hn' := List.nodup_cons.mp hn
    by_cases h : x = a
    · subst x
      have hh : ∀ y ∈ xs, (if y = a then c else 0) = 0 := by
        intro y hy
        have hne : y ≠ a := fun e => hn'.1 (e ▸ hy)
        simp [hne]
      have hsum := sumOn_congr xs (fun y => if y = a then c else 0) (fun _ => 0) hh
      rw [sumOn_const, Nat.zero_mul] at hsum
      simp [sumOn] at hsum ⊢
      omega
    · have hma : a ∈ xs := by simpa [List.mem_cons, Ne.symm h] using hm
      have hh := ih hn'.2 hma
      simpa [sumOn,h] using hh

theorem sumOn_count (univ xs : List α) (f : α → Nat)
    (hn : univ.Nodup) (hc : ∀ x ∈ xs, x ∈ univ) :
    sumOn xs f = sumOn univ (fun x => xs.count x * f x) := by
  induction xs with
  | nil =>
    have he : sumOn univ (fun _ => 0) = 0 := by rw [sumOn_const, Nat.zero_mul]
    simpa [sumOn] using he.symm
  | cons a xs ih =>
    have ha := hc a (by simp)
    have htail : ∀ x ∈ xs, x ∈ univ := fun x hx => hc x (by simp [hx])
    have he := ih htail
    have hpoint : ∀ x ∈ univ, (a :: xs).count x * f x =
        xs.count x * f x + (if x = a then f a else 0) := by
      intro x _
      by_cases h : x = a
      · subst x
        simp [List.count_cons, Nat.add_mul, Nat.add_comm]
      · simp [List.count_cons, Ne.symm h, h]
    rw [sumOn_congr univ _ _ hpoint, sumOn_add, sumOn_delta univ a (f a) hn ha]
    simp [sumOn] at he ⊢
    omega

theorem nodup_of_counts (xs : List α)
    (h : ∀ a : α, xs.count a ≤ 1) : xs.Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons]
    constructor
    · intro hm
      have hp := List.count_pos_iff.mpr hm
      have h' := h a
      simp [List.count_cons] at h'
      omega
    · apply ih
      intro b
      have h' := h b
      rw [List.count_cons] at h'
      omega

theorem nodup_subset_length (xs ys : List α) (hn : xs.Nodup)
    (hsub : ∀ a ∈ xs, a ∈ ys) : xs.length ≤ ys.length := by
  induction xs generalizing ys with
  | nil => simp
  | cons a xs ih =>
    have hn' := List.nodup_cons.mp hn
    have ha := hsub a (by simp)
    have hrest : ∀ x ∈ xs, x ∈ ys.erase a := by
      intro x hx
      have hne : x ≠ a := fun e => hn'.1 (e ▸ hx)
      exact (List.mem_erase_of_ne hne).mpr (hsub x (by simp [hx]))
    have hh := ih (ys.erase a) hn'.2 hrest
    rw [List.length_erase_of_mem ha] at hh
    simp
    have := List.length_pos_of_mem ha
    omega

theorem two_only (xs : List α) (_hn : xs.Nodup) (hlen : xs.length ≤ 2)
    {a b c : α} (ha : a ∈ xs) (hb : b ∈ xs) (hc : c ∈ xs)
    (hab : a ≠ b) : c = a ∨ c = b := by
  by_cases hca : c = a
  · exact Or.inl hca
  by_cases hcb : c = b
  · exact Or.inr hcb
  exfalso
  have hn3 : ([a,b,c] : List α).Nodup := by simp [hab, Ne.symm hca, Ne.symm hcb]
  have h3 := nodup_subset_length [a,b,c] xs hn3 (by
    intro x hx
    simp at hx
    rcases hx with rfl | rfl | rfl
    · exact ha
    · exact hb
    · exact hc)
  simp at h3
  omega

theorem one_only (xs : List α) (_hn : xs.Nodup) (hlen : xs.length = 1)
    {a b : α} (ha : a ∈ xs) (hb : b ∈ xs) : a = b := by
  by_cases h : a = b
  · exact h
  exfalso
  have hn2 : ([a,b] : List α).Nodup := by simp [h]
  have h2 := nodup_subset_length [a,b] xs hn2 (by
    intro x hx
    simp at hx
    rcases hx with rfl | rfl
    · exact ha
    · exact hb)
  simp at h2
  omega

theorem other_of_two (xs : List α) (hn : xs.Nodup) (hlen : xs.length = 2)
    {a : α} (_ha : a ∈ xs) : ∃ b ∈ xs, b ≠ a := by
  by_cases h : ∃ b ∈ xs, b ≠ a
  · exact h
  exfalso
  have hl := nodup_subset_length xs [a] hn (by
    intro x hx
    by_cases hxa : x = a
    · simp [hxa]
    · exact False.elim (h ⟨x, hx, hxa⟩))
  simp at hl
  omega

theorem singleton_or_other (xs : List α) (hn : xs.Nodup)
    (hpos : 1 < xs.length) (_ha : a ∈ xs) : ∃ b ∈ xs, b ≠ a := by
  by_cases h : ∃ b ∈ xs, b ≠ a
  · exact h
  exfalso
  have hl := nodup_subset_length xs [a] hn (by
    intro x hx
    by_cases hxa : x = a
    · simp [hxa]
    · exact False.elim (h ⟨x, hx, hxa⟩))
  simp at hl
  omega


structure RectSystem (L Row : Type) [DecidableEq L] where
  univ : List L
  univNodup : univ.Nodup
  univComplete : ∀ l, l ∈ univ
  t : Nat
  cols : Fin t → List L
  nodupCols : ∀ i, (cols i).Nodup
  nonemptyCols : ∀ i, 0 < (cols i).length
  rows : Fin t → Row → Prop
  rowsNonempty : ∀ i, ∃ r, rows i r
  holds : L → Row → Prop
  flip : L → L
  flip_invol : ∀ l, flip (flip l) = l
  flip_ne : ∀ l, flip l ≠ l
  flip_truth : ∀ l r, holds (flip l) r ↔ ¬ holds l r
  rich : ∀ l m n, m ≠ l → m ≠ flip l → n ≠ l → n ≠ flip l →
    m ≠ flip n → ∃ r, holds l r ∧ ¬ holds m r ∧ ¬ holds n r
  live : ∀ l, ∃ r, holds l r
  allOne : ∀ i l r, l ∈ cols i → rows i r → holds l r
  cover : ∀ l r, holds l r → ∃ i, l ∈ cols i ∧ rows i r
  occAtMostTwo : ∀ l, ((List.finRange t).filter (fun i => decide (l ∈ cols i))).length ≤ 2
  optimalSize : t = univ.length

namespace RectSystem
variable {L Row : Type} [DecidableEq L] (S : RectSystem L Row)

def occ (l : L) : List (Fin S.t) :=
  (List.finRange S.t).filter (fun i => decide (l ∈ S.cols i))

theorem occ_mem (l : L) (i : Fin S.t) : i ∈ S.occ l ↔ l ∈ S.cols i := by
  simp [occ]

theorem occ_nodup (l : L) : (S.occ l).Nodup :=
  (List.nodup_finRange S.t).sublist (List.filter_sublist ..)

theorem occ_pos (l : L) : 0 < (S.occ l).length := by
  obtain ⟨r, hr⟩ := S.live l
  obtain ⟨i, hi, _⟩ := S.cover l r hr
  exact List.length_pos_of_mem ((S.occ_mem l i).2 hi)

theorem no_complements {i : Fin S.t} {l : L} (h : l ∈ S.cols i) :
    S.flip l ∉ S.cols i := by
  intro hc
  obtain ⟨r, hr⟩ := S.rowsNonempty i
  exact ((S.flip_truth l r).1 (S.allOne i (S.flip l) r hc hr)) (S.allOne i l r h hr)

theorem singleton_of_once {i : Fin S.t} {l : L}
    (hi : l ∈ S.cols i) (ho : (S.occ l).length = 1) :
    (S.cols i).length = 1 := by
  by_cases h : 1 < (S.cols i).length
  · obtain ⟨m, hm, hml⟩ := singleton_or_other _ (S.nodupCols i) h hi
    have hmf : m ≠ S.flip l := fun e => S.no_complements hi (e ▸ hm)
    obtain ⟨r, hr, hmr, _⟩ := S.rich l m m hml hmf hml hmf (Ne.symm (S.flip_ne m))
    obtain ⟨j, hj, hjr⟩ := S.cover l r hr
    have hij := one_only _ (S.occ_nodup l) ho
      ((S.occ_mem l i).2 hi) ((S.occ_mem l j).2 hj)
    subst j
    exact False.elim (hmr (S.allOne i m r hm hjr))
  · have := S.nonemptyCols i
    omega

theorem extras_complement {i j : Fin S.t} {l m n : L}
    (hij : i ≠ j) (hil : l ∈ S.cols i) (hjl : l ∈ S.cols j)
    (him : m ∈ S.cols i) (hjn : n ∈ S.cols j)
    (hml : m ≠ l) (hnl : n ≠ l) : m = S.flip n := by
  by_cases hmn : m = S.flip n
  · exact hmn
  · have hmf : m ≠ S.flip l := fun e => S.no_complements hil (e ▸ him)
    have hnf : n ≠ S.flip l := fun e => S.no_complements hjl (e ▸ hjn)
    obtain ⟨r, hr, hmr, hnr⟩ := S.rich l m n hml hmf hnl hnf hmn
    obtain ⟨k, hkl, hkr⟩ := S.cover l r hr
    have hk := two_only _ (S.occ_nodup l) (S.occAtMostTwo l)
      ((S.occ_mem l i).2 hil) ((S.occ_mem l j).2 hjl)
      ((S.occ_mem l k).2 hkl) hij
    rcases hk with hk | hk
    · subst k
      exact False.elim (hmr (S.allOne i m r him hkr))
    · subst k
      exact False.elim (hnr (S.allOne j n r hjn hkr))

theorem occ_two_of_wide {i : Fin S.t} {l : L} (hi : l ∈ S.cols i)
    (hw : 1 < (S.cols i).length) : (S.occ l).length = 2 := by
  have hp := S.occ_pos l
  have hb : (S.occ l).length ≤ 2 := S.occAtMostTwo l
  by_cases h : (S.occ l).length = 1
  · have := S.singleton_of_once hi h
    omega
  · omega

theorem wide_companion {i : Fin S.t} {l : L} (hi : l ∈ S.cols i)
    (hw : 3 ≤ (S.cols i).length) :
    ∃ j, j ≠ i ∧ l ∈ S.cols j ∧ (S.cols j).length = 1 := by
  have htwo := S.occ_two_of_wide hi (by omega)
  obtain ⟨j, hj, hji⟩ := other_of_two _ (S.occ_nodup l) htwo ((S.occ_mem l i).2 hi)
  have hjl := (S.occ_mem l j).1 hj
  refine ⟨j, hji, hjl, ?_⟩
  by_cases h : 1 < (S.cols j).length
  · obtain ⟨n, hn, hnl⟩ := singleton_or_other _ (S.nodupCols j) h hjl
    have hs : ∀ m ∈ S.cols i, m ∈ [l,S.flip n] := by
      intro m hm
      by_cases hml : m = l
      · simp [hml]
      · have he := S.extras_complement (Ne.symm hji) hi hjl hm hn hml hnl
        simp [he]
    have hb := nodup_subset_length _ _ (S.nodupCols i) hs
    simp at hb
    omega
  · have := S.nonemptyCols j
    omega

end RectSystem


theorem sumOn_flatMap (xs : List α) (g : α → List β) (f : β → Nat) :
    sumOn (xs.flatMap g) f = sumOn xs (fun x => sumOn (g x) f) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [sumOn, List.map_append, List.sum_append, List.flatMap_cons] at ih ⊢
    omega

theorem flat_count [DecidableEq β] (xs : List α) (g : α → List β)
    (hg : ∀ i ∈ xs, (g i).Nodup) (l : β) :
    (xs.flatMap g).count l = (xs.filter (fun i => decide (l ∈ g i))).length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hn := hg x (by simp)
    have ht := ih (fun i hi => hg i (by simp [hi]))
    by_cases h : l ∈ g x
    · have hp := List.count_pos_iff.mpr h
      have he : (g x).count l = 1 := by rw [hn.count]; simp [h]
      simp [List.flatMap_cons, List.count_append, h, he, ht, Nat.add_comm]
    · have he : (g x).count l = 0 := by
        by_cases hp : 0 < (g x).count l
        · exact False.elim (h (List.count_pos_iff.mp hp))
        · omega
      simp [List.flatMap_cons, List.count_append, h, he, ht]

namespace RectSystem
variable {L Row : Type} [DecidableEq L] (S : RectSystem L Row)
def wideIndices := (List.finRange S.t).filter (fun i => decide (3 ≤ (S.cols i).length))
def splitIndices := (List.finRange S.t).filter
  (fun i => decide ((S.cols i).length = 1 ∧ ∃ l ∈ S.cols i, (S.occ l).length = 2))
def wideCols := S.wideIndices.flatMap S.cols
def splitCols := S.splitIndices.flatMap S.cols

theorem wide_mem {i : Fin S.t} : i ∈ S.wideIndices ↔ 3 ≤ (S.cols i).length := by
  simp [wideIndices]

theorem split_mem {i : Fin S.t} : i ∈ S.splitIndices ↔
    (S.cols i).length = 1 ∧ ∃ l ∈ S.cols i, (S.occ l).length = 2 := by
  simp [splitIndices]

theorem wide_subset_split : ∀ l ∈ S.wideCols, l ∈ S.splitCols := by
  intro l hl
  obtain ⟨i, hi, hil⟩ := List.mem_flatMap.mp hl
  have hw := (S.wide_mem).1 hi
  obtain ⟨j, _, hjl, hjw⟩ := S.wide_companion hil hw
  apply List.mem_flatMap.mpr
  exact ⟨j, (S.split_mem).2 ⟨hjw, l, hjl, S.occ_two_of_wide hil (by omega)⟩, hjl⟩

theorem wide_nodup : S.wideCols.Nodup := by
  apply nodup_of_counts
  intro l
  unfold wideCols
  rw [flat_count _ _ (fun i _ => S.nodupCols i)]
  let xs := S.wideIndices.filter (fun i => decide (l ∈ S.cols i))
  change xs.length ≤ 1
  by_cases hh : ∃ i, i ∈ xs
  · obtain ⟨i, hi⟩ := hh
    have him : i ∈ S.wideIndices ∧ l ∈ S.cols i := by
      simpa [xs] using hi
    have hw := (S.wide_mem).1 him.1
    obtain ⟨j, hji, hjl, hjw⟩ := S.wide_companion him.2 hw
    have hs : ∀ k ∈ xs, k ∈ [i] := by
      intro k hk
      have hkm : k ∈ S.wideIndices ∧ l ∈ S.cols k := by simpa [xs] using hk
      have hkw := (S.wide_mem).1 hkm.1
      have h := two_only _ (S.occ_nodup l) (S.occAtMostTwo l)
        ((S.occ_mem l i).2 him.2) ((S.occ_mem l j).2 hjl)
        ((S.occ_mem l k).2 hkm.2) (Ne.symm hji)
      rcases h with h | h
      · simp [h]
      · subst k
        omega
    have hn : xs.Nodup := ((List.nodup_finRange S.t).sublist
      (List.filter_sublist ..)).sublist (List.filter_sublist ..)
    have hb := nodup_subset_length xs [i] hn hs
    simpa using hb
  · cases h : xs with
    | nil => simp
    | cons i is =>
      exact False.elim (hh ⟨i, by simp [h]⟩)

def weight (l : L) : Nat := if (S.occ l).length = 1 then 2 else 1
def charge (i : Fin S.t) : Nat := sumOn (S.cols i) S.weight

theorem charge_total :
    sumOn (List.finRange S.t) S.charge = 2 * S.univ.length := by
  unfold charge
  rw [← sumOn_flatMap]
  rw [sumOn_count S.univ _ _ S.univNodup (fun l _ => S.univComplete l)]
  have he : ∀ l ∈ S.univ, ((List.finRange S.t).flatMap S.cols).count l * S.weight l = 2 := by
    intro l _
    rw [flat_count _ _ (fun i _ => S.nodupCols i)]
    change (S.occ l).length * S.weight l = 2
    have hp := S.occ_pos l
    have hb : (S.occ l).length ≤ 2 := S.occAtMostTwo l
    by_cases h : (S.occ l).length = 1
    · simp [weight, h]
    · have ht : (S.occ l).length = 2 := by omega
      simp [weight, ht]
  rw [sumOn_congr S.univ _ _ he, sumOn_const]

theorem charge_wide {i : Fin S.t} (h : 1 < (S.cols i).length) :
    S.charge i = (S.cols i).length := by
  unfold charge
  rw [sumOn_congr _ _ (fun _ => 1) (by
    intro l hl
    have ht := S.occ_two_of_wide hl h
    simp [weight,ht])]
  rw [sumOn_const, Nat.one_mul]

theorem charge_identity (i : Fin S.t) :
    S.charge i +
      (if i ∈ S.splitIndices then (S.cols i).length else 0) +
      2 * (if i ∈ S.wideIndices then 1 else 0) =
    2 + (if i ∈ S.wideIndices then (S.cols i).length else 0) := by
  have hp := S.nonemptyCols i
  by_cases h : 1 < (S.cols i).length
  · have hc := S.charge_wide h
    have hn : i ∉ S.splitIndices := fun hi => by
      have := (S.split_mem).1 hi
      omega
    by_cases hw : 3 ≤ (S.cols i).length
    · have hm := (S.wide_mem).2 hw
      simp [hc,hn,hm]
      omega
    · have hm : i ∉ S.wideIndices := fun hi => hw ((S.wide_mem).1 hi)
      simp [hc,hn,hm]
      omega
  · have hl : (S.cols i).length = 1 := by omega
    have hnw : i ∉ S.wideIndices := fun hi => by
      have := (S.wide_mem).1 hi
      omega
    cases hc : S.cols i with
    | nil => simp [hc] at hl
    | cons l ls =>
      have he : ls = [] := by simpa [hc] using hl
      subst ls
      have hs : i ∈ S.splitIndices ↔ (S.occ l).length = 2 := by
        simp [S.split_mem, hc]
      have hpos := S.occ_pos l
      have hbound : (S.occ l).length ≤ 2 := S.occAtMostTwo l
      by_cases ho : (S.occ l).length = 1
      · have hns : i ∉ S.splitIndices := fun hh => by
          have := hs.mp hh
          omega
        simp [charge, hc, sumOn, weight, ho, hns, hnw]
      · have ht : (S.occ l).length = 2 := by omega
        have hss := hs.mpr ht
        simp [charge,hc,sumOn,weight,ht,hss,hnw]

end RectSystem


theorem sumOn_mem_filter (xs : List α) (b : α → Bool) (f : α → Nat) :
    sumOn xs (fun x => if x ∈ xs.filter b then f x else 0) = sumOn (xs.filter b) f := by
  rw [sumOn_filter]
  apply sumOn_congr
  intro x hx
  simp [List.mem_filter, hx]

theorem length_flatMap_sumOn (xs : List α) (g : α → List β) :
    (xs.flatMap g).length = sumOn xs (fun x => (g x).length) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [sumOn, List.flatMap_cons] at ih ⊢

namespace RectSystem
variable {L Row : Type} [DecidableEq L] (S : RectSystem L Row)

theorem no_wide_and_split :
    S.wideIndices = [] ∧ S.splitIndices = [] := by
  have he := sumOn_congr (List.finRange S.t)
    (fun i => S.charge i +
      (if i ∈ S.splitIndices then (S.cols i).length else 0) +
      2 * (if i ∈ S.wideIndices then 1 else 0))
    (fun i => 2 + (if i ∈ S.wideIndices then (S.cols i).length else 0))
    (fun i _ => S.charge_identity i)
  rw [sumOn_add, sumOn_add, sumOn_add, sumOn_mul, S.charge_total,
    sumOn_const, List.length_finRange] at he
  unfold splitIndices wideIndices at he
  rw [sumOn_mem_filter, sumOn_mem_filter, sumOn_mem_filter] at he
  rw [sumOn_const, Nat.one_mul, ← length_flatMap_sumOn,
    ← length_flatMap_sumOn] at he
  change 2 * S.univ.length + S.splitCols.length + 2 * S.wideIndices.length =
    2 * S.t + S.wideCols.length at he
  have hs := nodup_subset_length _ _ S.wide_nodup S.wide_subset_split
  have ht := S.optimalSize
  have hw : S.wideIndices.length = 0 := by omega
  have hnil := List.length_eq_zero_iff.mp hw
  have hc : S.wideCols = [] := by simp [wideCols, hnil]
  have hsc : S.splitCols.length = 0 := by rw [hc] at he; simp at he; omega
  have hsi : S.splitIndices = [] := by
    by_cases h : S.splitIndices = []
    · exact h
    · obtain ⟨i, his⟩ : ∃ i, i ∈ S.splitIndices := by
        cases hh : S.splitIndices with
        | nil => exact False.elim (h hh)
        | cons i is => exact ⟨i, by simp [hh]⟩
      have hlen := S.nonemptyCols i
      obtain ⟨l, hl⟩ : ∃ l, l ∈ S.cols i := by
        cases hh : S.cols i with
        | nil => simp [hh] at hlen
        | cons l ls => exact ⟨l, by simp [hh]⟩
      have hm : l ∈ S.splitCols := List.mem_flatMap.mpr ⟨i, his, hl⟩
      have hp := List.length_pos_of_mem hm
      omega
  exact ⟨hnil, hsi⟩

theorem width_one_or_two (i : Fin S.t) :
    (S.cols i).length = 1 ∨ (S.cols i).length = 2 := by
  have h := S.no_wide_and_split.1
  have hn : i ∉ S.wideIndices := by simp [h]
  have hp := S.nonemptyCols i
  have hb : ¬ 3 ≤ (S.cols i).length := fun hw => hn (S.wide_mem.mpr hw)
  omega

theorem singleton_full {i : Fin S.t} {l : L}
    (hi : l ∈ S.cols i) (hw : (S.cols i).length = 1) :
    ∀ r, S.rows i r ↔ S.holds l r := by
  intro r
  constructor
  · exact S.allOne i l r hi
  · intro hr
    have hn : i ∉ S.splitIndices := by simp [S.no_wide_and_split.2]
    have hb : (S.occ l).length ≤ 2 := S.occAtMostTwo l
    have hp := S.occ_pos l
    have he : (S.occ l).length = 1 := by
      by_cases h : (S.occ l).length = 2
      · exact False.elim (hn (S.split_mem.mpr ⟨hw,l,hi,h⟩))
      · omega
    obtain ⟨j, hj, hjr⟩ := S.cover l r hr
    have hij := one_only _ (S.occ_nodup l) he
      ((S.occ_mem l i).2 hi) ((S.occ_mem l j).2 hj)
    subst j
    exact hjr

theorem two_partner {i : Fin S.t} {l m : L} (hl : l ∈ S.cols i)
    (hm : m ∈ S.cols i) (hlm : l ≠ m) :
    ∃ j, j ≠ i ∧ l ∈ S.cols j ∧ S.flip m ∈ S.cols j ∧
      (S.cols j).length = 2 := by
  have hw : 1 < (S.cols i).length := by
    have hs := nodup_subset_length [l,m] (S.cols i) (by simp [hlm]) (by
      intro x hx
      simp at hx
      rcases hx with rfl | rfl
      · exact hl
      · exact hm)
    simp at hs
    omega
  have htwo := S.occ_two_of_wide hl hw
  obtain ⟨j, hj, hji⟩ := other_of_two _ (S.occ_nodup l) htwo ((S.occ_mem l i).2 hl)
  have hjl := (S.occ_mem l j).1 hj
  have hjw : (S.cols j).length = 2 := by
    rcases S.width_one_or_two j with hh | hh
    · have hsp := S.split_mem.mpr ⟨hh,l,hjl,htwo⟩
      simp [S.no_wide_and_split.2] at hsp
    · exact hh
  obtain ⟨n, hn, hnl⟩ := other_of_two _ (S.nodupCols j) hjw hjl
  have h := S.extras_complement (Ne.symm hji) hl hjl hm hn (Ne.symm hlm) hnl
  have hf : n = S.flip m := by rw [h, S.flip_invol]
  rw [hf] at hn
  exact ⟨j,hji,hjl,hn,hjw⟩

theorem pair_full {i : Fin S.t} {l m : L} (hl : l ∈ S.cols i)
    (hm : m ∈ S.cols i) (hlm : l ≠ m) :
    ∀ r, S.rows i r ↔ S.holds l r ∧ S.holds m r := by
  intro r
  constructor
  · intro hr
    exact ⟨S.allOne i l r hl hr,S.allOne i m r hm hr⟩
  · rintro ⟨hlr,hmr⟩
    obtain ⟨j,hji,hjl,hjf,_⟩ := S.two_partner hl hm hlm
    obtain ⟨k,hkl,hkr⟩ := S.cover l r hlr
    have h := two_only _ (S.occ_nodup l) (S.occAtMostTwo l)
      ((S.occ_mem l i).2 hl) ((S.occ_mem l j).2 hjl)
      ((S.occ_mem l k).2 hkl) (Ne.symm hji)
    rcases h with h | h
    · subst k
      exact hkr
    · subst k
      exact False.elim (((S.flip_truth m r).1 (S.allOne j (S.flip m) r hjf hkr)) hmr)

theorem four_patterns {i : Fin S.t} {l m : L}
    (hl : l ∈ S.cols i) (hm : m ∈ S.cols i) (hlm : l ≠ m) :
    ∃ j k p : Fin S.t,
      l ∈ S.cols j ∧ S.flip m ∈ S.cols j ∧
      S.flip l ∈ S.cols k ∧ m ∈ S.cols k ∧
      S.flip l ∈ S.cols p ∧ S.flip m ∈ S.cols p ∧
      i ≠ j ∧ i ≠ k ∧ i ≠ p ∧ j ≠ k ∧ j ≠ p ∧ k ≠ p := by
  obtain ⟨j,hji,hjl,hjf,_⟩ := S.two_partner hl hm hlm
  obtain ⟨k,hki,hkm,hkf,_⟩ := S.two_partner hm hl (Ne.symm hlm)
  have hflm : S.flip l ≠ m := fun e => S.no_complements hl (e.symm ▸ hm)
  obtain ⟨p,hpk,hpf,hpg,_⟩ := S.two_partner hkf hkm hflm
  refine ⟨j,k,p,hjl,hjf,hkf,hkm,hpf,hpg,Ne.symm hji,Ne.symm hki,?_,?_,?_,Ne.symm hpk⟩
  · intro h
    subst p
    exact S.no_complements hl hpf
  · intro h
    subst k
    exact S.no_complements hjl hkf
  · intro h
    subst p
    exact S.no_complements hjl hpf

end RectSystem

#print axioms RectSystem.no_wide_and_split
#print axioms RectSystem.singleton_full
#print axioms RectSystem.pair_full
#print axioms RectSystem.four_patterns


def SliceRow (d k : Nat) := {xs : List (Fin d) // xs.Nodup ∧ xs.length = k}
abbrev Lit (d : Nat) := Fin d × Bool
def litFlip {d : Nat} (l : Lit d) : Lit d := (l.1, !l.2)
def litHolds {d k : Nat} (l : Lit d) (r : SliceRow d k) : Prop :=
  if l.2 then l.1 ∈ r.val else l.1 ∉ r.val

theorem slice_extend {d k : Nat} (P N : List (Fin d))
    (hP : P.Nodup) (hN : N.Nodup) (hd : ∀ i ∈ P, i ∉ N)
    (hk : P.length ≤ k) (hq : N.length + k ≤ d) :
    ∃ r : SliceRow d k, (∀ i ∈ P, i ∈ r.val) ∧ (∀ i ∈ N, i ∉ r.val) := by
  let R := (List.finRange d).filter (fun i => decide (i ∉ P ∧ i ∉ N))
  have hrn : R.Nodup := (List.nodup_finRange d).sublist (List.filter_sublist ..)
  have hr : ∀ i, i ∈ R ↔ i ∉ P ∧ i ∉ N := by
    intro i
    simp [R]
  have hpn : (P ++ N).Nodup := by
    rw [List.nodup_append]
    exact ⟨hP,hN,fun a ha b hb e => hd a ha (e ▸ hb)⟩
  have hp := List.nodup_append.mpr ⟨hpn,hrn,by
    intro a ha b hb e
    subst b
    have hh := (hr a).mp hb
    rcases List.mem_append.mp ha with h | h
    · exact hh.1 h
    · exact hh.2 h⟩
  have hc : ∀ i : Fin d, i ∈ (P ++ N) ++ R := by
    intro i
    by_cases h : i ∈ P ∨ i ∈ N
    · exact List.mem_append.mpr (Or.inl (List.mem_append.mpr h))
    · have h' : i ∉ P ∧ i ∉ N := by
        exact ⟨fun hp => h (Or.inl hp),fun hn => h (Or.inr hn)⟩
      exact List.mem_append.mpr (Or.inr ((hr i).mpr h'))
  have hlen := nodup_subset_length (List.finRange d) ((P ++ N) ++ R)
    (List.nodup_finRange d) (fun i _ => hc i)
  simp at hlen
  have hb : k - P.length ≤ R.length := by omega
  let T := R.take (k - P.length)
  have ht : T.Nodup := hrn.sublist (List.take_sublist ..)
  have hpt : (P ++ T).Nodup := by
    apply List.nodup_append.mpr
    exact ⟨hP,ht,fun a ha b hb e => by
      subst b
      exact ((hr a).mp (List.mem_of_mem_take hb)).1 ha⟩
  have htl : T.length = k-P.length := by simp [T, Nat.min_eq_left hb]
  have hpl : (P ++ T).length = k := by simp only [List.length_append,htl]; omega
  refine ⟨⟨P ++ T,hpt,hpl⟩, ?_, ?_⟩
  · intro i hi
    exact List.mem_append.mpr (Or.inl hi)
  · intro i hi hh
    rcases List.mem_append.mp hh with h | h
    · exact hd i h hi
    · exact ((hr i).mp (List.mem_of_mem_take h)).2 hi

theorem litFlip_invol {d : Nat} (l : Lit d) : litFlip (litFlip l) = l := by
  obtain ⟨i,b⟩ := l
  cases b <;> rfl
theorem litFlip_ne {d : Nat} (l : Lit d) : litFlip l ≠ l := by
  obtain ⟨i,b⟩ := l
  cases b <;> intro h <;> have he := congrArg Prod.snd h <;> contradiction
theorem litFlip_truth {d k : Nat} (l : Lit d) (r : SliceRow d k) :
    litHolds (litFlip l) r ↔ ¬ litHolds l r := by
  obtain ⟨i,b⟩ := l
  cases b <;> simp [litHolds,litFlip]


theorem literal_extend {d k : Nat} (req : List (Lit d))
    (hk : req.length ≤ k) (hq : req.length + k ≤ d)
    (hc : ∀ l ∈ req, litFlip l ∉ req) :
    ∃ r : SliceRow d k, ∀ l ∈ req, litHolds l r := by
  let P := (List.finRange d).filter (fun i => decide ((i,true) ∈ req))
  let N := (List.finRange d).filter (fun i => decide ((i,false) ∈ req))
  have hp : ∀ i, i ∈ P ↔ (i,true) ∈ req := by
    intro i
    simp [P]
  have hn : ∀ i, i ∈ N ↔ (i,false) ∈ req := by
    intro i
    simp [N]
  have hpn : P.Nodup := (List.nodup_finRange d).sublist (List.filter_sublist ..)
  have hnn : N.Nodup := (List.nodup_finRange d).sublist (List.filter_sublist ..)
  have hpl := nodup_subset_length P (req.map Prod.fst) hpn (by
    intro i hi
    exact List.mem_map.mpr ⟨(i,true),(hp i).mp hi,rfl⟩)
  have hnl := nodup_subset_length N (req.map Prod.fst) hnn (by
    intro i hi
    exact List.mem_map.mpr ⟨(i,false),(hn i).mp hi,rfl⟩)
  simp at hpl hnl
  have hd : ∀ i ∈ P, i ∉ N := by
    intro i hi hni
    exact hc (i,true) ((hp i).mp hi) ((hn i).mp hni)
  obtain ⟨r,hpr,hnr⟩ := slice_extend (k:=k) P N hpn hnn hd (by omega) (by omega)
  refine ⟨r,?_⟩
  rintro ⟨i,b⟩ hl
  cases b
  · simpa [litHolds] using hnr i ((hn i).mpr hl)
  · simpa [litHolds] using hpr i ((hp i).mpr hl)

theorem slice_rich {d k : Nat} (hk : 3 ≤ k) (hq : k + 3 ≤ d)
    (l m n : Lit d) (hml : m ≠ l) (_hmf : m ≠ litFlip l)
    (hnl : n ≠ l) (_hnf : n ≠ litFlip l) (hmn : m ≠ litFlip n) :
    ∃ r : SliceRow d k, litHolds l r ∧ ¬ litHolds m r ∧ ¬ litHolds n r := by
  have hc : ∀ a ∈ [l,litFlip m,litFlip n],
      litFlip a ∉ [l,litFlip m,litFlip n] := by
    intro a ha hb
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ha hb
    rcases ha with ha | ha | ha <;> subst a <;>
      rcases hb with hh | hh | hh
    · exact litFlip_ne l hh
    · exact hml (by rw [← litFlip_invol m, ← hh, litFlip_invol])
    · exact hnl (by rw [← litFlip_invol n, ← hh, litFlip_invol])
    · exact hml (by simpa [litFlip_invol] using hh)
    · exact litFlip_ne (litFlip m) hh
    · exact hmn (by simpa [litFlip_invol] using hh)
    · exact hnl (by simpa [litFlip_invol] using hh)
    · apply hmn
      have hh' : n = litFlip m := by simpa [litFlip_invol] using hh
      rw [← litFlip_invol m, ← hh']
    · exact litFlip_ne (litFlip n) hh
  obtain ⟨r,hr⟩ := literal_extend (d:=d) (k:=k) [l,litFlip m,litFlip n]
    (by simpa using hk) (by simpa [Nat.add_comm] using hq) hc
  exact ⟨r,hr l (by simp),(litFlip_truth m r).mp (hr (litFlip m) (by simp)),
    (litFlip_truth n r).mp (hr (litFlip n) (by simp))⟩

#print axioms slice_extend
#print axioms literal_extend
#print axioms slice_rich


def litUniverse (d : Nat) : List (Lit d) :=
  (List.finRange d).flatMap (fun i => [(i,false),(i,true)])

theorem litUniverse_complete {d : Nat} (l : Lit d) : l ∈ litUniverse d := by
  obtain ⟨i,b⟩ := l
  apply List.mem_flatMap.mpr
  refine ⟨i,List.mem_finRange i,?_⟩
  cases b <;> simp

theorem litUniverse_nodup (d : Nat) : (litUniverse d).Nodup := by
  apply nodup_of_counts
  intro l
  unfold litUniverse
  rw [flat_count _ _ (by intro i _; simp)]
  have hs : ∀ i ∈ (List.finRange d).filter (fun i => decide (l ∈ [(i,false),(i,true)])),
      i ∈ [l.1] := by
    intro i hi
    have hh : l = (i,false) ∨ l = (i,true) := by simpa using hi
    rcases hh with hh | hh <;> simp [hh]
  have hn := (List.nodup_finRange d).sublist (List.filter_sublist .. :
    ((List.finRange d).filter (fun i => decide (l ∈ [(i,false),(i,true)]))).Sublist (List.finRange d))
  have hb := nodup_subset_length _ _ hn hs
  simpa using hb

theorem litUniverse_length (d : Nat) : (litUniverse d).length = 2*d := by
  rw [litUniverse,length_flatMap_sumOn]
  simp only [List.length_cons,List.length_nil]
  rw [sumOn_const,List.length_finRange]

theorem slice_live {d k : Nat} (hk : 3 ≤ k) (hq : k+3 ≤ d) (l : Lit d) :
    ∃ r : SliceRow d k, litHolds l r := by
  obtain ⟨r,hr⟩ := literal_extend (d:=d) (k:=k) [l] (by simp; omega)
    (by simp; omega) (by intro a ha; simp at ha; subst a; simpa using litFlip_ne l)
  exact ⟨r,hr l (by simp)⟩

structure SlicePartition (d k t : Nat) where
  cols : Fin t → List (Lit d)
  nodupCols : ∀ i, (cols i).Nodup
  nonemptyCols : ∀ i, 0 < (cols i).length
  rows : Fin t → SliceRow d k → Prop
  rowsNonempty : ∀ i, ∃ r, rows i r
  allOne : ∀ i l r, l ∈ cols i → rows i r → litHolds l r
  cover : ∀ l r, litHolds l r → ∃ i, l ∈ cols i ∧ rows i r

def SlicePartition.toSystem {d k t : Nat} (p : SlicePartition d k t)
    (hk : 3 ≤ k) (hq : k+3 ≤ d) (ht : t = 2*d)
    (ho : ∀ l, ((List.finRange t).filter (fun i => decide (l ∈ p.cols i))).length ≤ 2) :
    RectSystem (Lit d) (SliceRow d k) where
  univ := litUniverse d
  univNodup := litUniverse_nodup d
  univComplete := litUniverse_complete
  t := t
  cols := p.cols
  nodupCols := p.nodupCols
  nonemptyCols := p.nonemptyCols
  rows := p.rows
  rowsNonempty := p.rowsNonempty
  holds := litHolds
  flip := litFlip
  flip_invol := litFlip_invol
  flip_ne := litFlip_ne
  flip_truth := litFlip_truth
  rich := slice_rich hk hq
  live := slice_live hk hq
  allOne := p.allOne
  cover := p.cover
  occAtMostTwo := ho
  optimalSize := ht.trans (litUniverse_length d).symm

theorem slice_block_width {d k t : Nat} (p : SlicePartition d k t)
    (hk : 3 ≤ k) (hq : k+3 ≤ d) (ht : t = 2*d)
    (ho : ∀ l, ((List.finRange t).filter (fun i => decide (l ∈ p.cols i))).length ≤ 2)
    (i : Fin t) : (p.cols i).length = 1 ∨ (p.cols i).length = 2 :=
  (p.toSystem hk hq ht ho).width_one_or_two i

#print axioms litUniverse_nodup
#print axioms slice_live
#print axioms slice_block_width


theorem literal_extend_counts {d k : Nat} (req : List (Lit d))
    (hk : (req.filter Prod.snd).length ≤ k)
    (hq : (req.filter (fun l => !l.2)).length + k ≤ d)
    (hc : ∀ l ∈ req, litFlip l ∉ req) :
    ∃ r : SliceRow d k, ∀ l ∈ req, litHolds l r := by
  let P := (List.finRange d).filter (fun i => decide ((i,true) ∈ req))
  let N := (List.finRange d).filter (fun i => decide ((i,false) ∈ req))
  have hp : ∀ i, i ∈ P ↔ (i,true) ∈ req := by
    intro i
    simp [P]
  have hn : ∀ i, i ∈ N ↔ (i,false) ∈ req := by
    intro i
    simp [N]
  have hpn : P.Nodup := (List.nodup_finRange d).sublist (List.filter_sublist ..)
  have hnn : N.Nodup := (List.nodup_finRange d).sublist (List.filter_sublist ..)
  have hpl := nodup_subset_length P ((req.filter Prod.snd).map Prod.fst) hpn (by
    intro i hi
    exact List.mem_map.mpr ⟨(i,true),List.mem_filter.mpr ⟨(hp i).mp hi,rfl⟩,rfl⟩)
  have hnl := nodup_subset_length N ((req.filter (fun l => !l.2)).map Prod.fst) hnn (by
    intro i hi
    exact List.mem_map.mpr ⟨(i,false),List.mem_filter.mpr ⟨(hn i).mp hi,rfl⟩,rfl⟩)
  simp at hpl hnl
  have hd : ∀ i ∈ P, i ∉ N := by
    intro i hi hni
    exact hc (i,true) ((hp i).mp hi) ((hn i).mp hni)
  obtain ⟨r,hpr,hnr⟩ := slice_extend (k:=k) P N hpn hnn hd (by omega) (by omega)
  refine ⟨r,?_⟩
  rintro ⟨i,b⟩ hl
  cases b
  · simpa [litHolds] using hnr i ((hn i).mpr hl)
  · simpa [litHolds] using hpr i ((hp i).mpr hl)

namespace RectSystem
variable {L Row : Type} [DecidableEq L] (S : RectSystem L Row)

theorem rect_full (i : Fin S.t) (r : Row) :
    S.rows i r ↔ ∀ l ∈ S.cols i, S.holds l r := by
  constructor
  · intro hr l hl
    exact S.allOne i l r hl hr
  · intro h
    rcases S.width_one_or_two i with hw | hw
    · obtain ⟨l,hl⟩ : ∃ l, l ∈ S.cols i := by
        cases hh : S.cols i with
        | nil => simp [hh] at hw
        | cons a as => exact ⟨a,by simp [hh]⟩
      exact (S.singleton_full hl hw r).mpr (h l hl)
    · obtain ⟨l,hl⟩ : ∃ l, l ∈ S.cols i := by
        cases hh : S.cols i with
        | nil => simp [hh] at hw
        | cons a as => exact ⟨a,by simp [hh]⟩
      obtain ⟨m,hm,hml⟩ := other_of_two _ (S.nodupCols i) hw hl
      exact (S.pair_full hl hm (Ne.symm hml) r).mpr ⟨h l hl,h m hm⟩

end RectSystem

theorem cross_pattern_compatible {d : Nat} (P Q : List (Lit d))
    (hp : ∀ l ∈ P, litFlip l ∉ P) (hq : ∀ l ∈ Q, litFlip l ∉ Q)
    (hd : ∀ l ∈ P, ∀ m ∈ Q, l.1 ≠ m.1) :
    ∀ l ∈ P ++ Q, litFlip l ∉ P ++ Q := by
  intro l hl hf
  rcases List.mem_append.mp hl with hl | hl <;>
    rcases List.mem_append.mp hf with hf | hf
  · exact hp l hl hf
  · exact hd l hl (litFlip l) hf rfl
  · exact hd (litFlip l) hf l hl rfl
  · exact hq l hl hf

theorem cross_patterns_intersect {d k : Nat} (P Q : List (Lit d))
    (hp : P.length ≤ 2) (hq : Q.length ≤ 2)
    (hk : 4 ≤ k) (hcomp : k+4 ≤ d)
    (hP : ∀ l ∈ P, litFlip l ∉ P) (hQ : ∀ l ∈ Q, litFlip l ∉ Q)
    (hd : ∀ l ∈ P, ∀ m ∈ Q, l.1 ≠ m.1) :
    ∃ r : SliceRow d k, (∀ l ∈ P, litHolds l r) ∧ (∀ m ∈ Q, litHolds m r) := by
  obtain ⟨r,hr⟩ := literal_extend (d:=d) (k:=k) (P++Q)
    (by simp; omega) (by simp; omega) (cross_pattern_compatible P Q hP hQ hd)
  exact ⟨r,fun l hl => hr l (List.mem_append.mpr (Or.inl hl)),
    fun m hm => hr m (List.mem_append.mpr (Or.inr hm))⟩

theorem boundary_patterns_intersect {d : Nat} (P Q : List (Lit d))
    (hp : P.length ≤ 2) (hq : Q.length ≤ 2) (hdim : 7 ≤ d)
    (hpos : (P.filter Prod.snd).length ≤ 1 ∨ (Q.filter Prod.snd).length ≤ 1)
    (hP : ∀ l ∈ P, litFlip l ∉ P) (hQ : ∀ l ∈ Q, litFlip l ∉ Q)
    (hd : ∀ l ∈ P, ∀ m ∈ Q, l.1 ≠ m.1) :
    ∃ r : SliceRow d 3, (∀ l ∈ P, litHolds l r) ∧ (∀ m ∈ Q, litHolds m r) := by
  have hp1 := List.length_filter_le Prod.snd P
  have hq1 := List.length_filter_le Prod.snd Q
  have hp0 := List.length_filter_le (fun l : Lit d => !l.2) P
  have hq0 := List.length_filter_le (fun l : Lit d => !l.2) Q
  obtain ⟨r,hr⟩ := literal_extend_counts (d:=d) (k:=3) (P++Q)
    (by rw [List.filter_append,List.length_append]; omega)
    (by rw [List.filter_append,List.length_append]; omega)
    (cross_pattern_compatible P Q hP hQ hd)
  exact ⟨r,fun l hl => hr l (List.mem_append.mpr (Or.inl hl)),
    fun m hm => hr m (List.mem_append.mpr (Or.inr hm))⟩

theorem augmentation_single_block_gate {d k t : Nat} (p : SlicePartition d k t)
    (hk : 4 ≤ k) (hq : k+4 ≤ d) (ht : t = 2*d)
    (ho : ∀ l, ((List.finRange t).filter (fun i => decide (l ∈ p.cols i))).length ≤ 2)
    (i j : Fin t)
    (hdisj : ∀ r, p.rows i r → ¬p.rows j r) :
    ∃ l ∈ p.cols i, ∃ m ∈ p.cols j, l.1 = m.1 := by
  let S := p.toSystem (by omega) (by omega) ht ho
  have hi : (p.cols i).length ≤ 2 := by
    have hh := S.width_one_or_two i
    change (p.cols i).length = 1 ∨ (p.cols i).length = 2 at hh
    omega
  have hj : (p.cols j).length ≤ 2 := by
    have hh := S.width_one_or_two j
    change (p.cols j).length = 1 ∨ (p.cols j).length = 2 at hh
    omega
  by_cases h : ∃ l ∈ p.cols i, ∃ m ∈ p.cols j, l.1 = m.1
  · exact h
  · have hd : ∀ l ∈ p.cols i, ∀ m ∈ p.cols j, l.1 ≠ m.1 := by
      intro l hl m hm hcoord
      exact h ⟨l,hl,m,hm,hcoord⟩
    obtain ⟨r,hir,hjr⟩ := cross_patterns_intersect (p.cols i) (p.cols j) hi hj hk hq
      (fun l hl => S.no_complements hl) (fun l hl => S.no_complements hl) hd
    exact False.elim (hdisj r ((S.rect_full i r).mpr hir) ((S.rect_full j r).mpr hjr))

theorem augmentation_boundary_gate {d t : Nat} (p : SlicePartition d 3 t)
    (hd : 7 ≤ d) (ht : t = 2*d)
    (ho : ∀ l, ((List.finRange t).filter (fun i => decide (l ∈ p.cols i))).length ≤ 2)
    (i j : Fin t)
    (hdisj : ∀ r, p.rows i r → ¬p.rows j r)
    (hcoords : ∀ l ∈ p.cols i, ∀ m ∈ p.cols j, l.1 ≠ m.1) :
    ((p.cols i).filter Prod.snd).length = 2 ∧ ((p.cols j).filter Prod.snd).length = 2 := by
  let S := p.toSystem (by omega) (by omega) ht ho
  have hi : (p.cols i).length ≤ 2 := by
    have hh := S.width_one_or_two i
    change (p.cols i).length = 1 ∨ (p.cols i).length = 2 at hh
    omega
  have hj : (p.cols j).length ≤ 2 := by
    have hh := S.width_one_or_two j
    change (p.cols j).length = 1 ∨ (p.cols j).length = 2 at hh
    omega
  have hp := List.length_filter_le Prod.snd (p.cols i)
  have hq := List.length_filter_le Prod.snd (p.cols j)
  by_cases h : ((p.cols i).filter Prod.snd).length = 2 ∧ ((p.cols j).filter Prod.snd).length = 2
  · exact h
  · have hpos : ((p.cols i).filter Prod.snd).length ≤ 1 ∨ ((p.cols j).filter Prod.snd).length ≤ 1 := by omega
    obtain ⟨r,hir,hjr⟩ := boundary_patterns_intersect (p.cols i) (p.cols j) hi hj hd hpos
      (fun l hl => S.no_complements hl) (fun l hl => S.no_complements hl) hcoords
    exact False.elim (hdisj r ((S.rect_full i r).mpr hir) ((S.rect_full j r).mpr hjr))

#print axioms literal_extend_counts
#print axioms RectSystem.rect_full
#print axioms cross_patterns_intersect
#print axioms boundary_patterns_intersect
#print axioms augmentation_single_block_gate
#print axioms augmentation_boundary_gate


namespace RectSystem
variable {L Row : Type} [DecidableEq L] (S : RectSystem L Row)

/-- Disjointness follows from optimal width and the occurrence bound;
    it is not assumed of the cover. -/
theorem cover_is_disjoint {i j : Fin S.t} {l : L} {r : Row}
    (hi : l ∈ S.cols i) (hj : l ∈ S.cols j)
    (hir : S.rows i r) (hjr : S.rows j r) : i = j := by
  by_cases h : i = j
  · exact h
  · have hne := h
    have ht : (S.occ l).length = 2 := by
      have hp := S.occ_pos l
      have hb : (S.occ l).length ≤ 2 := S.occAtMostTwo l
      by_cases h : (S.occ l).length = 1
      · exact False.elim (hne (one_only _ (S.occ_nodup l) h
          ((S.occ_mem l i).2 hi) ((S.occ_mem l j).2 hj)))
      · omega
    have hiw : (S.cols i).length = 2 := by
      rcases S.width_one_or_two i with hw | hw
      · have hsp := S.split_mem.mpr ⟨hw,l,hi,ht⟩
        simp [S.no_wide_and_split.2] at hsp
      · exact hw
    have hjw : (S.cols j).length = 2 := by
      rcases S.width_one_or_two j with hw | hw
      · have hsp := S.split_mem.mpr ⟨hw,l,hj,ht⟩
        simp [S.no_wide_and_split.2] at hsp
      · exact hw
    obtain ⟨m,hm,hml⟩ := other_of_two _ (S.nodupCols i) hiw hi
    obtain ⟨n,hn,hnl⟩ := other_of_two _ (S.nodupCols j) hjw hj
    have he := S.extras_complement hne hi hj hm hn hml hnl
    have hmr := S.allOne i m r hm hir
    have hnr := S.allOne j n r hn hjr
    rw [he] at hmr
    exact False.elim (((S.flip_truth n r).mp hmr) hnr)

end RectSystem

theorem slice_cover_is_disjoint {d k t : Nat} (p : SlicePartition d k t)
    (hk : 3 ≤ k) (hq : k+3 ≤ d) (ht : t = 2*d)
    (ho : ∀ l, ((List.finRange t).filter (fun i => decide (l ∈ p.cols i))).length ≤ 2)
    (i j : Fin t) (l : Lit d) (r : SliceRow d k)
    (hi : l ∈ p.cols i) (hj : l ∈ p.cols j)
    (hir : p.rows i r) (hjr : p.rows j r) : i = j :=
  (p.toSystem hk hq ht ho).cover_is_disjoint hi hj hir hjr

#print axioms RectSystem.cover_is_disjoint
#print axioms slice_cover_is_disjoint


theorem round_down_obstruction (theta : Rat) (h delta : Int)
    (ht0 : 0 ≤ theta) (ht1 : theta < 1)
    (hd0 : -2 ≤ delta) (hd1 : delta ≤ 2)
    (hg : 0 ≤ (h : Rat) + theta * (delta : Rat)) (hh : h < 0) :
    (1/2 : Rat) ≤ theta ∧ delta = 2 ∧ h = -1 := by
  have hc : (h : Rat) ≤ -1 := by
    have hc' : (h : Rat) ≤ ((-1 : Int) : Rat) := Rat.intCast_le_intCast.mpr (by omega)
    simpa using hc'
  have cases : delta = -2 ∨ delta = -1 ∨ delta = 0 ∨ delta = 1 ∨ delta = 2 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl
  · simp [Rat.intCast_neg] at hg
    grind
  · simp [Rat.intCast_neg] at hg
    grind
  · simp at hg
    grind
  · simp at hg
    grind
  · simp at hg
    have hge : -2 < (h : Rat) := by grind
    have hge' : -2 < h := Rat.intCast_lt_intCast.mp (by simpa using hge)
    have he : h = -1 := by omega
    refine ⟨?_,rfl,he⟩
    grind

theorem round_up_obstruction (theta : Rat) (h delta : Int)
    (ht0 : 0 < theta) (ht1 : theta ≤ 1)
    (hd0 : -2 ≤ delta) (hd1 : delta ≤ 2)
    (hg : 0 ≤ (h : Rat) + theta * (delta : Rat)) (hh : h + delta < 0) :
    theta ≤ (1/2 : Rat) ∧ delta = -2 ∧ h = 1 := by
  have he : 0 ≤ ((h+delta : Int) : Rat) + (1-theta)*((-delta : Int) : Rat) := by
    simp only [Rat.intCast_add,Rat.intCast_neg]
    grind
  obtain ⟨hhalf,hd,hh'⟩ := round_down_obstruction (1-theta) (h+delta) (-delta)
    (by grind) (by grind) (by omega) (by omega) he hh
  exact ⟨by grind,by omega,by omega⟩

theorem simultaneous_rounding_gate {B : Type} (h delta : B → Int)
    (theta : Rat) (ht0 : 0 < theta) (ht1 : theta < 1)
    (hd0 : ∀ b, -2 ≤ delta b) (hd1 : ∀ b, delta b ≤ 2)
    (hg : ∀ b, 0 ≤ (h b : Rat) + theta * (delta b : Rat)) :
    (∀ b, 0 ≤ h b) ∨ (∀ b, 0 ≤ h b + delta b) ∨
      (theta = 1/2 ∧ ∃ b c, delta b = 2 ∧ h b = -1 ∧ delta c = -2 ∧ h c = 1) := by
  classical
  by_cases h0 : ∀ b, 0 ≤ h b
  · exact Or.inl h0
  · by_cases h1 : ∀ b, 0 ≤ h b + delta b
    · exact Or.inr (Or.inl h1)
    · have h0' : ∃ b, h b < 0 := by
        simpa [Int.not_le] using h0
      have h1' : ∃ c, h c + delta c < 0 := by
        simpa [Int.not_le] using h1
      obtain ⟨b,hb⟩ := h0'
      obtain ⟨c,hc⟩ := h1'
      obtain ⟨ha,hdb,hhb⟩ := round_down_obstruction theta (h b) (delta b)
        (by grind) ht1 (hd0 b) (hd1 b) (hg b) hb
      obtain ⟨hz,hdc,hhc⟩ := round_up_obstruction theta (h c) (delta c)
        ht0 (by grind) (hd0 c) (hd1 c) (hg c) hc
      exact Or.inr (Or.inr ⟨by grind,b,c,hdb,hhb,hdc,hhc⟩)

theorem odd_half_weight (h delta : Int)
    (hd : delta = 1 ∨ delta = -1)
    (h0 : 0 ≤ (h : Rat) + (1/2 : Rat)*(delta : Rat))
    (h1 : (h : Rat) + (1/2 : Rat)*(delta : Rat) ≤ 1) :
    (h : Rat) + (1/2 : Rat)*(delta : Rat) = 1/2 := by
  rcases hd with rfl | rfl
  · simp at h0 h1 ⊢
    have hc : (-1 : Rat) < (h : Rat) ∧ (h : Rat) < 1 := by grind
    have hh0 : -1 < h := Rat.intCast_lt_intCast.mp (by simpa using hc.1)
    have hh1 : h < 1 := Rat.intCast_lt_intCast.mp (by simpa using hc.2)
    have he : h = 0 := by omega
    subst h
    grind
  · simp [Rat.intCast_neg] at h0 h1 ⊢
    have hc : (0 : Rat) < (h : Rat) ∧ (h : Rat) < 2 := by grind
    have hh0 : 0 < h := Rat.intCast_lt_intCast.mp (by simpa using hc.1)
    have hh1 : h < 2 := Rat.intCast_lt_intCast.mp (by simpa using hc.2)
    have he : h = 1 := by omega
    subst h
    grind

#print axioms round_down_obstruction
#print axioms round_up_obstruction
#print axioms simultaneous_rounding_gate
#print axioms odd_half_weight

end SignedSlice76
