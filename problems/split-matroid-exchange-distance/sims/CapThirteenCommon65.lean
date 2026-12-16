import Std.Tactic

/- Integer consequences only; the two-layer common-coloring theorem uses
   the analytic six-cycle reduction in cap-thirteen-common-agent65.md. -/
namespace CapThirteenCommon65

theorem shifted_bonus (n F A D : Int)
    (arcs : A>=n-2*F) (six_classes : 6*D>=A) (hn : n=45) (hf : F=9) : D>=5 := by omega

theorem nine_residual (M D B : Int)
    (hm : M>=15) (hd : D>=5) (hb : B>=0) : 108-8*M-B-D <= -17 := by omega

theorem equal_case_bound (n F M D B k c : Int)
    (equal : 3*M=n) (bonus : 6*D>=n-2*F+2*B)
    (hard : 8*M+D<=2*k+16-9*c) :
    17*n-2*F+2*B<=12*k+96-54*c := by omega

theorem double_profiles_ten (k c M : Int)
    (hk : k>=52) (hk' : k<=64) (even : k%2=0)
    (hc : 0<=c) (color : 3*M>=k-2*c-10) (least : 3*(M-1)<k-2*c-10)
    (route : 18*c+16*M<=4*k+32) :
    (k=52 ∧ c=0 ∧ M=14) ∨ (k=54 ∧ c=0 ∧ M=15) ∨ (k=54 ∧ c=1 ∧ M=14) ∨
    (k=56 ∧ c=0 ∧ M=16) ∨ (k=58 ∧ c=0 ∧ M=16) ∨ (k=60 ∧ c=0 ∧ M=17) ∨ (k=64 ∧ c=0 ∧ M=18) := by
  have ks : k=52 ∨ k=54 ∨ k=56 ∨ k=58 ∨ k=60 ∨ k=62 ∨ k=64 := by omega
  have cc : c=0 ∨ c=1 ∨ c=2 := by omega
  rcases ks with h|h|h|h|h|h|h <;> subst k <;> rcases cc with j|j|j <;> subst c <;> simp_all <;> omega

theorem ten_equal_profiles (k c M D B : Int)
    (profile : (k=54 ∧ c=1 ∧ M>=14 ∧ D>=4) ∨ (k=58 ∧ c=0 ∧ M>=16 ∧ D>=5))
    (hb : B>=0) : 2*k-9*c-8*M-B-D<= -17 := by omega

theorem ten_pair_profiles (k M B D : Int)
    (profile : k=60 ∨ k=64) (extension : 3*(M-2)>=k-10-7)
    (hb : B>=0) (hd : D>=1) : 2*k-8*M-B-D<= -17 := by omega

theorem ten_56_pair (M B D : Int) (extension : 3*(M-2)>=40)
    (hb : B>=0) (hd : D>=1) : 112-8*M-B-D<= -17 := by omega

theorem ten_56_singleton (M B D : Int) (extension : 3*(M-1)>=43)
    (hb : B>=1) (hd : D>=0) : 112-8*M-B-D<= -17 := by omega

theorem ten_56_three (M B D : Int) (extension : 3*(M-3)>=37)
    (hb : B>=0) (hd : D>=1) : 112-8*M-B-D<= -17 := by omega

#print axioms shifted_bonus
#print axioms nine_residual
#print axioms equal_case_bound
#print axioms double_profiles_ten
#print axioms ten_equal_profiles
#print axioms ten_pair_profiles
#print axioms ten_56_pair
#print axioms ten_56_singleton
#print axioms ten_56_three
end CapThirteenCommon65
