import QuotaGreedy106

set_option autoImplicit false
set_option warningAsError true

namespace QuotaGreedy106

/-- Low cumulative mass through ranks strictly below t. -/
def lowMass (t : Nat) (xs : List Nat) : Nat := mass (xs.filter fun r => decide (r < t))

theorem mass_perm {xs ys : List Nat} (h : xs.Perm ys) : mass xs = mass ys := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [mass, ih]
  | swap _ _ _ => simp only [mass]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem tailMass_perm (t : Nat) {xs ys : List Nat} (h : xs.Perm ys) : tailMass t xs = tailMass t ys := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [tailMass, ih]
  | swap _ _ _ => simp only [tailMass]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem high_perm (a : Nat) {xs ys : List Nat} (h : xs.Perm ys) : high a xs = high a ys := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [high, ih]
  | swap _ _ _ => simp only [high]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem lowMass_perm (t : Nat) {xs ys : List Nat} (h : xs.Perm ys) : lowMass t xs = lowMass t ys :=
  mass_perm (h.filter _)

@[simp] theorem lowMass_append (t : Nat) (xs ys : List Nat) :
    lowMass t (xs ++ ys) = lowMass t xs + lowMass t ys := by
  simp [lowMass, List.filter_append]

theorem lowMass_cons (t r : Nat) (xs : List Nat) :
    lowMass t (r :: xs) = (if r < t then 2^r else 0) + lowMass t xs := by
  by_cases h : r < t <;> simp [lowMass, h, mass]

theorem mass_low_tail (t : Nat) (xs : List Nat) : mass xs = lowMass t xs + tailMass t xs := by
  induction xs with
  | nil => rfl
  | cons r rs ih =>
    rw [lowMass_cons]
    simp only [mass, tailMass]
    by_cases h : r < t
    · simp [h, Nat.not_le.mpr h]; omega
    · simp [h, Nat.le_of_not_gt h]; omega

theorem lowMass_all_lt (t : Nat) (xs : List Nat) (h : ∀ r ∈ xs, r < t) :
    lowMass t xs = mass xs := by
  have hz := tailMass_zero_of_all_lt t xs h
  have hm := mass_low_tail t xs
  omega

theorem lowMass_all_ge (t : Nat) (xs : List Nat) (h : ∀ r ∈ xs, t ≤ r) :
    lowMass t xs = 0 := by
  induction xs with
  | nil => rfl
  | cons r rs ih =>
    rw [lowMass_cons]
    have hr := h r (by simp)
    have ht : ∀ u ∈ rs, t ≤ u := fun u hu => h u (by simp [hu])
    simp [Nat.not_lt.mpr hr, ih ht]

theorem mass_mem_bound (xs : List Nat) (r : Nat) (h : r ∈ xs) : 2^r ≤ mass xs := by
  induction xs with
  | nil => simp at h
  | cons s ss ih =>
    rcases List.mem_cons.mp h with he | ht
    · subst s; exact Nat.le_add_right _ _
    · exact Nat.le_trans (ih ht) (Nat.le_add_left _ _)

theorem mass_zero_nil (xs : List Nat) (h : mass xs = 0) : xs = [] := by
  cases xs with
  | nil => rfl
  | cons r rs =>
    have hp : 0 < 2^r := Nat.pow_pos (by decide)
    simp only [mass] at h
    omega

def sortDesc (xs : List Nat) : List Nat := xs.mergeSort fun r s => decide (s ≤ r)
def sortAsc (xs : List Nat) : List Nat := xs.mergeSort fun r s => decide (r ≤ s)
def Asc (xs : List Nat) : Prop := xs.Pairwise (· ≤ ·)

theorem sortDesc_perm (xs : List Nat) : (sortDesc xs).Perm xs := List.mergeSort_perm _ _
theorem sortAsc_perm (xs : List Nat) : (sortAsc xs).Perm xs := List.mergeSort_perm _ _

