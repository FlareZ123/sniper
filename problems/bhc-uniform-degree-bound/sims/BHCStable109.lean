import Std

/- Exact ordered-field kernel for bounded Hermite windows and moving BHC jets.
   No imported analysis or custom axioms. The manuscript proves analytic bridges. -/
namespace BHCStable109
open Lean.Grind Std
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option maxHeartbeats 800000
attribute [local instance] Semiring.natCast
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- An algebraic pair represents a + i sqrt(q) b, without any square-root axiom.
structure Pair (R : Type) where
  re : R
  im : R

theorem pair_ext (a b : Pair R) (h1 : a.re=b.re) (h2 : a.im=b.im) : a=b := by
  cases a; cases b; simp_all

def pzero : Pair R := ⟨0,0⟩
def pone : Pair R := ⟨1,0⟩
def padd (a b : Pair R) : Pair R := ⟨a.re+b.re,a.im+b.im⟩
def psub (a b : Pair R) : Pair R := ⟨a.re-b.re,a.im-b.im⟩
def pmul (q : R) (a b : Pair R) : Pair R :=
  ⟨a.re*b.re-q*a.im*b.im,a.re*b.im+a.im*b.re⟩
def nrm (q : R) (a : Pair R) : R := a.re*a.re+q*a.im*a.im

theorem nrm_mul (q : R) (a b : Pair R) :
    nrm q (pmul q a b) = nrm q a * nrm q b := by
  simp [nrm,pmul]; grind

theorem nrm_nonneg (q : R) (a : Pair R) (hq : 0 ≤ q) : 0 ≤ nrm q a := by
  have h1 : 0 ≤ a.re*a.re := by have h := OrderedRing.sq_nonneg (a := a.re); grind
  have h2 : 0 ≤ a.im*a.im := by have h := OrderedRing.sq_nonneg (a := a.im); grind
  have h3 := OrderedRing.mul_nonneg hq h2
  simp [nrm]; grind

theorem real_sq_le (q : R) (a : Pair R) (hq : 0 ≤ q) : a.re*a.re ≤ nrm q a := by
  have h2 : 0 ≤ a.im*a.im := by have h := OrderedRing.sq_nonneg (a := a.im); grind
  have h3 := OrderedRing.mul_nonneg hq h2
  simp [nrm]; grind

theorem real_le (q : R) (a : Pair R) (m : R) (hq : 0 ≤ q)
    (hm : 0 ≤ m) (h : nrm q a ≤ m*m) : a.re ≤ m := by
  have h0 := real_sq_le q a hq
  by_cases hgood : a.re ≤ m
  · exact hgood
  · have hpos : 0 < a.re+m := by grind
    have hprod := OrderedRing.mul_pos (show 0 < a.re-m by grind) hpos
    grind

theorem neg_real_le (q : R) (a : Pair R) (m : R) (hq : 0 ≤ q)
    (hm : 0 ≤ m) (h : nrm q a ≤ m*m) : -a.re ≤ m := by
  have h0 := real_sq_le q a hq
  by_cases hgood : -a.re ≤ m
  · exact hgood
  · have hpos : 0 < -a.re+m := by grind
    have hprod := OrderedRing.mul_pos (show 0 < -a.re-m by grind) hpos
    grind

def ppow (q : R) (z : Pair R) : Nat → Pair R
  | 0 => pone
  | n+1 => pmul q z (ppow q z n)
def psum (q : R) (z : Pair R) : Nat → Pair R
  | 0 => pzero
  | n+1 => padd pone (pmul q z (psum q z n))

theorem geometric_pair (q : R) (z : Pair R) (n : Nat) :
    pmul q (psub pone z) (psum q z n) = psub pone (ppow q z n) := by
  induction n with
  | zero => simp [psum,ppow,pmul,psub,pone,pzero]; grind
  | succ n ih =>
    have hre := congrArg Pair.re ih
    have him := congrArg Pair.im ih
    simp [pmul,psub,pone] at hre him
    apply pair_ext <;> simp [psum,ppow,padd,pmul,psub,pone] <;> grind

theorem power_unit (q : R) (z : Pair R) (n : Nat) (hz : nrm q z=1) :
    nrm q (ppow q z n)=1 := by
  induction n with
  | zero => simp [ppow,pone,nrm]; grind
  | succ n ih => simp [ppow,nrm_mul,hz,ih]; grind

