import FourPrefix9

set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false

namespace GreedyBh9

def publishedFourth (h : Int) : Int := ((h+3)/2)*h^2+(3*h+2)/2
def publishedFifth (h : Int) : Int := if h=4 then 153 else quarticNumerator h (h%6).toNat / 6

theorem greedyPrefix_unique (h : Int) (xs ys : List Int) (hl : xs.length=ys.length)
    (hx : GreedyPrefix h xs) (hy : GreedyPrefix h ys) : xs=ys := by
  induction xs generalizing ys with
  | nil => simpa using hl.symm
  | cons x xs ih =>
    cases ys with
    | nil => simp at hl
    | cons y ys =>
      have hlen : xs.length=ys.length := by simpa using hl
      have ht := ih ys hlen hx.1 hy.1
      subst ys
      have he : x=y := by
        by_cases hxy : x=y
        · exact hxy
        · exfalso
          by_cases hlt : x<y
          · exact hy.2.2.2 x hx.2.2.1 hlt hx.2.1
          · exact hx.2.2.2 y hy.2.2.1 (by omega) hy.2.1
      rw [he]

-- The literal original statement: the source's quartic formula, including
-- h=4, is the fifth positive greedy B_h term for every positive integer h.
-- All preceding terms and the admissibility/minimality semantics are proved.
theorem fifth_original (h : Int) (hh : 1≤h) :
    GreedyPrefix h [publishedFifth h,publishedFourth h,W3 h,W2 h,1] := by
  by_cases hlarge : 6≤h
  · obtain ⟨n,r,hn,hr,he,hmod⟩ := h_residue h hlarge
    have hp := fifth_positive n r hn hr
    have h4 := prefix_published_formula n r hn hr
    have h5 := fifth_published_formula n r hr
    rw [he] at h4 h5
    have hrmod : (h%6).toNat=r := by omega
    have hT : publishedFifth h=target5 n r := by
      unfold publishedFifth
      rw [if_neg (by omega),hrmod,← h5]
      exact Int.mul_ediv_cancel_left _ (by decide)
    have hW : publishedFourth h=W4 n r := by unfold publishedFourth; omega
    simp only [weights4,he] at hp
    rw [hT,hW]; exact hp
  · rcases (show h=1∨h=2∨h=3∨h=4∨h=5 by omega) with rfl|rfl|rfl|rfl|rfl
    · exact small1
    · exact small2
    · exact small3
    · exact small4
    · exact small5

-- Uniqueness identifies the fifth entry of any correct greedy prefix with
-- the published formula, without assuming the preceding values as inputs.
theorem fifth_original_unique (h x : Int) (hh : 1≤h) (ws : List Int) (hl : ws.length=4)
    (hg : GreedyPrefix h (x::ws)) : x=publishedFifth h := by
  have he := greedyPrefix_unique h (x::ws) [publishedFifth h,publishedFourth h,W3 h,W2 h,1]
    (by simp [hl]) hg (fifth_original h hh)
  exact (List.cons.inj he).1

#print axioms fifth_original
#print axioms fifth_original_unique
end GreedyBh9
