import AchourCounterexample124

/- The exact A124 finite certificate is imported, not copied or weakened.
   Bridge edge domination to inclusion-maximal matching, with literal
   quantification over all Boolean edge subsets of the simple graph. -/
namespace AchourGraphBridge43
open AchourCounterexample124

section Abstract
variable {E : Type} [DecidableEq E]
variable (touch : E → E → Bool)

def Matching (s : E → Bool) : Prop :=
  ∀ p q, s p = true → s q = true → p ≠ q → touch p q = false

def Included (s t : E → Bool) : Prop := ∀ p, s p = true → t p = true

def Maximal (s : E → Bool) : Prop := Matching touch s ∧
  ∀ t, Matching touch t → Included s t → Included t s

def EdgeDominates (s : E → Bool) : Prop :=
  ∀ q, ∃ p, s p = true ∧ touch q p = true

def insertEdge (s : E → Bool) (q : E) (p : E) : Bool :=
  if p = q then true else s p

theorem insert_matching (s : E → Bool) (q : E)
    (hs : Matching touch s)
    (hSym : ∀ p q, touch p q = touch q p)
    (hFree : ∀ p, s p = true → touch q p = false) :
    Matching touch (insertEdge s q) := by
  intro p r hp hr hne
  by_cases hpq : p = q
  · subst p
    have hrq : r ≠ q := Ne.symm hne
    have hr' : s r = true := by simpa [insertEdge, hrq] using hr
    exact hFree r hr'
  · have hp' : s p = true := by simpa [insertEdge, hpq] using hp
    by_cases hrq : r = q
    · subst r
      rw [hSym p q]
      exact hFree p hp'
    · have hr' : s r = true := by simpa [insertEdge, hrq] using hr
      exact hs p r hp' hr' hne

theorem maximal_iff_dominating (s : E → Bool)
    (hRefl : ∀ p, touch p p = true)
    (hSym : ∀ p q, touch p q = touch q p) :
    Maximal touch s ↔ Matching touch s ∧ EdgeDominates touch s := by
  constructor
  · rintro ⟨hm,hmax⟩
    refine ⟨hm, ?_⟩
    intro q
    by_cases hq : s q = true
    · exact ⟨q,hq,hRefl q⟩
    · classical
      by_cases hn : ∃ p, s p = true ∧ touch q p = true
      · exact hn
      · have hf : ∀ p, s p = true → touch q p = false := by
          intro p hp
          cases h : touch q p
          · rfl
          · exact False.elim (hn ⟨p,hp,h⟩)
        have hi := insert_matching touch s q hm hSym hf
        have hinc : Included s (insertEdge s q) := by
          intro p hp
          by_cases he : p = q <;> simp [insertEdge,he,hp]
        have hout := hmax (insertEdge s q) hi hinc q (by simp [insertEdge])
        exact False.elim (hq hout)
  · rintro ⟨hm,hd⟩
    refine ⟨hm, ?_⟩
    intro t ht hi q hq
    obtain ⟨p,hp,htouch⟩ := hd q
    by_cases he : q = p
    · simpa [he] using hp
    · have hnot := ht q p hq (hi p hp) he
      rw [htouch] at hnot
      contradiction
end Abstract

theorem touches_refl (p : EdgeIndex) : touches (edge p) (edge p) = true := by
  simp [touches]

theorem touches_symm (p q : EdgeIndex) : touches (edge p) (edge q) = touches (edge q) (edge p) := by
  simp [touches, BEq.comm, Bool.or_comm, Bool.or_left_comm]

def IsMaximal (s : EdgeIndex → Bool) : Prop :=
  Maximal (fun p q => touches (edge p) (edge q)) s

theorem maximal_iff (s : EdgeIndex → Bool) :
    IsMaximal s ↔ IsMatching s ∧ Dominating s := by
  exact maximal_iff_dominating _ s touches_refl touches_symm

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem allEdgesComplete : ∀ q : EdgeIndex, q ∈ allEdges := by
  intro q
  cases q with
  | branch b i =>
    have h : ∀ b : Fin 3, ∀ i : Fin 18, EdgeIndex.branch b i ∈ allEdges := by decide
    exact h b i
  | central i =>
    have h : ∀ i : Fin 3, EdgeIndex.central i ∈ allEdges := by decide
    exact h i

