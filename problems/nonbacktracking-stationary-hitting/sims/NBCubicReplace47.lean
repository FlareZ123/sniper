import Std

namespace NBCubicReplace47

def c : Rat := 395/1512
def ell : Rat := 613/1512
def delta : Rat := 25/756
def eta : Rat := 1/200
def A (s k : Rat) : Rat := (c+1/3)*s+ell*(k-2)-1
def U (s k : Rat) : Rat := (19*s+5*k-30)/36

theorem affine_slack (s k : Rat) : A s k-U s k=(101*s+403*k-1478)/1512 := by
  unfold A U c ell; grind

theorem slack_step (s k : Rat) : A (s+6) k-U (s+6) k=A s k-U s k+101/252 := by
  unfold A U c ell; grind

theorem good_and_diamond : A 1 3=0 ∧ A 5 1=395/252 ∧ A 4 2-113/84=delta := by
  unfold A c ell delta; grind

-- Random port permutations have loss coefficient t; m=(k-1)/k.
-- The squared-port convexity loss is at least x/3.
theorem assignment_loss (x m t L : Rat) (hx : 0 ≤ x) (hxm : x ≤ m)
    (hL : L=m*t) : (t-1/3)*x ≤ max 0 (L-m/3) := by
  by_cases ht : 0 ≤ t-1/3
  · have h := Rat.mul_le_mul_of_nonneg_left hxm ht
    have h' : (t-1/3)*x ≤ L-m/3 := by grind
    grind
  · have h := Rat.mul_nonneg (by grind : 0 ≤ 1/3-t) hx
    have h' : (t-1/3)*x ≤ 0 := by grind
    grind

theorem residue_charge (a t q z : Nat) (hq : q < 3)
    (h : 4*a+2*t=4*q+6*z) : q ≤ a+2*t := by omega

theorem residue_charge_mod (a t q : Nat) (hq : q < 3)
    (h : (4*a+2*t)%6=(4*q)%6) : q ≤ a+2*t := by omega

theorem strict_charge (a t q : Nat) (hq : q < 3)
    (h : (4*a+2*t)%6=(4*q)%6) (hneq : a+2*t ≠ q) : q+3 ≤ a+2*t := by omega

-- Insert a diamond on an edge, then move it one edge farther toward a
-- pendant cap.  The common scaling n^2 is omitted.
theorem relocation_identity (N a b : Rat) :
    2*(b*(N-b)-a*(N-a))+8*(N-a-b)+(5/3)*(b*(N-b)-a*(N-a))
    =(N-a-b)*(8-(11/3)*(a-b)) := by grind

theorem relocation_strict (N a b : Rat) (ha : 2*a ≤ N) (hab : 6 ≤ a-b) :
    (N-a-b)*(8-(11/3)*(a-b)) < 0 := by
  have hp : 0 < N-a-b := by grind
  have hn : 0 < (11/3)*(a-b)-8 := by grind
  have h := Rat.mul_pos hp hn
  grind

theorem weighted_cut (a b h t : Rat) :
    (a*t+b)*(a*(h-t)+b)=a*a*(t*(h-t))+a*b*h+b*b := by grind

theorem weighted_cut_cubic (h t : Rat) :
    (3*t+2)*(3*(h-t)+2)=9*t*(h-t)+6*h+4 := by grind

theorem tail_anchor : (34:Rat)/3-1478/1512-41/4-2*delta ≥ eta := by
  unfold delta eta; grind

theorem tail_integer_anchor : (34:Nat)^8 < 2^41 := by decide

theorem constant_term : (1:Rat)/3+2*ell+157/189=1493/756 := by unfold ell; grind

theorem cap_penalty (n : Rat) :
    (n+2)*(314*n-950)/378=(157/189)*n*n-(161/189)*n-950/189 := by grind

theorem phase_nonconstant : (2:Nat)^19 < 3^12 := by decide

#print axioms affine_slack
#print axioms slack_step
#print axioms good_and_diamond
#print axioms assignment_loss
#print axioms residue_charge
#print axioms residue_charge_mod
#print axioms strict_charge
#print axioms relocation_identity
#print axioms relocation_strict
#print axioms weighted_cut
#print axioms weighted_cut_cubic
#print axioms tail_anchor
#print axioms tail_integer_anchor
#print axioms constant_term
#print axioms cap_penalty
#print axioms phase_nonconstant
end NBCubicReplace47
