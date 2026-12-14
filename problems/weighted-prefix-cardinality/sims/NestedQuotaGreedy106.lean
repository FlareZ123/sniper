import DyadicRefinement106

set_option autoImplicit false
set_option warningAsError true

namespace QuotaGreedy106

/-- Each pair (a,q) is an upper bound q on the number of removed tokens
    whose rank is at least a. No ordering or distinctness of the thresholds
    is required, and the empty family is allowed. -/
abbrev Caps := List (Nat × Nat)

def capsOK (caps : Caps) (rem : List Nat) : Prop :=
  ∀ c ∈ caps, high c.1 rem ≤ c.2

def canTake (caps : Caps) (r : Nat) : Bool :=
  caps.all fun c => decide (charge c.1 r ≤ c.2)

def decCaps (caps : Caps) (r : Nat) : Caps :=
  caps.map fun c => (c.1, c.2 - charge c.1 r)

theorem canTake_iff (caps : Caps) (r : Nat) : canTake caps r = true ↔
    ∀ c ∈ caps, charge c.1 r ≤ c.2 := by
  simp [canTake, List.all_eq_true]

theorem caps_cons_iff (caps : Caps) (r : Nat) (rs : List Nat) :
    capsOK caps (r :: rs) ↔ canTake caps r = true ∧ capsOK (decCaps caps r) rs := by
  constructor
  · intro h
    have hc : ∀ c ∈ caps, charge c.1 r ≤ c.2 := by
      intro c hm
      have hh := h c hm
      simp only [high] at hh
      unfold charge

      omega
    refine ⟨(canTake_iff caps r).mpr hc, ?_⟩
    intro c hm
    obtain ⟨d, hd, he⟩ := List.mem_map.mp hm
    subst c
    have hh := h d hd
    simp only [high] at hh
    dsimp
    unfold charge
    omega
  · rintro ⟨hc, h⟩ c hm
    have hh := (canTake_iff caps r).mp hc c hm
    have hd := h (c.1, c.2 - charge c.1 r) (List.mem_map.mpr ⟨c, hm, rfl⟩)
    simp only [high]
    dsimp at hd
    unfold charge at hh hd
    omega

def greedyMulti (caps : Caps) (W : Nat) : List Nat → List Nat
  | [] => []
  | r :: rs =>
    if 2^r ≤ W ∧ canTake caps r = true then
      r :: greedyMulti (decCaps caps r) (W - 2^r) rs
    else greedyMulti caps W rs

def survivorsMulti (caps : Caps) (W : Nat) : List Nat → List Nat
  | [] => []
  | r :: rs =>
    if 2^r ≤ W ∧ canTake caps r = true then
      survivorsMulti (decCaps caps r) (W - 2^r) rs
    else r :: survivorsMulti caps W rs

def admissibleMulti (caps : Caps) (W : Nat) (stock rem : List Nat) : Prop :=
  rem.Sublist stock ∧ mass rem = W ∧ capsOK caps rem

/-- One and the same descending prefix repairs every threshold cap. -/
theorem exchange_multi (caps : Caps) (W r : Nat) (rs rem : List Nat)
    (hs : Desc (r :: rs)) (hf : admissibleMulti caps W rs rem)
    (hfit : 2^r ≤ W) (hquota : canTake caps r = true) :
    ∃ s : List Nat, admissibleMulti (decCaps caps r) (W - 2^r) rs s ∧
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
  have hpnonempty : p ≠ [] := by
    intro he
    rw [he] at hp
    have hp' : 0 < 2^r := Nat.pow_pos (by decide)
    simp [mass] at hp
    omega
  have hq : capsOK (decCaps caps r) s := by
    intro c hc
    obtain ⟨d, hd, he⟩ := List.mem_map.mp hc
    subst c
    have hcap := (canTake_iff caps r).mp hquota d hd
    have hh := hhigh d hd
    rw [hps, high_append] at hh
    dsimp
    unfold charge at hcap ⊢
    split
    · by_cases hz : high d.1 s = 0
      · omega
      · have hh' : 0 < high d.1 p := prefix_high d.1 p s hpnonempty
            (by rw [← hps]; exact hremDesc) (by omega)
        omega
    · omega
  refine ⟨s, ⟨hssub, by omega, hq⟩, ?_⟩
  intro t
  rw [hps, tailMass_append]
  simp only [tailMass]
  split
  · have := tailMass_le_mass t p
    omega
  · have hz : tailMass t p = 0 := tailMass_zero_of_all_lt t p (by
      intro u hu
      have hmem : u ∈ rem := by rw [hps]; simp [hu]
      have := hbounded u hmem
      omega)
    omega

