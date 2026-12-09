import Std

/-! Abstract finite-dimensional subspace geometry, with q-matroid rank axioms.
    No common-extension, closure, quotient-rank, or Rado conclusion is assumed.
    The geometry axioms are ordinary vector-space facts; see the companion review
    for their interpretation on the actual subspace lattice of F_q^n. -/
namespace QRado55

structure Geometry (V S : Type) where
  mem : S → V → Prop
  add : V → V → V
  bot : S
  top : S
  join : S → S → S
  meet : S → S → S
  line : V → S
  dim : S → Nat
  top_mem : ∀ v, mem top v
  bot_le : ∀ X v, mem bot v → mem X v
  dim_bot : dim bot = 0
  join_left : ∀ X Y v, mem X v → mem (join X Y) v
  join_right : ∀ X Y v, mem Y v → mem (join X Y) v
  join_least : ∀ X Y Z, (∀ v, mem X v → mem Z v) →
    (∀ v, mem Y v → mem Z v) → ∀ v, mem (join X Y) v → mem Z v
  meet_mem : ∀ X Y v, mem (meet X Y) v ↔ mem X v ∧ mem Y v
  dim_mono : ∀ X Y, (∀ v, mem X v → mem Y v) → dim X ≤ dim Y
  dim_strict : ∀ X Y, (∀ v, mem X v → mem Y v) →
    (∃ v, mem Y v ∧ ¬ mem X v) → dim X < dim Y
  dim_modular : ∀ X Y, dim (join X Y) + dim (meet X Y) = dim X + dim Y
  line_mem : ∀ v, mem (line v) v
  dim_line : ∀ v, dim (line v) ≤ 1
  dim_adjoin : ∀ X v, ¬ mem X v → dim (join X (line v)) = dim X + 1
  cancel_left : ∀ X u v, mem X v → mem X (add u v) → mem X u
  cancel_right : ∀ X u v, mem X u → mem X (add u v) → mem X v

variable {V S : Type}

def Inc (g : Geometry V S) (X Y : S) : Prop := ∀ v, g.mem X v → g.mem Y v

theorem inc_refl (g : Geometry V S) (X : S) : Inc g X X := fun _ h => h

theorem inc_trans (g : Geometry V S) {X Y Z : S}
    (hxy : Inc g X Y) (hyz : Inc g Y Z) : Inc g X Z := fun v h => hyz v (hxy v h)

theorem le_top (g : Geometry V S) (X : S) : Inc g X g.top := fun v _ => g.top_mem v

theorem meet_left (g : Geometry V S) (X Y : S) : Inc g (g.meet X Y) X :=
  fun v h => ((g.meet_mem X Y v).mp h).1

theorem meet_right (g : Geometry V S) (X Y : S) : Inc g (g.meet X Y) Y :=
  fun v h => ((g.meet_mem X Y v).mp h).2

theorem le_meet (g : Geometry V S) {X Y Z : S}
    (hxy : Inc g X Y) (hxz : Inc g X Z) : Inc g X (g.meet Y Z) :=
  fun v h => (g.meet_mem Y Z v).mpr ⟨hxy v h, hxz v h⟩

structure Rank (g : Geometry V S) where
  r : S → Nat
  bound : ∀ X, r X ≤ g.dim X
  mono : ∀ X Y, Inc g X Y → r X ≤ r Y
  submod : ∀ X Y, r (g.join X Y) + r (g.meet X Y) ≤ r X + r Y

def Indep {g : Geometry V S} (r : Rank g) (X : S) : Prop := r.r X = g.dim X

def Basis {g : Geometry V S} (r : Rank g) (X : S) : Prop := Indep r X ∧ g.dim X = r.r g.top

theorem max_nat_witness {A : Type} (P : A → Prop) (f : A → Nat) (b : Nat)
    (hb : ∀ a, P a → f a ≤ b) (h : ∃ a, P a) :
    ∃ a, P a ∧ ∀ a', P a' → f a' ≤ f a := by
  induction b with
  | zero =>
    obtain ⟨a, ha⟩ := h
    exact ⟨a, ha, fun a' ha' => Nat.le_trans (hb a' ha') (Nat.zero_le _)⟩
  | succ b ih =>
    by_cases hEq : ∃ a, P a ∧ f a = b+1
    · obtain ⟨a, ha, hfa⟩ := hEq
      exact ⟨a, ha, fun a' ha' => by rw [hfa]; exact hb a' ha'⟩
    · apply ih
      intro a ha
      have hh := hb a ha
      have hn : f a ≠ b+1 := fun e => hEq ⟨a, ha, e⟩
      omega

