import Std

namespace RegularRetract63
open Lean.Grind

-- A graph homomorphism sends an edge to an edge. A vertex of the cap is
-- labelled by one endpoint of a chosen original edge, according to color.
variable {V C : Type}

inductive Vertex (V C : Type) (deficit : V → Nat) (root : C) where
  | copy : Fin 3 → V → Vertex V C deficit root
  | cap : (v : V) → Fin (deficit v) → {c : C // c ≠ root} → Vertex V C deficit root

def label (deficit : V → Nat) (root : C) (color : C → Bool)
    (nbr : V → V) : Vertex V C deficit root → V
  | .copy _ v => v
  | .cap v _ c => if color c = color root then v else nbr v

inductive Adj (E : V → V → Prop) (F : C → C → Prop)
    (deficit : V → Nat) (root : C) (port : Fin 3 → C) :
    Vertex V C deficit root → Vertex V C deficit root → Prop where
  | inCopy (i : Fin 3) (u v : V) (h : E u v) : Adj E F deficit root port (.copy i u) (.copy i v)
  | inCap (v : V) (j : Fin (deficit v)) (a b : {c : C // c ≠ root}) (h : F a b) :
      Adj E F deficit root port (.cap v j a) (.cap v j b)
  | attach (v : V) (j : Fin (deficit v)) (i : Fin 3) (c : {c : C // c ≠ root})
      (h : c.val = port i) : Adj E F deficit root port (.copy i v) (.cap v j c)
  | attachRev (v : V) (j : Fin (deficit v)) (i : Fin 3) (c : {c : C // c ≠ root})
      (h : c.val = port i) : Adj E F deficit root port (.cap v j c) (.copy i v)

theorem labelHom (E : V → V → Prop) (F : C → C → Prop)
    (deficit : V → Nat) (root : C) (color : C → Bool) (nbr : V → V)
    (port : Fin 3 → C)
    (sym : ∀ u v, E u v → E v u)
    (hn : ∀ v, E v (nbr v))
    (hc : ∀ a b, F a b → color a ≠ color b)
    (hp : ∀ i, color (port i) ≠ color root)
    {u v : Vertex V C deficit root} (h : Adj E F deficit root port u v) :
    E (label deficit root color nbr u) (label deficit root color nbr v) := by
  cases h with
  | inCopy i u v h => exact h
  | inCap v j a b h =>
    simp only [label]
    have he := hc a b h
    cases ha : color a.val <;> cases hb : color b.val <;> cases hr : color root <;>
      simp_all
  | attach v j i c h =>
    simp only [label]
    rw [h, ite_eq_right (hp i)]
    exact hn v
  | attachRev v j i c h =>
    simp only [label]
    rw [h, ite_eq_right (hp i)]
    exact sym v (nbr v) (hn v)

theorem retractIdentity (deficit : V → Nat) (root : C) (color : C → Bool)
    (nbr : V → V) (v : V) :
    label deficit root color nbr (.copy 0 v)=v := rfl

-- Universal graph-ring presentations are functorial: composition of a
-- valid assignment with a homomorphism preserves all vertex/edge equations.
section Presentation
variable {R : Type} [Zero R]

def valid (E : V → V → Prop) (f : R → R) (D : R → R → R) (a : V → R) : Prop :=
  (∀ v, f (a v)=0) ∧ (∀ u v, E u v → D (a u) (a v)=0)

theorem pullbackValid {W : Type} (E : V → V → Prop) (F : W → W → Prop)
    (f : R → R) (D : R → R → R) (a : V → R) (r : W → V)
    (hr : ∀ u v, F u v → E (r u) (r v)) (ha : valid E f D a) :
    valid F f D (a ∘ r) := by
  exact ⟨fun v => ha.1 (r v),fun u v h => ha.2 (r u) (r v) (hr u v h)⟩

omit [Zero R] in theorem pullbackRetract {W : Type} (a : V → R) (r : W → V) (i : V → W)
    (h : ∀ v, r (i v)=v) : (a ∘ r) ∘ i = a := by
  funext v
  simp [Function.comp_def,h]
end Presentation

-- Additive direct summand after a retraction; no torsion-free hypotheses.
section Additive
variable {M N : Type} [IntModule M] [IntModule N]

theorem splitElement (s : M → N) (r : N → M)
    (hr : ∀ x y, r (x+y)=r x+r y) (hs : ∀ x, r (s x)=x)
    (hrneg : ∀ x, r (-x)= -r x) (y : N) :
    ∃ x : M, ∃ z : N, r z=0 ∧ y=s x+z := by
  refine ⟨r y,y+(-s (r y)),?_,?_⟩
  · rw [hr,hrneg,hs]
    grind
  · grind

theorem splitUnique (s : M → N) (r : N → M)
    (hr : ∀ x y, r (x+y)=r x+r y) (hs : ∀ x, r (s x)=x)
    (x x' : M) (z z' : N) (hz : r z=0) (hz' : r z'=0)
    (h : s x+z=s x'+z') : x=x' ∧ z=z' := by
  have hh := congrArg r h
  rw [hr,hr,hs,hs,hz,hz'] at hh
  have he : x=x' := by grind
  subst x'
  exact ⟨rfl,by grind⟩
end Additive

-- A connected d-regular bipartite cap minus a vertex cannot split into
-- components: the number of deficient stubs of each component is a
-- positive multiple of d, by summing degrees on the two sides.
theorem capDeficit (d a b edges stubs : Int)
    (hd : 0<d) (ha : d*a=edges) (hb : d*b=edges+stubs)
    (hs : 0<stubs) (hsd : stubs≤d) : stubs=d := by
  have h : d*(b-a)=stubs := by grind
  have hn : 0<b-a := by
    by_cases hn : 0<b-a
    · exact hn
    · have hp := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0≤d) (by omega : b-a≤0)
      omega
  have hx : 0≤b-a-1 := by omega
  have hp := Int.mul_nonneg (by omega : 0≤d) hx
  have hh : d*(b-a-1)=stubs-d := by grind
  omega

theorem capSize (n e K : Int) (_hn : 0≤n) (hk : 1≤K)
    (h : n≤2*e) :
    3*n+(3*n-2*e)*(K-1)≤n*(2*K+1) := by
  have hp := Int.mul_nonneg (by omega : 0≤2*e-n) (by omega : 0≤K-1)
  grind

-- The elementary two ping-pong regions for the unipotent matrices.
-- A nonzero power of A sends |p|<|q| to |p'|>|q'|.
-- We avoid division or real projective-line conventions by using signed
-- integer vectors and the two possible signs of n and q.
theorem pingPositive (n p q : Int) (hn : 1≤n) (hq : 0<q)
    (hp1 : -q<p) (hp2 : p<q) : q<p+2*n*q := by
  have h := Int.mul_le_mul_of_nonneg_right hn (by omega : 0≤q)
  have he : 2*n*q=2*(n*q) := by grind
  omega

theorem pingNegative (n p q : Int) (hn : n≤ -1) (hq : 0<q)
    (hp1 : -q<p) (hp2 : p<q) : p+2*n*q < -q := by
  have h := Int.mul_le_mul_of_nonneg_right hn (by omega : 0≤q)
  have he : 2*n*q=2*(n*q) := by grind
  have hf : (-1 : Int)*q= -q := by grind
  omega

-- Count the vertices of the full three-copy extension and its total
-- deficit in terms of n and e. The cap size bound above is independent of
-- the graph's torsion order except through n.
theorem cubicCount (n e K : Int) :
    3*n+(3*n-2*e)*(K-1)=n*(3*K)-2*e*(K-1) := by grind

#print axioms labelHom
#print axioms retractIdentity
#print axioms pullbackValid
#print axioms pullbackRetract
#print axioms splitElement
#print axioms splitUnique
#print axioms capDeficit
#print axioms capSize
#print axioms pingPositive
#print axioms pingNegative
#print axioms cubicCount
end RegularRetract63
