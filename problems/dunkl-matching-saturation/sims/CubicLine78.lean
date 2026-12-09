import Std

namespace CubicLine78

variable {V : Type}

/-- At most three distinct neighbors; the graph is not silently assumed finite. -/
def AtMostThree (A : V → V → Prop) : Prop :=
  ∀ x a b c d, A x a → A x b → A x c → A x d →
    a=b ∨ a=c ∨ a=d ∨ b=c ∨ b=d ∨ c=d

/-- At least three distinct neighbors. Together these are cubicity. -/
def AtLeastThree (A : V → V → Prop) : Prop :=
  ∀ x, ∃ a b c, a≠b ∧ a≠c ∧ b≠c ∧ A x a ∧ A x b ∧ A x c

def TriangleFree (A : V → V → Prop) : Prop :=
  ∀ a b c, A a b → A b c → ¬ A a c

inductive Walk (A : V → V → Prop) : V → V → Prop
  | refl (a : V) : Walk A a a
  | step {a b c : V} : Walk A a b → A b c → Walk A a c

def Connected (A : V → V → Prop) : Prop := ∀ a b, Walk A a b

def Six (a b u v c d x : V) : Prop :=
  x=a ∨ x=b ∨ x=u ∨ x=v ∨ x=c ∨ x=d

theorem closed_walk {A : V → V → Prop} (S : V → Prop)
    (H : ∀ x y, S x → A x y → S y) {a b : V} (ha : S a) (w : Walk A a b) : S b := by
  induction w with
  | refl => exact ha
  | step _ e ih => exact H _ _ ih e

theorem neighbors_exhausted {A : V → V → Prop} (hm : AtMostThree A)
    {x a b c y : V} (hab : a≠b) (hac : a≠c) (hbc : b≠c)
    (ha : A x a) (hb : A x b) (hc : A x c) (hy : A x y) :
    y=a ∨ y=b ∨ y=c := by
  rcases hm x a b c y ha hb hc hy with h|h|h|h|h|h
  · exact False.elim (hab h)
  · exact False.elim (hac h)
  · exact Or.inl h.symm
  · exact False.elim (hbc h)
  · exact Or.inr (Or.inl h.symm)
  · exact Or.inr (Or.inr h.symm)

theorem three_from_three {A : V → V → Prop} (hl : AtLeastThree A)
    {x a b c : V} (H : ∀ y, A x y → y=a ∨ y=b ∨ y=c) :
    A x a ∧ A x b ∧ A x c := by
  obtain ⟨p,q,r,hpq,hpr,hqr,hp,hq,hr⟩ := hl x
  have Hp := H p hp
  have Hq := H q hq
  have Hr := H r hr
  grind

/-- A cubic connected triangle-free graph with a seventh vertex cannot have
    both outer stars trapped in the six vertices of a K3,3 configuration.
    Exact local hypotheses use actual graph adjacency, not a surrogate rank. -/