theorem sortDesc_desc (xs : List Nat) : Desc (sortDesc xs) := by
  unfold Desc sortDesc
  have h := List.pairwise_mergeSort (le := fun (r s : Nat) => decide (s ≤ r))
      (by intro a b c hab hbc; simp at hab hbc ⊢; omega)
      (by intro a b; simp; omega) xs
  simpa using h

theorem sortAsc_asc (xs : List Nat) : Asc (sortAsc xs) := by
  unfold Asc sortAsc
  have h := List.pairwise_mergeSort (le := fun (r s : Nat) => decide (r ≤ s))
      (by intro a b c hab hbc; simp at hab hbc ⊢; omega)
      (by intro a b; simp; omega) xs
  simpa using h

/-- Extract a complete group of mass 2^r using only tokens of rank <= r. -/
theorem extract_group (xs : List Nat) (r : Nat) (h : 2^r ≤ lowMass (r+1) xs) :
    ∃ g s : List Nat, xs.Perm (g ++ s) ∧ mass g = 2^r ∧ ∀ u ∈ g, u ≤ r := by
  let lows := xs.filter fun u => decide (u < r+1)
  let highs := xs.filter fun u => !(decide (u < r+1))
  have hsplit : (lows ++ highs).Perm xs := List.filter_append_perm _ _
  have hsort := sortDesc_perm lows
  have hbound : ∀ u ∈ sortDesc lows, u ≤ r := by
    intro u hu
    have hl := hsort.mem_iff.mp hu
    have hp := (List.mem_filter.mp hl).2
    simp at hp
    omega
  have hmass : 2^r ≤ mass (sortDesc lows) := by
    rw [mass_perm hsort]
    exact h
  obtain ⟨g, s, hgs, hg⟩ := exact_prefix (sortDesc lows) (2^r) (sortDesc_desc lows)
      (fun u hu => Nat.pow_dvd_pow 2 (hbound u hu)) hmass
  have hperm : xs.Perm (g ++ (s ++ highs)) := by
    have h1 := hsplit.symm.trans (hsort.symm.append_right highs)
    simpa [hgs, List.append_assoc] using h1
  refine ⟨g, s ++ highs, hperm, hg, ?_⟩
  intro u hu
  apply hbound
  rw [hgs]
  simp [hu]

/-- A refinement is a partition into groups, one group of total mass 2^r
    for every target rank r. List permutations retain token multiplicity. -/
inductive Refines : List Nat → List Nat → Prop
  | nil : Refines [] []
  | cons {xs g s ys : List Nat} {r : Nat} :
      xs.Perm (g ++ s) → mass g = 2^r → Refines s ys → Refines xs (r :: ys)

theorem Refines.mass_eq {xs ys : List Nat} (h : Refines xs ys) : mass xs = mass ys := by
  induction h with
  | nil => rfl
  | @cons xs g s ys r hp hm _ ih =>
    rw [mass_perm hp, mass_append, hm, ih]
    rfl

theorem Refines.low_le {xs ys : List Nat} (h : Refines xs ys) (t : Nat) : lowMass t ys ≤ lowMass t xs := by
  induction h with
  | nil => exact Nat.le_refl _
  | @cons xs g s ys r hp hm _ ih =>
    rw [lowMass_perm t hp, lowMass_append, lowMass_cons]
    split
    · rename_i hrt
      have hg : ∀ u ∈ g, u < t := by
        intro u hu
        have hb := mass_mem_bound g u hu
        rw [hm] at hb
        have hur : u ≤ r := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hb
        omega
      rw [lowMass_all_lt t g hg, hm]
      omega
    · omega

/-- The nontrivial direction of the cumulative-mass characterization.
    Sort the target by ascending rank, then allocate one exact group at a time. -/
