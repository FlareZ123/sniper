import Std
open Lean.Grind

namespace QuadraticGraphEven19

def Q {K : Type} [CommRing K] (b x y : K) : K := x*x+b*x*y+y*y

theorem artinSchreierForm {K : Type} [CommRing K] (b x t : K) :
    Q b x (b*x*t) = x*x+(b*x)*(b*x)*(t*t+t) := by
  simp [Q]
  grind

theorem rootPair {K : Type} [CommRing K] (h2 : (2 : K)=0) (b x y : K) :
    Q b x (y+b*x) = Q b x y := by
  simp [Q]
  grind

theorem rootPairExhaustive {K : Type} [Field K] (h2 : (2 : K)=0)
    (b x y z : K) : Q b x y = Q b x z ↔ z=y ∨ z=y+b*x := by
  constructor
  · intro h
    have he : (z-y)*(z-y-b*x)=0 := by simp [Q] at h; grind
    have hh : z-y=0 ∨ z-y-b*x=0 := by grind
    grind
  · rintro (rfl | rfl)
    · rfl
    · exact (rootPair h2 b x y).symm

theorem normalizedTraceArgument {K : Type} [Field K] (h2 : (2 : K)=0)
    (b x v : K) (hb : b≠0) (hx : x≠0) :
    ((b*x)⁻¹*(b*x)⁻¹)*(v+x*x) =
      ((b*x)⁻¹*(b*x)⁻¹)*v + b⁻¹*b⁻¹ := by
  grind

theorem neighborExistsIffArtinSchreier {K : Type} [Field K] (h2 : (2 : K)=0)
    (b x : K) (hb : b≠0) (hx : x≠0) (V : K → Prop) :
    (∃ y, V (Q b x y)) ↔
    ∃ v, V v ∧ ∃ t, t*t+t=((b*x)⁻¹*(b*x)⁻¹)*(v+x*x) := by
  constructor
  · rintro ⟨y,hy⟩
    refine ⟨Q b x y,hy,y/(b*x),?_⟩
    simp [Q]
    grind
  · rintro ⟨v,hv,t,ht⟩
    refine ⟨b*x*t,?_⟩
    have he : Q b x (b*x*t)=v := by rw [artinSchreierForm,ht]; grind
    rw [he]
    exact hv

-- A nonzero vertex with at least one loop-inclusive neighbor always has
-- a distinct neighbor, because its two quadratic roots differ by b*x.
theorem distinctNeighbor {K : Type} [Field K] (h2 : (2 : K)=0)
    (b x : K) (hb : b≠0) (hx : x≠0) (V : K → Prop) :
    (∃ y, V (Q b x y)) ↔ ∃ y, y≠x ∧ V (Q b x y) := by
  constructor
  · rintro ⟨y,hy⟩
    by_cases h : y=x
    · refine ⟨y+b*x,?_,?_⟩
      · grind
      · rw [rootPair h2]; exact hy
    · exact ⟨y,h,hy⟩
  · rintro ⟨y,_,hy⟩
    exact ⟨y,hy⟩

-- The exact trace criterion, with the classical Artin--Schreier image
-- theorem explicitly separated as a hypothesis.  Tr is F_2-valued.
theorem neighborTraceCriterion {K : Type} [Field K] (h2 : (2 : K)=0)
    (b x : K) (hb : b≠0) (hx : x≠0) (V : K → Prop)
    (Tr : K → Fin 2)
    (hadd : ∀ a c, Tr (a+c)=Tr a+Tr c)
    (hsq : ∀ a, Tr (a*a)=Tr a)
    (hAS : ∀ a, (∃ t, t*t+t=a) ↔ Tr a=0) :
    (∃ y, y≠x ∧ V (Q b x y)) ↔
      ∃ v, V v ∧ Tr (((b*x)⁻¹*(b*x)⁻¹)*v)=Tr b⁻¹ := by
  rw [← distinctNeighbor h2 b x hb hx V, neighborExistsIffArtinSchreier h2 b x hb hx V]
  constructor
  · rintro ⟨v,hv,ht⟩
    refine ⟨v,hv,?_⟩
    have he := (hAS _).mp ht
    rw [normalizedTraceArgument h2 b x v hb hx,hadd,hsq] at he
    have lemma : ∀ a c : Fin 2, a+c=0 → a=c := by decide
    exact lemma _ _ he
  · rintro ⟨v,hv,ht⟩
    refine ⟨v,hv,(hAS _).mpr ?_⟩
    rw [normalizedTraceArgument h2 b x v hb hx,hadd,hsq,ht]
    exact (by decide : ∀ a : Fin 2, a+a=0) _

theorem isolatedTraceCriterion {K : Type} [Field K] (h2 : (2 : K)=0)
    (b x : K) (hb : b≠0) (hx : x≠0) (V : K → Prop) (hV : V 0)
    (Tr : K → Fin 2) (hzero : Tr 0=0)
    (hadd : ∀ a c, Tr (a+c)=Tr a+Tr c)
    (hsq : ∀ a, Tr (a*a)=Tr a)
    (hAS : ∀ a, (∃ t, t*t+t=a) ↔ Tr a=0) :
    (¬ ∃ y, y≠x ∧ V (Q b x y)) ↔
    Tr b⁻¹=1 ∧ ∀ v, V v → Tr (((b*x)⁻¹*(b*x)⁻¹)*v)=0 := by
  rw [neighborTraceCriterion h2 b x hb hx V Tr hadd hsq hAS]
  constructor
  · intro hn
    have hb0 : Tr b⁻¹ ≠ 0 := by
      intro he
      apply hn
      refine ⟨0,hV,?_⟩
      have hz : ((b*x)⁻¹*(b*x)⁻¹)*0=0 := by grind
      rw [hz,hzero,he]
    have h01 : ∀ a : Fin 2, a≠0 → a=1 := by decide
    have h10 : ∀ a : Fin 2, a≠1 → a=0 := by decide
    have hb1 := h01 _ hb0
    refine ⟨hb1,?_⟩
    intro v hv
    apply h10
    intro he
    exact hn ⟨v,hv,he.trans hb1.symm⟩
  · rintro ⟨hb1,hall⟩ ⟨v,hv,he⟩
    have hz := hall v hv
    have h : (0 : Fin 2)=1 := hz.symm.trans (he.trans hb1)
    exact (by decide : (0 : Fin 2)≠1) h

-- The nonzero x -> (b*x)^(-2) correspondence is injective;
-- surjectivity in a finite field then follows from finite cardinality.
theorem inverseSquareInjective {K : Type} [Field K] (h2 : (2 : K)=0)
    (b x y : K) (hb : b≠0) (hx : x≠0) (hy : y≠0)
    (h : (b*x)⁻¹*(b*x)⁻¹=(b*y)⁻¹*(b*y)⁻¹) : x=y := by
  have he : ((b*x)⁻¹-(b*y)⁻¹)*((b*x)⁻¹-(b*y)⁻¹)=0 := by grind
  have h0 : (b*x)⁻¹=(b*y)⁻¹ := by grind
  grind

#print axioms artinSchreierForm
#print axioms rootPair
#print axioms rootPairExhaustive
#print axioms normalizedTraceArgument
#print axioms neighborExistsIffArtinSchreier
#print axioms distinctNeighbor
#print axioms neighborTraceCriterion
#print axioms isolatedTraceCriterion
#print axioms inverseSquareInjective
end QuadraticGraphEven19
