import Std

namespace WOWII395a

structure Graph (n : Nat) where
  adj : Fin n -> Fin n -> Bool

def neighbors {n : Nat} (G : Graph n) (v : Fin n) : Finset (Fin n) :=
  Finset.univ.filter (fun u => G.adj v u)

def degree {n : Nat} (G : Graph n) (v : Fin n) : Nat :=
  (neighbors G v).card

def IsVertexCover {n : Nat} (G : Graph n) (C : Finset (Fin n)) : Prop :=
  forall v u, G.adj v u = true -> Membership.mem C v or Membership.mem C u

def IsTwoDominating {n : Nat} (G : Graph n) (C : Finset (Fin n)) : Prop :=
  forall v, Not (Membership.mem C v) ->
    2 <= (Finset.inter (neighbors G v) C).card

def CoversComplementEdges {n : Nat} (G : Graph n)
    (A E : Finset (Fin n)) : Prop :=
  forall v u, Not (Membership.mem A v) -> Not (Membership.mem A u) ->
    G.adj v u = true -> Membership.mem E v or Membership.mem E u

theorem union_cover_of_complement_cover {n : Nat} (G : Graph n)
    (A E : Finset (Fin n))
    (h : CoversComplementEdges G A E) :
    IsVertexCover G (Finset.union A E) := by
  intro v u hadj
  by_cases hv : Membership.mem A v
  · exact Or.inl (Finset.mem_union.mpr (Or.inl hv))
  · by_cases hu : Membership.mem A u
    · exact Or.inr (Finset.mem_union.mpr (Or.inl hu))
    · rcases h v u hv hu hadj with hvE | huE
      · exact Or.inl (Finset.mem_union.mpr (Or.inr hvE))
      · exact Or.inr (Finset.mem_union.mpr (Or.inr huE))

theorem vertexCover_twoDom {n : Nat} (G : Graph n) (C : Finset (Fin n))
    (hcover : IsVertexCover G C)
    (hdegree : forall v, Not (Membership.mem C v) -> 2 <= degree G v) :
    IsTwoDominating G C := by
  intro v hv
  have hsubset : forall u, Membership.mem (neighbors G v) u -> Membership.mem C u := by
    intro u hu
    have hadj : G.adj v u = true := (Finset.mem_filter.mp hu).2
    exact (hcover v u hadj).resolve_left hv
  have hcard : (neighbors G v).card <= (Finset.inter (neighbors G v) C).card := by
    apply Finset.card_mono
    intro u hu
    exact Finset.mem_inter.mpr ⟨hu, hsubset u hu⟩
  exact Nat.le_trans (hdegree v hv) hcard

theorem complement_matching_endpoints_twoDom {n : Nat} (G : Graph n)
    (A E : Finset (Fin n))
    (hcover : CoversComplementEdges G A E)
    (hdegree : forall v, Not (Membership.mem (Finset.union A E) v) ->
      2 <= degree G v) :
    IsTwoDominating G (Finset.union A E) := by
  exact vertexCover_twoDom G (Finset.union A E)
    (union_cover_of_complement_cover G A E hcover) hdegree

#print axioms union_cover_of_complement_cover
#print axioms vertexCover_twoDom
#print axioms complement_matching_endpoints_twoDom

end WOWII395a
