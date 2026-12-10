import Std

namespace BicyclicReview29

-- The entries are integer-valued graph distances. This predicate is exact
-- unordered-pair equality, including multiplicity.
def pairEq (a b c d : Int) : Prop := (a = c ∧ b = d) ∨ (a = d ∧ b = c)

def pairResolves (a b c d : Int) : Prop := ¬ pairEq a b c d

def tent (a b l x : Int) : Int := min (a + x) (b + l - x)

theorem pairEq_iff_sum_min (a b c d : Int) :
    pairEq a b c d ↔ a+b=c+d ∧ min a b = min c d := by
  unfold pairEq
  omega

theorem edge_failure_iff (a b c d : Int)
    (ha : -1 ≤ c-a ∧ c-a ≤ 1) (hb : -1 ≤ d-b ∧ d-b ≤ 1) :
    pairEq a b c d ↔ (a=c ∧ b=d) ∨ (a<b ∧ c>d) ∨ (a>b ∧ c<d) := by
  unfold pairEq
  omega

theorem dominant_resolves (a b c d : Int)
    (h1 : a ≤ b) (h2 : c ≤ d) (h3 : a ≠ c ∨ b ≠ d) : pairResolves a b c d := by
  unfold pairResolves pairEq
  omega

theorem tentFlat_iff (a b l x : Int) :
    tent a b l x = tent a b l (x+1) ↔ 2*x+1 = b+l-a := by
  unfold tent
  omega

theorem tents_distinct_peaks (a b c d l x : Int)
    (h : b-a ≠ d-c) :
    tent a b l x ≠ tent a b l (x+1) ∨ tent c d l x ≠ tent c d l (x+1) := by
  by_cases h1 : tent a b l x = tent a b l (x+1)
  · right
    intro h2
    have e1 := (tentFlat_iff a b l x).mp h1
    have e2 := (tentFlat_iff c d l x).mp h2
    omega
  · exact Or.inl h1

theorem tents_ordered (a b c d l x : Int) (h1 : a≤c) (h2 : b≤d) :
    tent a b l x ≤ tent c d l x := by
  unfold tent
  omega

theorem ordered_tents_resolve (a b c d l x : Int) (h1 : a≤c) (h2 : b≤d)
    (h3 : b-a ≠ d-c) :
    pairResolves (tent a b l x) (tent c d l x) (tent a b l (x+1)) (tent c d l (x+1)) :=
  dominant_resolves _ _ _ _ (tents_ordered _ _ _ _ _ _ h1 h2)
    (tents_ordered _ _ _ _ _ _ h1 h2) (tents_distinct_peaks _ _ _ _ _ _ h3)

-- Both exceptional theta families reduce to this precise unbounded lemma.
-- L is the sum of an equal-arm length and the third arm length.
theorem exceptional_tents (L ell s t : Int) (hOdd : L%2=1)
    (hParity : s%2=t%2) (hst : s≤t)
    (hleft : 0≤L-s-t-1) (hright : L-s-t+1≤2*ell) :
    ∃ x : Int, 0≤x ∧ x<ell ∧ pairEq
      (tent s (L-s) 0 x) (tent t (L-t) 0 x)
      (tent s (L-s) 0 (x+1)) (tent t (L-t) 0 (x+1)) := by
  let x := (L-s-t-1)/2
  have hx : 2*x+1=L-s-t := by dsimp [x]; omega
  refine ⟨x, by omega, by omega, ?_⟩
  unfold tent pairEq
  omega

-- Opposite-parity long arms, one of length a+1 and another at least a+3.
-- Here the peaks differ by 3/2; the sign change passes through equality.
theorem staggered_tents_resolve (r x : Int) :
    pairResolves (min (x+1) (2*r+1-x)) (min (x-1) (2*r+2-x))
      (min (x+2) (2*r-x)) (min x (2*r+1-x)) := by
  unfold pairResolves pairEq
  omega

-- Exactly two equal distance entries: ordinary multiset equality cannot
-- exchange the repeated value with a distinct singleton.
def tripleEq (a b c d e f : Int) : Prop :=
    (a=d ∧ b=e ∧ c=f) ∨ (a=d ∧ b=f ∧ c=e) ∨
    (a=e ∧ b=d ∧ c=f) ∨ (a=e ∧ b=f ∧ c=d) ∨
    (a=f ∧ b=d ∧ c=e) ∨ (a=f ∧ b=e ∧ c=d)

theorem repeated_eq_iff (a b c d : Int) : tripleEq a b b c d d ↔ a=c ∧ b=d := by
  unfold tripleEq
  omega

