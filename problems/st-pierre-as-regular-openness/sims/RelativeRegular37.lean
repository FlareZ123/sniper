import Std
namespace RelativeRegular37
open Lean.Grind

section Pivot
variable {R : Type} [CommRing R]
theorem pivot (a ai b c d : R) (h : a*ai=1) :
    ai*a=1 ∧ ai*(a*(-ai*b)+b)=0 ∧
    c-c*ai*a=0 ∧
    c*(-ai*b)+d-c*ai*(a*(-ai*b)+b)=d-c*ai*b := by
  grind

theorem row_inverse (a ai c x y : R) (h : a*ai=1) :
    a*(ai*x)=x ∧ (y-c*ai*x)+c*(ai*x)=y ∧
    ai*(a*x)=x ∧ (y+c*x)-c*ai*(a*x)=y := by
  grind

theorem column_inverse (ai b x y : R) :
    (x-ai*b*y)+ai*b*y=x ∧ (x+ai*b*y)-ai*b*y=x := by
  grind

theorem incoming (a ai p bv : R) (h : a*ai=1) (hz : a*p+bv=0) :
    p+ai*bv=0 := by
  grind

theorem outgoing (a ai q qc : R) (h : a*ai=1) (hz : q*a+qc=0) :
    q+qc*ai=0 := by
  grind
end Pivot

section Filtration
variable {U V W : Type} [AddCommGroup U] [AddCommGroup V] [AddCommGroup W]

-- Finite descending filtration: associated-graded boundary lifts are
-- summed to give an actual boundary. All hypotheses are explicit.
theorem filtered_boundary
    (f : U → V) (g : V → W)
    (hf0 : f 0 = 0)
    (hfadd : ∀ u v, f (u+v)=f u+f v)
    (hgsub : ∀ x y, g (x-y)=g x-g y)
    (hcomp : ∀ u, g (f u)=0)
    (F : Nat → V → Prop) (n : Nat)
    (hend : ∀ v, F n v → v=0)
    (step : ∀ p v, p<n → F p v → g v=0 → ∃ u, F (p+1) (v-f u)) :
    ∀ p, p≤n → ∀ v, F p v → g v=0 → ∃ u, f u=v := by
  have aux : ∀ r p, p+r=n → ∀ v, F p v → g v=0 → ∃ u, f u=v := by
    intro r
    induction r with
    | zero =>
      intro p hp v hv _
      have hp' : p=n := by omega
      subst p
      exact ⟨0, hf0.trans (hend v hv).symm⟩
    | succ r ih =>
      intro p hp v hv hz
      have hlt : p<n := by omega
      obtain ⟨u, hu⟩ := step p v hlt hv hz
      have hz' : g (v-f u)=0 := by rw [hgsub,hz,hcomp]; exact AddCommGroup.sub_self 0
      obtain ⟨u', hu'⟩ := ih (p+1) (by omega) (v-f u) hu hz'
      refine ⟨u'+u, ?_⟩
      rw [hfadd,hu']
      exact AddCommGroup.sub_add_cancel
  intro p hp v hv hz
  exact aux (n-p) p (by omega) v hv hz

theorem filtered_kernel
    (f : U → V) (F : Nat → U → Prop) (n : Nat)
    (hend : ∀ u, F n u → u=0)
    (step : ∀ p u, p<n → F p u → f u=0 → F (p+1) u) :
    ∀ p, p≤n → ∀ u, F p u → f u=0 → u=0 := by
  have aux : ∀ r p, p+r=n → ∀ u, F p u → f u=0 → u=0 := by
    intro r
    induction r with
    | zero =>
      intro p hp u hu _
      have hp' : p=n := by omega
      subst p
      exact hend u hu
    | succ r ih =>
      intro p hp u hu hz
      exact ih (p+1) (by omega) u (step p u (by omega) hu hz) hz
  intro p hp u hu hz
  exact aux (n-p) p (by omega) u hu hz
end Filtration

section Twist
variable {A M : Type} [Mul A] [Add A] [One A] [Add M]

-- L a = a * e, R a = e * a: exact common-generator twist.
theorem common_generator_twist
    (L R : A → M) (left : A → M → M) (right : M → A → M)
    (hLi : Function.Injective L) (hLs : Function.Surjective L)
    (hRi : Function.Injective R) (hRs : Function.Surjective R)
    (h1 : L 1 = R 1)
    (hLa : ∀ a b, L (a+b)=L a+L b)
    (hRa : ∀ a b, R (a+b)=R a+R b)
    (hLm : ∀ a b, L (a*b)=left a (L b))
    (hRm : ∀ a b, R (a*b)=right (R a) b)
    (hcomm : ∀ a b, right (L a) b=left a (R b)) :
    ∃ ν : A → A, (∀ a, L (ν a)=R a) ∧
      Function.Injective ν ∧ Function.Surjective ν ∧
      ν 1=1 ∧ (∀ a b, ν (a+b)=ν a+ν b) ∧
      (∀ a b, ν (a*b)=ν a*ν b) := by
  classical
  let ν : A → A := fun a => Classical.choose (hLs (R a))
  have hν (a : A) : L (ν a)=R a := Classical.choose_spec (hLs (R a))
  refine ⟨ν,hν,?_,?_,?_,?_,?_⟩
  · intro a b hab
    apply hRi
    rw [← hν a,← hν b,hab]
  · intro a
    obtain ⟨b,hb⟩ := hRs (L a)
    exact ⟨b,hLi ((hν b).trans hb)⟩
  · apply hLi
    rw [hν,h1]
  · intro a b
    apply hLi
    rw [hν,hRa,hLa,hν,hν]
  · intro a b
    apply hLi
    rw [hν,hRm,← hν a,hcomm,← hν b,← hLm]
end Twist

#print axioms pivot
#print axioms row_inverse
#print axioms column_inverse
#print axioms incoming
#print axioms outgoing
#print axioms filtered_boundary
#print axioms filtered_kernel
#print axioms common_generator_twist
end RelativeRegular37