theorem sum_bound (q : R) (z : Pair R) (n : Nat) (hq : 0 ≤ q)
    (hz : nrm q z=1) : nrm q (psum q z n) ≤ (NatCast.natCast n : R)*(NatCast.natCast n : R) := by
  induction n with
  | zero => simp [psum,nrm,pzero]; grind
  | succ n ih =>
    let a := pmul q z (psum q z n)
    have ha : nrm q a ≤ (NatCast.natCast n : R)*(NatCast.natCast n : R) := by
      dsimp [a]; rw [nrm_mul,hz]; grind
    have hn : (0:R) ≤ (NatCast.natCast n : R) := by exact OrderedRing.natCast_nonneg
    have hr := real_le q a (NatCast.natCast n : R) hq hn ha
    have hform : nrm q (padd pone a) = 1+nrm q a+2*a.re := by
      simp [nrm,padd,pone]; grind
    change nrm q (padd pone a) ≤ (NatCast.natCast (n+1) : R)*(NatCast.natCast (n+1) : R)
    rw [hform]
    grind

-- Use w = u^2 in [0,1]. All recurrence expressions are polynomials in w.
def rot (w : R) : Pair R := ⟨1-2*w,2⟩
def wt (w : R) : R := w*(1-w)
def rawWindow (w : R) (n : Nat) : R := nrm (wt w) (psum (wt w) (rot w) n)

theorem rotation_unit (w : R) : nrm (wt w) (rot w)=1 := by
  simp [nrm,wt,rot]; grind

theorem one_minus_rotation (w : R) : nrm (wt w) (psub pone (rot w))=4*w := by
  simp [nrm,wt,rot,psub,pone]; grind

theorem window_bound (w : R) (n : Nat) (hw : 0 ≤ w) (hw1 : w ≤ 1) :
    0 ≤ rawWindow w n ∧ rawWindow w n ≤ (NatCast.natCast n : R)*(NatCast.natCast n : R) ∧ w*rawWindow w n ≤ 1 := by
  have hq : 0 ≤ wt w := by
    unfold wt; exact OrderedRing.mul_nonneg hw (by grind)
  have hu := rotation_unit w
  have h0 := nrm_nonneg (wt w) (psum (wt w) (rot w) n) hq
  have h1 := sum_bound (wt w) (rot w) n hq hu
  let a := ppow (wt w) (rot w) n
  have ha : nrm (wt w) a = 1 := power_unit _ _ _ hu
  have hb := neg_real_le (wt w) a 1 hq (by grind) (by grind)
  have hc : nrm (wt w) (psub pone a) ≤ 4 := by
    have hf : nrm (wt w) (psub pone a) = 1+nrm (wt w) a-2*a.re := by
      simp [nrm,psub,pone]; grind
    grind
  have hgeo := congrArg (nrm (wt w)) (geometric_pair (wt w) (rot w) n)
  rw [nrm_mul,one_minus_rotation] at hgeo
  change (4*w)*rawWindow w n = nrm (wt w) (psub pone a) at hgeo
  exact ⟨h0,h1,by grind⟩

theorem sum_at_zero (n : Nat) : (psum (wt (0:R)) (rot 0) n).re = (NatCast.natCast n : R) := by
  induction n with
  | zero => simp [psum,pzero]; grind
  | succ n ih =>
    have he : wt (0:R)=0 := by simp [wt]; grind
    have hz : (rot (0:R)).re=1 := by simp [rot]; grind
    change 1 + ((rot (0:R)).re * (psum (wt (0:R)) (rot 0) n).re - wt (0:R) * (rot (0:R)).im * (psum (wt (0:R)) (rot 0) n).im) = NatCast.natCast (n+1)
    rw [he,hz]
    have ih0 : (psum 0 (rot (0:R)) n).re = NatCast.natCast n := by simpa only [he] using ih
    rw [ih0]
    grind

theorem raw_at_zero (n : Nat) : rawWindow (0:R) n = (NatCast.natCast n : R)*(NatCast.natCast n : R) := by
  unfold rawWindow nrm
  rw [sum_at_zero]
  simp [wt]; grind

-- A second-order Taylor jet stores derivatives, not divided coefficients.
structure Jet (R : Type) where
  v : R
  d : R
  h : R

def jmul (a b : Jet R) : Jet R :=
  ⟨a.v*b.v,a.d*b.v+a.v*b.d,a.h*b.v+2*a.d*b.d+a.v*b.h⟩
def jsub (a b : Jet R) : Jet R := ⟨a.v-b.v,a.d-b.d,a.h-b.h⟩
def jsq (a : Jet R) : Jet R := jmul a a