theorem refines_of_cumulative (xs ys : List Nat) (ha : Asc ys)
    (hm : mass xs = mass ys) (hc : ∀ t : Nat, lowMass t ys ≤ lowMass t xs) : Refines xs ys := by
  induction ys generalizing xs with
  | nil =>
    have hnil := mass_zero_nil xs hm
    subst xs
    exact Refines.nil
  | cons r rs ih =>
    have hrel := List.pairwise_cons.mp ha
    have hfit : 2^r ≤ lowMass (r+1) xs := by
      have h := hc (r+1)
      rw [lowMass_cons] at h
      simp at h
      omega
    obtain ⟨g, s, hp, hg, hb⟩ := extract_group xs r hfit
    have hmass : mass s = mass rs := by
      rw [mass_perm hp, mass_append, hg] at hm
      simp only [mass] at hm
      omega
    have hlow : ∀ t : Nat, lowMass t rs ≤ lowMass t s := by
      intro t
      by_cases hrt : r < t
      · have hall : ∀ u ∈ g, u < t := fun u hu => Nat.lt_of_le_of_lt (hb u hu) hrt
        have hh := hc t
        rw [lowMass_perm t hp, lowMass_append, lowMass_all_lt t g hall, hg, lowMass_cons] at hh
        simp [hrt] at hh
        omega
      · have hz : lowMass t rs = 0 := lowMass_all_ge t rs (by
          intro u hu
          have hru := hrel.1 u hu
          omega)
        rw [hz]
        exact Nat.zero_le _
    exact Refines.cons hp hg (ih s hrel.2 hmass hlow)

/-- The grouping definition is independent of the order of target tokens.
    This canonical ascending target realizes the same histogram. -/
def RefinesHist (xs ys : List Nat) : Prop := Refines xs (sortAsc ys)

theorem refines_iff_cumulative (xs ys : List Nat) : RefinesHist xs ys ↔
    mass xs = mass ys ∧ ∀ t : Nat, lowMass t ys ≤ lowMass t xs := by
  constructor
  · intro h
    refine ⟨h.mass_eq.trans (mass_perm (sortAsc_perm ys)), ?_⟩
    intro t
    rw [← lowMass_perm t (sortAsc_perm ys)]
    exact h.low_le t
  · rintro ⟨hm, hc⟩
    apply refines_of_cumulative xs (sortAsc ys) (sortAsc_asc ys)
    · rwa [mass_perm (sortAsc_perm ys)]
    · intro t
      rw [lowMass_perm t (sortAsc_perm ys)]
      exact hc t

/-- Individual rank counts are recovered from adjacent low cumulative masses. -/
theorem lowMass_step (t : Nat) (xs : List Nat) :
    lowMass (t+1) xs = lowMass t xs + 2^t * xs.count t := by
  induction xs with
  | nil => simp [lowMass, mass]
  | cons r rs ih =>
    rw [lowMass_cons, lowMass_cons, ih, List.count_cons]
    by_cases he : r = t
    · subst r
      simp [Nat.mul_add]
      omega
    · by_cases hlt : r < t
      · have hs : r < t+1 := by omega
        simp [hlt, hs, he]
        omega
      · have hs : ¬ r < t+1 := by omega
        simp [hlt, hs, he]

theorem refines_antisymm_hist (xs ys : List Nat) (hx : RefinesHist xs ys) (hy : RefinesHist ys xs) : xs.Perm ys := by
  have hc : ∀ t : Nat, lowMass t xs = lowMass t ys := by
    intro t
    exact Nat.le_antisymm (((refines_iff_cumulative ys xs).mp hy).2 t) (((refines_iff_cumulative xs ys).mp hx).2 t)
  apply List.perm_iff_count.mpr
  intro t
  have h1 := lowMass_step t xs
  have h2 := lowMass_step t ys
  have hm := hc t
  have hm' := hc (t+1)
  have he : 2^t * xs.count t = 2^t * ys.count t := by omega
  exact Nat.eq_of_mul_eq_mul_left (Nat.pow_pos (by decide)) he

