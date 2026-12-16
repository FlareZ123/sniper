import Std

namespace MixedCycleCaps30

/-- The actual box after imposing x_v^(cap v)=0. -/
def Box {V : Type} (cap e : V → Nat) : Prop := ∀ v, e v < cap v

def Supp {V : Type} (e : V → Nat) (U : V → Prop) : Prop :=
  ∀ v, 0 < e v ↔ U v

def Down {V : Type} (e : V → Nat) : V → Nat := fun v => e v - 1

def Up {V : Type} (U : V → Prop) [DecidablePred U] (q : V → Nat) : V → Nat :=
  fun v => if U v then q v + 1 else 0

/-- On a fixed positive support the *individual* vertex bounds drop by one. -/
theorem cap_down {V : Type} {cap e : V → Nat} {U : V → Prop}
    (he : Box cap e) (hU : Supp e U) :
    (∀ v, U v → Down e v < cap v - 1) ∧
    (∀ v, ¬ U v → Down e v = 0) := by
  constructor
  · intro v hv
    have hb := he v
    have hp := (hU v).2 hv
    unfold Down
    omega
  · intro v hv
    have hp : ¬ 0 < e v := fun h => hv ((hU v).1 h)
    unfold Down
    omega

theorem cap_up {V : Type} {cap q : V → Nat} (U : V → Prop) [DecidablePred U]
    (hcap : ∀ v, 0 < cap v) (hq : ∀ v, U v → q v < cap v - 1) :
    Box cap (Up U q) ∧ Supp (Up U q) U := by
  constructor
  · intro v
    by_cases hv : U v
    · have h := hq v hv
      simp [Up, hv]
      omega
    · simp [Up, hv, hcap v]
  · intro v
    by_cases hv : U v <;> simp [Up, hv]

theorem up_down {V : Type} {e : V → Nat} (U : V → Prop)
    [DecidablePred U] (hU : Supp e U) : Up U (Down e) = e := by
  funext v
  by_cases hv : U v
  · have he := (hU v).2 hv
    simp [Up, Down, hv]
    omega
  · have he : ¬ 0 < e v := fun h => hv ((hU v).1 h)
    simp [Up, hv]
    omega

theorem down_up {V : Type} {q : V → Nat} (U : V → Prop)
    [DecidablePred U] (hout : ∀ v, ¬ U v → q v = 0) : Down (Up U q) = q := by
  funext v
  by_cases hv : U v
  · simp [Down, Up, hv]
  · simp [Down, Up, hv, hout v hv]

/-- Exponents of a multiplied edge summand, with literal vertex-dependent caps. -/
def EdgeTerm {V : Type} [DecidableEq V] (p : V → Nat) (u v : V) (r s : Nat) : V → Nat :=
  fun w => p w + (if w = u then r else 0) + (if w = v then s else 0)

def ShiftMultiplier {V : Type} [DecidableEq V] (p : V → Nat) (u v : V) : V → Nat :=
  fun w => if w = u ∨ w = v then p w else p w - 1

def LiftMultiplier {V : Type} [DecidableEq V] (U : V → Prop) [DecidablePred U]
    (q : V → Nat) (u v : V) : V → Nat :=
  fun w => if w = u ∨ w = v then q w else if U w then q w + 1 else 0

/-- If both ends are capped below m, a surviving term cannot be pure. -/
theorem edge_support {V : Type} [DecidableEq V] {m : Nat}
    {cap p : V → Nat} {u v : V} (huv : u ≠ v)
    (hcu : cap u ≤ m-1) (hcv : cap v ≤ m-1)
    {r s : Nat} (hrs : r+s=m-1) (hbox : Box cap (EdgeTerm p u v r s)) :
    0 < r ∧ 0 < s ∧ Supp (EdgeTerm p u v r s) (fun w => 0 < p w ∨ w=u ∨ w=v) := by
  have hr := hbox u
  have hs := hbox v
  simp [EdgeTerm, huv, Ne.symm huv] at hr hs
  have hrp : 0 < r := by omega
  have hsp : 0 < s := by omega
  refine ⟨hrp, hsp, ?_⟩
  intro w
  unfold EdgeTerm
  by_cases hwu : w=u <;> by_cases hwv : w=v <;> simp_all <;> omega

