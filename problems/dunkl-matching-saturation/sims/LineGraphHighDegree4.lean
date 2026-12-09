import Std

namespace LineGraphHighDegree4

set_option linter.unusedVariables false

variable {V : Type}

/-- The vertex-local upper degree bound, not a global regularity hypothesis. -/
def AtMost3At (A : V → V → Prop) (x : V) : Prop :=
  ∀ a b c d, A x a → A x b → A x c → A x d →
    a=b ∨ a=c ∨ a=d ∨ b=c ∨ b=d ∨ c=d

def Min3 (A : V → V → Prop) : Prop :=
  ∀ x, ∃ a b c, a≠b ∧ a≠c ∧ b≠c ∧ A x a ∧ A x b ∧ A x c

def TriangleFree (A : V → V → Prop) : Prop :=
  ∀ x y z, A x y → A y z → ¬ A x z

inductive Walk (A : V → V → Prop) : V → V → Prop
  | refl (a : V) : Walk A a a
  | step {a b c : V} : Walk A a b → A b c → Walk A a c

def Connected (A : V → V → Prop) : Prop := ∀ a b, Walk A a b

def Six (a b u v c d x : V) : Prop :=
  x=a ∨ x=b ∨ x=u ∨ x=v ∨ x=c ∨ x=d

theorem only3 {A : V → V → Prop} {x p q r y : V}
    (H : AtMost3At A x) (hpq : p≠q) (hpr : p≠r) (hqr : q≠r)
    (hp : A x p) (hq : A x q) (hr : A x r) (hy : A x y) :
    y=p ∨ y=q ∨ y=r := by
  have h := H p q r y hp hq hr hy
  grind

theorem three_neighbors {A : V → V → Prop} (H : Min3 A) {x p q r : V}
    (closed : ∀ y, A x y → y=p ∨ y=q ∨ y=r) : A x p ∧ A x q ∧ A x r := by
  obtain ⟨i,j,k,hij,hik,hjk,hi,hj,hk⟩ := H x
  have h1 := closed i hi
  have h2 := closed j hj
  have h3 := closed k hk
  grind

theorem walk_closed {A : V → V → Prop} {S : V → Prop}
    (closed : ∀ x y, S x → A x y → S y) {a b : V} (ha : S a) (w : Walk A a b) : S b := by
  induction w with
  | refl => exact ha
  | step _ e ih => exact closed _ _ ih e

/-- Exact mixed-degree escape alternative. For the cubic-cubic edge ab,
    either an outer center has degree >3, or an outer neighbor permits a
    defect comparison (outside the two old endpoints, or itself degree >3).
    Otherwise the six-vertex set is closed, contradicting connectedness. -/