theorem triple_sum_resolves (a b c d e f : Int) (h : a+b+c≠d+e+f) :
    ¬ tripleEq a b c d e f := by
  unfold tripleEq
  omega

theorem triple_parity_resolves (a b c d e f : Int)
    (h : a%2+b%2+c%2 ≠ d%2+e%2+f%2) : ¬ tripleEq a b c d e f := by
  unfold tripleEq
  omega

-- Exact agreement with list-permutation (unordered multiset) semantics.
theorem pairEq_iff_perm (a b c d : Int) : pairEq a b c d ↔ [a,b].Perm [c,d] := by
  constructor
  · intro h
    rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact List.Perm.refl _
    · exact List.Perm.swap _ _ []
  · intro h
    have ha : a ∈ [c,d] := h.mem_iff.mp (by simp)
    simp at ha
    rcases ha with rfl | rfl
    · have h2 := h.cons_inv
      have hb : b ∈ [d] := h2.mem_iff.mp (by simp)
      simp at hb
      exact Or.inl ⟨rfl,hb⟩
    · have h2 := (h.trans (List.Perm.swap _ _ [])).cons_inv
      have hb : b ∈ [c] := h2.mem_iff.mp (by simp)
      simp at hb
      exact Or.inr ⟨rfl,hb⟩

theorem tripleEq_iff_perm (a b c d e f : Int) : tripleEq a b c d e f ↔ [a,b,c].Perm [d,e,f] := by
  constructor
  · intro h
    rcases h with h | h | h | h | h | h
    · rcases h with ⟨rfl,rfl,rfl⟩; exact List.Perm.refl _
    · rcases h with ⟨rfl,rfl,rfl⟩; exact List.Perm.cons _ (List.Perm.swap _ _ [])
    · rcases h with ⟨rfl,rfl,rfl⟩; exact List.Perm.swap _ _ [_]
    · rcases h with ⟨rfl,rfl,rfl⟩
      exact (List.Perm.cons _ (List.Perm.swap _ _ [])).trans (List.Perm.swap _ _ [_])
    · rcases h with ⟨rfl,rfl,rfl⟩
      exact (List.Perm.swap _ _ [_]).trans (List.Perm.cons _ (List.Perm.swap _ _ []))
    · rcases h with ⟨rfl,rfl,rfl⟩
      exact (List.Perm.swap _ _ [_]).trans ((List.Perm.cons _ (List.Perm.swap _ _ [])).trans (List.Perm.swap _ _ [_]))
  · intro h
    have ha : a ∈ [d,e,f] := h.mem_iff.mp (by simp)
    simp at ha
    rcases ha with h1 | h2 | h3
    · subst d
      have hp := (pairEq_iff_perm b c e f).mpr h.cons_inv
      rcases hp with hp | hp
      · exact Or.inl ⟨rfl,hp.1,hp.2⟩
      · exact Or.inr (Or.inl ⟨rfl,hp.1,hp.2⟩)
    · subst e
      have hh : [a,b,c].Perm [a,d,f] := h.trans (List.Perm.swap _ _ [_])
      have hp := (pairEq_iff_perm b c d f).mpr hh.cons_inv
      rcases hp with hp | hp
      · exact Or.inr (Or.inr (Or.inl ⟨rfl,hp.1,hp.2⟩))
      · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl,hp.1,hp.2⟩)))
    · subst f
      have hh : [a,b,c].Perm [a,d,e] := h.trans ((List.Perm.cons _ (List.Perm.swap _ _ [])).trans (List.Perm.swap _ _ [_]))
      have hp := (pairEq_iff_perm b c d e).mpr hh.cons_inv
      rcases hp with hp | hp
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl,hp.1,hp.2⟩))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl,hp.1,hp.2⟩))))

-- If two distance entries have the same parity at each endpoint and both
-- flip, the parity count changes, regardless of the third entry.
theorem twin_flip_three (a b c d e f : Int)
    (h1 : b%2=c%2) (h2 : e%2=f%2) (h3 : b%2≠e%2) : ¬ tripleEq a b c d e f := by
  apply triple_parity_resolves
  omega

#print axioms tripleEq_iff_perm
#print axioms twin_flip_three
#print axioms pairEq_iff_perm
#print axioms pairEq_iff_sum_min
#print axioms edge_failure_iff
#print axioms tentFlat_iff
#print axioms ordered_tents_resolve
#print axioms exceptional_tents
#print axioms staggered_tents_resolve
#print axioms repeated_eq_iff
#print axioms triple_parity_resolves

end BicyclicReview29