theorem edge_down {V : Type} [DecidableEq V] {p : V → Nat} {u v : V}
    (huv : u ≠ v) {r s : Nat} (hr : 0 < r) (hs : 0 < s) :
    Down (EdgeTerm p u v r s) =
      EdgeTerm (ShiftMultiplier p u v) u v (r-1) (s-1) := by
  funext w
  unfold Down EdgeTerm ShiftMultiplier
  by_cases hwu : w=u <;> by_cases hwv : w=v <;> simp_all <;> omega

theorem lift_edge_term {V : Type} [DecidableEq V] {q : V → Nat}
    (U : V → Prop) [DecidablePred U] {u v : V} (huv : u ≠ v)
    (hu : U u) (hv : U v) (_hout : ∀ w, ¬ U w → q w=0) (a b : Nat) :
    EdgeTerm (LiftMultiplier U q u v) u v (a+1) (b+1) = Up U (EdgeTerm q u v a b) := by
  funext w
  unfold EdgeTerm LiftMultiplier Up
  by_cases hwu : w=u
  · subst w
    simp [hu, huv]
    omega
  · by_cases hwv : w=v
    · subst w
      simp [hv, Ne.symm huv]
      omega
    · by_cases hw : U w <;> simp [hwu, hwv, hw]

/-- Exact surviving original term -> reduced term, in every heterogeneous cap box. -/
theorem surviving_term_exact {V : Type} [DecidableEq V] {m : Nat} (hm : 3 ≤ m)
    {cap p : V → Nat} {u v : V} (huv : u ≠ v)
    (hcu : cap u ≤ m-1) (hcv : cap v ≤ m-1)
    {r s : Nat} (hrs : r+s=m-1) (hbox : Box cap (EdgeTerm p u v r s)) :
    let U := fun w => 0 < p w ∨ w=u ∨ w=v
    let q := EdgeTerm (ShiftMultiplier p u v) u v (r-1) (s-1)
    (r-1)+(s-1)=m-3 ∧
    (∀ w, U w → q w < cap w - 1) ∧
    (∀ w, ¬ U w → q w=0) := by
  obtain ⟨hr,hs,hU⟩ := edge_support huv hcu hcv hrs hbox
  have h := cap_down hbox hU
  rw [edge_down huv hr hs] at h
  exact ⟨by omega, h⟩

/-- Reduced term -> original, including exact positive support, all caps, and sums. -/
theorem reduced_term_lift {V : Type} [DecidableEq V] {m : Nat} (hm : 3 ≤ m)
    {cap q : V → Nat} (U : V → Prop) [DecidablePred U] {u v : V}
    (huv : u ≠ v) (hu : U u) (hv : U v) (hcap : ∀ w, 0 < cap w)
    (hout : ∀ w, ¬ U w → q w=0) {a b : Nat} (hab : a+b=m-3)
    (hq : ∀ w, U w → EdgeTerm q u v a b w < cap w - 1) :
    (a+1)+(b+1)=m-1 ∧
    Box cap (EdgeTerm (LiftMultiplier U q u v) u v (a+1) (b+1)) ∧
    Supp (EdgeTerm (LiftMultiplier U q u v) u v (a+1) (b+1)) U := by
  have h := cap_up U hcap hq
  rw [← lift_edge_term U huv hu hv hout a b] at h
  exact ⟨by omega,h⟩

/-- Parity compression: count the actual odd gaps, not just their parity. -/
def oddCount : List Nat → Nat
  | [] => 0
  | a::as => a % 2 + oddCount as

def halfSum : List Nat → Nat
  | [] => 0
  | a::as => a / 2 + halfSum as

theorem gap_sum (ls : List Nat) : ls.sum = 2*halfSum ls + oddCount ls := by
  induction ls with
  | nil => rfl
  | cons a as ih =>
    simp [halfSum, oddCount, List.sum_cons]
    omega

theorem gap_parity (ls : List Nat) : ls.sum % 2 = oddCount ls % 2 := by
  have h := gap_sum ls
  omega

/-- A coarsened gap is a concatenation of finer gaps. After compression of all
finer gaps, its parity is unchanged. This is the invariant for the arcs between
successive vertices of maximal deficit. -/
theorem coarse_parity (blocks : List (List Nat)) :
    oddCount (blocks.map List.sum) = oddCount (blocks.map oddCount) := by
  induction blocks with
  | nil => rfl
  | cons a as ih =>
    simp [oddCount, List.map_cons, gap_parity a, ih]