theorem mixed_escape {A : V → V → Prop}
    (mn : Min3 A) (sym : ∀ x y, A x y → A y x)
    (tf : TriangleFree A) (conn : Connected A)
    {a b u v c d w : V}
    (ma : AtMost3At A a) (mb : AtMost3At A b)
    (hab : a≠b) (hau : a≠u) (hav : a≠v) (hac : a≠c) (had : a≠d)
    (hbu : b≠u) (hbv : b≠v) (hbc : b≠c) (hbd : b≠d)
    (huv : u≠v) (huc : u≠c) (hud : u≠d) (hvc : v≠c) (hvd : v≠d) (hcd : c≠d)
    (eab : A a b) (eau : A a u) (eav : A a v) (ebc : A b c) (ebd : A b d)
    (hw : ¬ Six a b u v c d w) :
    (¬ AtMost3At A c ∨ ¬ AtMost3At A d) ∨
    ∃ t z, (t=c ∨ t=d) ∧ A t z ∧ z≠b ∧
      ((z≠a ∧ z≠u ∧ z≠v) ∨ ¬ AtMost3At A z) := by
  classical
  by_cases H : (¬ AtMost3At A c ∨ ¬ AtMost3At A d) ∨
    ∃ t z, (t=c ∨ t=d) ∧ A t z ∧ z≠b ∧
      ((z≠a ∧ z≠u ∧ z≠v) ∨ ¬ AtMost3At A z)
  · exact H
  exfalso
  have mc : AtMost3At A c := by
    by_cases hc : AtMost3At A c
    · exact hc
    · exact False.elim (H (Or.inl (Or.inl hc)))
  have md : AtMost3At A d := by
    by_cases hd : AtMost3At A d
    · exact hd
    · exact False.elim (H (Or.inl (Or.inr hd)))
  have trap : ∀ t, t=c ∨ t=d → ∀ z, A t z → z=b ∨ z=u ∨ z=v := by
    intro t ht z etz
    have ebt : A b t := by rcases ht with h|h <;> subst t <;> assumption
    have hza : z≠a := by
      intro h; subst z; exact tf a b t eab ebt (sym t a etz)
    by_cases hzb : z=b
    · exact Or.inl hzb
    by_cases hzu : z=u
    · exact Or.inr (Or.inl hzu)
    by_cases hzv : z=v
    · exact Or.inr (Or.inr hzv)
    exact False.elim (H (Or.inr ⟨t,z,ht,etz,hzb,Or.inl ⟨hza,hzu,hzv⟩⟩))
  have ec := three_neighbors mn (trap c (Or.inl rfl))
  have ed := three_neighbors mn (trap d (Or.inr rfl))
  have mu : AtMost3At A u := by
    by_cases hu : AtMost3At A u
    · exact hu
    · exact False.elim (H (Or.inr ⟨c,u,Or.inl rfl,ec.2.1,hbu.symm,Or.inr hu⟩))
  have mv : AtMost3At A v := by
    by_cases hv : AtMost3At A v
    · exact hv
    · exact False.elim (H (Or.inr ⟨c,v,Or.inl rfl,ec.2.2,hbv.symm,Or.inr hv⟩))
  have ca : ∀ y, A a y → Six a b u v c d y := by
    intro y ey; have h := only3 ma hbu hbv huv eab eau eav ey
    unfold Six; grind
  have cb : ∀ y, A b y → Six a b u v c d y := by
    intro y ey; have h := only3 mb hac had hcd (sym a b eab) ebc ebd ey
    unfold Six; grind
  have cu : ∀ y, A u y → Six a b u v c d y := by
    intro y ey
    have h := only3 mu hac had hcd (sym a u eau) (sym c u ec.2.1) (sym d u ed.2.1) ey
    unfold Six; grind
  have cv : ∀ y, A v y → Six a b u v c d y := by
    intro y ey
    have h := only3 mv hac had hcd (sym a v eav) (sym c v ec.2.2) (sym d v ed.2.2) ey
    unfold Six; grind
  have cc : ∀ y, A c y → Six a b u v c d y := by
    intro y ey; have h := trap c (Or.inl rfl) y ey; unfold Six; grind
  have cd' : ∀ y, A d y → Six a b u v c d y := by
    intro y ey; have h := trap d (Or.inr rfl) y ey; unfold Six; grind
  have closed : ∀ x y, Six a b u v c d x → A x y → Six a b u v c d y := by
    intro x y hx exy
    unfold Six at hx
    rcases hx with h|h|h|h|h|h <;> subst x <;> first | exact ca y exy | exact cb y exy | exact cu y exy | exact cv y exy | exact cc y exy | exact cd' y exy
  exact hw (walk_closed closed (Or.inl rfl) (conn a w))

/-- Forest side of a cut: min degree 3, at least two vertices, and at most
    four boundary edges force exactly one internal edge, both ends cubic.
    `excess` is the sum of degrees minus three per vertex. -/
theorem four_cut_tree (s components boundary excess : Nat)
    (hs : 2 ≤ s) (hc : 1 ≤ components) (hcs : components ≤ s)
    (h : 3*s+excess=2*(s-components)+boundary) (hb : boundary≤4) :
    s=2 ∧ components=1 ∧ boundary=4 ∧ excess=0 := by omega

/-- A cubic star deletion: at most two crossing edges and minimum degree
    at least three before deletion force every tree vertex adjacent to a. -/
theorem cubic_star_tree (s t components boundary excess : Nat)
    (hc : 1 ≤ components) (hcs : components≤s) (ht : t≤s)
    (h : 3*s+excess=2*(s-components)+boundary+t) (hb : boundary≤2) :
    s=t ∧ components=1 ∧ boundary=2 ∧ excess=0 := by omega

/-- If a two-vertex acyclic cut side has both ends cubic, two cut edges
    at a noncubic common center are impossible in a triangle-free graph. -/
theorem high_center_cut_impossible {A : V → V → Prop} {a p q u v : V}
    (tf : TriangleFree A) (sym : ∀ x y, A x y → A y x)
    (ha : ¬ AtMost3At A a) (hp : AtMost3At A p) (hq : AtMost3At A q)
    (epq : A p q) (eu : A a u) (ev : A a v) (huv : u≠v)
    (crossU : (a=p ∨ a=q) ∨ (u=p ∨ u=q))
    (crossV : (a=p ∨ a=q) ∨ (v=p ∨ v=q)) : False := by
  have hpa : a≠p := by intro h; subst a; exact ha hp
  have hqa : a≠q := by intro h; subst a; exact ha hq
  have hu : u=p ∨ u=q := by grind
  have hv : v=p ∨ v=q := by grind
  rcases hu with h|h <;> rcases hv with j|j <;> subst u <;> subst v
  · exact huv rfl
  · exact tf p q a epq (sym a q ev) (sym a p eu)
  · exact tf p q a epq (sym a q eu) (sym a p ev)
  · exact huv rfl

