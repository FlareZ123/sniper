import Std.Tactic

namespace TransportRoundingAgent72

def overlap (k h : Int) : Int := min k (max 0 (2*k-h-2))

theorem private_bundle_cut (s h : Int) (hs : 2 ≤ s) (hh : 0 ≤ h) (hh' : h < s) :
    s-h ≤ overlap s h := by unfold overlap; omega

theorem branch_capacity (s g a b D : Int) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hab : a+b < g) (hD : 2*s+g ≤ D) :
    s+(s-(g-(a+b)))+(g-a)+(g-b)=2*s+g ∧
    s+(s-(g-(a+b)))+(g-a)+(g-b)≤D := by omega

theorem root_capacity (s g a b D : Int) (hab : a+b=g) (hD : 2*s+g ≤ D) :
    2*s+(g-a)+(g-b)=2*s+g ∧ 2*s+(g-a)+(g-b)≤D := by omega

theorem ramp_capacity (s D k l : Int) (hkl : k ≤ l) (hstep : l-k ≤ D-2*s) :
    2*s ≤ s+(s-k)+l ∧ s+(s-k)+l ≤ D := by omega

theorem terminal_degree (s : Int) : s+(s-(s-1))+(s-1)=2*s := by omega

theorem double_attachment_bound (D q : Int) (hD : 2*q≤D) : D≤2*(D-q) := by omega

theorem residual_core_capacity (N e u delta s D : Int)
    (hN : s+2 ≤ N-e) (hu : 0≤u) (hD : D≤2*u) (hd : delta<D) :
    s*u ≤ (N-e)*u-delta := by
  have h := Int.mul_le_mul_of_nonneg_right hN hu
  rw [Int.add_mul] at h
  omega

theorem step_ring (p M P : Int) (hp : 0<p) :
    (M+(P-(M+P)%p))%p=0 := by
  have h : M+(P-(M+P)%p)=(M+P)-(M+P)%p := by omega
  rw [h,Int.sub_emod]
  simp

theorem single_core_capacity (N s u D delta : Int)
    (hN : s+D≤N) (hu : 1≤u) (hD : 0≤D) (hd : delta<D) :
    s*u≤N*u-delta := by
  have h := Int.mul_le_mul_of_nonneg_right hN (by omega : 0≤u)
  rw [Int.add_mul] at h
  have h2 := Int.mul_le_mul_of_nonneg_left hu hD
  simp at h2
  omega

#print axioms private_bundle_cut
#print axioms branch_capacity
#print axioms root_capacity
#print axioms ramp_capacity
#print axioms terminal_degree
#print axioms double_attachment_bound
#print axioms residual_core_capacity
#print axioms step_ring
#print axioms single_core_capacity
end TransportRoundingAgent72
