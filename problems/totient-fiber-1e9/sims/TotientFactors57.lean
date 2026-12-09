import Std
namespace TotientFactors57

abbrev PF := Nat × Nat
def times (a b : PF) : PF := (a.1*b.1,a.2*b.2)
def positive (a : PF) : Prop := 0 < a.1 ∧ 0 < a.2
def good (N M : Nat) (a : PF) : Bool := decide (a.1 ≤ N ∧ a.2 = M)
def products : List (List PF) → List PF
| [] => [(1,1)]
| b::bs => ((1,1)::b).flatMap (fun x => (products bs).map (times x))

def count : List (List PF) → Nat → Nat → Nat
| [], N, M => if 1 ≤ N ∧ M = 1 then 1 else 0
| b::bs, N, M =>
  count bs N M + (b.map (fun x =>
    if x.1 ≤ N ∧ M % x.2 = 0 then count bs (N/x.1) (M/x.2) else 0)).sum

theorem productPositive (bs : List (List PF))
    (h : ∀ b ∈ bs, ∀ x ∈ b, positive x) :
    ∀ x ∈ products bs, positive x := by
  induction bs with
  | nil => simp [products, positive]
  | cons b bs ih =>
    intro x hx
    simp only [products, List.mem_flatMap, List.mem_cons, List.mem_map] at hx
    obtain ⟨a, ha, y, hy, rfl⟩ := hx
    have ha' : positive a := by
      rcases ha with rfl | ha
      · simp [positive]
      · exact h b (by simp) a ha
    have hy' := ih (fun c hc => h c (by simp [hc])) y hy
    exact ⟨Nat.mul_pos ha'.1 hy'.1, Nat.mul_pos ha'.2 hy'.2⟩

theorem scaledGood (N M : Nat) (a x : PF) (ha : positive a) (hx : positive x) :
    good N M (times a x) = (decide (a.1 ≤ N ∧ M % a.2 = 0) &&
      good (N/a.1) (M/a.2) x) := by
  apply Bool.eq_iff_iff.mpr
  rw [Bool.and_eq_true]
  constructor
  · intro h
    have hh : a.1*x.1 ≤ N ∧ a.2*x.2 = M := of_decide_eq_true h
    have h1 : a.1 ≤ N := by
      calc
        a.1 = a.1 * 1 := by simp
        _ ≤ a.1 * x.1 := Nat.mul_le_mul_left _ hx.1
        _ ≤ N := hh.1
    have hd : a.2 ∣ M := ⟨x.2, hh.2.symm⟩
    refine ⟨decide_eq_true ⟨h1, Nat.dvd_iff_mod_eq_zero.mp hd⟩, ?_⟩
    apply decide_eq_true
    refine ⟨?_, ?_⟩
    · exact (Nat.le_div_iff_mul_le ha.1).2 (by simpa [Nat.mul_comm] using hh.1)
    · rw [← hh.2, Nat.mul_div_cancel_left _ ha.2]
  · rintro ⟨h, hx'⟩
    have ⟨hN,hM⟩ : a.1 ≤ N ∧ M % a.2 = 0 := of_decide_eq_true h
    have ⟨hxN,hxM⟩ : x.1 ≤ N/a.1 ∧ x.2 = M/a.2 := of_decide_eq_true hx'
    apply decide_eq_true
    change a.1*x.1 ≤ N ∧ a.2*x.2 = M
    refine ⟨?_, ?_⟩
    · simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le ha.1).1 hxN
    · rw [hxM, Nat.mul_comm]
      exact Nat.div_mul_cancel (Nat.dvd_iff_mod_eq_zero.mpr hM)

theorem filteredBranch (N M : Nat) (a : PF) (xs : List PF)
    (ha : positive a) (hx : ∀ x ∈ xs, positive x) :
    ((xs.map (times a)).filter (good N M)).length =
      if a.1 ≤ N ∧ M % a.2 = 0 then
        (xs.filter (good (N/a.1) (M/a.2))).length else 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hxt : ∀ y ∈ xs, positive y := fun y hy => hx y (by simp [hy])
    have hs := scaledGood N M a x ha (hx x (by simp))
    simp only [List.map_cons, List.filter_cons, hs]
    split <;> simp_all

theorem countCorrect (bs : List (List PF)) (N M : Nat)
    (h : ∀ b ∈ bs, ∀ x ∈ b, positive x) :
    count bs N M = ((products bs).filter (good N M)).length := by
  induction bs generalizing N M with
  | nil =>
    change (if 1 ≤ N ∧ M = 1 then 1 else 0) =
      ([(1,1)].filter (good N M)).length
    by_cases hNM : 1 ≤ N ∧ M = 1
    · have hG : good N M (1,1) = true :=
        decide_eq_true ⟨hNM.1,hNM.2.symm⟩
      simp only [ite_eq_left hNM,List.filter_cons,hG,ite_true,List.filter_nil,List.length_cons,List.length_nil]
    · have hG : good N M (1,1) = false := by
        apply decide_eq_false
        intro h'
        exact hNM ⟨h'.1,h'.2.symm⟩
      simp only [ite_eq_right hNM,List.filter_cons,hG,List.filter_nil,Bool.false_eq_true,ite_false,List.length_nil]
  | cons b bs ih =>
    have ht : ∀ c ∈ bs, ∀ x ∈ c, positive x := fun c hc => h c (by simp [hc])
    have hp := productPositive bs ht
    simp only [count, products, List.filter_flatMap, List.length_flatMap, List.map_cons,
      List.sum_cons]
    have hbase : times (1,1) = id := by funext x; simp [times]
    rw [hbase, List.map_id, ih N M ht]
    congr 1
    congr 1
    apply List.map_congr_left
    intro x hx
    have hxx : positive x := h b (by simp) x hx
    rw [filteredBranch N M x (products bs) hxx hp]
    by_cases hcond : x.1 ≤ N ∧ M % x.2 = 0
    · simp [hcond, ih _ _ ht]
    · simp [hcond]