theorem oddCount_le_sum (ls : List Nat) : oddCount ls ≤ ls.sum := by
  have h := gap_sum ls
  omega

theorem oddCount_append (a b : List Nat) : oddCount (a++b) = oddCount a + oddCount b := by
  induction a with
  | nil => simp [oddCount]
  | cons x xs ih => simp [oddCount, ih, Nat.add_assoc]

/-- Refining each gap can only increase the number of odd subgaps. -/
theorem coarse_le_fine (blocks : List (List Nat)) :
    oddCount (blocks.map List.sum) ≤ oddCount blocks.flatten := by
  induction blocks with
  | nil => simp [oddCount]
  | cons a as ih =>
    simp [oddCount, List.flatten_cons, oddCount_append]
    have hp := gap_parity a
    have h := Nat.mod_le (oddCount a) 2
    omega

/-- Merging two maximal-deficit marks separated by a collapsed zero gap
removes only a zero entry; this leaves the odd-gap count unchanged. -/
theorem zero_gaps_irrelevant (ls : List Nat) :
    oddCount (ls.filter (fun x => x != 0)) = oddCount ls := by
  induction ls with
  | nil => rfl
  | cons a as ih =>
    by_cases h : a = 0
    · simp [h, oddCount, ih]
    · simp [h, oddCount, ih]

/-- Local arithmetic of deficit after selecting capped vertices, taking the
minimum cap in each even-gap component, and shifting the support. -/
theorem deficit_step (m c : Nat) (hc : 1 ≤ c) (hcm : c < m) (hm : 3 ≤ m) :
    (m-2)-(c-1) = (m-c)-1 ∧ c-1 ≤ m-2 := by omega

theorem max_deficit_of_min (m a b : Nat) (ha : a ≤ m) (hb : b ≤ m) :
    m - min a b = max (m-a) (m-b) := by omega

/-- Ordinary odd-cycle torsion grade, n = 2*l+1. -/
def cycleDegree (m l : Nat) : Nat := (m-1)+l*(m-2)

/-- The grade cost of the residual path shifts and full-support descent
is exactly one less than the ordinary cycle grade, regardless of q. -/
theorem degree_step (m l r : Nat) (hm : 4 ≤ m) (hr : r ≤ l) :
    (l-r)*(m-2) + (2*r+1) + cycleDegree (m-2) r + 1 = cycleDegree m l := by
  unfold cycleDegree
  have h1 : m-2-1 = m-3 := by omega
  have h2 : m-2-2 = m-4 := by omega
  rw [h1,h2]
  have h3 : m-2 = (m-4)+2 := by omega
  have h4 : l = (l-r)+r := by omega
  have h5 : l*(m-2) = (l-r)*(m-2)+r*(m-2) := by
    calc
      l*(m-2) = ((l-r)+r)*(m-2) := congrArg (fun x => x*(m-2)) h4
      _ = (l-r)*(m-2)+r*(m-2) := Nat.add_mul ..
  have h6 : r*(m-2) = r*(m-4)+r*2 := by rw [h3,Nat.mul_add]
  omega

/-- Terminal index and the exact exceptional grade depend only on the
largest original deficit, not the intermediate contraction lengths. -/
theorem terminal_index (m D : Nat) (hD : 2*D ≤ m) :
    m-2*D = 2*(m-D)-m := by omega

theorem degree_separation (m l D : Nat) (hm : 2*D+2 ≤ m) (hD : 0 < D) :
    cycleDegree m l - D < cycleDegree m l := by
  have h : m-1 ≤ cycleDegree m l := by simp [cycleDegree]
  omega

/-- Telescoping the grade formula through a list of odd-cycle reductions. -/
inductive GradeChain : Nat → Nat → Nat → Nat → Prop
  | done (m l : Nat) : GradeChain m l 0 (cycleDegree m l)
  | step {m l r D g : Nat} (hm : 4 ≤ m) (hr : r ≤ l)
      (h : GradeChain (m-2) r D g) :
      GradeChain m l (D+1) ((l-r)*(m-2)+(2*r+1)+g)

