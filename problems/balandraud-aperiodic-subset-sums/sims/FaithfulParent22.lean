import Std

/-! Arithmetic for the parent-faithful ternary strong triangle.
The word-ball selection and boundary counting are in the written proof. -/

theorem partial_shell_penalty (c r : Int) (hc : 0 ≤ c) (hr : 0 ≤ r) :
    -(16*(r*r)) + 8*r*max 0 (4*r-c) + c*c ≥ 0 := by
  by_cases h : 4*r ≤ c
  · have hm := Int.mul_nonneg (show 0 ≤ c-4*r by omega) (show 0 ≤ c+4*r by omega)
    have he : (c-4*r)*(c+4*r) = c*c-16*(r*r) := by grind
    rw [he] at hm
    have hz : max 0 (4*r-c) = 0 := by omega
    rw [hz, Int.mul_zero]
    omega
  · have hm := Int.mul_nonneg (show 0 ≤ 4*r-c by omega) (show 0 ≤ 4*r-c by omega)
    have he : (4*r-c)*(4*r-c) = -(16*(r*r)) + 8*r*(4*r-c) + c*c := by grind
    rw [he] at hm
    have hz : max 0 (4*r-c) = 4*r-c := by omega
    rw [hz]
    exact hm

theorem deletion_two_shell (c b : Int) (hc : 8 ≤ c ∧ c ≤ 19) (hb : 2*c ≤ b) :
    16*b+8*c+8-c*c > 0 := by
  have hm := Int.mul_nonneg (show 0 ≤ c by omega) (show 0 ≤ 19-c by omega)
  simp only [Int.mul_sub] at hm
  rw [Int.mul_comm c 19] at hm
  omega

theorem final_two_shell (c b : Int) (hc : 8 ≤ c ∧ c ≤ 16) (hb : 2*c ≤ b) :
    16*b+120*c-9*(c*c) > 0 := by
  have hm := Int.mul_nonneg (show 0 ≤ c by omega) (show 0 ≤ 16-c by omega)
  simp only [Int.mul_sub] at hm
  rw [Int.mul_comm c 16] at hm
  omega