/-- End-to-end fixed-stock theorem, expressed using actual token grouping. -/
theorem reserve_refines (a W m : Nat) (stock rem surv : List Nat)
    (hs : Desc stock) (hp : Partition stock rem surv)
    (hm : mass rem = W) (hq : m ≤ high a surv) :
    let q := high a stock - m
    let gr := greedy a W q stock
    let gs := survivors a W q stock
    Partition stock gr gs ∧ mass gr = W ∧ m ≤ high a gs ∧ RefinesHist gs surv := by
  dsimp
  obtain ⟨hg, hgm, hgq, hsMass, hd⟩ := reserve_correct a W m stock rem surv hs hp hm hq
  refine ⟨hg, hgm, hgq, (refines_iff_cumulative _ _).mpr ⟨hsMass, ?_⟩⟩
  intro t
  have h1 := mass_low_tail t (survivors a W (high a stock - m) stock)
  have h2 := mass_low_tail t surv
  have h3 := hd t
  omega

/-- A labeled partition yields exactly the same multiset as concatenating its
    two parts. -/
theorem Partition.perm {stock rem surv : List Nat} (h : Partition stock rem surv) : stock.Perm (rem ++ surv) := by
  induction h with
  | nil => exact List.Perm.nil
  | take r _ ih => exact ih.cons r
  | keep r _ ih => exact List.perm_cons_append_cons r ih

/-- Conversely every histogram partition can be represented as a labeled
    partition of any ordering of the stock. -/
theorem partition_of_perm (stock rem surv : List Nat) (h : stock.Perm (rem ++ surv)) :
    ∃ r s : List Nat, Partition stock r s ∧ r.Perm rem ∧ s.Perm surv := by
  induction stock generalizing rem surv with
  | nil =>
    have he := h.symm.eq_nil
    have hr : rem = [] := by simpa using (List.append_eq_nil_iff.mp he).1
    have hs : surv = [] := (List.append_eq_nil_iff.mp he).2
    subst rem surv
    exact ⟨[], [], Partition.nil, List.Perm.nil, List.Perm.nil⟩
  | cons a xs ih =>
    have ha : a ∈ rem ++ surv := h.mem_iff.mp (by simp)
    rcases List.mem_append.mp ha with hr | hs
    · have hp := List.perm_cons_erase hr
      have h' : (a :: xs).Perm (a :: (rem.erase a ++ surv)) := h.trans (hp.append_right surv)
      obtain ⟨r, s, hpart, hrem, hsurv⟩ := ih (rem.erase a) surv h'.cons_inv
      exact ⟨a :: r, s, Partition.take a hpart, (hrem.cons a).trans hp.symm, hsurv⟩
    · have hp := List.perm_cons_erase hs
      have h1 := h.trans (List.Perm.append_left rem hp)
      have h2 : (a :: (rem ++ surv.erase a)).Perm (rem ++ a :: surv.erase a) :=
        List.perm_cons_append_cons a List.Perm.rfl
      have h' := (h1.trans h2.symm).cons_inv
      obtain ⟨r, s, hpart, hrem, hsurv⟩ := ih rem (surv.erase a) h'
      exact ⟨r, a :: s, Partition.keep a hpart, hrem, (hsurv.cons a).trans hp.symm⟩

/-- Actual executable algorithm for arbitrary stock order. It explicitly
    rejects impossible quotas and checks that the exact budget is exhausted. -/
def solveReserve (a W m : Nat) (stock : List Nat) : Option (List Nat × List Nat) :=
  let xs := sortDesc stock
  if m ≤ high a xs then
    let q := high a xs - m
    let gr := greedy a W q xs
    let gs := survivors a W q xs
    if mass gr = W then some (gr, gs) else none
  else none

/-- With a nonnegative removal cap, greedy never overspends budget or quota,
    including instances for which no exact feasible removal exists. -/
theorem greedy_budget_quota (a W q : Nat) (stock : List Nat) :
    mass (greedy a W q stock) ≤ W ∧ high a (greedy a W q stock) ≤ q := by
  induction stock generalizing W q with
  | nil => simp [greedy, mass, high]
  | cons r rs ih =>
    by_cases h : 2^r ≤ W ∧ charge a r ≤ q
    · simp only [greedy, ite_eq_left h]
      obtain ⟨hm, hq⟩ := ih (W - 2^r) (q - charge a r)
      constructor
      · simp only [mass]; omega
      · simp only [high, charge] at hq h ⊢; omega
    · simp only [greedy, ite_eq_right h]
      exact ih W q