/- Choose a maximum-dimensional equal-rank extension, then prove it is flat
   for adjoining a line to the original subspace. -/
theorem rank_closure {g : Geometry V S} (r : Rank g) (C : S) :
    ∃ F, Inc g C F ∧ r.r F = r.r C ∧
      ∀ v, ¬ g.mem F v → r.r C < r.r (g.join C (g.line v)) := by
  have hw : ∃ F, Inc g C F ∧ r.r F = r.r C := ⟨C, inc_refl g C, rfl⟩
  obtain ⟨F, ⟨hCF, hrF⟩, hmax⟩ := max_nat_witness
    (fun X => Inc g C X ∧ r.r X = r.r C) g.dim (g.dim g.top)
    (fun X _ => g.dim_mono X g.top (le_top g X)) hw
  refine ⟨F, hCF, hrF, ?_⟩
  intro v hv
  let D := g.join C (g.line v)
  have hCD : Inc g C D := g.join_left C (g.line v)
  have hm := r.mono C D hCD
  apply Classical.byContradiction
  intro hn
  change ¬ (r.r C < r.r D) at hn
  have hD : r.r D = r.r C := by omega
  let J := g.join F D
  have hFJ : Inc g F J := g.join_left F D
  have hCJ : Inc g C J := inc_trans g hCF hFJ
  have hCM : Inc g C (g.meet F D) := le_meet g hCF hCD
  have hrM := r.mono C (g.meet F D) hCM
  have hrJ := r.submod F D
  change r.r J + r.r (g.meet F D) ≤ r.r F + r.r D at hrJ
  have hrJl := r.mono C J hCJ
  have hrJe : r.r J = r.r C := by omega
  have hvD : g.mem D v := g.join_right C (g.line v) v (g.line_mem v)
  have hvJ : g.mem J v := g.join_right F D v hvD
  have hs := g.dim_strict F J hFJ ⟨v,hvJ,hv⟩
  have hle := hmax J ⟨hCJ, hrJe⟩
  omega

theorem rank_adjoin_le {g : Geometry V S} (r : Rank g) (C : S) (v : V) :
    r.r (g.join C (g.line v)) ≤ r.r C + 1 := by
  have h := r.submod C (g.line v)
  have hb := r.bound (g.line v)
  have hd := g.dim_line v
  omega

/- A group-theoretic proof that two proper subspaces do not cover the
   ambient space; works over every field, including F_2. -/
theorem outside_two (g : Geometry V S) (X Y : S)
    (hx : ∃ v, ¬ g.mem X v) (hy : ∃ v, ¬ g.mem Y v) :
    ∃ v, ¬ g.mem X v ∧ ¬ g.mem Y v := by
  obtain ⟨a, ha⟩ := hx
  obtain ⟨b, hb⟩ := hy
  by_cases hay : g.mem Y a
  · by_cases hbx : g.mem X b
    · exact ⟨g.add a b,
        fun h => ha (g.cancel_left X a b hbx h),
        fun h => hb (g.cancel_right Y a b hay h)⟩
    · exact ⟨b, hbx, hb⟩
  · exact ⟨a, ha, hay⟩

theorem proper_rank_has_outside {g : Geometry V S} (r : Rank g) (F : S)
    (h : r.r F < r.r g.top) : ∃ v, ¬ g.mem F v := by
  apply Classical.byContradiction
  intro hn
  have hTF : Inc g g.top F := by
    intro v _
    apply Classical.byContradiction
    intro hv
    exact hn ⟨v,hv⟩
  have hm := r.mono g.top F hTF
  omega

/- Simultaneous one-step augmentation follows from rank axioms and the
   ordinary two-subspace avoidance argument. -/
