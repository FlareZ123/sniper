import Std.Tactic

namespace WinklerEvenLocal80

def V (a x : Nat) : Nat := 2*a+x

def Good (a b c d : Nat) : Prop := a ≥ c ∧ b ≥ d ∧ b > c

theorem ordinary (a b c d x y z w : Nat)
    (hab : a < b) (hcd : c < d) (hac : a ≥ c) (hbd : b ≥ d) (hbc : b > c)
    (hx : x ≤ 1) (hy : y ≤ 1) (hz : z ≤ 1) (hw : w ≤ 1)
    (hleft : a=c → x=0 ∧ z=0) (hright : b=d → y=0 ∧ w=0) :
    Good (V a (1-x)) (V b (1-y)) (V c z) (V d w) ∧
    Good (V a x) (V b y) (V c z) (V a (1-x)) ∧
    Good (V d w) (V b (1-y)) (V c (1-z)) (V d (1-w)) ∧
    Good (V a (1-x)) (V b y) (V c (1-z)) (V d w) := by
  have hl := hleft
  have hr := hright
  simp only [Good,V]
  omega

theorem flipABC (a b c d w : Nat)
    (hab : a < b) (hcd : c < d) (hac : a ≥ c) (hbd : b ≥ d) (hbc : b > c)
    (hw : w ≤ 1) (hright : b=d → w=0) :
    Good (V a 1) (V b 1) (V a 0) (V b 0) ∧
    Good (V b 0) (V b 1) (V c 1) (V d w) ∧
    Good (V d w) (V b 1) (V c 0) (V d (1-w)) ∧
    Good (V c 1) (V b 0) (V c 0) (V d w) ∧
    Good (V a 0) (V a 1) (V c 0) (V c 1) := by
  simp only [Good,V]
  omega

theorem flipBCD (a b c d x : Nat)
    (hab : a < b) (hcd : c < d) (hac : a ≥ c) (hbd : b ≥ d) (hbc : b > c)
    (hx : x ≤ 1) (hleft : a=c → x=0) :
    Good (V c 1) (V d 1) (V c 0) (V d 0) ∧
    Good (V a (1-x)) (V b 0) (V c 0) (V c 1) ∧
    Good (V a x) (V b 1) (V c 0) (V a (1-x)) ∧
    Good (V a (1-x)) (V b 1) (V c 1) (V b 0) ∧
    Good (V b 0) (V b 1) (V d 0) (V d 1) := by
  simp only [Good,V]
  omega

theorem movingTop (a b c d x z w : Nat)
    (hab : a < b) (hcd : c < d) (hac : a ≥ c) (hbd : b > d) (hbc : b > c)
    (hx : x ≤ 1) (hz : z ≤ 1) (hw : w ≤ 1)
    (hleft : a=c → x=0 ∧ z=0) :
    Good (V a (1-x)) (V b 0) (V c z) (V d w) ∧
    Good (V a x) (V b 0) (V c z) (V a (1-x)) ∧
    Good (V d w) (V b 0) (V c (1-z)) (V d (1-w)) ∧
    Good (V a (1-x)) (V b 0) (V c (1-z)) (V d w) := by
  simp only [Good,V]
  omega

theorem finalTop (a b c x : Nat) (hab : a < b) (hca : c < a) (hx : x ≤ 1) :
    Good (V a (1-x)) (V b 0) (V c 0) (V c 1) ∧
    Good (V a x) (V b 0) (V c 0) (V a (1-x)) ∧
    Good (V a (1-x)) (V b 0) (V c 1) (V b 0) := by
  simp only [Good,V]
  omega

#print axioms ordinary
#print axioms flipABC
#print axioms flipBCD
#print axioms movingTop
#print axioms finalTop
end WinklerEvenLocal80
