import Std
open Lean.Grind Std
namespace Ring50
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

section Transfer
variable {F : Type u} [CommRing F]

-- A pair (A,B) is the equal/distinct prescribed-color transfer matrix.
def compose (w : F) (p q : F × F) : F × F :=
  (p.1*q.1 + w*p.2*q.2, p.1*q.2 + p.2*q.1 + (w-1)*p.2*q.2)
def evConst (w : F) (p : F × F) : F := p.1+w*p.2
def evDiff (p : F × F) : F := p.1-p.2

theorem evConst_compose (w : F) (p q : F × F) :
  evConst w (compose w p q) = evConst w p * evConst w q := by
  simp [evConst,compose]; grind

theorem evDiff_compose (w : F) (p q : F × F) :
  evDiff (compose w p q) = evDiff p * evDiff q := by
  simp [evDiff,compose]; grind

def powerTransfer (w : F) (p : F × F) : Nat → F × F
  | 0 => (1,0)
  | n+1 => compose w (powerTransfer w p n) p

theorem powerConst (w : F) (p : F × F) (m : Nat) :
    evConst w (powerTransfer w p m) = (evConst w p)^m := by
  induction m with
  | zero => simp [powerTransfer,evConst,Semiring.pow_zero,Semiring.mul_zero,AddCommMonoid.add_zero]
  | succ m ih => rw [powerTransfer,evConst_compose,ih,Semiring.pow_succ]

theorem powerDiff (w : F) (p : F × F) (m : Nat) :
    evDiff (powerTransfer w p m) = (evDiff p)^m := by
  induction m with
  | zero => simp [powerTransfer,evDiff,Semiring.pow_zero]; grind
  | succ m ih => rw [powerTransfer,evDiff_compose,ih,Semiring.pow_succ]

-- Ring of m blocks K_{2,n}, linked cyclically by single edges.
def ringPoly (w : F) (n m : Nat) : F :=
  (w+1)*(powerTransfer w (compose w (w^n,(w-1)^n) (0,1)) m).1

theorem ring_formula (w : F) (n m : Nat) :
    ringPoly w n m = (w*(w^n+w*(w-1)^n))^m + w*(-(w^n-(w-1)^n))^m := by
  have ht (p : F × F) : (w+1)*p.1 = evConst w p + w*evDiff p := by
    simp [evConst,evDiff]; grind
  unfold ringPoly
  rw [ht, powerConst, powerDiff, evConst_compose, evDiff_compose]
  simp [evConst,evDiff,Semiring.mul_one,AddCommMonoid.zero_add];
  have he : (w^n + w*(w-1)^n) * w = w*(w^n+w*(w-1)^n) := by grind
  have he2 : (w^n-(w-1)^n)*(0-1) = -(w^n-(w-1)^n) := by grind
  rw [he,he2]
end Transfer

section Algebra
variable {F : Type u} [Field F]

theorem mul_ne_zero' {a b : F} (ha : a≠0) (hb : b≠0) : a*b≠0 := by
  intro h; exact (Field.of_mul_eq_zero h).elim ha hb

theorem cancel_right' {a b c : F} (hc : c≠0) (h : a*c=b*c) : a=b := by
  have hi := Field.mul_inv_cancel hc
  grind

-- For t=((w-1)/w)^n, ratio of the two ring eigenvalues.
def ratio (w t : F) : F := -w*(1+w*t)/(1-t)

theorem ratio_factor (w t : F) (ht : 1-t ≠ 0) :
    ratio w t - 1 = -(w+1)*(1+(w-1)*t)/(1-t) := by
  unfold ratio
  have hh := Field.div_mul_cancel (x := -w*(1+w*t)) ht
  have hg := Field.div_mul_cancel (x := -(w+1)*(1+(w-1)*t)) ht
  have eq : (-w*(1+w*t)/(1-t)-1)*(1-t) = (-(w+1)*(1+(w-1)*t)/(1-t))*(1-t) := by grind
  exact cancel_right' ht eq

