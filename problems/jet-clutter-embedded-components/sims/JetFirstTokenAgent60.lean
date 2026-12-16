import Std

/-! Core graph-token arguments in the first-jet monomial normal form.
    No external libraries. The algebraic identification with the coefficient
    quotient is given in the accompanying manuscript, not assumed as a theorem
    of Lean's Std (which does not supply polynomial quotient rings). -/
namespace JetFirstTokenAgent60

variable {V A : Type} [DecidableEq V]

def shift (c : V → Nat) (u v : V) : V → Nat := fun x =>
  if x = u then c x - 1 else if x = v then c x + 1 else c x

def single (u : V) : V → Nat := fun x => if x = u then 1 else 0

inductive Walk (E : V → V → Prop) : V → V → Nat → Prop where
  | nil (u : V) : Walk E u u 0
  | cons {u v w : V} {n : Nat} : E u v → Walk E v w n → Walk E u w (n+1)

-- A state is killed either by an adjacent pair of tokens or by moving a
-- token along an edge into a previously unoccupied vertex and obtaining a
-- killed state. E is the graph restricted to the active vertex support.
inductive Dead (E : V → V → Prop) : (V → Nat) → Prop where
  | adjacent {c : V → Nat} {u v : V} : E u v → 0 < c u → 0 < c v → Dead E c
  | move {c : V → Nat} {u v : V} : E u v → 0 < c u → c v = 0 →
      Dead E (shift c u v) → Dead E c

theorem shift_at_source (c : V → Nat) (u v : V) : shift c u v u = c u - 1 := by
  simp [shift]

theorem shift_at_target (c : V → Nat) {u v : V} (hne : u ≠ v) :
    shift c u v v = c v + 1 := by
  simp [shift, Ne.symm hne]

theorem shift_other (c : V → Nat) {u v w : V} (hu : w ≠ u) (hv : w ≠ v) :
    shift c u v w = c w := by simp [shift,hu,hv]

-- The two-token proof does not require choosing a shortest or simple path.
-- At any collision along a walk one may stop, since the current state dies.
theorem dead_of_two_connected {E : V → V → Prop} (irrefl : ∀ u, ¬ E u u)
    {u w : V} {n : Nat} (p : Walk E u w n) (c : V → Nat)
    (hne : u ≠ w) (hu : 0 < c u) (hw : 0 < c w) : Dead E c := by
  induction p generalizing c with
  | nil u => exact False.elim (hne rfl)
  | @cons u v w n hev path ih =>
    have huv : u ≠ v := by intro h; subst v; exact irrefl u hev
    by_cases hpos : 0 < c v
    · exact Dead.adjacent hev hu hpos
    · have hzero : c v = 0 := by omega
      have hvw : v ≠ w := by intro h; subst v; omega
      have hnext : 0 < shift c u v v := by rw [shift_at_target c huv]; omega
      have hkeep : 0 < shift c u v w := by rw [shift_other c hne.symm hvw.symm]; exact hw
      exact Dead.move hev hu hzero (ih (shift c u v) hvw hnext hkeep)

theorem dead_of_double_at_nonisolated {E : V → V → Prop} (irrefl : ∀ u, ¬ E u u)
    {c : V → Nat} {u v : V} (hev : E u v) (hu : 2 ≤ c u) : Dead E c := by
  have huv : u ≠ v := by intro h; subst v; exact irrefl u hev
  by_cases hv : 0 < c v
  · exact Dead.adjacent hev (by omega) hv
  · have hz : c v = 0 := by omega
    apply Dead.move hev (by omega) hz
    apply Dead.adjacent hev
    · rw [shift_at_source]; omega
    · rw [shift_at_target c huv]; omega

-- A value in a quotient of monomials, subject to precisely the two types
-- of relations supplied by a first-jet edge. Negative is the sign in the
-- bilinear relation x_u*y_v + x_v*y_u = 0.
structure Model (E : V → V → Prop) [Zero A] [Neg A] where
  value : (V → Nat) → A
  adjacent_zero : ∀ {c u v}, E u v → 0 < c u → 0 < c v → value c = 0
  move_sign : ∀ {c u v}, E u v → 0 < c u → c v = 0 →
    value c = -value (shift c u v)
  neg_zero : -(0 : A) = 0
  neg_neg : ∀ a : A, -(-a) = a

theorem dead_sound {E : V → V → Prop} [Zero A] [Neg A] (M : Model (A := A) E)
    {c : V → Nat} (h : Dead E c) : M.value c = 0 := by
  induction h with
  | adjacent hev hu hv => exact M.adjacent_zero hev hu hv
  | move hev hu hv _ ih => rw [M.move_sign hev hu hv, ih, M.neg_zero]

