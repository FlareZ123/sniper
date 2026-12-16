import Std

namespace PartialFolding75

-- A residual plus pair has only these two possible old distances.
theorem odd_penultimate_residual (e t : Nat) (he : 1 <= e)
    (ht : e <= t) (ht' : t <= e + 1) :
    min t (2*e+1-t) = e := by omega

theorem lower_layers_unchanged (D e d t : Nat)
    (hD : 2*e <= D) (hd : d+2 <= e) (ht : t <= d+2) :
    min t (D-t) = t := by omega

theorem odd_terminal_no_cross (e t : Nat)
    (he : 1 <= e) (h1 : e <= t) (h2 : t <= e+1) :
    min t (2*e+1-t) = e := by omega

theorem odd_terminal_old_middle (e t : Nat)
    (he : 1 <= e) (h1 : e-1 <= t) (h2 : t <= e+1) :
    min t (2*e+1-t) = e-1 ↔ t = e-1 := by omega

theorem even_terminal_color (e t : Nat)
    (he : 1 <= e) (_h1 : e-1 <= t) (h2 : t <= e+1) :
    min t (2*e-t) = e-1 ↔ t=e-1 ∨ t=e+1 := by omega

-- Matchings have distinct left endpoints and distinct right endpoints.
def Matching {L R : Type} (E : List (L × R)) : Prop :=
    (E.map Prod.fst).Nodup ∧ (E.map Prod.snd).Nodup

def Covers {L R : Type} (H : L → R → Prop) (C : List (L ⊕ R)) : Prop :=
    ∀ l r, H l r → Sum.inl l ∈ C ∨ Sum.inr r ∈ C

-- A cover of the complete residual rectangle must contain a whole side.
theorem cover_split {L R : Type} (A : List L) (B : List R)
    (C : List (L ⊕ R))
    (hc : ∀ l ∈ A, ∀ r ∈ B, Sum.inl l ∈ C ∨ Sum.inr r ∈ C) :
    (∀ l ∈ A, Sum.inl l ∈ C) ∨ (∀ r ∈ B, Sum.inr r ∈ C) := by
  classical
  by_cases h : ∀ l ∈ A, Sum.inl l ∈ C
  · exact Or.inl h
  · right
    intro r hr
    apply Classical.byContradiction
    intro hnr
    apply h
    intro l hl
    exact (hc l hl r hr).resolve_right hnr

-- Choose a covered endpoint for each matching edge; the choices are distinct.
noncomputable def pick {L R : Type} (C : List (L ⊕ R)) (p : L × R) : L ⊕ R := by
  classical
  exact if Sum.inl p.1 ∈ C then Sum.inl p.1 else Sum.inr p.2

theorem picked_nodup {L R : Type} (E : List (L × R))
    (hE : Matching E) (C : List (L ⊕ R)) : (E.map (pick C)).Nodup := by
  classical
  have hl := List.pairwise_map.mp hE.1
  have hr := List.pairwise_map.mp hE.2
  apply List.pairwise_map.mpr
  apply (hl.and hr).imp
  intro a b h
  unfold pick
  split <;> split <;> simp_all

theorem picked_mem {L R : Type} (E : List (L × R))
    (C : List (L ⊕ R))
    (hc : ∀ p ∈ E, Sum.inl p.1 ∈ C ∨ Sum.inr p.2 ∈ C) :
    E.map (pick C) ⊆ C := by
  classical
  intro q hq
  obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hq
  unfold pick
  split
  · assumption
  · exact (hc p hp).resolve_left (by assumption)

-- If a matching avoids every selected residual vertex, its chosen endpoints
-- and the already-selected residual vertices are disjoint certificates.
theorem disjoint_cover_bound {L R : Type} (E : List (L × R))
    (C T : List (L ⊕ R)) (hE : Matching E) (hT : T.Nodup)
    (hsub : T ⊆ C)
    (hc : ∀ p ∈ E, Sum.inl p.1 ∈ C ∨ Sum.inr p.2 ∈ C)
    (havoid : ∀ p ∈ E, Sum.inl p.1 ∉ T ∧ Sum.inr p.2 ∉ T) :
    T.length + E.length ≤ C.length := by
  classical
  let P := E.map (pick C)
  have hn : (T ++ P).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨hT, picked_nodup E hE C, ?_⟩
    intro a ha b hb heq
    subst b
    obtain ⟨p,hp,he⟩ := List.mem_map.mp hb
    subst a
    unfold pick at ha
    split at ha
    · exact (havoid p hp).1 ha
    · exact (havoid p hp).2 ha
  have hs : T ++ P ⊆ C := by
    intro a ha
    rcases List.mem_append.mp ha with h|h
    · exact hsub h
    · exact picked_mem E C hc h
  have h := hn.length_le_of_subset hs
  simpa [P] using h

-- Abstract exact minimum-cover lower bound. ELeft/Eright are the two
-- matchings of the graphs obtained by dropping one residual side.
theorem residual_cover_lower {L R : Type}
    (H : L → R → Prop) (A : List L) (B : List R) (h : Nat)
    (EL ER : List (L × R))
    (ha : (A.map Sum.inl : List (L ⊕ R)).Nodup)
    (hb : (B.map Sum.inr : List (L ⊕ R)).Nodup)
    (la : A.length = h) (lb : B.length = h)
    (hmL : Matching EL) (hmR : Matching ER)
    (heL : ∀ p ∈ EL, H p.1 p.2) (heR : ∀ p ∈ ER, H p.1 p.2)
    (havL : ∀ p ∈ EL, Sum.inl p.1 ∉ (A.map Sum.inl : List (L ⊕ R)) ∧ Sum.inr p.2 ∉ (A.map Sum.inl : List (L ⊕ R)))
    (havR : ∀ p ∈ ER, Sum.inl p.1 ∉ (B.map Sum.inr : List (L ⊕ R)) ∧ Sum.inr p.2 ∉ (B.map Sum.inr : List (L ⊕ R)))
    (hcomplete : ∀ l ∈ A, ∀ r ∈ B, H l r)
    (C : List (L ⊕ R)) (hc : Covers H C) :
    h + min EL.length ER.length ≤ C.length := by
  rcases cover_split A B C (fun l hl r hr => hc l r (hcomplete l hl hr)) with hl|hr
  · have hs : (A.map Sum.inl : List (L ⊕ R)) ⊆ C := by
      intro a hm
      obtain ⟨l,hl',rfl⟩ := List.mem_map.mp hm
      exact hl l hl'
    have hh := disjoint_cover_bound EL C (A.map Sum.inl) hmL ha hs
      (fun p hp => hc p.1 p.2 (heL p hp)) havL
    simp only [List.length_map, la] at hh
    omega
  · have hs : (B.map Sum.inr : List (L ⊕ R)) ⊆ C := by
      intro a hm
      obtain ⟨r,hr',rfl⟩ := List.mem_map.mp hm
      exact hr r hr'
    have hh := disjoint_cover_bound ER C (B.map Sum.inr) hmR hb hs
      (fun p hp => hc p.1 p.2 (heR p hp)) havR
    simp only [List.length_map, lb] at hh
    omega

-- Matching size in the retained graph decomposes into the active middle
-- support and the isolated-to-residual part; the graph bridge is analytic.
theorem correction_arithmetic (g p z h a l r : Nat) (hp : p=z+h) :
    (2*(g:Int)-2*p) + (2*z+h+a+min l r : Nat) =
      2*(g:Int)+a-h+min l r := by omega

#print axioms odd_penultimate_residual
#print axioms lower_layers_unchanged
#print axioms odd_terminal_no_cross
#print axioms odd_terminal_old_middle
#print axioms even_terminal_color
#print axioms cover_split
#print axioms picked_nodup
#print axioms picked_mem
#print axioms disjoint_cover_bound
#print axioms residual_cover_lower
#print axioms correction_arithmetic

end PartialFolding75
