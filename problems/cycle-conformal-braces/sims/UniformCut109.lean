import Lean

/-! Arithmetic and allocation lemmas for the uniform cut proof.
The graph-theoretic hypotheses, classical cyclability theorems, and
finite degree-profile checker are separate from these declarations. -/
namespace UniformCut109

def needF (j : Int) : Int := if j ≤ 2 then 0 else if j ≤ 4 then 2 else j-3
def needR (j : Int) : Int := if j ≤ 2 then 0 else if j ≤ 4 then 4 else j-1

theorem hallCross (g jA jB tA e a f : Int) (hg : g=a+f)
    (h : f-(jB-jA+1-e) ≥ -(a-e-jA-tA)) : jB+tA ≤ g-1 := by omega

theorem hindexOverlap (c p q f r : Int) (h1 : f+r ≥ c+2)
    (h2 : f ≤ p+1) (h3 : r ≤ q+1) : p+q ≥ c := by omega

theorem labelUnique (L eps z j : Int) (h : L+2*eps ≥ 2*j+1)
    (hz : z ≤ j) : 2*(L+eps-z)>L := by omega

theorem borderRelative (L eps z j : Int) (h : L+2*eps ≥ 2*j-1)
    (hz : z ≤ j-1) : 2*(L+eps-z)>L := by omega

theorem borderAtJ (L eps j : Int) (h : L+2*eps ≥ 2*j-1)
    (he : 0 ≤ eps ∧ eps ≤ 1) (hj : j ≥ 4) : 3*(L+eps-j)>L := by omega

theorem borderAtJ1 (D eps h : Int) (he : 0 ≤ eps ∧ eps ≤ 1)
    (hh : h ≥ 1) (hd : D ≥ 3-eps) : h+1-eps < h*D := by
  have hz : 0 ≤ h := by omega
  have hl := Int.mul_le_mul_of_nonneg_left hd hz
  have hcase : eps = 0 ∨ eps = 1 := by omega
  rcases hcase with h0 | h1
  · subst eps
    simp at hl
    omega
  · subst eps
    simp at hl
    omega

theorem borderDenominator (L eps j : Int) (h : L+2*eps ≥ j+4) :
    L+eps-j-1 ≥ 3-eps := by omega

theorem evenAllocation (m j : Int) (hm : m ≥ 8) (hj : 1 ≤ j ∧ j ≤ m) :
    needF j+needR (m-j) ≤ m-2 := by
  unfold needF needR
  repeat' split <;> omega

theorem oddSmallAllocation (m j : Int) (hm : m ≥ 8) (hj : 0 ≤ j ∧ j ≤ m) :
    needF j+needR (m-j) ≤ m-1 := by
  unfold needF needR
  repeat' split <;> omega

theorem oddLargeAllocation (t j : Int) (ht : t ≥ 9) (hj : 2 ≤ j ∧ j ≤ t)
    (h3 : j ≠ 3) (hr3 : j ≠ t-3) : needF j+needR (t-j) ≤ t-3 := by
  unfold needF needR
  repeat' split <;> omega

theorem oddSpare (t : Int) (ht : t ≥ 9) : needF 1+needR (t-1)-1 ≤ t-3 := by
  unfold needF needR
  repeat' split <;> omega

theorem oddChoice (t p q : Int) (ht : t ≥ 9) (hp : p ≥ 2) (hq : q ≥ 0)
    (hs : p+q ≥ t+1) : ∃ j : Int, 2 ≤ j ∧ j ≤ t ∧ j ≤ p ∧ t-j ≤ q ∧ j ≠ 3 ∧ j ≠ t-3 := by
  by_cases h : t-q ≤ 2
  · exact ⟨2, by omega⟩
  · by_cases hbad : t-q=3 ∨ t-q=t-3
    · exact ⟨t-q+1, by omega⟩
    · exact ⟨t-q, by omega⟩

theorem deficientOverlap (c p q f r : Int) (hpq : p+q=c-1)
    (hs : f+r≥c+1) (hf : f≤p+1) (hr : r≤q+1) : f=p+1 ∧ r=q+1 := by omega

end UniformCut109
#print axioms UniformCut109.hallCross
#print axioms UniformCut109.hindexOverlap
#print axioms UniformCut109.labelUnique
#print axioms UniformCut109.borderRelative
#print axioms UniformCut109.borderAtJ
#print axioms UniformCut109.borderAtJ1
#print axioms UniformCut109.borderDenominator
#print axioms UniformCut109.evenAllocation
#print axioms UniformCut109.oddSmallAllocation
#print axioms UniformCut109.oddLargeAllocation
#print axioms UniformCut109.oddSpare
#print axioms UniformCut109.oddChoice
#print axioms UniformCut109.deficientOverlap