theorem connected_two_tokens_zero {E : V → V → Prop} [Zero A] [Neg A]
    (M : Model (A := A) E) (irrefl : ∀ u, ¬ E u u) {u w : V} {n : Nat}
    (p : Walk E u w n) (c : V → Nat) (hne : u ≠ w)
    (hu : 0 < c u) (hw : 0 < c w) : M.value c = 0 :=
  dead_sound M (dead_of_two_connected irrefl p c hne hu hw)

theorem double_token_zero {E : V → V → Prop} [Zero A] [Neg A]
    (M : Model (A := A) E) (irrefl : ∀ u, ¬ E u u) {c : V → Nat}
    {u v : V} (hev : E u v) (hu : 2 ≤ c u) : M.value c = 0 :=
  dead_sound M (dead_of_double_at_nonisolated irrefl hev hu)

theorem single_shift {u v : V} (hne : u ≠ v) : shift (single u) u v = single v := by
  funext x
  by_cases hu : x = u
  · subst x; simp [shift,single,hne]
  · by_cases hv : x = v
    · subst x; simp [shift,single,hu]
    · simp [shift,single,hu,hv]

theorem single_edge_sign {E : V → V → Prop} [Zero A] [Neg A]
    (M : Model (A := A) E) (irrefl : ∀ u, ¬ E u u) {u v : V} (h : E u v) :
    M.value (single u) = -M.value (single v) := by
  have hne : u ≠ v := by intro he; subst v; exact irrefl u h
  have hp : 0 < single u u := by simp [single]
  have hz : single u v = 0 := by simp [single,hne.symm]
  rw [M.move_sign h hp hz,single_shift hne]

def negIter [Neg A] : Nat → A → A
  | 0, a => a
  | n+1, a => -negIter n a