theorem allEdgesNodup : allEdges.Nodup := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem simpleAdjacency : (∀ u : Fin 40, adjacent u u = false) ∧
    (∀ u v : Fin 40, adjacent u v = adjacent v u) := by decide

def IndependentDominating (s : Fin 40 → Bool) : Prop :=
  VertexDominating s ∧ ∀ u v, s u = true → s v = true → adjacent u v = false

def MinimumIndependentDominating (s : Fin 40 → Bool) : Prop :=
  IndependentDominating s ∧ ∀ t, IndependentDominating t → vertexCount s ≤ vertexCount t

theorem centerMinimum : MinimumIndependentDominating centerSelection := by
  refine ⟨⟨centersDominate,centersIndependent⟩, ?_⟩
  intro t ht
  rw [centerCount]
  exact dominatingLower t ht.1

theorem saturationExact :
    (∀ s : EdgeIndex → Bool, IsMaximal s → 16 ≤ (allEdges.filter s).length) ∧
    (∃ s : EdgeIndex → Bool, IsMaximal s ∧ (allEdges.filter s).length = 16) := by
  constructor
  · intro s hs
    rw [allEdgesCount]
    exact fullLower s ((maximal_iff s).mp hs).2
  · exact ⟨witness,(maximal_iff witness).mpr ⟨witnessMatching,witnessDominates⟩,
      by rw [allEdgesCount,witnessCount]⟩

-- On this graph the claimed max degree is 3. Quantification over every
-- minimum independent dominating set represents the original numerical
-- statement (all such sets have the same size).
def ClaimedBound : Prop := ∀ d : Fin 40 → Bool, MinimumIndependentDominating d →
  ∃ m : EdgeIndex → Bool, IsMaximal m ∧
    (allEdges.filter m).length ≤ (3 * vertexCount d + 1) / 2

theorem claimedBoundFalse : ¬ ClaimedBound := by
  intro h
  obtain ⟨m,hm,hsize⟩ := h centerSelection centerMinimum
  have hlo := saturationExact.1 m hm
  rw [centerCount] at hsize
  omega

-- All required structural hypotheses, exact optimum values, and the
-- literal negation of the bound, packaged together.
theorem fullOriginalCounterexample :
    allVertices.Nodup ∧ allVertices.length = 40 ∧
    (∀ v : Fin 40, v ∈ allVertices) ∧
    allEdges.Nodup ∧ (∀ q : EdgeIndex, q ∈ allEdges) ∧
    (allEdges.map (fun q => normalizedEdge (edge q))).Nodup ∧
    allEdges.length = 57 ∧
    allEdges.all (fun q => (edge q).1 < 40 && (edge q).2 < 40 && (edge q).1 != (edge q).2) = true ∧
    (∀ u : Fin 40, adjacent u u = false) ∧
    (∀ u v : Fin 40, adjacent u v = adjacent v u) ∧
    (∀ v : Fin 40, Reachable v) ∧
    (∀ v : Fin 40, degree v ≤ 3) ∧ degree 36 = 3 ∧
    MinimumIndependentDominating centerSelection ∧ vertexCount centerSelection = 10 ∧
    (∀ s : EdgeIndex → Bool, IsMaximal s → 16 ≤ (allEdges.filter s).length) ∧
    (∃ s : EdgeIndex → Bool, IsMaximal s ∧ (allEdges.filter s).length = 16) ∧
    ¬ ClaimedBound := by
  exact ⟨allVerticesNodup,allVerticesSize,allVerticesComplete,
    allEdgesNodup,allEdgesComplete,edgeListNodup,edgeListSize,edgeEndpoints,
    simpleAdjacency.1,simpleAdjacency.2,connected,maxDegree.1,maxDegree.2,
    centerMinimum,centerCount,saturationExact.1,saturationExact.2,claimedBoundFalse⟩

#print axioms insert_matching
#print axioms maximal_iff_dominating
#print axioms maximal_iff
#print axioms allEdgesComplete
#print axioms allEdgesNodup
#print axioms simpleAdjacency
#print axioms centerMinimum
#print axioms saturationExact
#print axioms claimedBoundFalse
#print axioms fullOriginalCounterexample
end AchourGraphBridge43
