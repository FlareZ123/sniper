import Std
namespace MixedEndpoint71
theorem top_deficits (P Q S T ds dt : Int)
    (hs : S = 2*P-1-ds) (ht : T = 2*Q-1-dt)
    (hds : 1 <= ds) (hdt : 1 <= dt)
    (hk : 2*P+2*Q-5 <= S+T) :
    (ds=1 ∧ dt=1) ∨ (ds=1 ∧ dt=2) ∨ (ds=2 ∧ dt=1) := by omega
theorem high_swap (P Q ds l : Int) (hp : P >= 4)
    (hd : ds = 1 ∨ ds = 2) (hl : 1 <= l ∧ l <= ds) :
    0 <= P-1-ds ∧ P-1-ds < P-l ∧
    P-1-ds < P ∧ 2*Q-1-1 = 2*Q-2 := by omega
theorem interior_point (m t : Int) (hm : 4 <= m) (ht : 0 <= t ∧ t <= m-3) :
    m <= 2*m-2 ∧ m+t <= 2*m-3 ∧ m+t < 2*m-2 := by omega
theorem large_odd_arm (m u : Int) (hm : 3 <= m) (hu : 3 <= u) :
    2*m <= (m-1)*u := by
  have h : 0 <= (m-1)*(u-3) := Int.mul_nonneg (by omega) (by omega)
  rw [Int.mul_sub, Int.mul_comm (m-1) 3] at h
  omega
theorem natural_one (m A e J h : Int) (hm : m >= 4)
    (ha : 1 <= A ∧ A <= 2*m-3)
    (he : (e=0 ∧ A<m) ∨ (e=1 ∧ A>=m))
    (hj : (J=0 ∧ A<m) ∨ (J=(-1) ∧ A>=m))
    (hh : h>=0) (hg : 0 <= -e-J-h) : h=0 ∧ -e-J-h=0 := by omega
theorem natural_two (m A e J h : Int) (hm : m >= 4)
    (ha : 1 <= A ∧ A <= 2*m-3)
    (he : (e=0 ∧ A<m) ∨ (e=1 ∧ A>=m))
    (hj : (J=0 ∧ 2*A+1<=m) ∨
      (J=(-1) ∧ m<2*A+1 ∧ 2*A+1<=3*m) ∨
      (J=(-2) ∧ 3*m<2*A+1))
    (hh : h>=0) (hg : 0 <= -e-1-J-h) :
    h=0 ∧ -e-1-J-h=0 ∧ ((A<m ∧ J=(-1)) ∨ (A>=m ∧ J=(-2))) := by omega
theorem natural_no_low (m A t : Int) (hm : m>=4) (ha : 3<=A ∧ A<m)
    (ht : t>=m-2) : m-A-1<t ∧ m-A<m-1 := by omega
theorem natural_high_residue (m A : Int) (hm : m>=4) (ha : m<=A ∧ A<=2*m-3) :
    m <= 3*m-A-1 ∧ m <= 5*m-2*A-1 := by omega
theorem swapped_two (m A e z b : Int) (hm : m>=4)
    (ha : 1<=A ∧ A<=2*m-3) (hb : 1<=b ∧ b<=2)
    (he : (e=0 ∧ A<m) ∨ (e=1 ∧ A>=m))
    (hz : (z=1 ∧ -2*A+b+1>0) ∨
          (z=0 ∧ -2*m < -2*A+b+1 ∧ -2*A+b+1<=0) ∨
          (z=(-1) ∧ -4*m < -2*A+b+1 ∧ -2*A+b+1<= -2*m)) :
    -e-1-z<0 := by omega
theorem swapped_one (m A e z b : Int) (hm : m>=4)
    (ha : 1<=A ∧ A<=2*m-3) (hb : 1<=b ∧ b<=2)
    (he : (e=0 ∧ A<m) ∨ (e=1 ∧ A>=m))
    (hz : (z=1 ∧ -A+b+1>0) ∨ (z=0 ∧ -A+b+1<=0))
    (hg : 0<= -e-z) : A<m ∧ A>=b+1 ∧ -e-z=0 := by omega
theorem low_private_cap (m A : Int) (hm : m>=4) (ha : 1<=A ∧ A<m) :
    -2*m < -2*A+2 ∧ -2*A+2<=0 := by omega
theorem same_side_low (m a f h : Int) (hm : m>=4)
    (ha : a=1 ∨ a=2) (hf : (a=1 ∧ f=1) ∨ (a=2 ∧ f=0))
    (hh : h>=0) (hg : 0<=f-1-h) : a=1 ∧ h=0 ∧ f-1-h=0 := by omega
#print axioms top_deficits
#print axioms high_swap
#print axioms interior_point
#print axioms large_odd_arm
#print axioms natural_one
#print axioms natural_two
#print axioms natural_no_low
#print axioms natural_high_residue
#print axioms swapped_two
#print axioms swapped_one
#print axioms low_private_cap
#print axioms same_side_low
end MixedEndpoint71
