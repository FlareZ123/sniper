import Std

namespace ObjectiveRounding71

-- The B-block budget forces enough identical template rows for every C negative
-- position to be up-flippable. This is stronger than the old 1/3 availability.
theorem template_room (b g h : Nat) (hb : 7 <= b) (H : b*(h+4) <= 2*g) :
    3*h+4 <= g ∧ 2*h+4 <= g ∧ h <= 2*g+3 ∧ h+4 <= g := by
  have hm := Nat.mul_le_mul_right (h+4) (show 7 <= b from hb)
  omega

theorem all_C_negatives (g h p q z : Nat) (hs : p+q+z=h)
    (hg : 2*h+4 <= g) : 3*q+p <= g-4+q := by omega

-- Every modified C entry is <=3, so even zero up-flips preserve R<=g-4.
theorem C_sum_room (g h : Nat) (R : Int) (hg : 3*h+4<=g)
    (hr : R<=3*(h:Int)) : R<=(g:Int)-4 := by omega

-- A row that is not dense can designate e C-zero entries. The lower bound
-- follows from e=min(z_C,L) with z_C>=z-b and L=(q+2z-2)/3.
theorem zero_designation (b q z zC L e : Nat) (hb : 1<=b)
    (hc : z<=zC+b) (hL : 3*L+2=q+2*z) (he : e=min zC L) :
    2*z <= 3*e+2*b := by
  by_cases hh : zC <= L
  · rw [Nat.min_eq_left hh] at he; omega
  · rw [Nat.min_eq_right (by omega : L<=zC)] at he; omega

-- For arbitrary b>=7, no finite case table of ordinary row types is needed.
-- This is the cross-multiplied stronger margin 2p/M+q+e >= 8.
theorem ordinary_margin (p q z b e n M : Nat) (hrow : p+q+z=n)
    (he : 2*z<=3*e+2*b) (hn : 4*M+b+10<=n) :
    8*M <= 2*p+(q+e)*M := by
  by_cases h : 8<=q+e
  · have hm := Nat.mul_le_mul_right M h
    omega
  · have hp : 4*M<=p := by omega
    omega

-- x is the number of up-flips needed in a negative-demand row, qC its
-- available C negatives, r the residual deficit after using those negatives.
-- If r>0, most entries of the row are zero, with ample C-zero availability.
theorem negative_zero_supply (n p q z qC qB zC zB b x r : Nat)
    (hrow : p+q+z=n) (hq : qC+qB=q) (hz : zC+zB=z)
    (hbq : qB<=b) (hbz : zB<=b)
    (hx : 3*x+p+4=q) (hr : qC+r=x) (hrp : 0<r)
    (hn : 12*b+39<=n) :
    2*q+p+7<=3*b ∧ p+q+7<=2*b ∧ n+7<=zC+3*b ∧
    r<=b ∧ 3*(r+1)<=zC ∧ 3*r<=p+2*z+2 := by omega

-- Three times positive mass after x up-flips, r of them at zeros.
theorem negative_row_mass (k p q z x r : Nat)
    (hn : p+q+z=3*k) (hx : 3*x+p+4=q) (hr : 3*r<=p+2*z+2) :
    p+2*x+r<=2*k-2 := by omega

-- C quota: down-flipping a positive uses one slot; down-flipping a zero
-- uses two. Up-flipping a zero uses only one of its two available slots.
-- Up-flipping a negative leaves the weighted mass P+2N unchanged.
theorem weighted_C_budget (p q z h Psel Zsel dP dZ uZ : Nat)
    (hn : p+q+z=h) (hquota : 3*(Psel+2*Zsel)=p+2*z+2)
    (hp : dP<=Psel) (hz : dZ+uZ<=Zsel) :
    p+2*q+3*dP+6*dZ+3*uZ<=2*h+2 := by omega

-- Hall proof constants, valid for every number of distinguished B columns.
theorem hall_large_cap (t : Nat) (ht : 14<=t) : 2*((t+2)/3+2)<=t := by omega

theorem hall_large_margins (b k : Nat) (hb : 7<=b) (hk : 4*b+13<=k) :
    k+1+4<=2*(k-1-b) ∧ 4*(b+3)<=k-1 ∧ 16+b<=k-1 := by omega

-- Integer small-t Hall check, universally quantified in b,k, not sampled.
theorem hall_small_margins (b k t : Nat) (hb : 7<=b) (hk : 4*b+13<=k)
    (ht : 6<=t ∧ t<=13) :
    (b+1)*t+5*((t+2)/3+2)<=k*(t-((t+2)/3+2)) := by
  have ht' : t=6 ∨ t=7 ∨ t=8 ∨ t=9 ∨ t=10 ∨ t=11 ∨ t=12 ∨ t=13 := by omega
  rcases ht' with h|h|h|h|h|h|h|h <;> subst t <;> simp only [Nat.reduceAdd,Nat.reduceDiv,Nat.reduceSub,Nat.reduceMul] <;> omega

