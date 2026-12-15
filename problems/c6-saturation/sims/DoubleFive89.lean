import Std

namespace DoubleFive89

-- All allocations are doubled so that edge shares and transfers are integral.
theorem highA_unleafed (r weak : Int) (hr : 2 ≤ r) (hw : weak ≤ r) :
    2*r - 2 - weak ≥ 0 := by omega

theorem highA_leafed (r : Int) (hr : 2 ≤ r) : 2*r-4 ≥ 0 := by omega

theorem highB_general (a b c l q : Int)
    (_ha : 1 ≤ a) (_hb : 0 ≤ b) (hc : 0 ≤ c)
    (hl : 0 ≤ l ∧ l ≤ a ∧ l ≤ 1) (hq : 0 ≤ q ∧ q ≤ b)
    (hd : a+b+c ≥ 3)
    (hgood : a+b+c ≥ 4 ∨ a+c-l ≥ 1) :
    4*a-2*l+3*b+4*c-8-q ≥ 0 := by omega

theorem highB_exception (a b c l : Int)
    (ha : 1 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hl : 0 ≤ l ∧ l ≤ a ∧ l ≤ 1)
    (hd : a+b+c ≥ 3)
    (hbad : ¬ (a+b+c ≥ 4 ∨ a+c-l ≥ 1)) :
    a=1 ∧ b=2 ∧ c=0 ∧ l=1 := by omega

theorem exceptionalB_zero : (4-2+3*2-8 : Int) = 0 := by decide

theorem weakB_after_payment : (4+3-8+1 : Int) = 0 := by decide

theorem farC (b c : Int) (hb : 4 ≤ b) (hc : 0 ≤ c) :
    2*b+3*c-8 ≥ 0 := by omega

theorem anchorDefect : (3*(18-13+1)-13 : Int) = 5 := by decide

theorem finalDefect (D ext w extra : Int)
    (h : 2*D=10+ext-2*w)
    (hw : 0 ≤ w ∧ w ≤ 1) (he : 0 ≤ extra ∧ extra ≤ 1)
    (hd : ext ≥ -extra) : D ≥ 4 := by omega

-- The three possible exact exit costs for the two near-middle vertices.
theorem farExit (t : Nat) (h : t ≥ 3) : 3+t ≠ 5 := by omega

#print axioms highA_unleafed
#print axioms highA_leafed
#print axioms highB_general
#print axioms highB_exception
#print axioms exceptionalB_zero
#print axioms weakB_after_payment
#print axioms farC
#print axioms anchorDefect
#print axioms finalDefect
#print axioms farExit

end DoubleFive89
