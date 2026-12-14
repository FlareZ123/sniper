import Std

set_option autoImplicit false
set_option warningAsError true

namespace QuotaGreedy106

/-- The order on ranks is descending. A list is an ordered multiset of tokens. -/
def Desc (xs : List Nat) : Prop := xs.Pairwise (fun r s => s ≤ r)

def mass : List Nat → Nat
  | [] => 0
  | r :: rs => 2^r + mass rs

def high (a : Nat) : List Nat → Nat
  | [] => 0
  | r :: rs => (if a ≤ r then 1 else 0) + high a rs

def tailMass (a : Nat) : List Nat → Nat
  | [] => 0
  | r :: rs => (if a ≤ r then 2^r else 0) + tailMass a rs

@[simp] theorem mass_append (xs ys : List Nat) : mass (xs ++ ys) = mass xs + mass ys := by
  induction xs with
  | nil => simp [mass]
  | cons r rs ih => simp [mass, ih, Nat.add_assoc]

@[simp] theorem high_append (a : Nat) (xs ys : List Nat) :
    high a (xs ++ ys) = high a xs + high a ys := by
  induction xs with
  | nil => simp [high]
  | cons r rs ih => simp [high, ih, Nat.add_assoc]

@[simp] theorem tailMass_append (a : Nat) (xs ys : List Nat) :
    tailMass a (xs ++ ys) = tailMass a xs + tailMass a ys := by
  induction xs with
  | nil => simp [tailMass]
  | cons r rs ih => simp [tailMass, ih, Nat.add_assoc]

theorem tailMass_le_mass (a : Nat) (xs : List Nat) : tailMass a xs ≤ mass xs := by
  induction xs with
  | nil => simp [tailMass, mass]
  | cons r rs ih =>
    simp only [tailMass, mass]
    split
    · exact Nat.add_le_add_left ih _
    · simp only [Nat.zero_add]
      exact Nat.le_trans ih (Nat.le_add_left _ _)

theorem tailMass_zero_of_all_lt (a : Nat) (xs : List Nat)
    (h : ∀ r ∈ xs, r < a) : tailMass a xs = 0 := by
  induction xs with
  | nil => rfl
  | cons r rs ih =>
    have hr := h r (by simp)
    have ht : ∀ t ∈ rs, t < a := fun t ht => h t (by simp [ht])
    simp [tailMass, Nat.not_le.mpr hr, ih ht]

theorem high_eq_zero_iff (a : Nat) (xs : List Nat) :
    high a xs = 0 ↔ ∀ r ∈ xs, r < a := by
  induction xs with
  | nil => simp [high]
  | cons r rs ih =>
    by_cases h : a ≤ r
    · simp [high, h, ih, Nat.not_lt.mpr h]
    · have hlt : r < a := Nat.lt_of_not_ge h
      simp [high, h, ih, hlt]

/-- A descending dyadic list with enough mass and whose coins divide the target
    has a prefix of exactly that mass. -/
theorem exact_prefix (xs : List Nat) (N : Nat) (hs : Desc xs)
    (hd : ∀ r ∈ xs, 2^r ∣ N) (hm : N ≤ mass xs) :
    ∃ p s : List Nat, xs = p ++ s ∧ mass p = N := by
  induction xs generalizing N with
  | nil =>
    have hn : N = 0 := by simpa [mass] using hm
    exact ⟨[], [], rfl, by simp [mass, hn]⟩
  | cons r rs ih =>
    by_cases hn : N = 0
    · exact ⟨[], r :: rs, rfl, by simp [mass, hn]⟩
    · have hpow : 0 < 2^r := Nat.pow_pos (by decide)
      have hr : 2^r ≤ N := Nat.le_of_dvd (Nat.pos_of_ne_zero hn) (hd r (by simp))
      have hrel := List.pairwise_cons.mp hs
      have hd' : ∀ t ∈ rs, 2^t ∣ N - 2^r := by
        intro t ht
        apply Nat.dvd_sub
        · exact hd t (by simp [ht])
        · exact Nat.pow_dvd_pow 2 (hrel.1 t ht)
      have hm' : N - 2^r ≤ mass rs := by simp only [mass] at hm; omega
      obtain ⟨p, s, hps, hp⟩ := ih (N - 2^r) hrel.2 hd' hm'
      exact ⟨r :: p, s, by simp [hps], by simp only [mass, hp]; omega⟩