theorem hall_small_bad_columns (a s : Nat) (ha : a<=7) (hs : a<s) :
    4*s<=16*(s-a+1) := by omega

-- Agent143's two original small-t checks, including the tight b=4,t=7.
theorem hall_original_small (b k t : Nat)
    (hb : (b=1 ∧ 20<=k) ∨ (b=4 ∧ 30<=k)) (ht : 6<=t ∧ t<=13) :
    (b+1)*t+5*((t+2)/3+2)<=k*(t-((t+2)/3+2)) := by
  have ht' : t=6 ∨ t=7 ∨ t=8 ∨ t=9 ∨ t=10 ∨ t=11 ∨ t=12 ∨ t=13 := by omega
  rcases hb with ⟨hb,hk⟩|⟨hb,hk⟩ <;> subst b <;>
    rcases ht' with h|h|h|h|h|h|h|h <;> subst t <;> simp only [Nat.reduceAdd,Nat.reduceDiv,Nat.reduceSub,Nat.reduceMul] <;> omega

-- Dense small-group boost constants: loss <= (15/14)*(5/22)=75/308,
-- while the ordinary-row margin is >=7/27 (M>=27).
theorem boost_rational_gap : 75*27 < 7*308 := by decide

theorem boost_size (n M : Nat) (hn : 60<=n) (hM : 27<=M) :
    14*n<=15*(n-4) ∧ 22<=M-5 := by omega

-- Uniform sufficient condition from the theorem statement with
-- M'=max(27,h), M<=M'. It implies all three separate hypotheses.
theorem uniform_threshold (b k n g h M M' : Nat)
    (hb : 7<=b) (hn : n=3*k) (hgh : g+h=n)
    (hM' : 27<=M') (hMh : h<=M') (hMM : M<=M')
    (H : (b+2)*M'+4*b<=2*n) :
    b*(h+4)<=2*g ∧ 4*M+b+10<=n ∧ 4*b+13<=k := by
  have h1 := Nat.mul_le_mul_left (b+2) hMh
  have h2 := Nat.mul_le_mul_right M' (show 9<=b+2 by omega)
  have h3 := Nat.mul_le_mul_left (b+2) hM'
  simp only [Nat.add_mul] at h1 h2 h3 H
  rw [Nat.mul_add]
  omega

-- The block total correction bound implies <=l+1 positive down-flips
-- per template row when the cyclic allocation is balanced.
theorem B_total (b l g h A : Nat) (hb : b=3*l+1)
    (H : b*(h+4)<=2*g) (hA : 3*A<=b*(g+h+4)) : A<=(l+1)*g := by
  rw [show g+h+4=g+(h+4) by omega,Nat.mul_add] at hA
  have hbg : b*g=(3*l+1)*g := by rw [hb]
  rw [Nat.add_mul,Nat.mul_assoc,Nat.one_mul] at hbg
  rw [Nat.add_mul,Nat.one_mul]
  omega

theorem template_row (b l k a f : Int) (hb : b=3*l+1)
    (hf : f-a=k-2*l-2) (ha : a<=l+1) : b-a+2*f<=2*k-2 := by omega

-- Exact column completion in the signed integer lift, no real arithmetic.
theorem column_B (g h P N R a : Int) (hR : R=P-N)
    (ha : 3*a=g+R+4) (hb : 2*P+N<=2*h-2) :
    3*(g-a+P)<=2*(g+h)-6 := by omega

theorem column_C (g h P N R f : Int) (hR : R=P-N)
    (hf : 3*f=g-4-R) (hc : P+2*N<=2*h+2) :
    3*(2*f+P)<=2*(g+h)-6 := by omega

#print axioms template_room
#print axioms all_C_negatives
#print axioms C_sum_room
#print axioms zero_designation
#print axioms ordinary_margin
#print axioms negative_zero_supply
#print axioms negative_row_mass
#print axioms weighted_C_budget
#print axioms hall_large_cap
#print axioms hall_large_margins
#print axioms hall_small_margins
#print axioms hall_small_bad_columns
#print axioms hall_original_small
#print axioms boost_rational_gap
#print axioms boost_size
#print axioms uniform_threshold
#print axioms B_total
#print axioms template_row
#print axioms column_B
#print axioms column_C
end ObjectiveRounding71