theorem common_step {g : Geometry V S} (r s : Rank g) (C : S)
    (hr : Indep r C) (hs : Indep s C)
    (hrt : g.dim C < r.r g.top) (hst : g.dim C < s.r g.top) :
    ∃ D, Inc g C D ∧ Indep r D ∧ Indep s D ∧ g.dim D = g.dim C + 1 := by
  obtain ⟨F, hCF, hrF, hf⟩ := rank_closure r C
  obtain ⟨H, hCH, hsH, hh⟩ := rank_closure s C
  unfold Indep at hr hs
  have hF : r.r F < r.r g.top := by omega
  have hH : s.r H < s.r g.top := by omega
  obtain ⟨v, hvF, hvH⟩ := outside_two g F H
    (proper_rank_has_outside r F hF) (proper_rank_has_outside s H hH)
  let D := g.join C (g.line v)
  have hvC : ¬ g.mem C v := fun h => hvF (hCF v h)
  have hd : g.dim D = g.dim C + 1 := g.dim_adjoin C v hvC
  have hrinc := hf v hvF
  have hsinc := hh v hvH
  change r.r C < r.r D at hrinc
  change s.r C < s.r D at hsinc
  have hrle := r.bound D
  have hsle := s.bound D
  refine ⟨D,g.join_left C (g.line v), ?_, ?_,hd⟩ <;> unfold Indep <;> omega

theorem common_extend {g : Geometry V S} (r s : Rank g) (m : Nat) (C : S)
    (hr : Indep r C) (hs : Indep s C)
    (hrt : g.dim C + m ≤ r.r g.top) (hst : g.dim C + m ≤ s.r g.top) :
    ∃ D, Inc g C D ∧ Indep r D ∧ Indep s D ∧ g.dim D = g.dim C + m := by
  induction m generalizing C with
  | zero => exact ⟨C,inc_refl g C,hr,hs,by simp⟩
  | succ m ih =>
    obtain ⟨D,hCD,hrD,hsD,hd⟩ := common_step r s C hr hs (by omega) (by omega)
    obtain ⟨B,hDB,hrB,hsB,hb⟩ := ih D hrD hsD (by omega) (by omega)
    exact ⟨B,inc_trans g hCD hDB,hrB,hsB,by omega⟩

theorem common_independent_iff {g : Geometry V S} (r s : Rank g) (k : Nat) :
    (∃ B, Indep r B ∧ Indep s B ∧ g.dim B = k) ↔
      k ≤ r.r g.top ∧ k ≤ s.r g.top := by
  constructor
  · rintro ⟨B,hr,hs,hb⟩
    have hm := r.mono B g.top (le_top g B)
    have hn := s.mono B g.top (le_top g B)
    unfold Indep at hr hs
    omega
  · rintro ⟨hr,hs⟩
    have hr0 : Indep r g.bot := by
      unfold Indep
      have h := r.bound g.bot
      have h0 := g.dim_bot
      omega
    have hs0 : Indep s g.bot := by
      unfold Indep
      have h := s.bound g.bot
      have h0 := g.dim_bot
      omega
    obtain ⟨B,_,hB,hB',hd⟩ := common_extend r s k g.bot hr0 hs0
      (by rw [g.dim_bot]; simpa using hr) (by rw [g.dim_bot]; simpa using hs)
    rw [g.dim_bot, Nat.zero_add] at hd
    exact ⟨B,hB,hB',hd⟩

/- Quotient rank is derived from dimension modularity; no representability
   theorem about q-matroids is needed here. -/