/-- Every nonempty initial segment contains a high token if the suffix does. -/
theorem prefix_high (a : Nat) (p s : List Nat) (hp : p ≠ [])
    (hs : Desc (p ++ s)) (hh : 0 < high a s) : 0 < high a p := by
  cases p with
  | nil => contradiction
  | cons r rs =>
    have hrel := List.pairwise_cons.mp hs
    by_cases hr : a ≤ r
    · simp [high, hr]; omega
    · have hz' : high a s = 0 := (high_eq_zero_iff a s).mpr (by
        intro t ht
        have htr := hrel.1 t (by simp [ht])
        omega)
      omega

/-- Each rank consumes one high-token slot if it is at or above the threshold. -/
def charge (a r : Nat) : Nat := if a ≤ r then 1 else 0

def greedy (a : Nat) (W q : Nat) : List Nat → List Nat
  | [] => []
  | r :: rs =>
    if 2^r ≤ W ∧ charge a r ≤ q then
      r :: greedy a (W - 2^r) (q - charge a r) rs
    else greedy a W q rs

def admissible (a W q : Nat) (stock rem : List Nat) : Prop :=
  rem.Sublist stock ∧ mass rem = W ∧ high a rem ≤ q

/-- One step of replacing the beginning of a removal by a larger token.
    It preserves mass, weakly reduces the charge if a charge must be freed,
    and increases removed mass above every rank threshold. -/
theorem exchange (a W q r : Nat) (rs rem : List Nat)
    (hs : Desc (r :: rs)) (hf : admissible a W q rs rem)
    (hfit : 2^r ≤ W) (_hquota : charge a r ≤ q) :
    ∃ s : List Nat, admissible a (W - 2^r) (q - charge a r) rs s ∧
      ∀ t : Nat, tailMass t rem ≤ tailMass t (r :: s) := by
  obtain ⟨hsub, hmass, hhigh⟩ := hf
  have hrel := List.pairwise_cons.mp hs
  have hremDesc : Desc rem := hrel.2.sublist hsub
  have hbounded : ∀ t ∈ rem, t ≤ r := fun t ht => hrel.1 t (hsub.mem ht)
  obtain ⟨p, s, hps, hp⟩ := exact_prefix rem (2^r) hremDesc
      (fun t ht => Nat.pow_dvd_pow 2 (hbounded t ht)) (by omega)
  have hpsub : s.Sublist rem := by rw [hps]; exact List.sublist_append_right p s
  have hssub : s.Sublist rs := hpsub.trans hsub
  have hm : mass p + mass s = W := by rw [hps, mass_append] at hmass; exact hmass
  have hh : high a p + high a s ≤ q := by rw [hps, high_append] at hhigh; exact hhigh
  have hpnonempty : p ≠ [] := by
    intro he
    rw [he] at hp
    have hp' : 0 < 2^r := Nat.pow_pos (by decide)
    simp [mass] at hp
    omega
  have hq : high a s ≤ q - charge a r := by
    unfold charge at _hquota ⊢
    split
    · by_cases hz : high a s = 0
      · omega
      · have hh' : 0 < high a p := prefix_high a p s hpnonempty (by rw [← hps]; exact hremDesc) (by omega)
        omega
    · omega
  refine ⟨s, ⟨hssub, by omega, hq⟩, ?_⟩
  intro t
  rw [hps, tailMass_append]
  simp only [tailMass]
  split
  · have := tailMass_le_mass t p
    omega
  · rename_i hnot
    have hzero : tailMass t p = 0 := tailMass_zero_of_all_lt t p (by
      intro u hu
      have hmem : u ∈ rem := by rw [hps]; simp [hu]
      have := hbounded u hmem
      omega)
    omega