theorem deletion_size_lower_two (c b L U : Int) (hc : 8 ≤ c)
    (hL : 4*L ≥ c*c) (hL' : 4*L ≤ c*c+4)
    (hU : 3*U ≥ (c+2)*(c+2)) (hb : b = min L (U-L)) : b ≥ 2*c := by
  have h1 := Int.mul_nonneg (show 0 ≤ c by omega) (show 0 ≤ c-8 by omega)
  have he : c*(c-8)=c*c-8*c := by grind
  rw [he] at h1
  have he2 : (c+2)*(c+2)=c*c+4*c+4 := by grind
  rw [he2] at hU
  omega

theorem deletion_size_lower_three (c b L U : Int) (hc : 20 ≤ c)
    (hL : 4*L ≥ c*c) (hL' : 4*L ≤ c*c+4)
    (hU : 3*U ≥ (c+2)*(c+2)) (hb : b = min L (U-L)) : b ≥ 3*c := by
  have h1 := Int.mul_nonneg (show 0 ≤ c by omega) (show 0 ≤ c-20 by omega)
  have he : c*(c-20)=c*c-20*c := by grind
  rw [he] at h1
  have he2 : (c+2)*(c+2)=c*c+4*c+4 := by grind
  rw [he2] at hU
  omega

-- All final strong triangles with b < 2c and 8 <= c <= 16:
-- prove 2 times the lower bound b+c(15-c)/2-(2c-b)^2 is positive.
theorem final_short_eight_twelve (c b : Int) (hc : 8 ≤ c ∧ c ≤ 12)
    (hb : 12*b ≥ c*c+7*c+10) (hb' : b ≤ 2*c) :
    2*b+c*(15-c)-2*(2*c-b)*(2*c-b) > 0 := by
  have hs := Int.sq_nonneg (2*c-17)
  have he : (2*c-17)^2=4*(c*c)-68*c+289 := by grind
  rw [he] at hs
  have hc' := Int.mul_nonneg (show 0 ≤ c-8 by omega) (show 0 ≤ c+8 by omega)
  have he' : (c-8)*(c+8)=c*c-64 := by grind
  rw [he'] at hc'
  have hgap : 0 ≤ 2*c-b ∧ 2*c-b ≤ 5 := by omega
  have hbmin : b ≥ 11 := by omega
  have hp := Int.mul_nonneg (show 0 ≤ 12-c by omega) (show 0 ≤ c-3 by omega)
  have hpe : (12-c)*(c-3)=c*(15-c)-36 := by grind
  rw [hpe] at hp
  have hg := Int.mul_nonneg (show 0 ≤ 5-(2*c-b) by omega) (show 0 ≤ 5+(2*c-b) by omega)
  have hge : (5-(2*c-b))*(5+(2*c-b))=25-(2*c-b)*(2*c-b) := by grind
  rw [hge] at hg
  -- Make the last nonlinear term a single atom for omega.
  have hsum : 2*(2*c-b)*(2*c-b)=2*((2*c-b)*(2*c-b)) := by grind
  rw [hsum]
  omega

theorem final_short_thirteen_sixteen (c b : Int) (hc : 13 ≤ c ∧ c ≤ 16)
    (hb : 12*b ≥ c*c+7*c+10) (hb' : b ≤ 2*c) :
    2*b+c*(15-c)-2*(2*c-b)*(2*c-b) > 0 := by
  have hs := Int.mul_nonneg (show 0 ≤ c-13 by omega) (show 0 ≤ c-4 by omega)
  have he : (c-13)*(c-4)=c*c-17*c+52 := by grind
  rw [he] at hs
  have hc' := Int.mul_nonneg (show 0 ≤ c-13 by omega) (show 0 ≤ c+13 by omega)
  have he' : (c-13)*(c+13)=c*c-169 := by grind
  rw [he'] at hc'
  have hgap : 0 ≤ 2*c-b ∧ 2*c-b ≤ 3 := by omega
  have hbmin : b ≥ 23 := by omega
  have hp := Int.mul_nonneg (show 0 ≤ 16-c by omega) (show 0 ≤ c+1 by omega)
  have hpe : (16-c)*(c+1)=c*(15-c)+16 := by grind
  rw [hpe] at hp
  have hg := Int.mul_nonneg (show 0 ≤ 3-(2*c-b) by omega) (show 0 ≤ 3+(2*c-b) by omega)
  have hge : (3-(2*c-b))*(3+(2*c-b))=9-(2*c-b)*(2*c-b) := by grind
  rw [hge] at hg
  have hsum : 2*(2*c-b)*(2*c-b)=2*((2*c-b)*(2*c-b)) := by grind
  rw [hsum]
  omega

theorem final_three_shell (c b : Int) (hc : 17 ≤ c)
    (hb : 12*b ≥ c*c+7*c+10) (hb' : b ≤ 3*c) :
    b+15*c-(3*c-b)*(3*c-b) > 0 := by
  have hs := Int.mul_nonneg (show 0 ≤ c-17 by omega) (show 0 ≤ c-12 by omega)
  have he : (c-17)*(c-12)=c*c-29*c+204 := by grind
  rw [he] at hs
  have hc' := Int.mul_nonneg (show 0 ≤ c-17 by omega) (show 0 ≤ c+17 by omega)
  have he' : (c-17)*(c+17)=c*c-289 := by grind
  rw [he'] at hc'
  have hgap : 0 ≤ 3*c-b ∧ 3*c-b ≤ 16 := by omega
  have hbmin : b ≥ 35 := by omega
  have hg := Int.mul_nonneg (show 0 ≤ 16-(3*c-b) by omega) (show 0 ≤ 16+(3*c-b) by omega)
  have hge : (16-(3*c-b))*(16+(3*c-b))=256-(3*c-b)*(3*c-b) := by grind
  rw [hge] at hg
  omega

theorem final_enough_for_three (c b a U : Int) (hc : 17 ≤ c)
    (hb : 12*b ≥ c*c+7*c+10) (ha : 4*a ≤ 3*c-5)
    (hU : 3*U ≥ (c+2)*(c+2)) : b ≥ 3*a ∧ U ≥ 6*c+1 := by
  have h1 := Int.mul_nonneg (show 0 ≤ c-17 by omega) (show 0 ≤ c-3 by omega)
  have he : (c-17)*(c-3)=c*c-20*c+51 := by grind
  rw [he] at h1
  have h2 := Int.mul_nonneg (show 0 ≤ c by omega) (show 0 ≤ c-14 by omega)
  have he2 : c*(c-14)=c*c-14*c := by grind
  rw [he2] at h2
  have he3 : (c+2)*(c+2)=c*c+4*c+4 := by grind
  rw [he3] at hU
  omega

theorem final_enough_for_two (c b a U : Int) (hc : 8 ≤ c)
    (hb : 12*b ≥ c*c+7*c+10) (ha : 4*a ≤ 3*c-5)
    (hU : 3*U ≥ (c+2)*(c+2)) : b ≥ 2*a ∧ U ≥ 4*c+1 := by
  have h1 := Int.sq_nonneg (2*c-11)
  have he : (2*c-11)^2=4*(c*c)-44*c+121 := by grind
  rw [he] at h1
  have h2 := Int.mul_nonneg (show 0 ≤ c by omega) (show 0 ≤ c-8 by omega)
  have he2 : c*(c-8)=c*c-8*c := by grind
  rw [he2] at h2
  have he3 : (c+2)*(c+2)=c*c+4*c+4 := by grind
  rw [he3] at hU
  omega

-- Tiny c values require only one or two shells; no y/order census.
def onePartial (c a b : Int) : Int := b*b+(1-4*a)*b+2*c*a
def twoFull (c a b : Int) : Int := -(b-2*c)*(b-2*c)+b+4*c*c-6*c*a

theorem tiny_deletion_endpoints :
    (let c : Int := 3; let b : Int := 3; let a : Int := 2; let d : Int := 1;
     onePartial c a b + 2*(c-1)*(a-d) > 0) ∧
    (onePartial 4 2 5 + 2*(4-1)*(2-2) > 0) ∧
    (onePartial 5 3 7 + 2*(5-1)*(3-2) > 0) ∧
    (onePartial 6 4 10 + 2*(6-1)*(4-3) > 0) ∧
    (onePartial 7 5 13 + 2*(7-1)*(5-3) > 0) := by decide

theorem tiny_strong_first (c a b : Int)
    (h : (c=3 ∧ a=1 ∧ b=5) ∨ (c=4 ∧ a=1 ∧ b=7) ∨
      (c=5 ∧ a=2 ∧ 9≤b ∧ b≤10) ∨ (c=6 ∧ a=3 ∧ 9≤b ∧ b≤12) ∨
      (c=7 ∧ a=4 ∧ 9≤b ∧ b≤14)) : onePartial c a b > 0 := by
  rcases h with h | h | h | h | h <;> rcases h with ⟨rfl,rfl,hb⟩
  · subst b; decide
  · subst b; decide
  · have hp := Int.mul_nonneg (show 0≤b-9 by omega) (show 0≤b+2 by omega)
    have he : (b-9)*(b+2)=onePartial 5 2 b-38 := by unfold onePartial; grind
    omega
  · have hp := Int.mul_nonneg (show 0≤b-9 by omega) (show 0≤b-2 by omega)
    have he : (b-9)*(b-2)=onePartial 6 3 b-18 := by unfold onePartial; grind
    omega
  · have hp := Int.mul_nonneg (show 0≤b-9 by omega) (show 0≤b-6 by omega)
    have he : (b-9)*(b-6)=onePartial 7 4 b-2 := by unfold onePartial; grind
    omega

theorem tiny_strong_two (c a b : Int)
    (h : (c=5 ∧ a=2 ∧ b=10) ∨ (c=6 ∧ a=3 ∧ 12≤b ∧ b≤14) ∨
      (c=7 ∧ a=4 ∧ 14≤b ∧ b≤18)) : twoFull c a b > 0 := by
  rcases h with h | h | h <;> rcases h with ⟨rfl,rfl,hb⟩
  · subst b; decide
  · have hp := Int.mul_nonneg (show 0≤2-(b-12) by omega) (show 0≤2+(b-12) by omega)
    have he : (2-(b-12))*(2+(b-12))=4-(b-12)*(b-12) := by grind
    rw [he] at hp
    have hs : twoFull 6 3 b= -((b-12)*(b-12))+b+36 := by unfold twoFull; grind
    rw [hs]
    omega
  · have hp := Int.mul_nonneg (show 0≤4-(b-14) by omega) (show 0≤4+(b-14) by omega)
    have he : (4-(b-14))*(4+(b-14))=16-(b-14)*(b-14) := by grind
    rw [he] at hp
    have hs : twoFull 7 4 b= -((b-14)*(b-14))+b+28 := by unfold twoFull; grind
    rw [hs]
    omega

#print axioms partial_shell_penalty
#print axioms deletion_two_shell
#print axioms final_two_shell
#print axioms deletion_size_lower_two
#print axioms deletion_size_lower_three
#print axioms final_short_eight_twelve
#print axioms final_short_thirteen_sixteen
#print axioms final_three_shell
#print axioms final_enough_for_three
#print axioms final_enough_for_two
#print axioms tiny_deletion_endpoints
#print axioms tiny_strong_first
#print axioms tiny_strong_two
