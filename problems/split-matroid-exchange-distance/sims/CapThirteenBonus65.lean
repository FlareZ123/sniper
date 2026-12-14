import Std.Tactic

/- Arithmetic only: the geometric primary/secondary bounds and conflict-graph
   bonus are established in cap-thirteen-bonus-agent65.md. -/
set_option linter.unusedVariables false
namespace CapThirteenBonus65

theorem separated_sparsity (k a v d u V n20 n22 c t delta r F N : Int)
    (ha : 0 <= a) (hu : 0 <= u) (hV : 0 <= V) (hn20 : 0 <= n20)
    (hn22 : 0 <= n22) (hc : 0 <= c) (hdelta : 0 <= delta)
    (deficit : r = 2*d+a-2*u-4*n22-delta)
    (triple : v = t-a)
    (lo : 16*F >= 4*k-96+22*r+39*v+12*a+28*u+38*V+32*n20+34*n22+22*delta+22*c)
    (hi : F <= 2*r+N-2*a)
    (separate : F <= N+3*t-2*d+3*u+2*n22) :
    48*N >= 12*k-288+72*a+87*v+74*u+114*V+96*n20+122*n22+76*delta+66*c := by omega

theorem mixed_small_profiles (k a v u V n20 n22 c delta N : Int)
    (hk : k>=47) (hN : N<=10) (ha : 0<=a) (hv : 0<=v) (even : v%2=0)
    (hu : 0<=u) (hV : 0<=V) (hn20 : 0<=n20) (hn22 : 0<=n22)
    (hc : 0<=c) (hdelta : 0<=delta) (single : a<=V+2*n20)
    (s : 48*N >= 12*k-288+72*a+87*v+74*u+114*V+96*n20+122*n22+76*delta+66*c) :
    (a=0 ∧ v=0) ∨ (a=1 ∧ v=0) ∨
    (a=0 ∧ v=2 ∧ u=0 ∧ V=0 ∧ n20=0 ∧ n22=0 ∧ c=0 ∧ delta=0 ∧ k<=49) := by
  have h : 72*a+87*v+96*n20+114*V <= 204 := by omega
  have hh : 120*a+87*v<=204 := by omega
  have cases : (a=0 ∧ v=0) ∨ (a=1 ∧ v=0) ∨ (a=0 ∧ v=2) := by omega
  rcases cases with h0|h1|h2
  · exact Or.inl h0
  · exact Or.inr (Or.inl h1)
  · rcases h2 with ⟨ha0,hv2⟩
    have sm : 12*k-288+174+74*u+114*V+96*n20+122*n22+76*delta+66*c<=480 := by omega
    right; right
    omega

theorem single_one_eliminated (k V n20 F N : Int)
    (hk : k>=47) (hN : N<=10) (hV : V>=0) (hn : n20>=0)
    (single : 1<=V+2*n20)
    (lo : 16*F>=4*k-18+38*V+32*n20)
    (hi : F<=N+1) : False := by omega

theorem two_triple_reduction (k d r F N G M : Int)
    (hk : 47<=k) (hk' : k<=49) (hN : N<=10) (hd : 0<=d) (hd' : d<=2)
    (deficit : r=2*d)
    (lo : 16*F>=4*k-18+22*r)
    (hi : F<=2*r+N) (separate : F<=N+6-2*d)
    (rows : G=k-d-3)
    (route : 20*d+42+16*M<=4*k+32) (color : 3*M>=G-F) :
    k=48 ∧ d=1 ∧ r=2 ∧ F=14 := by
  have hd1 : d=1 := by omega
  have hf : F=14 := by omega
  omega

theorem mixed_ten_no_profile (k v r F m : Int)
    (hk : k=48) (hv : v=2) (hr : r=2) (hf : F=14)
    (line_count : 2*m=2*k-v)
    (incidence : 48*k+4*F <= m*m+16*r+48*v) : False := by
  have hm : m=47 := by omega
  subst k; subst v; subst r; subst F; subst m
  omega

theorem double_profiles_eight (k c G N F M : Int)
    (hk : k >= 52) (hk' : k <= 56) (even : k%2=0)
    (hc : 0 <= c) (hN : N <= 8) (hf : F <= N)
    (groups : G=k-2*c) (color : 3*M >= G-F)
    (route : 18*c+16*M <= 4*k+32) :
    (k=52 ∧ c=0 ∧ G=52 ∧ (F=7 ∨ F=8) ∧ M=15) ∨
    (k=56 ∧ c=0 ∧ G=56 ∧ F=8 ∧ M=16) := by
  have ks : k=52 ∨ k=54 ∨ k=56 := by omega
  have cc : c<=1 := by omega
  rcases ks with h|h|h
  all_goals
    have ccases : c=0 ∨ c=1 := by omega
    rcases ccases with hc0|hc1 <;> omega

theorem bonus_eight (k c G F M B D : Int)
    (profile : (k=52 ∧ c=0 ∧ G=52 ∧ (F=7 ∨ F=8)) ∨
               (k=56 ∧ c=0 ∧ G=56 ∧ F=8))
    (extension : 3*(M-2) >= G-F-7) (hb : B>=0) (hd : D>=1) :
    2*k-9*c-8*M-B-D <= -17 := by omega

theorem double_profiles_nine (k c G N F M : Int)
    (hk : k >= 52) (hk' : k <= 60) (even : k%2=0)
    (hc : 0 <= c) (hN : N <= 9) (hf : F <= N)
    (groups : G=k-2*c) (color : 3*M >= G-F)
    (route : 18*c+16*M <= 4*k+32) :
    (k=52 ∧ c=0 ∧ G=52 ∧ 7<=F ∧ F<=9 ∧ M=15) ∨
    (k=54 ∧ c=0 ∧ G=54 ∧ F=9 ∧ M=15) ∨
    (k=56 ∧ c=0 ∧ G=56 ∧ 8<=F ∧ F<=9 ∧ M=16) ∨
    (k=60 ∧ c=0 ∧ G=60 ∧ F=9 ∧ M=17) := by
  have ks : k=52 ∨ k=54 ∨ k=56 ∨ k=58 ∨ k=60 := by omega
  have cc : c<=1 := by omega
  rcases ks with h|h|h|h|h
  all_goals
    have ccases : c=0 ∨ c=1 := by omega
    rcases ccases with hc0|hc1 <;> omega

theorem bonus_nine_except (k c G F M B D : Int)
    (profile : (k=52 ∧ c=0 ∧ G=52 ∧ (F=7 ∨ F=8)) ∨
               (k=56 ∧ c=0 ∧ G=56 ∧ 8<=F ∧ F<=9) ∨
               (k=60 ∧ c=0 ∧ G=60 ∧ F=9))
    (extension : 3*(M-2) >= G-F-7) (hb : B>=0) (hd : D>=1) :
    2*k-9*c-8*M-B-D <= -17 := by omega

theorem singleton_nine (M B D : Int) (extension : 3*(M-1)>=40)
    (hb : B>=1) (hd : D>=0) : 104-8*M-B-D<= -17 := by omega

#print axioms separated_sparsity
#print axioms mixed_small_profiles
#print axioms single_one_eliminated
#print axioms two_triple_reduction
#print axioms mixed_ten_no_profile
#print axioms double_profiles_eight
#print axioms bonus_eight
#print axioms double_profiles_nine
#print axioms bonus_nine_except
#print axioms singleton_nine
end CapThirteenBonus65