/-- Greedy succeeds whenever a quota-feasible removal exists, and maximizes
    every cumulative removed mass simultaneously, not just lexicographic rank.
    This theorem quantifies over arbitrary finite descending stocks. -/
theorem greedy_correct (a W q : Nat) (stock rem : List Nat)
    (hs : Desc stock) (hf : admissible a W q stock rem) :
    admissible a W q stock (greedy a W q stock) ∧
      ∀ t : Nat, tailMass t rem ≤ tailMass t (greedy a W q stock) := by
  induction stock generalizing W q rem with
  | nil =>
    obtain ⟨hsub, hm, hh⟩ := hf
    have hr : rem = [] := List.sublist_nil.mp hsub
    subst rem
    exact ⟨⟨hsub, hm, hh⟩, by intro t; exact Nat.le_refl _⟩
  | cons r rs ih =>
    have hrel := List.pairwise_cons.mp hs
    obtain ⟨hsub, hm, hh⟩ := hf
    by_cases htake : 2^r ≤ W ∧ charge a r ≤ q
    · have hex : ∃ s : List Nat,
          admissible a (W - 2^r) (q - charge a r) rs s ∧
          ∀ t : Nat, tailMass t rem ≤ tailMass t (r :: s) := by
        cases hsub with
        | cons _ hsub => exact exchange a W q r rs rem hs ⟨hsub, hm, hh⟩ htake.1 htake.2
        | cons_cons _ hsub =>
          refine ⟨_, ⟨hsub, ?_, ?_⟩, fun t => Nat.le_refl _⟩
          · simp only [mass] at hm; omega
          · simp only [high] at hh
            unfold charge at htake ⊢
            omega
      obtain ⟨s, hf', hdom⟩ := hex
      obtain ⟨⟨hsg, hmg, hhg⟩, hg⟩ := ih (W - 2^r) (q - charge a r) s hrel.2 hf'
      simp only [greedy, ite_eq_left htake]
      constructor
      · refine ⟨List.Sublist.cons_cons r hsg, ?_, ?_⟩
        · simp only [mass]; omega
        · simp only [high]
          unfold charge at hhg htake ⊢
          omega
      · intro t
        specialize hdom t
        specialize hg t
        simp only [tailMass] at hdom ⊢
        omega
    · have hsub' : rem.Sublist rs := by
        cases hsub with
        | cons _ hsub => exact hsub
        | cons_cons _ hsub =>
          exfalso
          apply htake
          simp only [mass] at hm
          simp only [high] at hh
          unfold charge
          exact ⟨by omega, by omega⟩
      obtain ⟨⟨hsg, hmg, hhg⟩, hg⟩ := ih W q rem hrel.2 ⟨hsub', hm, hh⟩
      simp only [greedy, ite_eq_right htake]
      exact ⟨⟨List.Sublist.cons r hsg, hmg, hhg⟩, hg⟩

/-- A labeled partition of a stock into removed and surviving token occurrences. -/
inductive Partition : List Nat → List Nat → List Nat → Prop
  | nil : Partition [] [] []
  | take {xs rs ss : List Nat} (r : Nat) : Partition xs rs ss → Partition (r::xs) (r::rs) ss
  | keep {xs rs ss : List Nat} (r : Nat) : Partition xs rs ss → Partition (r::xs) rs (r::ss)

theorem Partition.remSublist {stock rem surv : List Nat} (h : Partition stock rem surv) : rem.Sublist stock := by
  induction h with
  | nil => exact List.Sublist.slnil
  | take r _ ih => exact List.Sublist.cons_cons r ih
  | keep r _ ih => exact List.Sublist.cons r ih

theorem Partition.survSublist {stock rem surv : List Nat} (h : Partition stock rem surv) : surv.Sublist stock := by
  induction h with
  | nil => exact List.Sublist.slnil
  | take r _ ih => exact List.Sublist.cons r ih
  | keep r _ ih => exact List.Sublist.cons_cons r ih