theorem greedyMulti_correct (caps : Caps) (W : Nat) (stock rem : List Nat)
    (hs : Desc stock) (hf : admissibleMulti caps W stock rem) :
    admissibleMulti caps W stock (greedyMulti caps W stock) ∧
      ∀ t : Nat, tailMass t rem ≤ tailMass t (greedyMulti caps W stock) := by
  induction stock generalizing W caps rem with
  | nil =>
    obtain ⟨hsub, hm, hh⟩ := hf
    have hr : rem = [] := List.sublist_nil.mp hsub
    subst rem
    exact ⟨⟨hsub, hm, hh⟩, by intro t; exact Nat.le_refl _⟩
  | cons r rs ih =>
    have hrel := List.pairwise_cons.mp hs
    obtain ⟨hsub, hm, hh⟩ := hf
    by_cases htake : 2^r ≤ W ∧ canTake caps r = true
    · have hex : ∃ s : List Nat,
          admissibleMulti (decCaps caps r) (W - 2^r) rs s ∧
          ∀ t : Nat, tailMass t rem ≤ tailMass t (r :: s) := by
        cases hsub with
        | cons _ hsub => exact exchange_multi caps W r rs rem hs ⟨hsub, hm, hh⟩ htake.1 htake.2
        | cons_cons _ hsub =>
          refine ⟨_, ⟨hsub, ?_, ((caps_cons_iff caps r _).mp hh).2⟩, fun t => Nat.le_refl _⟩
          simp only [mass] at hm
          omega
      obtain ⟨s, hf', hdom⟩ := hex
      obtain ⟨⟨hsg, hmg, hhg⟩, hg⟩ := ih (decCaps caps r) (W - 2^r) s hrel.2 hf'
      simp only [greedyMulti, ite_eq_left htake]
      constructor
      · exact ⟨List.Sublist.cons_cons r hsg, by simp only [mass]; omega,
            (caps_cons_iff caps r _).mpr ⟨htake.2, hhg⟩⟩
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
          exact ⟨by omega, ((caps_cons_iff caps r _).mp hh).1⟩
      obtain ⟨⟨hsg, hmg, hhg⟩, hg⟩ := ih caps W rem hrel.2 ⟨hsub', hm, hh⟩
      simp only [greedyMulti, ite_eq_right htake]
      exact ⟨⟨List.Sublist.cons r hsg, hmg, hhg⟩, hg⟩

theorem greedyMulti_partition (caps : Caps) (W : Nat) (stock : List Nat) :
    Partition stock (greedyMulti caps W stock) (survivorsMulti caps W stock) := by
  induction stock generalizing W caps with
  | nil => exact Partition.nil
  | cons r rs ih =>
    by_cases h : 2^r ≤ W ∧ canTake caps r = true
    · simp [greedyMulti, survivorsMulti, h]
      exact Partition.take r (ih _ _)
    · simp [greedyMulti, survivorsMulti, h]
      exact Partition.keep r (ih _ _)

theorem greedyMulti_budget_caps (caps : Caps) (W : Nat) (stock : List Nat) :
    mass (greedyMulti caps W stock) ≤ W ∧ capsOK caps (greedyMulti caps W stock) := by
  induction stock generalizing W caps with
  | nil => simp [greedyMulti, mass, high, capsOK]
  | cons r rs ih =>
    by_cases h : 2^r ≤ W ∧ canTake caps r = true
    · simp only [greedyMulti, ite_eq_left h]
      obtain ⟨hm, hq⟩ := ih (decCaps caps r) (W - 2^r)
      exact ⟨by simp only [mass]; omega, (caps_cons_iff caps r _).mpr ⟨h.2, hq⟩⟩
    · simp only [greedyMulti, ite_eq_right h]
      exact ih caps W

/-- The actual input reserve pairs (a,m) specify lower bounds on survivors. -/
def reservesOK (reserves : Caps) (surv : List Nat) : Prop :=
  ∀ c ∈ reserves, c.2 ≤ high c.1 surv

def capsOf (reserves : Caps) (stock : List Nat) : Caps :=
  reserves.map fun c => (c.1, high c.1 stock - c.2)

def reservesFit (reserves : Caps) (stock : List Nat) : Bool :=
  reserves.all fun c => decide (c.2 ≤ high c.1 stock)

