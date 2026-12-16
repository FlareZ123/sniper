import OrdinaryPathExact9

/-! Exact finite proper path recurrence under coprime transitions.
All palettes of prime cardinality satisfy the sufficient arithmetic condition. -/
namespace ProperPathCoprime9
open P3Exact9
open OrdinaryPathExact9 (Rel Allowed initial advance CanWin WinsPath step density LiteralWins)

structure Label (q : Nat) where
  f : Fin q → Fin q
  inv : Fin q → Fin q
  left : ∀ x, inv (f x) = x
  right : ∀ x, f (inv x) = x

def idLabel (q : Nat) : Label q := ⟨id,id,fun _ => rfl,fun _ => rfl⟩

def Label.comp {q : Nat} (E P : Label q) : Label q :=
  ⟨fun x => E.f (P.f x), fun x => P.inv (E.inv x),
    fun x => by rw [E.left,P.left], fun x => by rw [P.right,E.right]⟩

def Label.symm {q : Nat} (P : Label q) : Label q := ⟨P.inv,P.f,P.right,P.left⟩

theorem Label.inj {q : Nat} (P : Label q) {x y : Fin q} (h : P.f x = P.f y) : x=y := by
  have hh := congrArg P.inv h
  simpa only [P.left] using hh

-- A negative multiplier. Its residue differences reverse orientation.
def negMul {q : Nat} (hq : 0<q) (k : Nat) (x : Fin q) : Fin q :=
  ⟨(q-x.val)*k % q,Nat.mod_lt _ hq⟩