/-- Feasibility and dominance over every possible multiset removal, without
    assuming an ordering of any of the input lists. -/
theorem solveReserve_complete (a W m : Nat) (stock rem surv : List Nat)
    (hp : stock.Perm (rem ++ surv)) (hm : mass rem = W) (hq : m ≤ high a surv) :
    ∃ gr gs : List Nat, solveReserve a W m stock = some (gr, gs) ∧
      stock.Perm (gr ++ gs) ∧ mass gr = W ∧ m ≤ high a gs ∧ RefinesHist gs surv := by
  let xs := sortDesc stock
  have hxs : xs.Perm stock := sortDesc_perm stock
  obtain ⟨r, s, hpart, hr, hs⟩ := partition_of_perm xs rem surv (hxs.trans hp)
  have hm' : mass r = W := (mass_perm hr).trans hm
  have hq' : m ≤ high a s := by rwa [high_perm a hs]
  have hfit : m ≤ high a xs := by have := hpart.high_eq a; omega
  let q := high a xs - m
  let gr := greedy a W q xs
  let gs := survivors a W q xs
  have hresult : Partition xs gr gs ∧ mass gr = W ∧ m ≤ high a gs ∧ RefinesHist gs s :=
    reserve_refines a W m xs r s (sortDesc_desc stock) hpart hm' hq'
  obtain ⟨hg, hgm, hgq, href⟩ := hresult
  have hsolve : solveReserve a W m stock = some (gr, gs) := by
    unfold solveReserve
    change (if m ≤ high a xs then if mass gr = W then some (gr, gs) else none else none) = some (gr, gs)
    simp [hfit, hgm]
  refine ⟨gr, gs, hsolve, hxs.symm.trans hg.perm, hgm, hgq, ?_⟩
  obtain ⟨hmass, hlow⟩ := (refines_iff_cumulative gs s).mp href
  refine (refines_iff_cumulative gs surv).mpr ⟨hmass.trans (mass_perm hs), ?_⟩
  intro t
  rw [← lowMass_perm t hs]
  exact hlow t

theorem solveReserve_sound (a W m : Nat) (stock gr gs : List Nat)
    (h : solveReserve a W m stock = some (gr, gs)) :
    stock.Perm (gr ++ gs) ∧ mass gr = W ∧ m ≤ high a gs := by
  unfold solveReserve at h
  dsimp at h
  split at h
  · rename_i hfit
    split at h
    · rename_i hmass
      simp only [Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨he1, he2⟩ := h
      subst gr gs
      have hp := greedy_partition a W (high a (sortDesc stock) - m) (sortDesc stock)
      have hh := hp.high_eq a
      have hq := (greedy_budget_quota a W (high a (sortDesc stock) - m) (sortDesc stock)).2
      exact ⟨(sortDesc_perm stock).symm.trans hp.perm, hmass, by omega⟩
    · contradiction
  · contradiction

/-- No positive-mass or nonempty-stock assumption is needed. -/
theorem solveReserve_feasible_iff (a W m : Nat) (stock : List Nat) :
    (∃ gr gs : List Nat, solveReserve a W m stock = some (gr, gs)) ↔
      ∃ rem surv : List Nat, stock.Perm (rem ++ surv) ∧ mass rem = W ∧ m ≤ high a surv := by
  constructor
  · rintro ⟨gr, gs, h⟩
    exact ⟨gr, gs, solveReserve_sound a W m stock gr gs h⟩
  · rintro ⟨rem, surv, hp, hm, hq⟩
    obtain ⟨gr, gs, h, _⟩ := solveReserve_complete a W m stock rem surv hp hm hq
    exact ⟨gr, gs, h⟩

#print axioms extract_group
#print axioms refines_iff_cumulative
#print axioms refines_antisymm_hist
#print axioms reserve_refines
#print axioms partition_of_perm
#print axioms solveReserve_complete
#print axioms solveReserve_sound
#print axioms solveReserve_feasible_iff

end QuotaGreedy106