theorem reservesFit_iff (reserves : Caps) (stock : List Nat) : reservesFit reserves stock = true ↔
    ∀ c ∈ reserves, c.2 ≤ high c.1 stock := by
  simp [reservesFit, List.all_eq_true]

theorem reserves_caps (reserves : Caps) (stock rem surv : List Nat) (hp : Partition stock rem surv) :
    reservesOK reserves surv ↔ reservesFit reserves stock = true ∧ capsOK (capsOf reserves stock) rem := by
  constructor
  · intro h
    constructor
    · apply (reservesFit_iff reserves stock).mpr
      intro c hc
      have hh := h c hc
      have he := hp.high_eq c.1
      omega
    · intro c hc
      obtain ⟨d, hd, he⟩ := List.mem_map.mp hc
      subst c
      have hh := h d hd
      have htot := hp.high_eq d.1
      dsimp
      omega
  · rintro ⟨hfit, hcap⟩ c hc
    have hf := (reservesFit_iff reserves stock).mp hfit c hc
    have hh := hcap (c.1, high c.1 stock - c.2) (List.mem_map.mpr ⟨c, hc, rfl⟩)
    have htot := hp.high_eq c.1
    dsimp at hh
    omega

def solveMultiReserve (reserves : Caps) (W : Nat) (stock : List Nat) : Option (List Nat × List Nat) :=
  let xs := sortDesc stock
  if reservesFit reserves xs then
    let caps := capsOf reserves xs
    let gr := greedyMulti caps W xs
    let gs := survivorsMulti caps W xs
    if mass gr = W then some (gr, gs) else none
  else none

theorem solveMultiReserve_complete (reserves : Caps) (W : Nat) (stock rem surv : List Nat)
    (hp : stock.Perm (rem ++ surv)) (hm : mass rem = W) (hq : reservesOK reserves surv) :
    ∃ gr gs : List Nat, solveMultiReserve reserves W stock = some (gr, gs) ∧
      stock.Perm (gr ++ gs) ∧ mass gr = W ∧ reservesOK reserves gs ∧ RefinesHist gs surv := by
  let xs := sortDesc stock
  have hxs : xs.Perm stock := sortDesc_perm stock
  obtain ⟨r, s, hpart, hr, hs⟩ := partition_of_perm xs rem surv (hxs.trans hp)
  have hm' : mass r = W := (mass_perm hr).trans hm
  have hq' : reservesOK reserves s := by
    intro c hc
    rw [high_perm c.1 hs]
    exact hq c hc
  obtain ⟨hfit, hcap⟩ := (reserves_caps reserves xs r s hpart).mp hq'
  let caps := capsOf reserves xs
  let gr := greedyMulti caps W xs
  let gs := survivorsMulti caps W xs
  have hresult : admissibleMulti caps W xs gr ∧ ∀ t : Nat, tailMass t r ≤ tailMass t gr :=
    greedyMulti_correct caps W xs r (sortDesc_desc stock) ⟨hpart.remSublist, hm', hcap⟩
  obtain ⟨⟨_, hgm, hgq⟩, hd⟩ := hresult
  have hgpart : Partition xs gr gs := greedyMulti_partition caps W xs
  have hsolve : solveMultiReserve reserves W stock = some (gr, gs) := by
    unfold solveMultiReserve
    change (if reservesFit reserves xs then if mass gr = W then some (gr, gs) else none else none) = some (gr, gs)
    simp [hfit, hgm]
  refine ⟨gr, gs, hsolve, hxs.symm.trans hgpart.perm, hgm,
    (reserves_caps reserves xs gr gs hgpart).mpr ⟨hfit, hgq⟩, ?_⟩
  have hmass : mass gs = mass surv := by
    have he := hgpart.mass_eq
    have he' := hpart.mass_eq
    have hss := mass_perm hs
    omega
  refine (refines_iff_cumulative gs surv).mpr ⟨hmass, ?_⟩
  intro t
  have he := hgpart.tail_eq t
  have he' := hpart.tail_eq t
  have hdt := hd t
  have ht := tailMass_perm t hs
  have h1 := mass_low_tail t gs
  have h2 := mass_low_tail t surv
  omega