theorem active_jet (g s w : Jet R) (hg : g.v=0) (hw : w.v=1) (hwd : w.d=0) :
    (jmul g (jsq (jmul s w))).v=0 ∧
    (jmul g (jsq (jmul s w))).d=g.d*s.v*s.v ∧
    (jmul g (jsq (jmul s w))).h=g.h*s.v*s.v+4*g.d*s.v*s.d := by
  simp [jmul,jsq,hg,hw,hwd]; grind

theorem inactive_jet (g s w : Jet R) (hs : s.v=0) (hsd : s.d=0) :
    (jmul g (jsq (jmul s w))).v=0 ∧
    (jmul g (jsq (jmul s w))).d=0 ∧
    (jmul g (jsq (jmul s w))).h=0 := by
  simp [jmul,jsq,hs,hsd]; grind

theorem constant_localizer_jet (c : R) (w : Jet R) (hw : w.v=1) (hd : w.d=0) :
    (jmul ⟨c,0,0⟩ (jsq w)).v=c ∧
    (jmul ⟨c,0,0⟩ (jsq w)).d=0 := by
  simp [jmul,jsq,hw,hd]; grind

theorem cardinal_window_jet (b w : Jet R) (hb : b.v=1) (hbd : b.d=0)
    (hw : w.v=1) (hwd : w.d=0) : (jmul b w).v=1 ∧ (jmul b w).d=0 := by
  simp [jmul,hb,hbd,hw,hwd]; grind

theorem cardinal_other_jet (b w : Jet R) (hb : b.v=0) (hbd : b.d=0) :
    (jmul b w).v=0 ∧ (jmul b w).d=0 := by
  simp [jmul,hb,hbd]; grind

-- The exact correction of the normal and mixed Hessian blocks.
-- For a direction x=t+n, write H(x,x)=htt+2*htn+hnn.
-- Choose 2 B M^T=K, where K(x,x)=(hnn-beta*nn)/2+htn.
theorem direct_hessian_correction (htt htn hnn beta nn K : R)
    (hK : K=(hnn-beta*nn)/2+htn) :
    htt+2*htn+hnn-2*K=htt+beta*nn := by grind

-- Singular-generator derivative obstruction for any finite list of SOS jets.
def sumJ : List (Jet R) → Jet R
  | [] => ⟨0,0,0⟩
  | p::ps => let q := sumJ ps; ⟨p.v+q.v,p.d+q.d,p.h+q.h⟩
def sqs (ps : List (Jet R)) := sumJ (ps.map jsq)

theorem sqs_nonneg (ps : List (Jet R)) : 0 ≤ (sqs ps).v := by
  induction ps with
  | nil => simp [sqs,sumJ]
  | cons p ps ih =>
    have hp : 0 ≤ p.v*p.v := by have h := OrderedRing.sq_nonneg (a := p.v); grind
    change 0 ≤ p.v*p.v+(sqs ps).v
    grind

theorem sqs_zero_first (ps : List (Jet R)) (h : (sqs ps).v=0) : (sqs ps).d=0 := by
  induction ps with
  | nil => simp [sqs,sumJ]
  | cons p ps ih =>
    have hp : 0 ≤ p.v*p.v := by have h := OrderedRing.sq_nonneg (a := p.v); grind
    have hs := sqs_nonneg ps
    change p.v*p.v+(sqs ps).v=0 at h
    have hz : p.v=0 := by grind
    have hsz : (sqs ps).v=0 := by grind
    have hd := ih hsz
    change p.d*p.v+p.v*p.d+(sqs ps).d=0
    grind

theorem singular_module_jet (s0 s1 s2 : List (Jet R))
    (h : (sqs s0).v+(sqs s2).v=0) :
    (sqs s0).d+(jmul ⟨0,0,0⟩ (sqs s1)).d+(jmul ⟨1,0,0⟩ (sqs s2)).d=0 := by
  have h0 := sqs_nonneg s0
  have h2 := sqs_nonneg s2
  have d0 := sqs_zero_first s0 (by grind)
  have d2 := sqs_zero_first s2 (by grind)
  simp [jmul,d0,d2]; grind

#print axioms nrm_mul
#print axioms nrm_nonneg
#print axioms real_sq_le
#print axioms real_le
#print axioms neg_real_le
#print axioms geometric_pair
#print axioms power_unit
#print axioms sum_bound
#print axioms rotation_unit
#print axioms one_minus_rotation
#print axioms window_bound
#print axioms raw_at_zero
#print axioms active_jet
#print axioms inactive_jet
#print axioms constant_localizer_jet
#print axioms cardinal_window_jet
#print axioms cardinal_other_jet
#print axioms direct_hessian_correction
#print axioms sqs_zero_first
#print axioms singular_module_jet
end BHCStable109
