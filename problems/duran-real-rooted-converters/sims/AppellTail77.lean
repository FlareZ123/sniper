import Std

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1500000
open Lean.Grind Std
namespace AppellTail77

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
attribute [local instance] Semiring.natCast

def sumR : List R → R
  | [] => 0
  | x::xs => x+sumR xs

def sumSq : List R → R
  | [] => 0
  | x::xs => x^2+sumSq xs

def e2 : List R → R
  | [] => 0
  | x::xs => x*sumR xs+e2 xs

def centeredSq (b : R) : List R → R
  | [] => 0
  | x::xs => (x+b)^2+centeredSq b xs

theorem sumSq_e2 (rs : List R) : sumSq rs = sumR rs ^ 2 - 2*e2 rs := by
  induction rs with
  | nil => simp [sumSq,sumR,e2]; grind
  | cons x xs ih => simp only [sumSq,sumR,e2]; grind

theorem centeredSq_expand (b : R) (rs : List R) :
    centeredSq b rs = sumSq rs+2*b*sumR rs+(rs.length:R)*b^2 := by
  induction rs with
  | nil => simp [centeredSq,sumSq,sumR,Semiring.natCast_zero]; grind
  | cons x xs ih => simp [centeredSq,sumSq,sumR,List.length_cons,Semiring.natCast_succ,ih]; grind

-- Exact centered variance of F(D)x^N in terms of its top two coefficients.
theorem appell_variance (b f2 : R) (rs : List R)
    (h1 : sumR rs = -(rs.length:R)*b)
    (h2 : e2 rs = (rs.length:R)*((rs.length:R)-1)*f2) :
    centeredSq b rs = (rs.length:R)*((rs.length:R)-1)*(b^2-2*f2) := by
  rw [centeredSq_expand,sumSq_e2,h1,h2]
  grind

variable [DecidableLT R]

def farCount (b R0 : R) : List R → Nat
  | [] => 0
  | x::xs => if R0^2 < (x+b)^2 then 1+farCount b R0 xs else farCount b R0 xs

theorem farCount_bound (b R0 : R) (rs : List R) :
    (farCount b R0 rs:R)*R0^2 ≤ centeredSq b rs := by
  induction rs with
  | nil => simp [farCount,centeredSq,Semiring.natCast_zero]; grind
  | cons x xs ih =>
    have hx : 0 ≤ (x+b)^2 := OrderedRing.sq_nonneg
    by_cases h : R0^2 < (x+b)^2
    · simp [farCount,centeredSq,h,Semiring.natCast_add,Semiring.natCast_one]; grind
    · simp [farCount,centeredSq,h]; grind

-- If the radius squared is four times the average variance, at most 1/4 are outside.
theorem quarter_outside (V N C R0 : R) (hV : 0 < V) (hN : 1 < N)
    (hR : R0^2=4*(N-1)*V) (hCount : C*R0^2 ≤ N*(N-1)*V) : 4*C ≤ N := by
  have hp := OrderedRing.mul_pos (show 0<N-1 by grind) hV
  rw [hR] at hCount
  have heq : C*(4*(N-1)*V)=(4*C)*((N-1)*V) := by grind
  rw [heq] at hCount
  have heq2 : N*(N-1)*V=N*((N-1)*V) := by grind
  rw [heq2] at hCount
  by_cases h : N < 4*C
  · have hh := OrderedRing.mul_pos (show 0<4*C-N by grind) hp
    grind
  · grind

-- The two exact branches of the squared-tail smoothing argument.
theorem concentrated_tail_gate (S N a E : R)
    (hE : 0 ≤ E) (hS : S ≤ 16*N*a^2)
    (hBlock : a^2*(2*N)*E ≤ 32*N) : S*E ≤ 256*N := by
  have hm := OrderedRing.mul_le_mul_of_nonneg_right hS hE
  grind

theorem diffuse_tail_gate (S V N E : R)
    (hE : 0 ≤ E) (hV : S/4 ≤ V) (hBlock : V*E ≤ 64*N) : S*E ≤ 256*N := by
  have hm := OrderedRing.mul_le_mul_of_nonneg_right hV hE
  grind

theorem effective_count_gate (S V N a : R)
    (hS : 16*N*a^2 ≤ S) (hV : S/4 ≤ V) : 4*N*a^2 ≤ V := by grind

-- A finite critical-point energy bound forces a squared mesh bound.
theorem two_gap_energy (u v s t E : R)
    (hs : 0 < s) (ht : 0 < t)
    (hu : s*u=1) (hv : t*v=1)
    (hE : u^2+v^2 ≤ E) : 8 ≤ E*(s+t)^2 := by
  have hu0 : 0 < u := by
    by_cases h : 0 < u
    · exact h
    · have hmul := OrderedRing.mul_nonneg (show 0 ≤ s by grind) (show 0 ≤ -u by grind)
      grind
  have hv0 : 0 < v := by
    by_cases h : 0 < v
    · exact h
    · have hmul := OrderedRing.mul_nonneg (show 0 ≤ t by grind) (show 0 ≤ -v by grind)
      grind
  have h1 : 4*s*t ≤ (s+t)^2 := by
    have hh : 0 ≤ (s-t)^2 := OrderedRing.sq_nonneg
    grind
  have h2 : 2*u*v ≤ u^2+v^2 := by
    have hh : 0 ≤ (u-v)^2 := OrderedRing.sq_nonneg
    grind
  have h3 : 0 ≤ 2*u*v := by
    have hh := OrderedRing.mul_nonneg (show 0≤u by grind) (show 0≤v by grind)
    grind
  have h4 : 0 ≤ (s+t)^2 := OrderedRing.sq_nonneg
  have hm1 := OrderedRing.mul_le_mul_of_nonneg_right h1 h3
  have hm2 := OrderedRing.mul_le_mul_of_nonneg_right (show 2*u*v ≤ E by grind) h4
  have hh : (4*s*t)*(2*u*v)=8 := by grind
  grind

-- Lower bound combining the Gaussian and canonical-tail contributions.
theorem combined_mesh_gate (sigma S N delta : R)
    (hG : 8*sigma ≤ N*delta^2) (hTail : S/32 ≤ N*delta^2) (hs : 0 ≤ sigma) :
    (sigma+S)/64 ≤ N*delta^2 := by grind

-- Exact finite coefficient identity in the Laguerre characteristic recurrence.
theorem laguerre_coefficient_numerator (n nu k : R) :
    (n+1-k)*(n+nu+1-k)+(2*n+nu+1)*k-k*(k-1) = (n+1)*(n+nu+1) := by grind

#print axioms appell_variance
#print axioms farCount_bound
#print axioms quarter_outside
#print axioms concentrated_tail_gate
#print axioms diffuse_tail_gate
#print axioms effective_count_gate
#print axioms two_gap_energy
#print axioms combined_mesh_gate
#print axioms laguerre_coefficient_numerator
end AppellTail77
