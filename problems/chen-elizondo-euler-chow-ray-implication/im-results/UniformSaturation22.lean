import Lean

namespace UniformSaturation22

/-- At most d bad integers in the tail, in a form not requiring a finite-set API. -/
def AtMostBad (bad : Nat → Prop) (q0 d : Nat) : Prop :=
  ¬ ∃ f : Fin (d+1) → Nat, Function.Injective f ∧
    ∀ i, q0 ≤ f i ∧ bad (f i)

/-- The sum of two tail points avoiding all bad values can realize every sufficiently large q. -/
theorem sum_pair (bad : Nat → Prop) (q0 d q : Nat)
    (bound : AtMostBad bad q0 d) (hq : 2*q0+2*d ≤ q) :
    ∃ k, q0 ≤ k ∧ k ≤ q ∧ q0 ≤ q-k ∧ ¬ bad k ∧ ¬ bad (q-k) := by
  classical
  apply Classical.byContradiction
  intro H
  let f : Fin (d+1) → Nat := fun i =>
    if bad (q0+i.val) then q0+i.val else q-(q0+i.val)
  have hf (i : Fin (d+1)) : q0 ≤ f i ∧ bad (f i) := by
    have hi := i.isLt
    have hk : q0 ≤ q0+i.val := by omega
    have hcomp : q0 ≤ q-(q0+i.val) := by omega
    by_cases h : bad (q0+i.val)
    · simp [f,h,hk]
    · have h' : bad (q-(q0+i.val)) := by
        apply Classical.byContradiction
        intro h''
        exact H ⟨q0+i.val,hk,by omega,hcomp,h,h''⟩
      simp [f,h,hcomp,h']
  have hinj : Function.Injective f := by
    intro i j he
    have hi := i.isLt
    have hj := j.isLt
    apply Fin.ext
    dsimp [f] at he
    by_cases h1 : bad (q0+i.val) <;> by_cases h2 : bad (q0+j.val) <;>
      simp [h1,h2] at he <;> omega
  exact bound ⟨f,hinj,hf⟩

/-- A tail with at most d holes, whose good values add, has no holes from the uniform cutoff. -/
theorem saturation (good : Nat → Prop) (q0 d q : Nat)
    (bound : AtMostBad (fun k => ¬ good k) q0 d)
    (add : ∀ a b, good a → good b → good (a+b))
    (hq : 2*q0+2*d ≤ q) : good q := by
  classical
  obtain ⟨k,hk,hkq,hc,ha,hb⟩ := sum_pair (fun k => ¬ good k) q0 d q bound hq
  have h1 : good k := Classical.not_not.mp ha
  have h2 : good (q-k) := Classical.not_not.mp hb
  have he : k+(q-k)=q := by omega
  rw [← he]
  exact add k (q-k) h1 h2

/-- The extra bad value q itself improves the conductor bound by two. -/
theorem saturation_sharp (good : Nat → Prop) (q0 d q : Nat)
    (bound : AtMostBad (fun k => ¬ good k) q0 d)
    (add : ∀ a b, good a → good b → good (a+b))
    (hq0 : 1 ≤ q0) (hq : q0 ≤ q)
    (hc : 2*q0+2*d ≤ q+2) : good q := by
  classical
  apply Classical.byContradiction
  intro hbad
  let f : Fin (d+1) → Nat := fun i =>
    if i.val = 0 then q
    else if ¬ good (q0+i.val-1) then q0+i.val-1 else q-(q0+i.val-1)
  have hf (i : Fin (d+1)) : q0 ≤ f i ∧ ¬ good (f i) := by
    have hi := i.isLt
    by_cases hz : i.val = 0
    · simp only [f,ite_eq_left hz]; exact ⟨hq,hbad⟩
    · have hk : q0 ≤ q0+i.val-1 := by omega
      have hkq : q0+i.val-1 ≤ q := by omega
      have hcomp : q0 ≤ q-(q0+i.val-1) := by omega
      by_cases h : ¬ good (q0+i.val-1)
      · simp only [f,ite_eq_right hz,ite_eq_left h]; exact ⟨hk,h⟩
      · have hb : ¬ good (q-(q0+i.val-1)) := by
          intro hg
          have he : q0+i.val-1 + (q-(q0+i.val-1))=q := by omega
          exact hbad (he ▸ add _ _ (Classical.not_not.mp h) hg)
        simp only [f,ite_eq_right hz,ite_eq_right h]; exact ⟨hcomp,hb⟩
  have hinj : Function.Injective f := by
    intro i j he
    have hi := i.isLt
    have hj := j.isLt
    apply Fin.ext
    dsimp [f] at he
    by_cases h1 : i.val = 0 <;> by_cases h2 : j.val = 0 <;>
      by_cases h3 : ¬ good (q0+i.val-1) <;> by_cases h4 : ¬ good (q0+j.val-1) <;>
      simp [h1,h2,h3,h4] at he <;> omega
  exact bound ⟨f,hinj,hf⟩

/-- Affine support: among d+1 consecutive shifts at least one avoids the d possible holes. -/
theorem affine_support (good : Nat → Prop) (q0 d q m : Nat)
    (bound : AtMostBad (fun k => ¬ good k) q0 d)
    (translate : ∀ a b, good a → m ≤ b → good (a+b))
    (hq : q0+m+d ≤ q) : good q := by
  classical
  apply Classical.byContradiction
  intro hbad
  let f : Fin (d+1) → Nat := fun i => q-(m+i.val)
  have hf (i : Fin (d+1)) : q0 ≤ f i ∧ ¬ good (f i) := by
    have hi := i.isLt
    constructor
    · dsimp [f]; omega
    · intro hg
      have hh := translate (f i) (m+i.val) hg (by omega)
      have he : f i + (m+i.val)=q := by dsimp [f]; omega
      exact hbad (he ▸ hh)
  have hinj : Function.Injective f := by
    intro i j he
    have hi := i.isLt
    have hj := j.isLt
    apply Fin.ext
    dsimp [f] at he
    omega
  exact bound ⟨f,hinj,hf⟩

end UniformSaturation22

#print axioms UniformSaturation22.sum_pair
#print axioms UniformSaturation22.saturation
#print axioms UniformSaturation22.saturation_sharp
#print axioms UniformSaturation22.affine_support
