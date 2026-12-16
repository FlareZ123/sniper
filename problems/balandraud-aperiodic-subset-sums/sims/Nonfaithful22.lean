import Std

/-! Uniform nonfaithful ternary payment. Group-theoretic lifts are in the proof text. -/

theorem pay_one (a N f : Int) (ha : 0 ≤ a)
    (hf : a*a+2*a+4 ≤ 4*f) (hn : f+1 ≤ N) :
    4*(N+f) > (a+2)*(a+3) := by
  have he : (a+2)*(a+3) = a*a+5*a+6 := by grind
  rw [he]
  by_cases h : a=0
  · subst a; omega
  · have hp := Int.mul_nonneg ha (show 0≤a-1 by omega)
    have hp' : a*(a-1)=a*a-a := by grind
    rw [hp'] at hp
    omega

theorem pay_two (a N f : Int) (ha : 0 ≤ a)
    (hf : a*a+2*a+4 ≤ 4*f) (hn : f+1 ≤ N) :
    4*(N+2*f) > (a+3)*(a+4) := by
  have he : (a+3)*(a+4) = a*a+7*a+12 := by grind
  rw [he]
  by_cases h : a=0
  · subst a; omega
  · have hp := Int.mul_nonneg ha (show 0≤2*a-1 by omega)
    have hp' : a*(2*a-1)=2*(a*a)-a := by grind
    rw [hp'] at hp
    omega

theorem pay_three (a N f : Int) (ha : 0 ≤ a) (hN : 5 ≤ N)
    (hf : a*a+2*a+4 ≤ 4*f) (hn : f+1 ≤ N) :
    4*(2*N+f) > (a+4)*(a+5) := by
  have he : (a+4)*(a+5) = a*a+9*a+20 := by grind
  rw [he]
  by_cases h : a≥2
  · have hp := Int.mul_nonneg ha (show 0≤2*a-4 by omega)
    have hp' : a*(2*a-4)=2*(a*a)-4*a := by grind
    rw [hp'] at hp
    omega
  · have hs : a=0 ∨ a=1 := by omega
    rcases hs with rfl|rfl <;> omega

def D (a N x : Int) : Int := 4*N*(x-1)+4-(a+x+1)*(a+x+2)

theorem endpoint_four (a N : Int) (ha : 0 ≤ a) (hN : 5 ≤ N)
    (hf : a*a+2*a+8 ≤ 4*N) : D a N 4 > 0 := by
  have he : D a N 4 = 12*N-a*a-11*a-26 := by unfold D; grind
  rw [he]
  by_cases h : a≥3
  · have hp := Int.mul_nonneg (show 0≤a-3 by omega) (show 0≤2*a+1 by omega)
    have hp' : (a-3)*(2*a+1)=2*(a*a)-5*a-3 := by grind
    rw [hp'] at hp
    omega
  · have hs : a=0 ∨ a=1 ∨ a=2 := by omega
    rcases hs with rfl|rfl|rfl <;> omega

theorem endpoint_twice (a N : Int) (ha : 0 ≤ a) (hN : 5 ≤ N)
    (hb : 2*a+1 ≤ N) : D a N (2*N) > 0 := by
  have he : D a N (2*N) = 4*(N*N)-(4*a+10)*N-a*a-3*a+2 := by unfold D; grind
  rw [he]
  by_cases h : a≥2
  · have hp := Int.mul_nonneg (show 0≤N-2*a-1 by omega) (show 0≤4*N+4*a-6 by omega)
    have hp' : (N-2*a-1)*(4*N+4*a-6)=4*(N*N)-(4*a+10)*N-8*(a*a)+8*a+6 := by grind
    rw [hp'] at hp
    have hq := Int.mul_nonneg (show 0≤a-2 by omega) (show 0≤7*a+3 by omega)
    have hq' : (a-2)*(7*a+3)=7*(a*a)-11*a-6 := by grind
    rw [hq'] at hq
    omega
  · have ha' : a=0 ∨ a=1 := by omega
    rcases ha' with rfl|rfl
    · have hp := Int.mul_nonneg (show 0≤N-5 by omega) (show 0≤4*N+10 by omega)
      have hp' : (N-5)*(4*N+10)=4*(N*N)-10*N-50 := by grind
      rw [hp'] at hp
      omega
    · have hp := Int.mul_nonneg (show 0≤N-5 by omega) (show 0≤4*N+6 by omega)
      have hp' : (N-5)*(4*N+6)=4*(N*N)-14*N-30 := by grind
      rw [hp'] at hp
      omega

theorem between_endpoints (a N x : Int) (h1 : 4≤x) (h2 : x≤2*N)
    (hl : D a N 4 >0) (hh : D a N (2*N)>0) : D a N x>0 := by
  by_cases h : x+4≤4*N-2*a-3
  · have hp := Int.mul_nonneg (show 0≤x-4 by omega) (show 0≤4*N-2*a-7-x by omega)
    have he : (x-4)*(4*N-2*a-7-x)=D a N x-D a N 4 := by unfold D; grind
    rw [he] at hp
    omega
  · have hp := Int.mul_nonneg (show 0≤2*N-x by omega) (show 0≤x+2*N-(4*N-2*a-3) by omega)
    have he : (2*N-x)*(x+2*N-(4*N-2*a-3))=D a N x-D a N (2*N) := by unfold D; grind
    rw [he] at hp
    omega

theorem large_x (a N x : Int) (hN : 5≤N) (hb : 2*a+1≤N) (hx : 2*N≤x)
    (he : D a N (2*N)>0) :
    x*x+2*N*x-4*N+4-(a+x+1)*(a+x+2)>0 := by
  have hp := Int.mul_nonneg (show 0≤x-2*N by omega) (show 0≤2*N-2*a-3 by omega)
  have he' : (x-2*N)*(2*N-2*a-3) = x*x+2*N*x-4*N+4-(a+x+1)*(a+x+2)-D a N (2*N) := by unfold D; grind
  rw [he'] at hp
  omega

theorem three_kernel_tail (j f : Int) (hj : 5≤j) (hf : j*j+2*j+4 ≤ 4*f) :
    4*(9*f-11)>(3*j+2)*(3*j+3) := by
  have he : (3*j+2)*(3*j+3)=9*(j*j)+15*j+6 := by grind
  rw [he]
  omega

theorem three_kernel_small :
    (4*8>(3*1+2)*(3*1+3) : Prop) ∧
    4*(9*4-11)>(3*2+2)*(3*2+3) ∧
    4*(9*7-11)>(3*3+2)*(3*3+3) ∧
    4*(9*8-11)>(3*4+2)*(3*4+3) := by decide

#print axioms pay_one
#print axioms pay_two
#print axioms pay_three
#print axioms endpoint_four
#print axioms endpoint_twice
#print axioms between_endpoints
#print axioms large_x
#print axioms three_kernel_tail
#print axioms three_kernel_small