theorem solveMultiReserve_sound (reserves : Caps) (W : Nat) (stock gr gs : List Nat)
    (h : solveMultiReserve reserves W stock = some (gr, gs)) :
    stock.Perm (gr ++ gs) ∧ mass gr = W ∧ reservesOK reserves gs := by
  unfold solveMultiReserve at h
  dsimp at h
  split at h
  · rename_i hfit
    split at h
    · rename_i hmass
      simp only [Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨he1, he2⟩ := h
      subst gr gs
      have hp := greedyMulti_partition (capsOf reserves (sortDesc stock)) W (sortDesc stock)
      have hcap := (greedyMulti_budget_caps (capsOf reserves (sortDesc stock)) W (sortDesc stock)).2
      exact ⟨(sortDesc_perm stock).symm.trans hp.perm, hmass,
        (reserves_caps reserves _ _ _ hp).mpr ⟨hfit, hcap⟩⟩
    · contradiction
  · contradiction

theorem solveMultiReserve_feasible_iff (reserves : Caps) (W : Nat) (stock : List Nat) :
    (∃ gr gs : List Nat, solveMultiReserve reserves W stock = some (gr, gs)) ↔
      ∃ rem surv : List Nat, stock.Perm (rem ++ surv) ∧ mass rem = W ∧ reservesOK reserves surv := by
  constructor
  · rintro ⟨gr, gs, h⟩
    exact ⟨gr, gs, solveMultiReserve_sound reserves W stock gr gs h⟩
  · rintro ⟨rem, surv, hp, hm, hq⟩
    obtain ⟨gr, gs, h, _⟩ := solveMultiReserve_complete reserves W stock rem surv hp hm hq
    exact ⟨gr, gs, h⟩

/-- The budget-inequality version proves the high-phase assertion too: the
    greedy removal simultaneously maximizes every upper-tail mass among all
    removals with mass at most W and the given nested caps. -/
theorem greedyMulti_max (caps : Caps) (W : Nat) (stock rem : List Nat)
    (hs : Desc stock) (hsub : rem.Sublist stock) (hm : mass rem ≤ W)
    (hh : capsOK caps rem) :
    ∀ t : Nat, tailMass t rem ≤ tailMass t (greedyMulti caps W stock) := by
  induction stock generalizing W caps rem with
  | nil =>
    have hr : rem = [] := List.sublist_nil.mp hsub
    subst rem
    intro t
    exact Nat.le_refl _
  | cons r rs ih =>
    have hrel := List.pairwise_cons.mp hs
    by_cases htake : 2^r ≤ W ∧ canTake caps r = true
    · have hex : ∃ s : List Nat, s.Sublist rs ∧ mass s ≤ W - 2^r ∧
          capsOK (decCaps caps r) s ∧ ∀ t : Nat, tailMass t rem ≤ tailMass t (r :: s) := by
        cases hsub with
        | cons _ hsub =>
          by_cases hfit : 2^r ≤ mass rem
          · obtain ⟨s, ⟨hsu, hma, hca⟩, hdom⟩ := exchange_multi caps (mass rem) r rs rem hs
                ⟨hsub, rfl, hh⟩ hfit htake.2
            exact ⟨s, hsu, by omega, hca, hdom⟩
          · refine ⟨[], List.nil_sublist _, by simp [mass], ?_, ?_⟩
            · simp [capsOK, high]
            · intro t
              simp only [tailMass]
              split
              · have := tailMass_le_mass t rem
                omega
              · have hz := tailMass_zero_of_all_lt t rem (by
                  intro u hu
                  have := hrel.1 u (hsub.mem hu)
                  omega)
                rw [hz]
                exact Nat.zero_le _
        | cons_cons _ hsub =>
          exact ⟨_, hsub, by simp only [mass] at hm; omega,
            ((caps_cons_iff caps r _).mp hh).2, fun t => Nat.le_refl _⟩
      obtain ⟨s, hsu, hma, hca, hdom⟩ := hex
      have hg := ih (decCaps caps r) (W - 2^r) s hrel.2 hsu hma hca
      intro t
      specialize hg t
      specialize hdom t
      simp only [greedyMulti, ite_eq_left htake, tailMass] at hdom ⊢
      omega
    · have hsub' : rem.Sublist rs := by
        cases hsub with
        | cons _ hsub => exact hsub
        | cons_cons _ hsub =>
          exfalso
          apply htake
          simp only [mass] at hm
          exact ⟨by omega, ((caps_cons_iff caps r _).mp hh).1⟩
      simp only [greedyMulti, ite_eq_right htake]
      exact ih caps W rem hrel.2 hsub' hm hh

#print axioms exchange_multi
#print axioms greedyMulti_correct
#print axioms solveMultiReserve_complete
#print axioms solveMultiReserve_sound
#print axioms solveMultiReserve_feasible_iff
#print axioms greedyMulti_max

end QuotaGreedy106
