import Std
open Lean.Grind

namespace MedialSidonMoment16
variable {K : Type} [Field K]

def residual (c u v x y : K) := y-u*x-c*v*x*x*x

theorem cube_sub (x y : K) (h3 : (3 : K)=0) :
    x*x*x-y*y*y=(x-y)*(x-y)*(x-y) := by
  grind

theorem residual_collision (c u v x y x' y' : K)
    (h3 : (3 : K)=0) :
    residual c u v x y=residual c u v x' y' ↔
      y-y'=(x-x')*(u+c*v*(x-x')*(x-x')) := by
  simp [residual]
  grind [cube_sub x x' h3]

theorem slope_line_injective (c h h' k k' : K)
    (hc : c ≠ 0) (hh : h ≠ 0) (hh' : h' ≠ 0)
    (hs : c*h*h=c*h'*h') (hb : k/h=k'/h') :
    (h=h' ∧ k=k') ∨ (h= -h' ∧ k= -k') := by
  have hsq : h*h=h'*h' := by grind
  have hf : (h-h')*(h+h')=0 := by grind
  have hcase : h=h' ∨ h= -h' := by grind
  rcases hcase with heq | heq
  · left
    constructor
    · exact heq
    · grind
  · right
    constructor
    · exact heq
    · grind

theorem three_x_nonparallel (x y z : K) (h3 : (3:K)=0)
    (_hxy : x≠y) (_hxz : x≠z) (hyz : y≠z)
    (hs : x+y+z≠0) : (x-y)*(x-y)≠(x-z)*(x-z) := by
  intro heq
  have hf : ((x-y)-(x-z))*((x-y)+(x-z))=0 := by grind
  have hc : x-y=x-z ∨ x-y= -(x-z) := by grind
  rcases hc with h | h <;> grind

theorem distinct_slopes_solve (A B C D : K) (h : A ≠ B) :
    ∃ v : K, C-A*v=D-B*v ∧ ∀ w : K, C-A*w=D-B*w → w=v := by
  refine ⟨(C-D)/(A-B), ?_, ?_⟩
  · grind
  · intro v hv
    grind

theorem shift_identity (c a u v s t x : K) (h3 : (3:K)=0) :
    a+u*(x+s)+c*v*(x+s)*(x+s)*(x+s)-t =
      (a+u*s+c*v*s*s*s-t)+u*x+c*v*x*x*x := by
  grind

theorem independent_intercepts (c0 c1 u v b0 b1 : K)
    (h3 : (3:K)=0) (hv : v≠0) (hc : c0≠c1)
    (hsurj : ∀ w : K, ∃ s : K, s*s*s=w) :
    ∃ s a : K, (∀ x : K,
      a+u*(x+s)+c0*v*(x+s)*(x+s)*(x+s)=b0+u*x+c0*v*x*x*x) ∧
      (∀ x : K,
      a+u*(x+s)+c1*v*(x+s)*(x+s)*(x+s)=b1+u*x+c1*v*x*x*x) := by
  obtain ⟨s,hs⟩ := hsurj ((b1-b0)/((c1-c0)*v))
  refine ⟨s,b0-u*s-c0*v*s*s*s,?_,?_⟩
  · intro x
    grind [shift_identity c0 (b0-u*s-c0*v*s*s*s) u v s 0 x h3]
  · intro x
    have hprod : (c1-c0)*v*(s*s*s)=b1-b0 := by grind
    grind [shift_identity c1 (b0-u*s-c0*v*s*s*s) u v s 0 x h3]

theorem triple_pair_at_most_three (k : Nat) (hk : k≤3) :
    3 * (if k=3 then 1 else 0) ≤ k*(k-1)/2 := by
  have h : k=0 ∨ k=1 ∨ k=2 ∨ k=3 := by omega
  rcases h with rfl | rfl | rfl | rfl <;> decide +kernel

theorem both_triples_forbidden (a b : Nat) (ha : 2≤a) (hb : 2≤b)
    (h : a+b≤5) : a≤3 ∧ b≤3 ∧ ¬(3≤a ∧ 3≤b) := by omega

#print axioms cube_sub
#print axioms residual_collision
#print axioms slope_line_injective
#print axioms three_x_nonparallel
#print axioms distinct_slopes_solve
#print axioms shift_identity
#print axioms independent_intercepts
#print axioms triple_pair_at_most_three
#print axioms both_triples_forbidden
end MedialSidonMoment16