def quotientRank (g : Geometry V S) (X : S) : Rank g where
  r U := g.dim (g.join U X) - g.dim X
  bound U := by
    have h := g.dim_modular U X
    omega
  mono U W hUW := by
    have h : Inc g (g.join U X) (g.join W X) := g.join_least U X (g.join W X)
      (inc_trans g hUW (g.join_left W X)) (g.join_right W X)
    have hd := g.dim_mono _ _ h
    omega
  submod U W := by
    let A := g.join U X
    let B := g.join W X
    let C := g.join (g.join U W) X
    let D := g.join (g.meet U W) X
    have hAU : Inc g U A := g.join_left U X
    have hAX : Inc g X A := g.join_right U X
    have hBW : Inc g W B := g.join_left W X
    have hBX : Inc g X B := g.join_right W X
    have hCU : Inc g U C := inc_trans g (g.join_left U W) (g.join_left (g.join U W) X)
    have hCW : Inc g W C := inc_trans g (g.join_right U W) (g.join_left (g.join U W) X)
    have hCX : Inc g X C := g.join_right (g.join U W) X
    have hAC : Inc g A C := g.join_least U X C hCU hCX
    have hBC : Inc g B C := g.join_least W X C hCW hCX
    have hJC : Inc g (g.join A B) C := g.join_least A B C hAC hBC
    have hUJ : Inc g U (g.join A B) := inc_trans g hAU (g.join_left A B)
    have hWJ : Inc g W (g.join A B) := inc_trans g hBW (g.join_right A B)
    have hXJ : Inc g X (g.join A B) := inc_trans g hAX (g.join_left A B)
    have hCJ : Inc g C (g.join A B) := g.join_least (g.join U W) X _
      (g.join_least U W _ hUJ hWJ) hXJ
    have hcd1 := g.dim_mono _ _ hJC
    have hcd2 := g.dim_mono _ _ hCJ
    have hMA : Inc g (g.meet U W) A := inc_trans g (meet_left g U W) hAU
    have hMB : Inc g (g.meet U W) B := inc_trans g (meet_right g U W) hBW
    have hDA : Inc g D A := g.join_least (g.meet U W) X A hMA hAX
    have hDB : Inc g D B := g.join_least (g.meet U W) X B hMB hBX
    have hdm := g.dim_mono _ _ (le_meet g hDA hDB)
    have hmod := g.dim_modular A B
    have hxA := g.dim_mono X A hAX
    have hxB := g.dim_mono X B hBX
    have hxC := g.dim_mono X C hCX
    have hxD := g.dim_mono X D (g.join_right (g.meet U W) X)
    change g.dim C - g.dim X + (g.dim D - g.dim X) ≤
      g.dim A - g.dim X + (g.dim B - g.dim X)
    omega

theorem quotient_formula (g : Geometry V S) (X U : S) :
    (quotientRank g X).r U + g.dim (g.meet U X) = g.dim U := by
  change g.dim (g.join U X) - g.dim X + g.dim (g.meet U X) = g.dim U
  have h := g.dim_modular U X
  have hx := g.dim_mono X (g.join U X) (g.join_right U X)
  omega

theorem quotient_top (g : Geometry V S) (X : S) :
    (quotientRank g X).r g.top = g.dim g.top - g.dim X := by
  change g.dim (g.join g.top X) - g.dim X = g.dim g.top - g.dim X
  have h1 := g.dim_mono (g.join g.top X) g.top (le_top g _)
  have h2 := g.dim_mono g.top (g.join g.top X) (g.join_left g.top X)
  omega

/- The exact minimum of intersection dimensions among r-bases.  The two
   conjuncts prove the lower bound and attainment, not only an inequality. -/
def barNullity {g : Geometry V S} (r : Rank g) (X : S) : Nat :=
  r.r g.top + g.dim X - g.dim g.top

theorem bar_nullity_exact {g : Geometry V S} (r : Rank g) (X : S) :
    (∀ B, Basis r B → barNullity r X ≤ g.dim (g.meet B X)) ∧
    (∃ B, Basis r B ∧ g.dim (g.meet B X) = barNullity r X) := by
  let q := quotientRank g X
  have hqT : q.r g.top = g.dim g.top - g.dim X := quotient_top g X
  have hxT := g.dim_mono X g.top (le_top g X)
  constructor
  · intro B hB
    obtain ⟨hBi, hBd⟩ := hB
    have hqm := q.mono B g.top (le_top g B)
    have hf := quotient_formula g X B
    change q.r B + g.dim (g.meet B X) = g.dim B at hf
    unfold barNullity
    omega
  · let k := min (r.r g.top) (q.r g.top)
    have hk1 : k ≤ r.r g.top := Nat.min_le_left _ _
    have hk2 : k ≤ q.r g.top := Nat.min_le_right _ _
    obtain ⟨C,hCr,hCq,hCd⟩ := (common_independent_iff r q k).mpr ⟨hk1,hk2⟩
    let m := r.r g.top - g.dim C
    have hm : g.dim C + m = r.r g.top := by dsimp [m]; omega
    obtain ⟨B,hCB,hBr,_,hBd⟩ := common_extend r r m C hCr hCr
      (by omega) (by omega)
    have hB : Basis r B := ⟨hBr,by omega⟩
    have hqm := q.mono C B hCB
    have hqb := q.bound B
    have hqt := q.mono B g.top (le_top g B)
    unfold Indep at hCq
    have hmin : q.r B = k := by
      dsimp [k] at *
      omega
    have hf := quotient_formula g X B
    change q.r B + g.dim (g.meet B X) = g.dim B at hf
    refine ⟨B,hB,?_⟩
    unfold barNullity
    dsimp [k] at hmin
    omega

