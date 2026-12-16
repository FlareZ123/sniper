import Std

namespace MultitailDominance31

-- A matching between multiset occurrences is recorded as pairs of weights.
def src (m : List (Nat × Nat)) : Nat := (m.map Prod.fst).sum
def dst (m : List (Nat × Nat)) : Nat := (m.map Prod.snd).sum

theorem matchedWeight (m : List (Nat × Nat))
    (h : ∀ p ∈ m, p.1 ≤ p.2) : src m ≤ dst m := by
  induction m with
  | nil => simp [src, dst]
  | cons p m ih =>
    have hp := h p (by simp)
    have hm := ih (by intro q hq; exact h q (by simp [hq]))
    simp [src, dst] at *
    omega

theorem strictMatchedWeight (m : List (Nat × Nat))
    (h : ∀ p ∈ m, p.1 ≤ p.2)
    (hs : ∃ p ∈ m, p.1 < p.2) : src m < dst m := by
  induction m with
  | nil => simp at hs
  | cons p m ih =>
    have hp := h p (by simp)
    have htail : ∀ q ∈ m, q.1 ≤ q.2 := by
      intro q hq; exact h q (by simp [hq])
    have hm := matchedWeight m htail
    rcases hs with ⟨q,hq,hlt⟩
    simp only [List.mem_cons] at hq
    rcases hq with heq | hq
    · subst q
      simp [src, dst] at *
      omega
    · have hstrict := ih htail ⟨q,hq,hlt⟩
      simp [src, dst] at *
      omega

theorem strictUnmatchedWeight (m : List (Nat × Nat)) (w : Nat)
    (h : ∀ p ∈ m, p.1 ≤ p.2) : src m < dst m + (w+1) := by
  have hm := matchedWeight m h
  omega

-- The degree of a common shift equals the difference of weighted degrees.
theorem matchedShift (a b : Nat) (h : b ≤ a) :
    (a+1)-(b+1) = a-b := by omega

theorem unmatchedShift (a : Nat) : (a+1)-0 = a+1 := by omega

theorem addShift (a b c d : Nat) (h : b ≤ a) (h' : d ≤ c) :
    (a+c)-(b+d) = (a-b)+(c-d) := by omega

#print axioms matchedWeight
#print axioms strictMatchedWeight
#print axioms strictUnmatchedWeight
#print axioms matchedShift
#print axioms unmatchedShift
#print axioms addShift
end MultitailDominance31
