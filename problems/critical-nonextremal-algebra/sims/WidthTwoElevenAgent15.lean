import Std.Tactic

-- All declarations below are kernel-checked Nat arithmetic.  The tensor
-- and matrix-space arguments are analytic in the companion manuscript.

theorem pureStartBound (w p N : Nat) (hs : p ≤ w)
    (hm : N ≤ p + 2 * (w-p)) : N + p ≤ 2*w := by omega

theorem fullTailBound (w s d j : Nat) (hs : s ≤ w)
    (hm : j ≤ d + 2*((w-s)/2)) : j + s ≤ d + w := by omega

theorem cutoff10_tail_budget (w2 w3 w4 w5 w6 w7 w8 : Nat)
    (h : w2+w3+w4+w5+w6+w7+w8 ≤ 39)
    (h2 : w2 ≥ 7) (h3 : w3 ≥ 6) (h4 : w4 ≥ 6)
    (h5 : w5 ≥ 6) (h6 : w6 ≥ 5) (h7 : w7 ≥ 5) (h8 : w8 ≥ 5) : False := by omega

theorem cutoff10_opposite (w2 w3 w4 w5 w6 w7 w8 : Nat)
    (h : w2+w3+w4+w5+w6+w7+w8 ≤ 39)
    (h2 : w2 ≥ 9) (h3 : w3 ≥ 6) (h4 : w4 ≥ 6)
    (h5 : w5 ≥ 6) (h6 : w6 ≥ 5) (h7 : w7 ≥ 4) (h8 : w8 ≥ 5) : False := by omega

-- k=2,...,9 have baseline (6,6,6,6,6,5,4,4); their sum is ≤49.
-- w1≥11,w10≥4,w11=1 supply the other 16 dimensions.
def Base11 (a b c d e f g h : Nat) : Prop :=
    a≥6 ∧ b≥6 ∧ c≥6 ∧ d≥6 ∧ e≥6 ∧ f≥5 ∧ g≥4 ∧ h≥4 ∧
    a+b+c+d+e+f+g+h≤49

theorem cutoff11_opposite (a b c d e f g h : Nat)
    (B : Base11 a b c d e f g h) (ha : a≥10) (hb : b≥9) (hh : h≥5) : False := by
  unfold Base11 at B; omega

theorem cutoff11_full_pair (a b c d e f g h : Nat)
    (B : Base11 a b c d e f g h) (ha : a≥8) (hb : b≥7) (hc : c≥7)
    (hg : g≥5) (hh : h≥5) : a=8 ∧ b=7 ∧ c=7 := by
  unfold Base11 at B; omega

theorem cutoff11_full_triple (a b c d e f g h : Nat)
    (B : Base11 a b c d e f g h) (ha : a≥8) (hb : b≥8) (hc : c≥7)
    (hg : g≥5) (hh : h≥5) : False := by
  unfold Base11 at B; omega

theorem cutoff11_full_four (a b c d e f g h : Nat)
    (B : Base11 a b c d e f g h) (ha : a≥8) (hc : c≥7) (hd : d≥7)
    (hf : f≥6) (hg : g≥5) (hh : h≥5) : False := by
  unfold Base11 at B; omega

theorem cutoff11_one_transition (a b c d e f g h : Nat)
    (B : Base11 a b c d e f g h) (ha : a≥9) (hb : b≥8)
    (hg : g≥5) (hh : h≥5) : False := by
  unfold Base11 at B; omega

theorem cutoff11_two_transitions (a b c d e f g h : Nat)
    (B : Base11 a b c d e f g h) (ha : a≥9) (hd : d≥7) (hf : f≥6)
    (hg : g≥5) (hh : h≥5) : False := by
  unfold Base11 at B; omega

theorem twoTransitionWidth (h r1 r2 : Nat)
    (hh : h≥3) (h1 : r1≥h+1) (h2 : r2≥r1+h) (h3 : r2≤8) : h=3 := by omega

theorem noThirdTransition (h r1 r2 r3 : Nat)
    (hh : h≥3) (h1 : r1≥h+1) (h2 : r2≥r1+h) (h3 : r3≥r2+h) (h4 : r3≤8) : False := by omega

#print axioms pureStartBound
#print axioms fullTailBound
#print axioms cutoff10_tail_budget
#print axioms cutoff10_opposite
#print axioms cutoff11_opposite
#print axioms cutoff11_full_pair
#print axioms cutoff11_full_triple
#print axioms cutoff11_full_four
#print axioms cutoff11_one_transition
#print axioms cutoff11_two_transitions
#print axioms twoTransitionWidth
#print axioms noThirdTransition