theorem Partition.mass_eq {stock rem surv : List Nat} (h : Partition stock rem surv) :
    mass stock = mass rem + mass surv := by
  induction h with
  | nil => rfl
  | take r _ ih => simp only [mass]; omega
  | keep r _ ih => simp only [mass]; omega

theorem Partition.high_eq {stock rem surv : List Nat} (h : Partition stock rem surv) (a : Nat) :
    high a stock = high a rem + high a surv := by
  induction h with
  | nil => rfl
  | take r _ ih => simp only [high]; omega
  | keep r _ ih => simp only [high]; omega

theorem Partition.tail_eq {stock rem surv : List Nat} (h : Partition stock rem surv) (t : Nat) :
    tailMass t stock = tailMass t rem + tailMass t surv := by
  induction h with
  | nil => rfl
  | take r _ ih => simp only [tailMass]; omega
  | keep r _ ih => simp only [tailMass]; omega

/-- The survivor list produced by exactly the same greedy decisions. -/
def survivors (a : Nat) (W q : Nat) : List Nat → List Nat
  | [] => []
  | r :: rs =>
    if 2^r ≤ W ∧ charge a r ≤ q then
      survivors a (W - 2^r) (q - charge a r) rs
    else r :: survivors a W q rs

theorem greedy_partition (a W q : Nat) (stock : List Nat) :
    Partition stock (greedy a W q stock) (survivors a W q stock) := by
  induction stock generalizing W q with
  | nil => exact Partition.nil
  | cons r rs ih =>
    by_cases h : 2^r ≤ W ∧ charge a r ≤ q
    · simp [greedy, survivors, h]
      exact Partition.take r (ih _ _)
    · simp [greedy, survivors, h]
      exact Partition.keep r (ih _ _)

/-- The exact original reserve formulation. We do not silently truncate an
    impossible quota: m > high stock excludes every partition. -/
theorem impossible_reserve (a m : Nat) (stock : List Nat)
    (h : high a stock < m) :
    ¬ ∃ rem surv : List Nat, Partition stock rem surv ∧ m ≤ high a surv := by
  intro hf
  obtain ⟨rem, surv, hp, hq⟩ := hf
  have := hp.high_eq a
  omega

/-- Feasibility in terms of actual surviving tokens, and simultaneous residual
    upper-tail minimization (equivalently, low cumulative mass maximization). -/
theorem reserve_correct (a W m : Nat) (stock rem surv : List Nat)
    (hs : Desc stock) (hp : Partition stock rem surv)
    (hm : mass rem = W) (hq : m ≤ high a surv) :
    let q := high a stock - m
    let gr := greedy a W q stock
    let gs := survivors a W q stock
    Partition stock gr gs ∧ mass gr = W ∧ m ≤ high a gs ∧
      mass gs = mass surv ∧ ∀ t : Nat, tailMass t gs ≤ tailMass t surv := by
  dsimp
  have hhigh := hp.high_eq a
  have hf : admissible a W (high a stock - m) stock rem :=
    ⟨hp.remSublist, hm, by omega⟩
  obtain ⟨⟨_, hgrm, hgrh⟩, hd⟩ := greedy_correct a W (high a stock - m) stock rem hs hf
  have hgp := greedy_partition a W (high a stock - m) stock
  have hgh := hgp.high_eq a
  have hgm := hgp.mass_eq
  have hsm := hp.mass_eq
  refine ⟨hgp, hgrm, by omega, by omega, ?_⟩
  intro t
  have hgt := hgp.tail_eq t
  have hst := hp.tail_eq t
  have hdt := hd t
  omega

#print axioms exact_prefix
#print axioms prefix_high
#print axioms exchange
#print axioms greedy_correct
#print axioms greedy_partition
#print axioms impossible_reserve
#print axioms reserve_correct

end QuotaGreedy106
