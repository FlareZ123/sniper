import Std
namespace CardinalFiberReview2

-- All measured auxiliaries, with no free unused coordinates.
abbrev Pair := {p : Nat × Nat // p.1 < p.2}
abbrev Cross (b : Nat → Nat) := {p : Pair // b p.val.1 ≠ b p.val.2}
def val (x : Bool) : Int := if x then 1 else 0

theorem val_range (x : Bool) : 0 ≤ val x ∧ val x ≤ 1 := by cases x <;> decide
theorem val_inj {x y : Bool} (h : val x=val y) : x=y := by cases x <;> cases y <;> simp_all [val]
theorem val_binary (x : Bool) : val x=0 ∨ val x=1 := by cases x <;> decide

def diff (x y : Nat → Bool) (i : Nat) := val (x i)-val (y i)
structure SumAssignment where
  t : Nat → Bool
  s : Pair → Bool
structure BlockAssignment (b : Nat → Nat) where
  sum : SumAssignment
  d : Cross b → Bool

def sumRow (x : SumAssignment) (p : Pair) : Int := val (x.s p)-val (x.t p.val.1)-val (x.t p.val.2)
def diffRow {b : Nat → Nat} (x : BlockAssignment b) (p : Cross b) : Int :=
  val (x.d p)-val (x.sum.t p.val.val.1)+val (x.sum.t p.val.val.2)
def SameSum (x y : SumAssignment) := ∀ p, sumRow x p=sumRow y p
def SameBlock {b : Nat → Nat} (x y : BlockAssignment b) := SameSum x.sum y.sum ∧ ∀ p,diffRow x p=diffRow y p

theorem sum_primary_injective {x y : SumAssignment} (h : SameSum x y) (ht : x.t=y.t) : x=y := by
  have hs : x.s=y.s := by
    funext p
    apply val_inj
    have he := h p
    unfold sumRow at he
    rw [ht] at he
    omega
  cases x; cases y; simp_all

theorem block_primary_injective {b : Nat → Nat} {x y : BlockAssignment b}
    (h : SameBlock x y) (ht : x.sum.t=y.sum.t) : x=y := by
  have hs := sum_primary_injective h.1 ht
  have hd : x.d=y.d := by
    funext p
    apply val_inj
    have he := h.2 p
    unfold diffRow at he
    rw [hs] at he
    omega
  cases x; cases y; simp_all

theorem sum_bounds {x y : SumAssignment} (h : SameSum x y) {i j : Nat} (hn : i≠j) :
    -1 ≤ diff x.t y.t i+diff x.t y.t j ∧ diff x.t y.t i+diff x.t y.t j ≤ 1 := by
  by_cases hij : i<j
  · let p : Pair := ⟨(i,j),hij⟩
    have he := h p
    change val (x.s p)-val (x.t i)-val (x.t j)=val (y.s p)-val (y.t i)-val (y.t j) at he
    have hx := val_range (x.s p)
    have hy := val_range (y.s p)
    unfold diff
    omega
  · have hji : j<i := by omega
    let p : Pair := ⟨(j,i),hji⟩
    have he := h p
    change val (x.s p)-val (x.t j)-val (x.t i)=val (y.s p)-val (y.t j)-val (y.t i) at he
    have hx := val_range (x.s p)
    have hy := val_range (y.s p)
    unfold diff
    omega

theorem difference_bounds {b : Nat → Nat} {x y : BlockAssignment b}
    (h : SameBlock x y) {i j : Nat} (hn : b i≠b j) :
    -1 ≤ diff x.sum.t y.sum.t i-diff x.sum.t y.sum.t j ∧ diff x.sum.t y.sum.t i-diff x.sum.t y.sum.t j ≤ 1 := by
  have hijne : i≠j := fun e => hn (congrArg b e)
  by_cases hij : i<j
  · let p : Cross b := ⟨⟨(i,j),hij⟩,hn⟩
    have he := h.2 p
    change val (x.d p)-val (x.sum.t i)+val (x.sum.t j)=val (y.d p)-val (y.sum.t i)+val (y.sum.t j) at he
    have hx := val_range (x.d p)
    have hy := val_range (y.d p)
    unfold diff
    omega
  · have hji : j<i := by omega
    let p : Cross b := ⟨⟨(j,i),hji⟩,Ne.symm hn⟩
    have he := h.2 p
    change val (x.d p)-val (x.sum.t j)+val (x.sum.t i)=val (y.d p)-val (y.sum.t j)+val (y.sum.t i) at he
    have hx := val_range (x.d p)
    have hy := val_range (y.d p)
    unfold diff
    omega

theorem plus_unique {x y : SumAssignment} (h : SameSum x y) {i j : Nat}
    (hi : x.t i=true ∧ y.t i=false) (hj : x.t j=true ∧ y.t j=false) : i=j := by
  apply Classical.byContradiction
  intro hn
  have hb := sum_bounds h hn
  simp [diff,val,hi.1,hi.2,hj.1,hj.2] at hb

theorem minus_unique {x y : SumAssignment} (h : SameSum x y) {i j : Nat}
    (hi : x.t i=false ∧ y.t i=true) (hj : x.t j=false ∧ y.t j=true) : i=j := by
  apply Classical.byContradiction
  intro hn
  have hb := sum_bounds h hn
  simp [diff,val,hi.1,hi.2,hj.1,hj.2] at hb

theorem same_block_support {b : Nat → Nat} {x y : BlockAssignment b}
    (h : SameBlock x y) {i j : Nat} (hi : x.sum.t i≠y.sum.t i) (hj : x.sum.t j≠y.sum.t j) : b i=b j := by
  apply Classical.byContradiction
  intro hn
  have hn' : i≠j := fun e => hn (congrArg b e)
  have h1 := sum_bounds h.1 hn'
  have h2 := difference_bounds h hn
  have hvi := val_binary (x.sum.t i)
  have hwi := val_binary (y.sum.t i)
  have hvj := val_binary (x.sum.t j)
  have hwj := val_binary (y.sum.t j)
  have hne1 : val (x.sum.t i)≠val (y.sum.t i) := fun e => hi (val_inj e)
  have hne2 : val (x.sum.t j)≠val (y.sum.t j) := fun e => hj (val_inj e)
  unfold diff at *
  omega

theorem sameSum_trans {x y z : SumAssignment} (h1 : SameSum x y) (h2 : SameSum y z) : SameSum x z :=
  fun p => (h1 p).trans (h2 p)
theorem sameSum_symm {x y : SumAssignment} (h : SameSum x y) : SameSum y x := fun p => (h p).symm
theorem sameBlock_trans {b : Nat → Nat} {x y z : BlockAssignment b} (h1 : SameBlock x y) (h2 : SameBlock y z) : SameBlock x z :=
  ⟨sameSum_trans h1.1 h2.1,fun p => (h1.2 p).trans (h2.2 p)⟩
theorem sameBlock_symm {b : Nat → Nat} {x y : BlockAssignment b} (h : SameBlock x y) : SameBlock y x :=
  ⟨sameSum_symm h.1,fun p => (h.2 p).symm⟩

-- A whole block fiber varies in one fixed block, not a pair-dependent block.
theorem global_block_support {b : Nat → Nat} {x y : BlockAssignment b} (hxy : SameBlock x y)
    {i : Nat} (hi : x.sum.t i≠y.sum.t i) (z : BlockAssignment b) (hxz : SameBlock x z)
    {j : Nat} (hj : x.sum.t j≠z.sum.t j) : b i=b j := by
  apply Classical.byContradiction
  intro hn
  have hxyj : x.sum.t j=y.sum.t j := by
    apply Classical.byContradiction
    intro hne
    exact hn (same_block_support hxy hi hne)
  have hxzi : x.sum.t i=z.sum.t i := by
    apply Classical.byContradiction
    intro hne
    exact hn (same_block_support hxz hne hj)
  have hyzi : y.sum.t i≠z.sum.t i := by rw [←hxzi]; exact Ne.symm hi
  have hyzj : y.sum.t j≠z.sum.t j := by rw [←hxyj]; exact hj
  exact hn (same_block_support (sameBlock_trans (sameBlock_symm hxy) hxz) hyzi hyzj)

-- Two optional positions suffice to code any sum fiber injectively.
noncomputable def pick (p : Nat → Prop) : Option Nat := by
  classical
  exact if h : ∃ i,p i then some (Classical.choose h) else none

theorem pick_characterize (p : Nat → Prop) (huniq : ∀ i j,p i → p j → i=j) (i : Nat) :
    pick p=some i ↔ p i := by
  classical
  unfold pick
  split
  · rename_i h
    have hp := Classical.choose_spec h
    simp only [Option.some.injEq]
    constructor
    · intro he; simpa [he] using hp
    · intro hi; exact huniq _ _ hp hi
  · rename_i h
    constructor
    · intro he; cases he
    · intro hi; exact False.elim (h ⟨i,hi⟩)

def SumFiber (base : SumAssignment) := {x : SumAssignment // SameSum x base}
noncomputable def fiberCode (base : SumAssignment) (x : SumFiber base) : Option Nat × Option Nat :=
  (pick (fun i => x.val.t i=true ∧ base.t i=false),pick (fun i => x.val.t i=false ∧ base.t i=true))

theorem fiber_code_injective (base : SumAssignment) : Function.Injective (fiberCode base) := by
  intro x y he
  apply Subtype.ext
  apply sum_primary_injective (sameSum_trans x.property (sameSum_symm y.property))
  funext i
  have hp := congrArg Prod.fst he
  have hm := congrArg Prod.snd he
  change pick (fun j => x.val.t j=true ∧ base.t j=false)=pick (fun j => y.val.t j=true ∧ base.t j=false) at hp
  change pick (fun j => x.val.t j=false ∧ base.t j=true)=pick (fun j => y.val.t j=false ∧ base.t j=true) at hm
  have hpi := (pick_characterize _ (fun j k hj hk => plus_unique x.property hj hk) i).symm.trans
    ((congrArg (fun q => q=some i) hp).to_iff.trans (pick_characterize _ (fun j k hj hk => plus_unique y.property hj hk) i))
  have hmi := (pick_characterize _ (fun j k hj hk => minus_unique x.property hj hk) i).symm.trans
    ((congrArg (fun q => q=some i) hm).to_iff.trans (pick_characterize _ (fun j k hj hk => minus_unique y.property hj hk) i))
  cases hb : base.t i <;> cases hx : x.val.t i <;> cases hy : y.val.t i <;> simp_all

-- If the varying block has a given finite list of all indices, restriction gives an injection.
def BlockFiber {b : Nat → Nat} (base : BlockAssignment b) := {x : BlockAssignment b // SameBlock x base}
def blockCode {b : Nat → Nat} {base : BlockAssignment b} (L : List Nat) (x : BlockFiber base) : List Bool := L.map x.val.sum.t

theorem block_code_injective {b : Nat → Nat} {base other : BlockAssignment b} (h : SameBlock base other)
    {i : Nat} (hi : base.sum.t i≠other.sum.t i) (L : List Nat) (hcover : ∀ j,b j=b i → j∈L) :
    Function.Injective (blockCode (base:=base) L) := by
  intro x y he
  apply Subtype.ext
  apply block_primary_injective (sameBlock_trans x.property (sameBlock_symm y.property))
  funext j
  by_cases hj : b j=b i
  · have hm : j∈L := hcover j hj
    unfold blockCode at he
    exact (List.map_inj_left.mp he) j hm
  · have hx : base.sum.t j=x.val.sum.t j := by
      apply Classical.byContradiction
      intro hne
      exact hj (global_block_support h hi x.val (sameBlock_symm x.property) hne).symm
    have hy : base.sum.t j=y.val.sum.t j := by
      apply Classical.byContradiction
      intro hne
      exact hj (global_block_support h hi y.val (sameBlock_symm y.property) hne).symm
    exact hx.symm.trans hy

-- All positive integer and countably infinite witnesses for the sum-only system.
def hot (k : Option Nat) (i : Nat) : Bool := k == some i

theorem hot_true {k : Option Nat} {i : Nat} : hot k i=true ↔ k=some i := by simp [hot]
theorem hot_unique (k : Option Nat) {i j : Nat} (hi : hot k i=true) (hj : hot k j=true) : i=j := by
  have hi := hot_true.mp hi
  have hj := hot_true.mp hj
  simpa using hi.symm.trans hj

def sumBase (allow : Nat → Bool) : SumAssignment := ⟨fun _ => false,fun p => !(allow p.val.1) && !(allow p.val.2)⟩
def sumHot (allow : Nat → Bool) (k : Option Nat) : SumAssignment :=
  ⟨hot k,fun p => (sumBase allow).s p || hot k p.val.1 || hot k p.val.2⟩

theorem sum_hot_feasible (allow : Nat → Bool) (k : Option Nat)
    (ha : ∀ i, hot k i=true → allow i=true) : SameSum (sumHot allow k) (sumBase allow) := by
  intro p
  have hi := ha p.val.1
  have hj := ha p.val.2
  have hn : ¬ (hot k p.val.1=true ∧ hot k p.val.2=true) := by
    intro h
    exact (Nat.ne_of_lt p.property) (hot_unique k h.1 h.2)
  unfold sumRow sumBase sumHot
  cases h1 : hot k p.val.1 <;> cases h2 : hot k p.val.2 <;>
    cases h3 : allow p.val.1 <;> cases h4 : allow p.val.2 <;> simp_all [val,sumBase]

theorem sum_base_forces_allowed (allow : Nat → Bool) (x : SumAssignment)
    (h : SameSum x (sumBase allow))
    (hout : ∀ i,allow i=false → ∃ j,j≠i ∧ allow j=false) {i : Nat} (hi : x.t i=true) : allow i=true := by
  cases ha : allow i
  · obtain ⟨j,hji,haj⟩ := hout i ha
    by_cases hij : i<j
    · let p : Pair := ⟨(i,j),hij⟩
      have he := h p
      change val (x.s p)-val (x.t i)-val (x.t j)=val (!(allow i) && !(allow j))-val false-val false at he
      have hs := val_range (x.s p)
      have hj := val_range (x.t j)
      simp [hi,ha,haj,val] at he hs hj
      omega
    · have hlt : j<i := by omega
      let p : Pair := ⟨(j,i),hlt⟩
      have he := h p
      change val (x.s p)-val (x.t j)-val (x.t i)=val (!(allow j) && !(allow i))-val false-val false at he
      have hs := val_range (x.s p)
      have hj := val_range (x.t j)
      simp [hi,ha,haj,val] at he hs hj
      omega
  · rfl

-- A literal parametrization of the entire indicated sum-only fiber.
abbrev Allowed (allow : Nat → Bool) := {i : Nat // allow i=true}
def allowedHot (allow : Nat → Bool) (k : Option (Allowed allow)) : SumFiber (sumBase allow) :=
  ⟨sumHot allow (k.map Subtype.val),sum_hot_feasible allow _ (by
    intro i hi
    have he := hot_true.mp hi
    cases k with
    | none => cases he
    | some j =>
      have hj : j.val=i := by simpa using he
      simpa [←hj] using j.property)⟩

theorem allowedHot_injective (allow : Nat → Bool) : Function.Injective (allowedHot allow) := by
  intro k l he
  have ht := congrArg (fun x : SumFiber (sumBase allow) => x.val.t) he
  change hot (k.map Subtype.val)=hot (l.map Subtype.val) at ht
  cases k with
  | none =>
    cases l with
    | none => rfl
    | some j =>
      have hj := congrFun ht j.val
      simp [hot] at hj
  | some i =>
    cases l with
    | none =>
      have hi := congrFun ht i.val
      simp [hot] at hi
    | some j =>
      have hi := congrFun ht i.val
      simp [hot] at hi
      congr 1
      exact Subtype.ext (by simpa using hi.symm)

theorem allowedHot_surjective (allow : Nat → Bool)
    (hout : ∀ i,allow i=false → ∃ j,j≠i ∧ allow j=false) : Function.Surjective (allowedHot allow) := by
  intro x
  classical
  by_cases h : ∃ i,x.val.t i=true
  · obtain ⟨i,hi⟩ := h
    let j : Allowed allow := ⟨i,sum_base_forces_allowed allow x.val x.property hout hi⟩
    refine ⟨some j,?_⟩
    apply Subtype.ext
    apply sum_primary_injective (sameSum_trans (allowedHot allow (some j)).property (sameSum_symm x.property))
    funext a
    change hot (some i) a=x.val.t a
    by_cases ha : a=i
    · subst a; simp [hot,hi]
    · have hx : x.val.t a=false := by
        cases hxa : x.val.t a
        · rfl
        · exact False.elim (ha (plus_unique x.property (by simp [sumBase,hxa]) (by simp [sumBase,hi])))
      simp [hot,Ne.symm ha,hx]
  · refine ⟨none,?_⟩
    apply Subtype.ext
    apply sum_primary_injective (sameSum_trans (allowedHot allow none).property (sameSum_symm x.property))
    funext a
    change hot none a=x.val.t a
    have hx : x.val.t a=false := by
      cases ha : x.val.t a
      · rfl
      · exact False.elim (h ⟨a,ha⟩)
    simp [hot,hx]

-- Finite-block exact witness: the sum rows are zero, cross rows fix all outside choices.
def blockBase (b : Nat → Nat) (target : Nat) : BlockAssignment b :=
  ⟨sumBase (fun _ => true),fun p => decide (b p.val.val.2=target)⟩
def blockHot (b : Nat → Nat) (target : Nat) (k : Option Nat) : BlockAssignment b :=
  ⟨sumHot (fun _ => true) k,fun p => if hot k p.val.val.1 then true else if hot k p.val.val.2 then false else (blockBase b target).d p⟩

theorem block_hot_feasible (b : Nat → Nat) (target : Nat) (k : Option Nat)
    (hk : ∀ i,hot k i=true → b i=target) : SameBlock (blockHot b target k) (blockBase b target) := by
  constructor
  · exact sum_hot_feasible _ _ (by simp)
  · intro p
    let i := p.val.val.1
    let j := p.val.val.2
    have hn : b i≠b j := p.property
    have hi := hk i
    have hj := hk j
    change val (if hot k i then true else if hot k j then false else decide (b j=target))-val (hot k i)+val (hot k j)=val (decide (b j=target))-val false+val false
    cases h1 : hot k i <;> cases h2 : hot k j <;> simp_all [val]
    exact Ne.symm hn


theorem block_base_forces_allowed (b : Nat → Nat) (target : Nat) (x : BlockAssignment b)
    (h : SameBlock x (blockBase b target)) (hnonempty : ∃ j,b j=target)
    {i : Nat} (hi : x.sum.t i=true) : b i=target := by
  apply Classical.byContradiction
  intro hn
  obtain ⟨j,hj⟩ := hnonempty
  have hbij : b i≠b j := by simpa [hj] using hn
  have hne : i≠j := fun e => hbij (congrArg b e)
  by_cases hij : i<j
  · let p : Cross b := ⟨⟨(i,j),hij⟩,hbij⟩
    have he := h.2 p
    change val (x.d p)-val (x.sum.t i)+val (x.sum.t j)=val (decide (b j=target))-val false+val false at he
    have hzero : x.sum.t j=false := by
      cases ht : x.sum.t j
      · rfl
      · exact False.elim (hne (plus_unique h.1 (by simp [blockBase,sumBase,hi]) (by simp [blockBase,sumBase,ht])))
    have hd := val_range (x.d p)
    simp [hj,hi,hzero,val] at he hd
    omega
  · have hlt : j<i := by omega
    let p : Cross b := ⟨⟨(j,i),hlt⟩,Ne.symm hbij⟩
    have he := h.2 p
    change val (x.d p)-val (x.sum.t j)+val (x.sum.t i)=val (decide (b i=target))-val false+val false at he
    have hzero : x.sum.t j=false := by
      cases ht : x.sum.t j
      · rfl
      · exact False.elim (hne (plus_unique h.1 (by simp [blockBase,sumBase,hi]) (by simp [blockBase,sumBase,ht])))
    have hd := val_range (x.d p)
    simp [hn,hi,hzero,val] at he hd
    omega

abbrev InBlock (b : Nat → Nat) (target : Nat) := {i : Nat // b i=target}
def inBlockHot (b : Nat → Nat) (target : Nat) (k : Option (InBlock b target)) : BlockFiber (blockBase b target) :=
  ⟨blockHot b target (k.map Subtype.val),block_hot_feasible b target _ (by
    intro i hi
    have he := hot_true.mp hi
    cases k with
    | none => cases he
    | some j =>
      have hj : j.val=i := by simpa using he
      simpa [←hj] using j.property)⟩

theorem inBlockHot_injective (b : Nat → Nat) (target : Nat) : Function.Injective (inBlockHot b target) := by
  intro k l he
  have ht := congrArg (fun x : BlockFiber (blockBase b target) => x.val.sum.t) he
  change hot (k.map Subtype.val)=hot (l.map Subtype.val) at ht
  cases k with
  | none =>
    cases l with
    | none => rfl
    | some j =>
      have hj := congrFun ht j.val
      simp [hot] at hj
  | some i =>
    cases l with
    | none =>
      have hi := congrFun ht i.val
      simp [hot] at hi
    | some j =>
      have hi := congrFun ht i.val
      simp [hot] at hi
      congr 1
      exact Subtype.ext (by simpa using hi.symm)

theorem inBlockHot_surjective (b : Nat → Nat) (target : Nat) (hnonempty : ∃ j,b j=target) :
    Function.Surjective (inBlockHot b target) := by
  intro x
  classical
  by_cases h : ∃ i,x.val.sum.t i=true
  · obtain ⟨i,hi⟩ := h
    let j : InBlock b target := ⟨i,block_base_forces_allowed b target x.val x.property hnonempty hi⟩
    refine ⟨some j,?_⟩
    apply Subtype.ext
    apply block_primary_injective (sameBlock_trans (inBlockHot b target (some j)).property (sameBlock_symm x.property))
    funext a
    change hot (some i) a=x.val.sum.t a
    by_cases ha : a=i
    · subst a; simp [hot,hi]
    · have hx : x.val.sum.t a=false := by
        cases hxa : x.val.sum.t a
        · rfl
        · exact False.elim (ha (plus_unique x.property.1 (by simp [blockBase,sumBase,hxa]) (by simp [blockBase,sumBase,hi])))
      simp [hot,Ne.symm ha,hx]
  · refine ⟨none,?_⟩
    apply Subtype.ext
    apply block_primary_injective (sameBlock_trans (inBlockHot b target none).property (sameBlock_symm x.property))
    funext a
    change hot none a=x.val.sum.t a
    have hx : x.val.sum.t a=false := by
      cases ha : x.val.sum.t a
      · rfl
      · exact False.elim (h ⟨a,ha⟩)
    simp [hot,hx]

-- Concrete finite and countably infinite witness parameters.
theorem finite_sum_hot (n : Nat) :
    Function.Injective (allowedHot (fun i => decide (i<n))) ∧
    Function.Surjective (allowedHot (fun i => decide (i<n))) := by
  refine ⟨allowedHot_injective _,allowedHot_surjective _ ?_⟩
  intro i hi
  have hn : n≤i := by simpa using hi
  refine ⟨i+1,by omega,?_⟩
  simp; omega

theorem infinite_sum_hot : Function.Injective (allowedHot (fun _ => true)) ∧
    Function.Surjective (allowedHot (fun _ => true)) := by
  refine ⟨allowedHot_injective _,allowedHot_surjective _ ?_⟩
  simp

#print axioms sum_primary_injective
#print axioms block_primary_injective
#print axioms sum_bounds
#print axioms difference_bounds
#print axioms global_block_support
#print axioms fiber_code_injective
#print axioms block_code_injective
#print axioms allowedHot_injective
#print axioms allowedHot_surjective
#print axioms inBlockHot_injective
#print axioms inBlockHot_surjective
#print axioms finite_sum_hot
#print axioms infinite_sum_hot
end CardinalFiberReview2