theorem negIter_parity [Neg A] (hn : ∀ a : A, -(-a) = a) (n : Nat) (a : A) :
    negIter n a = if n % 2 = 0 then a else -a := by
  induction n with
  | zero => simp [negIter]
  | succ n ih =>
    rw [negIter,ih]
    by_cases h : n%2=0
    · have h' : (n+1)%2 ≠ 0 := by omega
      simp [h,h']
    · have h' : (n+1)%2=0 := by omega
      simp [h,h',hn]

theorem single_walk_sign {E : V → V → Prop} [Zero A] [Neg A]
    (M : Model (A := A) E) (irrefl : ∀ u, ¬ E u u) {u w : V} {n : Nat}
    (p : Walk E u w n) : M.value (single u) = negIter n (M.value (single w)) := by
  induction p with
  | nil => rfl
  | cons h _ ih => rw [single_edge_sign M irrefl h,ih,negIter]

theorem odd_walk_kills_single {E : V → V → Prop} [Zero A] [Neg A]
    (M : Model (A := A) E) (irrefl : ∀ u, ¬ E u u)
    (noTwoTorsion : ∀ a : A, a = -a → a = 0)
    {u : V} {n : Nat} (p : Walk E u u n) (hn : n%2=1) : M.value (single u) = 0 := by
  have he := single_walk_sign M irrefl p
  rw [negIter_parity M.neg_neg] at he
  have ho : n%2 ≠ 0 := by omega
  simp only [ho,ite_false] at he
  exact noTwoTorsion _ he

-- Converse consistency of the one-token signs on a bipartite graph.
theorem walk_color_parity {E : V → V → Prop} (color : V → Bool)
    (hcolor : ∀ {u v}, E u v → color u = !color v) {u w : V} {n : Nat}
    (p : Walk E u w n) : color u = if n%2=0 then color w else !color w := by
  induction p with
  | nil => simp
  | @cons u v w n h path ih =>
    rw [hcolor h,ih]
    by_cases hp : n%2=0
    · have hp' : (n+1)%2 ≠ 0 := by omega
      simp [hp,hp']
    · have hp' : (n+1)%2=0 := by omega
      simp [hp,hp']

theorem bipartite_no_odd_closed_walk {E : V → V → Prop} (color : V → Bool)
    (hcolor : ∀ {u v}, E u v → color u = !color v) {u : V} {n : Nat}
    (p : Walk E u u n) : n%2=0 := by
  have h := walk_color_parity color hcolor p
  by_cases hn : n%2=0
  · exact hn
  · simp [hn] at h

-- The simplified two-neighbor criterion for forests. In a forest two
-- distinct U-neighbors of w cannot belong to one connected component of
-- the induced U-graph (otherwise a cycle would result).
def residual (E : V → V → Prop) (Z : V → Prop) (w : V) : Prop :=
  ¬ Z w ∧ ∀ z, Z z → ¬ E w z

def goodForest (E : V → V → Prop) (Z U : V → Prop) : Prop :=
  (∀ u, U u → residual E Z u) ∧
  (∀ u, U u → ∃ v, U v ∧ E u v) ∧
  (∀ w, residual E Z w → ¬ U w → ∃ u v, U u ∧ U v ∧ u ≠ v ∧ E w u ∧ E w v)

def leafAt (E : V → V → Prop) (w l : V) : Prop := E w l ∧ ∀ x, E l x → x = w

def eligibleCenter (E : V → V → Prop) (w : V) : Prop :=
  (∃ u v, u ≠ v ∧ E w u ∧ E w v) ∧ ∀ l, ¬ leafAt E w l

theorem forest_config_center {E : V → V → Prop} (symm : ∀ {u v}, E u v → E v u)
    {Z U : V → Prop} (hg : goodForest E Z U) {w : V}
    (hw : residual E Z w) (huw : ¬ U w) : eligibleCenter E w := by
  refine ⟨?_,?_⟩
  · obtain ⟨u,v,_,_,hne,hu,hv⟩ := hg.2.2 w hw huw
    exact ⟨u,v,hne,hu,hv⟩
  · intro l hl
    have hlZ : ¬ Z l := fun hz => hw.2 l hz hl.1
    have hres : residual E Z l := by
      refine ⟨hlZ,?_⟩
      intro z hz hel
      have he := hl.2 z hel
      subst z
      exact hw.1 hz
    by_cases hlu : U l
    · obtain ⟨v,hvu,hev⟩ := hg.2.1 l hlu
      have he := hl.2 v hev
      subst v
      exact huw hvu
    · obtain ⟨u,v,_,_,hne,hu,hv⟩ := hg.2.2 l hres hlu
      exact hne ((hl.2 u hu).trans (hl.2 v hv).symm)

-- Conversely choose all nonisolated vertices except w for U, and choose
-- precisely the isolated vertices for Z. The condition holds in any graph;
-- its equivalence to the component criterion uses acyclicity.
theorem forest_center_config {E : V → V → Prop} (irrefl : ∀ u, ¬ E u u)
    (symm : ∀ {u v}, E u v → E v u) {w : V} (hc : eligibleCenter E w) :
    ∃ Z U : V → Prop, goodForest E Z U ∧ residual E Z w ∧ ¬ U w := by
  classical
  let Z : V → Prop := fun u => ∀ v, ¬ E u v
  let U : V → Prop := fun u => (∃ v, E u v) ∧ u ≠ w
  have hres : ∀ u, residual E Z u ↔ ∃ v, E u v := by
    intro u
    constructor
    · intro hu
      apply Classical.byContradiction; intro hn
      exact hu.1 (fun v hv => hn ⟨v,hv⟩)
    · rintro ⟨v,hv⟩
      exact ⟨fun hz => hz v hv,fun z hz h => hz u (symm h)⟩
  obtain ⟨a,b,hab,ha,hb⟩ := hc.1
  have hwa : w ≠ a := by intro he; subst a; exact irrefl w ha
  have hwb : w ≠ b := by intro he; subst b; exact irrefl w hb
  refine ⟨Z,U,⟨?_,?_,?_⟩,(hres w).2 ⟨a,ha⟩,fun h => h.2 rfl⟩
  · intro u hu; exact (hres u).2 hu.1
  · intro u hu
    have hnext : ∃ v, E u v ∧ v ≠ w := by
      apply Classical.byContradiction; intro hn
      have honly : ∀ v, E u v → v = w := by
        intro v hv; apply Classical.byContradiction; intro hne; exact hn ⟨v,hv,hne⟩
      obtain ⟨v,hv⟩ := hu.1
      have he := honly v hv
      subst v
      exact hc.2 u ⟨symm hv,honly⟩
    obtain ⟨v,hv,hvw⟩ := hnext
    exact ⟨v,⟨⟨u,symm hv⟩,hvw⟩,hv⟩
  · intro v hv hnu
    have he : v = w := by
      apply Classical.byContradiction; intro hne
      exact hnu ⟨(hres v).1 hv,hne⟩
    subst v
    exact ⟨a,b,⟨⟨w,symm ha⟩,hwa.symm⟩,⟨⟨w,symm hb⟩,hwb.symm⟩,hab,ha,hb⟩

theorem forest_center_iff_config {E : V → V → Prop} (irrefl : ∀ u, ¬ E u u)
    (symm : ∀ {u v}, E u v → E v u) :
    (∃ w, eligibleCenter E w) ↔
    (∃ Z U : V → Prop, goodForest E Z U ∧ ∃ w, residual E Z w ∧ ¬ U w) := by
  constructor
  · rintro ⟨w,hc⟩
    obtain ⟨Z,U,hg,hw,hn⟩ := forest_center_config irrefl symm hc
    exact ⟨Z,U,hg,w,hw,hn⟩
  · rintro ⟨Z,U,hg,w,hw,hn⟩
    exact ⟨w,forest_config_center symm hg hw hn⟩

#print axioms connected_two_tokens_zero
#print axioms double_token_zero
#print axioms odd_walk_kills_single
#print axioms bipartite_no_odd_closed_walk
#print axioms forest_center_iff_config

end JetFirstTokenAgent60