/-- A size-four cut meeting both sides of a single bridge must use it
    internally, and each intersection has exactly three boundary edges. -/
theorem bridge_cross_cut (p q internal total : Nat) (hp : 3≤p) (hq : 3≤q)
    (hi : internal≤1) (h : total+2*internal=p+q) (ht : total≤4) :
    p=3 ∧ q=3 ∧ internal=1 ∧ total=4 := by omega

/-- In a bridgeless graph a four-cut with at least two terminal edges has
    exactly two terminal edges and a two-edge residual boundary. -/
theorem two_terminal_cut (t boundary : Nat) (ht : 2≤t) (hb : 2≤boundary)
    (h : t+boundary=4) : t=2 ∧ boundary=2 := by omega

/-- The two standard cut-uncrossing identities force all four nonempty
    corner boundaries to be two and both opposite cross-edge counts zero. -/
theorem uncross_four (i a b o io ab : Nat)
    (hi : 2≤i) (ha : 2≤a) (hb : 2≤b) (ho : 2≤o)
    (h1 : 4=i+o+2*ab) (h2 : 4=a+b+2*io) :
    i=2 ∧ a=2 ∧ b=2 ∧ o=2 ∧ io=0 ∧ ab=0 := by omega

/-- A nonempty terminal singleton corner cannot have all its cut edges
    absent: I-A and I-B are forbidden by triangle-freeness and I-O by
    uncrossing. This is the numerical contradiction. -/
theorem corner_contradiction (ia ib io : Nat) (h : ia+ib+io=2)
    (ha : ia=0) (hb : ib=0) (ho : io=0) : False := by omega

/-- Complement of a forbidden-pair matching on at least four objects
    is connected; any forbidden pair has a two-step permitted path. -/
theorem good_pair_two_step {E : Type} (bad : E → E → Prop)
    (sym : ∀ x y, bad x y → bad y x)
    (matching : ∀ x y z, bad x y → bad x z → y=z)
    {x y z : E} (hxy : x≠y) (hxz : x≠z) (hyz : y≠z) :
    ¬bad x y ∨ (¬bad x z ∧ ¬bad z y) := by
  classical
  by_cases h : bad x y
  · right
    constructor
    · intro hz; exact hyz (matching x y z h hz)
    · intro hz; exact hxz (matching y x z (sym x y h) (sym z y hz))
  · exact Or.inl h

open Lean.Grind

def bit {R : Type} [CommRing R] (S : V → Bool) (x : V) : R := if S x then 1 else 0

def ec {R : Type} [CommRing R] (S : V → Bool) (x y : V) : R := bit S x - bit S y

/-- Elimination of one scalar local defect when the other pair is saturated. -/
theorem compare_full {R : Type} [CommRing R] (S : V → Bool) (c : R)
    (h j g r i s : V)
    (Sh : S h = true) (Sj : S j = false) (Sg : S g = true) (Sr : S r = false)
    (Si : S i = true) (Ss : S s = false)
    (H : c * (ec S h j * ec S g r * ec S i s) = 0) : c=0 := by
  simp [ec,bit,Sh,Sj,Sg,Sr,Si,Ss] at H
  grind

/-- Elimination if the other pair has a local defect avoiding the old pair. -/
theorem compare_defects {R : Type} [CommRing R] (S T : V → Bool) (c1 c2 : R)
    (e f h j g r i s : V)
    (Sh : S h = true) (Sj : S j = false) (Sg : S g = true) (Sr : S r = false)
    (Si : S i = true) (Ss : S s = false) (Te : T e = false) (Tf : T f = false)
    (H : c1 * (ec S h j * ec S g r * ec S i s) =
         c2 * (ec T e f * ec T g r * ec T i s)) : c1=0 := by
  simp [ec,bit,Sh,Sj,Sg,Sr,Si,Ss,Te,Tf] at H
  grind

#print axioms only3
#print axioms three_neighbors
#print axioms walk_closed
#print axioms mixed_escape
#print axioms four_cut_tree
#print axioms cubic_star_tree
#print axioms high_center_cut_impossible
#print axioms bridge_cross_cut
#print axioms two_terminal_cut
#print axioms uncross_four
#print axioms corner_contradiction
#print axioms good_pair_two_step
#print axioms compare_full
#print axioms compare_defects
end LineGraphHighDegree4
