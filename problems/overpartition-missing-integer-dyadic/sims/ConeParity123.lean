import Std
namespace ConeParity123

theorem residue_all : ∀ c j : Fin 8,
    c.val % 2 = 1 →
    let n := (c.val*(c.val+1)/2+c.val*j.val)%4
    ((j.val%4=0 ∨ j.val%4=3) ↔
      (if n < 2 then c.val=1 ∨ c.val=7 else c.val=3 ∨ c.val=5)) := by decide

theorem divisor_cutoff (N d e : Nat) (hN : N=d*e) (hd : d>0) :
    d*d < 2*N ↔ d < 2*e := by
  subst N
  have h : 2*(d*e) = d*(2*e) := by grind
  rw [h]
  exact Nat.mul_lt_mul_left hd

theorem opposite_cutoff (N d e : Nat) (hN : N=d*e) (hd : d>0) :
    2*d*d < N ↔ 2*d < e := by
  subst N
  have h : 2*d*d=d*(2*d) := by grind
  rw [h]
  exact Nat.mul_lt_mul_left hd

theorem no_odd_boundary (d e : Nat) (hd : d%2=1) (he : e%2=1) :
    d ≠ 2*e ∧ 2*d ≠ e := by omega

theorem odd_H_bridge (H T R U s n : Nat)
    (hn : n%2=1)
    (h : H%2 = (T + (if n%4<2 then T+R else R) + U)%2)
    (hTU : (T+U)%2=s%2) :
    H%2 = (R + (if n%4=1 then T else 0) + s)%2 := by
  by_cases h1 : n%4=1
  · simp [h1] at h ⊢
    omega
  · have h2 : ¬ n%4<2 := by omega
    simp [h1, h2] at h ⊢
    omega

theorem signed_cone_linear (r s j : Int) :
    0 < 2*(s-r)+(2*r+1) ∧ 2*(s-r)+(2*r+1)<2*(2*j+1) ↔
    0 ≤ s ∧ s ≤ 2*j := by omega

theorem even_r_odd_s (i j k : Int) :
    (2*j+1-2*(i-1))^2 + (4*(i-1)+1)*(2*(j+1+k)+1) =
    2*(2*i*i+2*j*j+3*j+(4*i-3)*k) := by grind

theorem odd_r_even_s (i j k : Int) :
    (2*j-(2*i-1))^2+(4*i-1)*(2*(j+k)+1) =
    2*(2*i*i+2*j*j+j+(4*i-1)*k) := by grind

theorem cone_param_nonneg (r s j : Int) (hr : 0≤r) (hs : 0≤s) (hj : s≤2*j) (hodd : (s-r)%2=1) :
    ((r%2=1 ∧ s%2=0 ∧ 1≤(r+1)/2 ∧ 0≤s/2 ∧ 0≤j-s/2) ∨
    (r%2=0 ∧ s%2=1 ∧ 1≤r/2+1 ∧ 0≤(s-1)/2 ∧ 0≤j-(s+1)/2)) := by omega

#print axioms residue_all
#print axioms divisor_cutoff
#print axioms opposite_cutoff
#print axioms no_odd_boundary
#print axioms odd_H_bridge
#print axioms signed_cone_linear
#print axioms even_r_odd_s
#print axioms odd_r_even_s
#print axioms cone_param_nonneg
end ConeParity123