#print axioms productPositive
#print axioms scaledGood
#print axioms countCorrect


def eligible (N M : Nat) (x : PF) : Bool := decide (x.1 ≤ N ∧ M % x.2 = 0)
def prune (bs : List (List PF)) (N M : Nat) : List (List PF) :=
  (bs.map (List.filter (eligible N M))).filter (! ·.isEmpty)

theorem eligibleMono (N M n m : Nat) (hn : n ≤ N) (hm : m ∣ M)
    (x : PF) (h : x.1 ≤ n ∧ m % x.2 = 0) : eligible N M x = true :=
  decide_eq_true ⟨Nat.le_trans h.1 hn,
    Nat.mod_eq_zero_of_dvd (Nat.dvd_trans (Nat.dvd_of_mod_eq_zero h.2) hm)⟩

theorem sum_filter_zero (xs : List PF) (f : PF → Nat) (p : PF → Bool)
    (hz : ∀ x ∈ xs, p x = false → f x = 0) :
    ((xs.filter p).map f).sum = (xs.map f).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have ht : ∀ y ∈ xs, p y = false → f y = 0 := fun y hy => hz y (by simp [hy])
    cases hpx : p x with
    | false =>
      simp only [List.filter_cons,hpx,Bool.false_eq_true,ite_false,List.map_cons,List.sum_cons]
      rw [ih ht, hz x (by simp) hpx, Nat.zero_add]
    | true =>
      simp only [List.filter_cons,hpx,ite_true,List.map_cons,List.sum_cons]
      rw [ih ht]

theorem countMapPrune (bs : List (List PF)) (N M n m : Nat)
    (hn : n ≤ N) (hm : m ∣ M) :
    count (bs.map (List.filter (eligible N M))) n m = count bs n m := by
  induction bs generalizing n m with
  | nil => rfl
  | cons b bs ih =>
    simp only [List.map_cons,count]
    rw [ih n m hn hm]
    congr 1
    let f : PF → Nat := fun x =>
      if x.1 ≤ n ∧ m % x.2 = 0 then count bs (n/x.1) (m/x.2) else 0
    have hc : ((b.filter (eligible N M)).map
        (fun x => if x.1 ≤ n ∧ m % x.2 = 0 then
          count (bs.map (List.filter (eligible N M))) (n/x.1) (m/x.2) else 0)) =
        (b.filter (eligible N M)).map f := by
      apply List.map_congr_left
      intro x hx
      by_cases h : x.1 ≤ n ∧ m % x.2 = 0
      · simp only [f,ite_eq_left h]
        exact ih (n/x.1) (m/x.2)
          (Nat.le_trans (Nat.div_le_self _ _) hn)
          (Nat.dvd_trans (Nat.div_dvd_of_dvd (Nat.dvd_of_mod_eq_zero h.2)) hm)
      · simp only [f,ite_eq_right h]
    rw [hc]
    apply sum_filter_zero
    intro x hx hfalse
    by_cases h : x.1 ≤ n ∧ m % x.2 = 0
    · have htrue := eligibleMono N M n m hn hm x h
      rw [htrue] at hfalse
      contradiction
    · simp [f,h]

theorem countRemoveEmpty (bs : List (List PF)) (N M : Nat) :
    count (bs.filter (! ·.isEmpty)) N M = count bs N M := by
  induction bs generalizing N M with
  | nil => rfl
  | cons b bs ih =>
    cases b with
    | nil =>
      simp only [List.filter_cons,List.isEmpty_nil,Bool.not_true,Bool.false_eq_true,
        ite_false,count,List.map_nil,List.sum_nil,Nat.add_zero]
      exact ih N M
    | cons x xs =>
      simp only [List.filter_cons,List.isEmpty_cons,Bool.not_false,ite_true,count]
      rw [ih N M]
      congr 1
      congr 1
      apply List.map_congr_left
      intro y hy
      by_cases h : y.1 ≤ N ∧ M % y.2 = 0
      · simp only [ite_eq_left h]
        exact ih _ _
      · simp only [ite_eq_right h]

theorem countPrune (bs : List (List PF)) (N M : Nat) :
    count (prune bs N M) N M = count bs N M := by
  unfold prune
  rw [countRemoveEmpty]
  exact countMapPrune bs N M N M (Nat.le_refl _) (Nat.dvd_refl _)

#print axioms countPrune

end TotientFactors57
