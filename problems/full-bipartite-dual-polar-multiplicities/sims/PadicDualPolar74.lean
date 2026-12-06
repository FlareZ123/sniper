import Std

namespace PadicDualPolar74

-- The exact valuation and leading unit of a sum with a unique lowest power.
theorem leading_unit (p u w : Int) (v : Nat) (hp : 1 < p) (hu : u % p ≠ 0) :
    let x := p^v * (u+p*w)
    x / p^v % p = u % p ∧ p^v ∣ x ∧ ¬ p^(v+1) ∣ x := by
  have hp0 : 0 < p := by omega
  have hpow : p^v ≠ 0 := by exact Int.ne_of_gt (Int.pow_pos hp0)
  have hdiv : (p^v*(u+p*w))/p^v = u+p*w := Int.mul_ediv_cancel_left _ hpow
  have hmod : (u+p*w)%p = u%p := by
    rw [Int.add_emod, Int.mul_emod]
    simp
  dsimp
  refine ⟨by rw [hdiv,hmod], ⟨u+p*w,rfl⟩, ?_⟩
  rintro ⟨z,hz⟩
  rw [Int.pow_succ] at hz
  have hz' : p^v*(u+p*w) = p^v*(p*z) := by grind
  have he : u+p*w = p*z := by
    have := congrArg (fun x : Int => x / p^v) hz'
    simpa [Int.mul_ediv_cancel_left _ hpow] using this
  have hzero : (u+p*w)%p=0 := by rw [he]; simp
  exact hu (hmod.symm.trans hzero)

-- Twice the exponents in the ordinary and integral-parameter expansions.
def ordinaryExp2 (f g t a : Int) : Int :=
  2*g*a+f*(a*(a-1)+(t-a)*(t-a-1))

def shiftedExp2 (e j k : Int) : Int :=
  j*(j-1)+2*k*(k-1+2*e)

theorem ordinary_step (f g t a : Int) :
    ordinaryExp2 f g t (a+1) - ordinaryExp2 f g t a =
      2*(g+f*(2*a+1-t)) := by
  unfold ordinaryExp2
  grind

theorem ordinary_step_nonzero (f g t a : Int) (h : g%f ≠ 0) :
    ordinaryExp2 f g t (a+1) ≠ ordinaryExp2 f g t a := by
  intro he
  have hstep := ordinary_step f g t a
  rw [he] at hstep
  have hz : g+f*(2*a+1-t)=0 := by omega
  have hm : g = f*(t-2*a-1) := by grind
  have hd : f ∣ g := ⟨t-2*a-1,hm⟩
  exact h (Int.emod_eq_zero_of_dvd hd)

theorem shifted_step (e j k : Int) :
    shiftedExp2 e (j+2) (k-1) - shiftedExp2 e j k =
      2*(2*j-2*k+3-2*e) := by
  unfold shiftedExp2
  grind

theorem shifted_step_nonzero (e j k : Int) :
    shiftedExp2 e (j+2) (k-1) ≠ shiftedExp2 e j k := by
  intro he
  have hs := shifted_step e j k
  rw [he] at hs
  omega

theorem ordinary_step_strict (f g t a : Int) (hf : 0 < f) :
    ordinaryExp2 f g t (a+1) - ordinaryExp2 f g t a <
      ordinaryExp2 f g t (a+2) - ordinaryExp2 f g t (a+1) := by
  rw [ordinary_step, show a+2=a+1+1 by omega, ordinary_step]
  grind

theorem shifted_step_strict (e j k : Int) :
    shiftedExp2 e (j+2) (k-1) - shiftedExp2 e j k <
      shiftedExp2 e (j+2+2) (k-1-1) - shiftedExp2 e (j+2) (k-1) := by
  rw [shifted_step, shifted_step]
  omega

-- Scalar exponents required for the uniform p-adic congruences.
theorem bulk_precision (f k l v delta : Int) (h : f*l ≤ v+delta) :
    f*(k+1)-delta ≤ v+f*(k-l+1) := by grind

theorem edge_even_precision (f D k l v delta : Int) (h : f*l ≤ v+delta) :
    f*(D-k+1)-delta ≤ v+f*(D-k-l+1) := by grind

theorem edge_odd_precision (f D k l v : Int) (h : f*l ≤ v) :
    f*(D-k) ≤ v+f*(D-k-l) := by grind

#print axioms leading_unit
#print axioms ordinary_step
#print axioms ordinary_step_nonzero
#print axioms shifted_step
#print axioms shifted_step_nonzero
#print axioms ordinary_step_strict
#print axioms shifted_step_strict
#print axioms bulk_precision
#print axioms edge_even_precision
#print axioms edge_odd_precision
end PadicDualPolar74