/- Saaltink Theorems 15/17 supply an auxiliary q-matroid t whose independent
   spaces are partial avoiding transversals, with total rank <= family size,
   and with total rank = family size iff the Hall dimension conditions hold.
   The following theorem uses exactly those dependencies, and proves the
   original bar-nullity formulation. Index type J enumerates subfamilies. -/
theorem rado_bar_nullity {g : Geometry V S} (r t : Rank g)
    {J : Type} (familySize : Nat) (size : J → Nat) (inter : J → S)
    (all : J) (all_size : size all = familySize)
    (size_le : ∀ j, size j ≤ familySize)
    (t_bound : t.r g.top ≤ familySize)
    (hall : t.r g.top = familySize ↔ ∀ j, g.dim (inter j) + size j ≤ g.dim g.top) :
    (∃ B, Indep r B ∧ Indep t B ∧ g.dim B = familySize) ↔
      (∀ j, barNullity r (inter j) + size j ≤ barNullity r g.top) := by
  have hrT := r.bound g.top
  have htbar : barNullity r g.top = r.r g.top := by unfold barNullity; omega
  rw [htbar, common_independent_iff]
  constructor
  · rintro ⟨hr,ht⟩
    have htEq : t.r g.top = familySize := by omega
    have hh := hall.mp htEq
    intro j
    have hs := size_le j
    have h := hh j
    unfold barNullity
    omega
  · intro h
    have ha := h all
    have hr : familySize ≤ r.r g.top := by omega
    have hh : ∀ j, g.dim (inter j) + size j ≤ g.dim g.top := by
      intro j
      have hj := h j
      have hdim := g.dim_mono (inter j) g.top (le_top g _)
      unfold barNullity at hj
      omega
    have ht := hall.mpr hh
    exact ⟨hr,by omega⟩

/- Literal every-vector-basis avoidance, not a basis-existence weakening.
   The predicate VecBasis describes ordered vector bases of X.  We only
   require their existence and correct length here; Theorem 15 relates
   this literal definition to the auxiliary q-matroid. -/
theorem fin_map_nodup {n k : Nat} (f : Fin n → Fin k) (hf : Function.Injective f) :
    (List.ofFn f).Nodup := by
  apply List.nodup_iff_eq_of_getElem_eq.mpr
  intro i j hi hj he
  rw [List.getElem_ofFn hi, List.getElem_ofFn hj] at he
  exact congrArg Fin.val (hf he)

theorem fin_injective_le {n k : Nat} (f : Fin n → Fin k) (hf : Function.Injective f) :
    n ≤ k := by
  have hsub : List.ofFn f ⊆ List.finRange k := fun {_} _ => List.mem_finRange _
  simpa using (fin_map_nodup f hf).length_le_of_subset hsub

theorem fin_injective_surjective {n k : Nat} (f : Fin n → Fin k)
    (hf : Function.Injective f) (hnk : n = k) : Function.Surjective f := by
  intro j
  apply Classical.byContradiction
  intro hn
  have hsub : List.ofFn f ⊆ (List.finRange k).erase j := by
    intro a ha
    obtain ⟨i, hi⟩ := List.mem_ofFn.mp ha
    have hne : a ≠ j := fun e => hn ⟨i, hi.trans e⟩
    exact (List.mem_erase_of_ne hne).mpr (List.mem_finRange a)
  have hlen := (fin_map_nodup f hf).length_le_of_subset hsub
  rw [List.length_ofFn, List.length_erase_of_mem (List.mem_finRange j), List.length_finRange] at hlen
  have hj := j.isLt
  omega

def PartialTransversal (g : Geometry V S) {k : Nat} (family : Fin k → S)
    (VecBasis : S → List V → Prop) (X : S) : Prop :=
  ∀ b, VecBasis X b → ∃ f : Fin b.length → Fin k,
    Function.Injective f ∧ ∀ i, ¬ g.mem (family (f i)) b[i.val]

def FullTransversal (g : Geometry V S) {k : Nat} (family : Fin k → S)
    (VecBasis : S → List V → Prop) (X : S) : Prop :=
  g.dim X = k ∧ ∀ b, VecBasis X b → ∃ f : Fin b.length → Fin k,
    Function.Injective f ∧ Function.Surjective f ∧ ∀ i, ¬ g.mem (family (f i)) b[i.val]