theorem escape_neighbor {A : V → V → Prop} (hm : AtMostThree A) (hl : AtLeastThree A)
    (hs : ∀ x y, A x y → A y x) (ht : TriangleFree A) (hc : Connected A)
    {a b u v c d w : V}
    (hab : a≠b) (hau : a≠u) (hav : a≠v) (hac : a≠c) (had : a≠d)
    (hbu : b≠u) (hbv : b≠v) (hbc : b≠c) (hbd : b≠d)
    (huv : u≠v) (huc : u≠c) (hud : u≠d) (hvc : v≠c) (hvd : v≠d) (hcd : c≠d)
    (eab : A a b) (eau : A a u) (eav : A a v) (ebc : A b c) (ebd : A b d)
    (hw : ¬ Six a b u v c d w) :
    ∃ t z, (t=c ∨ t=d) ∧ A t z ∧ z≠b ∧ z≠a ∧ z≠u ∧ z≠v := by
  classical
  by_cases H : ∃ t z, (t=c ∨ t=d) ∧ A t z ∧ z≠b ∧ z≠a ∧ z≠u ∧ z≠v
  · exact H
  exfalso
  have trap : ∀ t, t=c ∨ t=d → ∀ z, A t z → z=b ∨ z=u ∨ z=v := by
    intro t htz z etz
    have noA : z≠a := by
      intro hza
      subst z
      have ebt : A b t := by
        rcases htz with h|h
        · simpa [h] using ebc
        · simpa [h] using ebd
      exact ht a b t eab ebt (hs t a etz)
    by_cases hzB : z=b
    · exact Or.inl hzB
    by_cases hzU : z=u
    · exact Or.inr (Or.inl hzU)
    by_cases hzV : z=v
    · exact Or.inr (Or.inr hzV)
    exact False.elim (H ⟨t,z,htz,etz,hzB,noA,hzU,hzV⟩)
  have ec : A c b ∧ A c u ∧ A c v := three_from_three hl (trap c (Or.inl rfl))
  have ed : A d b ∧ A d u ∧ A d v := three_from_three hl (trap d (Or.inr rfl))
  have ca : ∀ y, A a y → Six a b u v c d y := by
    intro y ey
    have h := neighbors_exhausted hm hbu hbv huv eab eau eav ey
    unfold Six; grind
  have cb : ∀ y, A b y → Six a b u v c d y := by
    intro y ey
    have h := neighbors_exhausted hm hac had hcd (hs a b eab) ebc ebd ey
    unfold Six; grind
  have cu : ∀ y, A u y → Six a b u v c d y := by
    intro y ey
    have h := neighbors_exhausted hm hac had hcd (hs a u eau) (hs c u ec.2.1) (hs d u ed.2.1) ey
    unfold Six; grind
  have cv : ∀ y, A v y → Six a b u v c d y := by
    intro y ey
    have h := neighbors_exhausted hm hac had hcd (hs a v eav) (hs c v ec.2.2) (hs d v ed.2.2) ey
    unfold Six; grind
  have cc : ∀ y, A c y → Six a b u v c d y := by
    intro y ey
    have h := trap c (Or.inl rfl) y ey
    unfold Six; grind
  have cd' : ∀ y, A d y → Six a b u v c d y := by
    intro y ey
    have h := trap d (Or.inr rfl) y ey
    unfold Six; grind
  have closed : ∀ x y, Six a b u v c d x → A x y → Six a b u v c d y := by
    intro x y hx exy
    unfold Six at hx
    rcases hx with h|h|h|h|h|h <;> subst x
    · exact ca y exy
    · exact cb y exy
    · exact cu y exy
    · exact cv y exy
    · exact cc y exy
    · exact cd' y exy
  exact hw (closed_walk (Six a b u v c d) closed (Or.inl rfl) (hc a w))

open Lean.Grind

/-- Coefficient of a squarefree monomial in a product of disjoint edge differences.
    The membership indicator is literal; the field is not specialized. -/
def bit {R : Type} [CommRing R] (S : V → Bool) (x : V) : R := if S x then 1 else 0

def edgeCoeff {R : Type} [CommRing R] (S : V → Bool) (x y : V) : R :=
  bit S x - bit S y

/-- The actual local comparison: on the first star all three selected
    variables occur once; on the second star neither of e,f occurs. -/
theorem defect_comparison {R : Type} [CommRing R] (S T : V → Bool)
    (c1 c2 : R) (e f h j g r i s : V)
    (Sh : S h = true) (Sj : S j = false) (Sg : S g = true) (Sr : S r = false)
    (Si : S i = true) (Ss : S s = false) (Te : T e = false) (Tf : T f = false)
    (H : c1 * (edgeCoeff S h j * edgeCoeff S g r * edgeCoeff S i s) =
         c2 * (edgeCoeff T e f * edgeCoeff T g r * edgeCoeff T i s)) : c1=0 := by
  simp [edgeCoeff,bit,Sh,Sj,Sg,Sr,Si,Ss,Te,Tf] at H
  grind

/-- The distinct-partner transposition identity, over every characteristic. -/
theorem swap_two {R : Type} [CommRing R] (x y a b : R) :
    (x-a)*(y-b)-(y-a)*(x-b)=(x-y)*(a-b) := by grind

/-- A cut of an acyclic connected component in a cubic graph after deleting
    one vertex: degree-sum formula 3*s-t=2*(s-1)+boundary. A boundary of
    size at most two forces every vertex to be among the deleted vertex's
    neighbors, hence no nontrivial connected component in a triangle-free graph. -/
theorem tree_cut_bound (s t boundary : Nat) (hs : 1≤s) (ht : t≤s)
    (degreeSum : 3*s-t=2*(s-1)+boundary) (hb : boundary≤2) : s=t := by omega

#print axioms closed_walk
#print axioms neighbors_exhausted
#print axioms three_from_three
#print axioms escape_neighbor
#print axioms defect_comparison
#print axioms swap_two
#print axioms tree_cut_bound
end CubicLine78