theorem gap_of_addmod {q : Nat} (hq : 0<q) (x y : Fin q) (i : Nat)
    (hi : i<q) (h : (y.val+i)%q=x.val) : gap x y=i := by
  have hx := x.isLt
  have hy := y.isLt
  unfold gap
  by_cases hh : y.val+i<q
  · rw [Nat.mod_eq_of_lt hh] at h
    split <;> omega
  · have hh' : q≤y.val+i := by omega
    rw [Nat.mod_eq_sub_mod hh',Nat.mod_eq_of_lt (by omega)] at h
    split <;> omega

theorem gap_negMul {q : Nat} (hq : 0<q) (k : Nat) (x y : Fin q) :
    gap (negMul hq k x) (negMul hq k y) = gap y x*k % q := by
  apply gap_of_addmod hq _ _ _ (Nat.mod_lt _ hq)
  change ((q-y.val)*k%q+(gap y x*k%q))%q=(q-x.val)*k%q
  rw [←Nat.add_mod,←Nat.add_mul]
  have hx := x.isLt
  have hy := y.isLt
  unfold gap
  split
  · congr 2; omega
  · rw [show q-y.val+(q+y.val-x.val)=q+(q-x.val) by omega,Nat.add_mul]
    rw [Nat.add_mod]
    simp

theorem gap_zero_eq {q : Nat} (x y : Fin q) (h : gap x y=0) : x=y := by
  have hx := x.isLt
  have hy := y.isLt
  apply Fin.ext
  unfold gap at h
  split at h <;> omega

theorem gap_reverse {q : Nat} (x y : Fin q) (hne : x≠y) :
    gap x y+gap y x=q := by
  have hx := x.isLt
  have hy := y.isLt
  have hn : x.val≠y.val := fun h => hne (Fin.ext h)
  unfold gap
  split <;> split <;> omega

theorem negMul_inj {q : Nat} (hq : 0<q) (k : Nat) (hc : Nat.Coprime q k)
    {x y : Fin q} (h : negMul hq k x=negMul hq k y) : x=y := by
  have hh : gap (negMul hq k x) (negMul hq k y)=0 := by rw [h]; simp [gap]
  rw [gap_negMul] at hh
  have hd : q ∣ gap y x := hc.dvd_of_dvd_mul_right (Nat.dvd_iff_mod_eq_zero.mpr hh)
  have hz : gap y x=0 := by
    apply Classical.byContradiction
    intro hn
    have hl := Nat.le_of_dvd (show 0<gap y x by omega) hd
    exact (Nat.not_le_of_gt (gap_lt y x)) hl
  exact (gap_zero_eq y x hz).symm

theorem negMul_surj {q : Nat} (hq : 0<q) (k : Nat) (hc : Nat.Coprime q k)
    (y : Fin q) : ∃ x, negMul hq k x=y := by
  let L := (List.finRange q).map (negMul hq k)
  have hn : L.Nodup := by
    dsimp [L]
    rw [List.Nodup,List.pairwise_map]
    exact List.Pairwise.imp (fun h he => h (negMul_inj hq k hc he)) (List.nodup_finRange _)
  have hl : L.length=q := by simp [L]
  apply Classical.byContradiction
  intro h
  have hm : y∉L := fun hy => by
    obtain ⟨x,_,hx⟩ := List.mem_map.mp hy
    exact h ⟨x,hx⟩
  have hs : L ⊆ (List.finRange q).erase y := by
    intro x hx
    exact (List.mem_erase_of_ne (show x≠y from fun he => hm (he ▸ hx))).mpr (List.mem_finRange x)
  have hb := hn.length_le_of_subset hs
  rw [hl,List.length_erase_of_mem (List.mem_finRange y),List.length_finRange] at hb
  omega

noncomputable def multiplier {q : Nat} (hq : 0<q) (k : Nat) (hc : Nat.Coprime q k) : Label q :=
  ⟨negMul hq k, fun y => Classical.choose (negMul_surj hq k hc y),
    fun x => negMul_inj hq k hc (Classical.choose_spec (negMul_surj hq k hc (negMul hq k x))),
    fun y => Classical.choose_spec (negMul_surj hq k hc y)⟩

theorem bit_high {q k j : Nat} (hq : 0<q) (hk : k≤q) :
    bit q k j=1 ↔ q≤j*k%q+k := by
  have hm := Nat.mod_add_div (j*k) q
  have hl := Nat.mod_lt (j*k) hq
  have he : (j+1)*k=(j*k%q+k)+q*(j*k/q) := by rw [Nat.add_mul,Nat.one_mul]; omega
  unfold bit
  rw [he,Nat.add_mul_div_left _ _ hq,Nat.add_sub_cancel]
  constructor
  · intro h
    have h' := (Nat.le_div_iff_mul_le hq).mp (show 1≤(j*k%q+k)/q by omega)
    simpa using h'
  · intro h
    have h' := (Nat.le_div_iff_mul_le hq).mpr (show 1*q≤j*k%q+k by simpa using h)
    have h'' : (j*k%q+k)/q<2 := (Nat.div_lt_iff_lt_mul hq).mpr (by omega)
    omega

-- All states are nonzero-difference intervals in an edge-specific labeling.
def iRel {q : Nat} (P : Label q) (r : Nat) : Rel q :=
  fun x y => 0<gap (P.f x) (P.f y) ∧ gap (P.f x) (P.f y)≤r

def cutP (q r a : Nat) : Nat := if r=0 then q-1 else min (q-1) (q*a/r)

theorem cutP_le (q r a : Nat) : cutP q r a≤q-1 := by
  unfold cutP
  split
  · exact Nat.le_refl _
  · exact Nat.min_le_left _ _

theorem cutP_budget (q r a : Nat) : r*cutP q r a≤q*a := by
  unfold cutP
  split
  · rename_i h; simp [h]
  · have hh := Nat.mul_le_mul_left r (Nat.min_le_right (q-1) (q*a/r))
    exact Nat.le_trans hh (by rw [Nat.mul_comm]; exact Nat.div_mul_le_self _ _)

theorem cutP_step (q r a : Nat) : q-1-cutP q r a = step q true r a := by
  unfold cutP step OrdinaryPathExact9.base
  split <;> simp_all <;> omega

-- A mechanical-word filtering list in any label order.
noncomputable def wordList {q : Nat} (hq : 0<q) (P : Label q) (r d : Nat)
    (x z : Fin q) : List (Fin q) :=
  (middle hq r d (P.f x) (P.f z)).map P.inv

theorem wordList_cap {q : Nat} (hq : 0<q) (P : Label q) (r d a : Nat)
    (hd : d≤q) (h : r*d≤q*a) (x z : Fin q) : (wordList hq P r d x z).length≤a := by
  rw [wordList,List.length_map]
  exact middle_cap hq hd h _ _

theorem wordList_hit {q : Nat} (hq : 0<q) (P : Label q) (r d : Nat) (x y z : Fin q)
    (hi : iRel P r x y) (hb : bit q d (gap (P.f z) (P.f y))=1) :
    y∈wordList hq P r d x z := by
  apply List.mem_map.mpr
  refine ⟨P.f y,?_,P.left y⟩
  apply List.mem_map.mpr
  refine ⟨gap (P.f x) (P.f y),?_,back_gap hq _ _⟩
  apply List.mem_filter.mpr
  constructor
  · unfold iRel at hi
    exact List.mem_range'.mpr ⟨gap (P.f x) (P.f y)-1,by omega,by omega⟩
  · rw [bit_gap_cycle hq d _ _ _,hb]
    decide

-- If d is a unit, filter the old interval. The next interval has the
-- negative-d multiple of the old edge labeling.
theorem forward_transition {q : Nat} (hq : 0<q) (P : Label q) (r d a : Nat)
    (hd : d≤q-1) (hc : Nat.Coprime q d) (hb : r*d≤q*a) :
    ∃ (Q : Label q) (M : Mid q), (∀ x z, (M x z).length≤a) ∧
      ∀ x y z, iRel P r x y → y≠z → ¬iRel Q (q-1-d) y z → y∈M x z := by
  let Q := (multiplier hq d hc).comp P
  refine ⟨Q,wordList hq P r d,fun x z => wordList_cap hq P r d a (by omega) hb x z,?_⟩
  intro x y z hi hn hout
  apply wordList_hit hq P r d x y z hi
  have hpos := gap_pos (Q.f y) (Q.f z) (fun h => hn (Q.inj h))
  have hg : q≤gap (Q.f y) (Q.f z)+d := by
    unfold iRel at hout
    omega
  have hh : gap (Q.f y) (Q.f z)=gap (P.f z) (P.f y)*d%q :=
    gap_negMul hq d _ _
  rw [hh] at hg
  exact (bit_high hq (by omega)).mpr hg

-- If r is a unit, filter the blocked interval in the new edge labeling.
-- The old labeling is its negative-r multiple.
theorem backward_transition {q : Nat} (hq : 0<q) (P : Label q) (r d a : Nat)
    (hr : r≤q-1) (hd : d≤q-1) (hc : Nat.Coprime q r) (hb : r*d≤q*a) :
    ∃ (Q : Label q) (M : Mid q), (∀ x z, (M x z).length≤a) ∧
      ∀ x y z, iRel P r x y → y≠z → ¬iRel Q (q-1-d) y z → y∈M x z := by
  let E := multiplier hq r hc
  let Q := E.symm.comp P
  refine ⟨Q,fun x z => wordList hq Q d r z x,fun x z => wordList_cap hq Q d r a (by omega)
    (by simpa [Nat.mul_comm] using hb) z x,?_⟩
  intro x y z hi hn hout
  have hne : Q.f y≠Q.f z := fun h => hn (Q.inj h)
  have hpos := gap_pos (Q.f y) (Q.f z) hne
  have hrev := gap_reverse (Q.f y) (Q.f z) hne
  have hh : iRel Q d z y := by
    unfold iRel at hout ⊢
    have hpos' := gap_pos (Q.f z) (Q.f y) (Ne.symm hne)
    omega
  apply wordList_hit hq Q d r z y x hh
  have hEq (u : Fin q) : E.f (Q.f u)=P.f u := E.right (P.f u)
  have hxy : P.f x≠P.f y := by
    intro he
    unfold iRel at hi
    rw [he] at hi
    simp [gap] at hi
  have hrev' := gap_reverse (P.f x) (P.f y) hxy
  have hg : q≤gap (P.f y) (P.f x)+r := by unfold iRel at hi; omega
  have hh' : gap (P.f y) (P.f x)=gap (Q.f x) (Q.f y)*r%q := by
    rw [←hEq x,←hEq y]
    exact gap_negMul hq r _ _
  rw [hh'] at hg
  exact (bit_high hq (by omega)).mpr hg

-- Degenerate empty or full transition; otherwise at least one unit suffices.
def GoodStep (q r a : Nat) : Prop :=
  r=0 ∨ cutP q r a=0 ∨ Nat.Coprime q r ∨ Nat.Coprime q (cutP q r a)

theorem transition {q : Nat} (hq : 0<q) (P : Label q) (r a : Nat) (hr : r≤q-1)
    (hg : GoodStep q r a) :
    ∃ (Q : Label q) (M : Mid q), (∀ x z, (M x z).length≤a) ∧
      ∀ x y z, iRel P r x y → y≠z → ¬iRel Q (step q true r a) y z → y∈M x z := by
  rw [←cutP_step]
  rcases hg with h0|hd|hc|hc
  · refine ⟨P,fun _ _ => [],by simp,?_⟩
    intro x y z hi _ _
    unfold iRel at hi
    omega
  · refine ⟨P,fun _ _ => [],by simp,?_⟩
    intro x y z _ hn hout
    have hp := gap_pos (P.f y) (P.f z) (fun h => hn (P.inj h))
    have hl := gap_lt (P.f y) (P.f z)
    unfold iRel at hout
    omega
  · exact backward_transition hq P r (cutP q r a) a hr (cutP_le _ _ _) hc (cutP_budget _ _ _)
  · exact forward_transition hq P r (cutP q r a) a (cutP_le _ _ _) hc (cutP_budget _ _ _)

def GoodChain (q : Nat) : Nat → List Nat → Prop
  | _, [] => True
  | r, a::as => GoodStep q r a ∧ GoodChain q (step q true r a) as

noncomputable def lastRule {q : Nat} (hq : 0<q) (P : Label q) (r : Nat) (x : Fin q) : List (Fin q) :=
  ((List.range' 1 r).map (back hq (P.f x))).map P.inv

theorem last_hit {q : Nat} (hq : 0<q) (P : Label q) (r : Nat) (x y : Fin q)
    (h : iRel P r x y) : y∈lastRule hq P r x := by
  apply List.mem_map.mpr
  refine ⟨P.f y,?_,P.left y⟩
  apply List.mem_map.mpr
  refine ⟨gap (P.f x) (P.f y),?_,back_gap hq _ _⟩
  unfold iRel at h
  exact List.mem_range'.mpr ⟨gap (P.f x) (P.f y)-1,by omega,by omega⟩

theorem sufficient_from {q b : Nat} (hq : 0<q) (as : List Nat) (r : Nat)
    (hr : r≤q-1) (P : Label q) (R : Rel q) (hR : ∀ x y, R x y → iRel P r x y)
    (hg : GoodChain q r as) (hb : as.foldl (step q true) r≤b) : CanWin true R as b := by
  induction as generalizing r P R with
  | nil =>
    refine ⟨lastRule hq P r,fun x => ?_,fun x y h => last_hit hq P r x y (hR x y h)⟩
    simpa [lastRule] using hb
  | cons a as ih =>
    obtain ⟨Q,M,hm,hstep⟩ := transition hq P r a hr hg.1
    refine ⟨M,hm,?_⟩
    apply ih (step q true r a) (by rw [←cutP_step]; omega) Q (advance true R M)
    · intro y z h
      obtain ⟨ha,x,hx,hy⟩ := h
      have hn : y≠z := by simpa [Allowed] using ha
      apply Classical.byContradiction
      intro hn'
      exact hy (hstep x y z (hR x y hx) hn hn')
    · exact hg.2
    · exact hb

theorem sufficient {q a b : Nat} (hq : 0<q) (as : List Nat)
    (hg : GoodChain q (q-1-a) as) (hb : density q true a as≤b) : WinsPath q true a as b := by
  refine ⟨left hq (q-1-a),left_cap hq,?_⟩
  apply sufficient_from hq as (q-1-a) (by omega) (idLabel q) (initial true (left hq (q-1-a)))
  · intro x y h
    have hn : x≠y := by simpa [Allowed] using h.1
    exact ⟨gap_pos x y hn,left_miss hq x y hn h.2⟩
  · exact hg
  · exact hb

-- Prime cardinality (defined by the usual positive-divisor characterization).
def PrimePalette (q : Nat) : Prop := 1<q ∧ ∀ d, d∣q → d=1 ∨ d=q

theorem prime_unit {q : Nat} (hp : PrimePalette q) {r : Nat} (hr : 0<r) (hq : r<q) :
    Nat.Coprime q r := by
  have hd := hp.2 (q.gcd r) (Nat.gcd_dvd_left q r)
  rcases hd with h|h
  · exact h
  · have hm := Nat.gcd_dvd_right q r
    rw [h] at hm
    exact False.elim ((Nat.not_le_of_gt hq) (Nat.le_of_dvd hr hm))

theorem prime_chain {q : Nat} (hp : PrimePalette q) (as : List Nat) (r : Nat) (hr : r≤q-1) :
    GoodChain q r as := by
  induction as generalizing r with
  | nil => trivial
  | cons a as ih =>
    constructor
    · by_cases h : r=0
      · exact Or.inl h
      · have hq := hp.1
        exact Or.inr (Or.inr (Or.inl (prime_unit hp (by omega) (by omega))))
    · exact ih _ (by rw [←cutP_step]; omega)

theorem coprime_exact {q a b : Nat} (hq : 0<q) (as : List Nat)
    (hg : GoodChain q (q-1-a) as) : LiteralWins q true a as b ↔ density q true a as≤b :=
  ⟨OrdinaryPathExact9.literal_proper_necessary hq as,
    fun h => (OrdinaryPathExact9.wins_literal true as).mp (sufficient hq as hg h)⟩

theorem prime_exact {q a b : Nat} (hp : PrimePalette q) (as : List Nat) :
    LiteralWins q true a as b ↔ density q true a as≤b := by
  have hq := hp.1
  exact coprime_exact (by omega) as (prime_chain hp as _ (by omega))

#print axioms gap_negMul
#print axioms negMul_surj
#print axioms forward_transition
#print axioms backward_transition
#print axioms coprime_exact
#print axioms prime_exact
end ProperPathCoprime9