-- At a K_{2,n+1} centered root, (w-1)t=-1, so ratio=1.
theorem theta_ratio (w t : F) (hw : w≠0) (h : (w-1)*t = -1) :
    (1-t ≠ 0) ∧ ratio w t = 1 := by
  have ht : 1-t ≠ 0 := by
    intro hz
    have ht1 : t=1 := by grind
    rw [ht1, Semiring.mul_one] at h
    apply hw; grind
  refine ⟨ht,?_⟩
  have hf := ratio_factor w t ht
  rw [h] at hf
  grind

-- This is F'(w) from the product-rule differentiation of the factored ratio
-- at a theta root. Its expression is a rational identity over every field.
theorem derivative_identity (w t n : F) (hw : w≠0) (h : (w-1)*t = -1) :
    -(w+1)*(t+(w-1)*(n*t/(w*(w-1))))/(1-t) = (w+1)*(w+n)/(w*w) := by
  have ht := (theta_ratio w t hw h).1
  have hw1 : w-1 ≠ 0 := by intro hz; rw [hz,Semiring.zero_mul] at h; grind
  have hww : w*(w-1) ≠ 0 := by exact mul_ne_zero' hw hw1
  have hww2 : w*w ≠ 0 := by exact mul_ne_zero' hw hw
  have hd := Field.div_mul_cancel (x := n*t) hww
  have h1 := Field.div_mul_cancel (x := -(w+1)*(t+(w-1)*(n*t/(w*(w-1))))) ht
  have h2 := Field.div_mul_cancel (x := (w+1)*(w+n)) hww2
  have heq : (-(w+1)*(t+(w-1)*(n*t/(w*(w-1))))/(1-t) - (w+1)*(w+n)/(w*w))*((1-t)*w*w*(w-1))=0 := by grind
  have hdne : (1-t)*w*w*(w-1) ≠ 0 := mul_ne_zero' (mul_ne_zero' (mul_ne_zero' ht hw) hw) hw1
  have hzero := (Field.of_mul_eq_zero heq).resolve_right hdne
  grind

-- Centered root relation to the transfer variable, all n.
theorem theta_relation (w : F) (n : Nat) (hw : w ≠ 0)
    (h : (w-1)^(n+1) + w^n = 0) : (w-1)*((w-1)/w)^n = -1 := by
  have hp : w^n ≠ 0 := fun h => hw (Field.of_pow_eq_zero w n h)
  have hdiv : ∀ j : Nat, ((w-1)/w)^j = (w-1)^j / w^j := by
    intro j
    induction j with
    | zero => simp [Semiring.pow_zero,Field.inv_one,Field.div_eq_mul_inv,Semiring.mul_one]
    | succ j ih => rw [Semiring.pow_succ, ih, Semiring.pow_succ, Semiring.pow_succ]; grind
  have hm := Field.div_mul_cancel (x := (w-1)^n) hp
  rw [hdiv n]
  have hh : ((w-1)*((w-1)^n/w^n)) * w^n = -1 * w^n := by
    rw [Semiring.pow_succ] at h
    grind
  exact cancel_right' hp hh
end Algebra

section Radial
variable {R : Type u} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- For w=x+iy and n>0, w*F'(w)=w+(n+1)+n/w.
-- If y≠0 and its imaginary part vanishes, then x²+y²=n,
-- and its real part is (x+1)²+y²>0.
theorem radial_alignment (x y n : R) (hy : y ≠ 0) (hn : 0<n)
    (hz : y*(x*x+y*y-n)=0) : 0 < n+1+2*x := by
  have hm : x*x+y*y-n=0 := (Field.of_mul_eq_zero hz).resolve_left hy
  have hs : 0 ≤ (x+1)*(x+1) := by
    by_cases h : 0 ≤ x+1
    · exact OrderedRing.mul_nonneg h h
    · have hp : 0 ≤ -(x+1) := by grind
      have hh := OrderedRing.mul_nonneg hp hp
      grind
  have ht : 0 < y*y := by
    by_cases h : 0 < y
    · exact OrderedRing.mul_pos h h
    · have h' : 0 < -y := by grind
      have hh := OrderedRing.mul_pos h' h'
      grind
  grind
end Radial

#print axioms ring_formula
#print axioms ratio_factor
#print axioms theta_ratio
#print axioms derivative_identity
#print axioms theta_relation
#print axioms radial_alignment
end Ring50