theorem grade_chain_exact {m l D g : Nat} (h : GradeChain m l D g) :
    g + D = cycleDegree m l := by
  induction h with
  | done m l => simp
  | step hm hr h ih =>
    have hs := degree_step _ _ _ hm hr
    omega

/-- Coefficient of a multiplied edge relation at an actual allowed row.
The existential is unambiguous: distinct (r,s) give distinct exponent vectors. -/
noncomputable def edgeCoeff {V : Type} [DecidableEq V] (m : Nat)
    (p : V → Nat) (u v : V) (e : V → Nat) : Int := by
  classical
  exact if ∃ r s : Nat, r+s=m-1 ∧ EdgeTerm p u v r s=e then 1 else 0

theorem edge_term_injective {V : Type} [DecidableEq V] {p : V → Nat}
    {u v : V} (huv : u ≠ v) {r s r' s' : Nat}
    (h : EdgeTerm p u v r s = EdgeTerm p u v r' s') : r=r' ∧ s=s' := by
  have hu := congrFun h u
  have hv := congrFun h v
  simp [EdgeTerm, huv, Ne.symm huv] at hu hv
  exact ⟨by omega,by omega⟩

/-- The full reduced monomial basis on a fixed positive support. -/
def RedRow {V : Type} (cap : V → Nat) (U : V → Prop) :=
  {q : V → Nat // (∀ v, U v → q v < cap v - 1) ∧ (∀ v, ¬ U v → q v=0)}

theorem lift_shift_multiplier {V : Type} [DecidableEq V] {p : V → Nat}
    (U : V → Prop) [DecidablePred U] {u v : V}
    (h : ∀ w, U w ↔ 0 < p w ∨ w=u ∨ w=v) :
    LiftMultiplier U (ShiftMultiplier p u v) u v = p := by
  funext w
  by_cases hu : w=u
  · simp [LiftMultiplier, ShiftMultiplier, hu]
  · by_cases hv : w=v
    · simp [LiftMultiplier, ShiftMultiplier, hv]
    · by_cases hw : U w
      · have hp : 0 < p w := by simpa [hu,hv] using (h w).1 hw
        simp [LiftMultiplier,ShiftMultiplier,hu,hv,hw]
        omega
      · have hp : p w=0 := by
          have hh : ¬ 0 < p w := fun hh => hw ((h w).2 (Or.inl hh))
          omega
        simp [LiftMultiplier,hu,hv,hw,hp]

theorem shift_lift_multiplier {V : Type} [DecidableEq V] {q : V → Nat}
    (U : V → Prop) [DecidablePred U] {u v : V}
    (hout : ∀ w, ¬ U w → q w=0) :
    ShiftMultiplier (LiftMultiplier U q u v) u v = q := by
  funext w
  by_cases hu : w=u
  · simp [LiftMultiplier,ShiftMultiplier,hu]
  · by_cases hv : w=v
    · simp [LiftMultiplier,ShiftMultiplier,hv]
    · by_cases hw : U w
      · simp [LiftMultiplier,ShiftMultiplier,hu,hv,hw]
      · simp [LiftMultiplier,ShiftMultiplier,hu,hv,hw,hout w hw]

theorem lifted_support {V : Type} [DecidableEq V] {q : V → Nat}
    (U : V → Prop) [DecidablePred U] {u v : V} (hu : U u) (hv : U v) :
    ∀ w, U w ↔ 0 < LiftMultiplier U q u v w ∨ w=u ∨ w=v := by
  intro w
  by_cases hwu : w=u
  · subst w
    simp [hu]
  · by_cases hwv : w=v
    · subst w
      simp [hv]
    · by_cases hw : U w <;> simp [LiftMultiplier,hwu,hwv,hw]

/-- Actual integer relation-column equality on the shifted basis. The proof
uses the surviving-term and inverse maps, not equality of rational ranks. -/
theorem column_exact {V : Type} [DecidableEq V] {m : Nat} (hm : 3 ≤ m)
    {cap p : V → Nat} {u v : V} (huv : u ≠ v)
    (U : V → Prop) [DecidablePred U] (hcap : ∀ w, 0 < cap w)
    (hcu : cap u ≤ m-1) (hcv : cap v ≤ m-1)
    (hU : ∀ w, U w ↔ 0 < p w ∨ w=u ∨ w=v) (q : RedRow cap U) :
    edgeCoeff m p u v (Up U q.val) =
      edgeCoeff (m-2) (ShiftMultiplier p u v) u v q.val := by
  classical
  have hu : U u := (hU u).2 (Or.inr (Or.inl rfl))
  have hv : U v := (hU v).2 (Or.inr (Or.inr rfl))
  have hbox := (cap_up U hcap q.property.1).1
  have hiff : (∃ r s : Nat, r+s=m-1 ∧ EdgeTerm p u v r s=Up U q.val) ↔
      (∃ a b : Nat, a+b=m-2-1 ∧ EdgeTerm (ShiftMultiplier p u v) u v a b=q.val) := by
    constructor
    · rintro ⟨r,s,hrs,he⟩
      have hb : Box cap (EdgeTerm p u v r s) := by rw [he]; exact hbox
      obtain ⟨hr,hs,_⟩ := edge_support huv hcu hcv hrs hb
      refine ⟨r-1,s-1,by omega,?_⟩
      rw [← edge_down huv hr hs,he,down_up U q.property.2]
    · rintro ⟨a,b,hab,he⟩
      refine ⟨a+1,b+1,by omega,?_⟩
      have hh := lift_edge_term (q := ShiftMultiplier p u v) U huv hu hv
        (by intro w hw; by_cases hwu : w=u
            · subst w; exact False.elim (hw hu)
            · by_cases hwv : w=v
              · subst w; exact False.elim (hw hv)
              · have hp : p w=0 := by
                  have hn : ¬ 0 < p w := fun hn => hw ((hU w).2 (Or.inl hn))
                  omega
                simp [ShiftMultiplier,hwu,hwv,hp]) a b
      rw [lift_shift_multiplier U hU, he] at hh
      exact hh
  simp [edgeCoeff,hiff]

/-- Every original column whose positive support is not U restricts to zero
on the U summand. This supplies the direct support decomposition. -/
theorem off_support_column_zero {V : Type} [DecidableEq V] {m : Nat}
    {cap p : V → Nat} {u v : V} (huv : u ≠ v)
    (U : V → Prop) [DecidablePred U] (hcap : ∀ w, 0 < cap w)
    (hcu : cap u ≤ m-1) (hcv : cap v ≤ m-1)
    (hU : ¬ ∀ w, U w ↔ 0 < p w ∨ w=u ∨ w=v) (q : RedRow cap U) :
    edgeCoeff m p u v (Up U q.val)=0 := by
  classical
  have hnone : ¬ ∃ r s : Nat, r+s=m-1 ∧ EdgeTerm p u v r s=Up U q.val := by
    rintro ⟨r,s,hrs,he⟩
    have hb := (cap_up U hcap q.property.1).1
    have hs := (cap_up U hcap q.property.1).2
    rw [← he] at hb hs
    obtain ⟨_,_,ht⟩ := edge_support huv hcu hcv hrs hb
    apply hU
    intro w
    exact (hs w).symm.trans (ht w)
  simp [edgeCoeff,hnone]

/-- Finite integer linear combinations, on an arbitrary basis type X. -/
inductive ZSpan {X : Type} (S : (X → Int) → Prop) : (X → Int) → Prop
  | zero : ZSpan S (fun _ => 0)
  | gen {f} (h : S f) : ZSpan S f
  | add {f g} (hf : ZSpan S f) (hg : ZSpan S g) : ZSpan S (fun x => f x + g x)
  | smul (a : Int) {f} (hf : ZSpan S f) : ZSpan S (fun x => a * f x)

theorem span_mono {X : Type} {S T : (X → Int) → Prop}
    (h : ∀ f, S f → ZSpan T f) {f} (hf : ZSpan S f) : ZSpan T f := by
  induction hf with
  | zero => exact ZSpan.zero
  | gen hs => exact h _ hs
  | add _ _ h1 h2 => exact ZSpan.add h1 h2
  | smul a _ h1 => exact ZSpan.smul a h1

/-- Restrict the original relation lattice to the U monomial summand,
transported to its reduced basis. -/
noncomputable def OrigGen {V : Type} [DecidableEq V] (m : Nat) (cap : V → Nat)
    (U : V → Prop) [DecidablePred U] (adj : V → V → Prop)
    (f : RedRow cap U → Int) : Prop :=
  ∃ p u v, adj u v ∧ f = fun q => edgeCoeff m p u v (Up U q.val)

/-- Relations of the induced graph on U in the actual smaller cap box. -/
noncomputable def RedGen {V : Type} [DecidableEq V] (m : Nat) (cap : V → Nat)
    (U : V → Prop) (adj : V → V → Prop)
    (f : RedRow cap U → Int) : Prop :=
  ∃ p u v, adj u v ∧ U u ∧ U v ∧ (∀ w, ¬ U w → p w=0) ∧
    f = fun q => edgeCoeff (m-2) p u v q.val

/-- Exact equality of integral relation spans after heterogeneous support
shift, for every loopless graph (finiteness needed only for finite-rank Smith
normal form). This is an actual Z-span equivalence, not a rank test. -/
theorem relation_span_exact {V : Type} [DecidableEq V] {m : Nat} (hm : 3 ≤ m)
    (cap : V → Nat) (U : V → Prop) [DecidablePred U] (adj : V → V → Prop)
    (hloop : ∀ u v, adj u v → u ≠ v)
    (hcap : ∀ w, 0 < cap w ∧ cap w ≤ m-1) (f : RedRow cap U → Int) :
    ZSpan (OrigGen m cap U adj) f ↔ ZSpan (RedGen m cap U adj) f := by
  classical
  constructor
  · apply span_mono
    intro g hg
    obtain ⟨p,u,v,ha,rfl⟩ := hg
    by_cases hU : ∀ w, U w ↔ 0 < p w ∨ w=u ∨ w=v
    · have hu : U u := (hU u).2 (Or.inr (Or.inl rfl))
      have hv : U v := (hU v).2 (Or.inr (Or.inr rfl))
      apply ZSpan.gen
      refine ⟨ShiftMultiplier p u v,u,v,ha,hu,hv,?_,?_⟩
      · intro w hw
        have hn : ¬ (0 < p w ∨ w=u ∨ w=v) := fun hn => hw ((hU w).2 hn)
        have hp : p w=0 := by omega
        have hwu : w≠u := fun h => hn (Or.inr (Or.inl h))
        have hwv : w≠v := fun h => hn (Or.inr (Or.inr h))
        simp [ShiftMultiplier,hp,hwu,hwv]
      · funext q
        exact column_exact hm (hloop u v ha) U (fun w => (hcap w).1) (hcap u).2 (hcap v).2 hU q
    · have hz : (fun q : RedRow cap U => edgeCoeff m p u v (Up U q.val)) = fun _ => 0 := by
        funext q
        exact off_support_column_zero (hloop u v ha) U (fun w => (hcap w).1) (hcap u).2 (hcap v).2 hU q
      rw [hz]
      exact ZSpan.zero
  · apply span_mono
    intro g hg
    obtain ⟨p,u,v,ha,hu,hv,hout,rfl⟩ := hg
    apply ZSpan.gen
    refine ⟨LiftMultiplier U p u v,u,v,ha,?_⟩
    funext q
    have hh := column_exact hm (hloop u v ha) U (fun w => (hcap w).1) (hcap u).2 (hcap v).2
      (lifted_support U (q := p) hu hv) q
    rw [shift_lift_multiplier U hout] at hh
    exact hh.symm

#print axioms edge_term_injective
#print axioms lift_shift_multiplier
#print axioms shift_lift_multiplier
#print axioms lifted_support
#print axioms column_exact
#print axioms off_support_column_zero
#print axioms span_mono
#print axioms relation_span_exact

#print axioms cap_down
#print axioms cap_up
#print axioms up_down
#print axioms down_up
#print axioms edge_support
#print axioms edge_down
#print axioms lift_edge_term
#print axioms surviving_term_exact
#print axioms reduced_term_lift
#print axioms gap_sum
#print axioms gap_parity
#print axioms coarse_parity
#print axioms coarse_le_fine
#print axioms zero_gaps_irrelevant
#print axioms deficit_step
#print axioms max_deficit_of_min
#print axioms degree_step
#print axioms terminal_index
#print axioms degree_separation
#print axioms grade_chain_exact

end MixedCycleCaps30
