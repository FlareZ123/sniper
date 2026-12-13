import Std

namespace MixedBlocker143

-- All numbers count actual occurrences (not distinct labels).
theorem oneDefectBound (h p b e q x : Nat)
    (partition : p = b + e) (exclusive : e <= x)
    (defectCount : 2*h + x <= 3*h + q)
    (leafCapacity : 2*b + 4*q + x <= p + 3*h) :
    p + 3*q <= 4*h := by omega

theorem bidirectionalKernel (h p ex ey qx qy : Nat)
    (left : p + 3*qx <= 4*h) (right : p + 3*qy <= 4*h)
    (exclusiveLeft : ex <= h+qx) (exclusiveRight : ey <= h+qy)
    (noDoubleBlocked : p <= ex+ey) : 5*p <= 14*h := by omega

theorem lowMultiplicityKernel (h p x : Nat)
    (exclusive : p <= x) (twoDefects : 2*h+x <= 3*h) : p <= h := by omega

theorem residualOccurrence (h c w t : Nat) (remaining : 2*t <= h) (cycleCount : w <= c+t) :
    2*w <= 2*c+h := by omega

theorem agreementSaving (T m t : Nat) (mDef : m+t=2) (others : t+1<=T) :
    3<=T+m := by omega

variable {A : Type}
def Available (R : A → A → Prop) (a : A) : Prop := ∃ b, R a b
def Private (R : A → A → Prop) (a e : A) : Prop :=
    R e a ∧ ∀ z, R e z → z = a
def Center (R : A → A → Prop) (a : A) : Prop :=
    ∃ x y, x ≠ y ∧ Private R a x ∧ Private R a y
def Leaf (R : A → A → Prop) (e : A) : Prop :=
    ∃ a, Center R a ∧ Private R a e

theorem private_unique {R : A → A → Prop} {a b e : A}
    (pa : Private R a e) (pb : Private R b e) : a = b := by
  exact pb.2 a pa.1

theorem center_not_private {R : A → A → Prop} (symm : ∀ {a b}, R a b → R b a)
    {a b : A} (ca : Center R a) (pa : Private R b a) : False := by
  obtain ⟨x,y,hxy,hx,hy⟩ := ca
  have hx' := pa.2 x (symm hx.1)
  have hy' := pa.2 y (symm hy.1)
  exact hxy (hx'.trans hy'.symm)

theorem center_not_leaf {R : A → A → Prop} (symm : ∀ {a b}, R a b → R b a)
    {a : A} (ca : Center R a) : ¬ Leaf R a := by
  rintro ⟨b,_,pb⟩
  exact center_not_private symm ca pb

theorem at_most_one_leaf {R : A → A → Prop} (symm : ∀ {a b}, R a b → R b a)
    {a b : A} (edge : R a b) (la : Leaf R a) : ¬ Leaf R b := by
  obtain ⟨c,cc,pc⟩ := la
  have h : b=c := pc.2 b edge
  subst b
  exact center_not_leaf symm cc

theorem no_cross_private {X Y : A → A → Prop}
    (symmY : ∀ {a b}, Y a b → Y b a)
    (hardRev : ∀ a b, X a b → Available Y a → Available Y b →
        ∃ z, Private Y z a ∧ Private Y z b)
    {a b : A} (xPrivate : Private X a b) (yPrivate : Private Y b a)
    (yCenter : Center Y b) : False := by
  have yc := yCenter
  obtain ⟨x,y,_,hx,_⟩ := yc
  have ay : Available Y a := ⟨b,yPrivate.1⟩
  have by' : Available Y b := ⟨x,symmY hx.1⟩
  obtain ⟨z,pb,_⟩ := hardRev b a xPrivate.1 by' ay
  exact center_not_private symmY yCenter pb

theorem commonBlocker [DecidableEq A] (a b u v : A) (ab : a ≠ b)
    (fail : ¬ ((a ≠ u ∧ b ≠ v) ∨ (b ≠ u ∧ a ≠ v))) :
    u = v ∧ (u = a ∨ u = b) := by
  by_cases au : a=u
  · by_cases av : a=v
    · exact ⟨au.symm.trans av, Or.inl au.symm⟩
    · exact False.elim (fail (Or.inr ⟨by intro bu; exact ab (au.trans bu.symm), av⟩))
  · by_cases bv : b=v
    · by_cases bu : b=u
      · exact ⟨bu.symm.trans bv, Or.inr bu.symm⟩
      · exact False.elim (fail (Or.inr ⟨bu,by intro av; exact ab (av.trans bv.symm)⟩))
    · exact False.elim (fail (Or.inl ⟨au,bv⟩))

end MixedBlocker143

#print axioms MixedBlocker143.oneDefectBound
#print axioms MixedBlocker143.bidirectionalKernel
#print axioms MixedBlocker143.lowMultiplicityKernel
#print axioms MixedBlocker143.residualOccurrence
#print axioms MixedBlocker143.agreementSaving
#print axioms MixedBlocker143.private_unique
#print axioms MixedBlocker143.center_not_private
#print axioms MixedBlocker143.center_not_leaf
#print axioms MixedBlocker143.at_most_one_leaf
#print axioms MixedBlocker143.no_cross_private
#print axioms MixedBlocker143.commonBlocker