theorem full_iff_partial (g : Geometry V S) {k : Nat} (family : Fin k → S)
    (VecBasis : S → List V → Prop)
    (basis_length : ∀ X b, VecBasis X b → b.length = g.dim X) (X : S) :
    FullTransversal g family VecBasis X ↔
      PartialTransversal g family VecBasis X ∧ g.dim X = k := by
  constructor
  · rintro ⟨hd,h⟩
    refine ⟨?_,hd⟩
    intro b hb
    obtain ⟨f,hi,_,hav⟩ := h b hb
    exact ⟨f,hi,hav⟩
  · rintro ⟨h,hd⟩
    refine ⟨hd,?_⟩
    intro b hb
    obtain ⟨f,hi,hav⟩ := h b hb
    exact ⟨f,hi,fin_injective_surjective f hi ((basis_length X b hb).trans hd),hav⟩

/- Saaltink Conjecture 1 in literal every-basis form.  The two external
   dependencies are precisely Theorem 15 (partial transversals form the
   independent spaces of a q-matroid) and Theorem 17 (Hall dimension
   criterion).  Their standard source statements are the two arguments
   partial_rank and source_hall, not the desired Rado conclusion. -/
theorem saaltink_conjecture_one {g : Geometry V S} (r t : Rank g)
    {k : Nat} (family : Fin k → S) (VecBasis : S → List V → Prop)
    (basis_exists : ∀ X, ∃ b, VecBasis X b)
    (basis_length : ∀ X b, VecBasis X b → b.length = g.dim X)
    {J : Type} (size : J → Nat) (inter : J → S)
    (all : J) (all_size : size all = k) (size_le : ∀ j, size j ≤ k)
    (partial_rank : ∀ X, Indep t X ↔ PartialTransversal g family VecBasis X)
    (source_hall : (∃ X, FullTransversal g family VecBasis X) ↔
      ∀ j, g.dim (inter j) + size j ≤ g.dim g.top) :
    (∃ X, Indep r X ∧ FullTransversal g family VecBasis X) ↔
      (∀ j, barNullity r (inter j) + size j ≤ barNullity r g.top) := by
  have hbound : t.r g.top ≤ k := by
    obtain ⟨X,hX,_,hDim⟩ := (common_independent_iff t t (t.r g.top)).mpr
      ⟨Nat.le_refl _,Nat.le_refl _⟩
    obtain ⟨b,hb⟩ := basis_exists X
    obtain ⟨f,hi,_⟩ := (partial_rank X).mp hX b hb
    have hl := basis_length X b hb
    have hc := fin_injective_le f hi
    omega
  have hfull : ∀ X, FullTransversal g family VecBasis X ↔ Indep t X ∧ g.dim X = k := by
    intro X
    rw [full_iff_partial g family VecBasis basis_length, ← partial_rank X]
  have hHall : t.r g.top = k ↔ ∀ j, g.dim (inter j) + size j ≤ g.dim g.top := by
    rw [← source_hall]
    constructor
    · intro he
      obtain ⟨X,hX,_,hd⟩ := (common_independent_iff t t k).mpr ⟨by omega,by omega⟩
      exact ⟨X,(hfull X).mpr ⟨hX,hd⟩⟩
    · rintro ⟨X,hX⟩
      obtain ⟨hI,hd⟩ := (hfull X).mp hX
      have hm := t.mono X g.top (le_top g X)
      unfold Indep at hI
      omega
  have hEq : (∃ X, Indep r X ∧ FullTransversal g family VecBasis X) ↔
      ∃ X, Indep r X ∧ Indep t X ∧ g.dim X = k := by
    constructor
    · rintro ⟨X,hR,hF⟩
      obtain ⟨hI,hd⟩ := (hfull X).mp hF
      exact ⟨X,hR,hI,hd⟩
    · rintro ⟨X,hR,hI,hd⟩
      exact ⟨X,hR,(hfull X).mpr ⟨hI,hd⟩⟩
  rw [hEq]
  exact rado_bar_nullity r t k size inter all all_size size_le hbound hHall

#print axioms rank_closure
#print axioms outside_two
#print axioms common_step
#print axioms common_extend
#print axioms common_independent_iff
#print axioms quotientRank
#print axioms bar_nullity_exact
#print axioms rado_bar_nullity
#print axioms full_iff_partial
#print axioms saaltink_conjecture_one
end QRado55
