import Std.Tactic

set_option warningAsError true
namespace CapThirteenEleven60

/-- Integer budget for the 11/10 discrepancy bound. -/
theorem threshold (k C W cycles : Int)
    (h : 10*C+11*W-30*k < -20+2*cycles) :
    C+(11*W-2*cycles)/10 ≤ 3*(k-1) := by omega

theorem expansion (k a d G u V n20 n22 c t b C0 W0 C W M : Int)
    (rows : 2*k = a+2*(d+G+u+V+n20+n22+2*c)+3*t)
    (oo : 2*b = a+G+u+V+2*n20+2*n22+4*c)
    (cost : C0 = d+G+u+V+2*t+c)
    (disc : W0 = k+2*b-2*c)
    (route : 20*C+22*W ≤ 20*C0+22*W0-20*V-20*n20-2*a-18*M)
    (hard : 20*C+22*W-60*k ≥ -36) :
    a+22*d+20*V+18*n20-2*n22+20*c+23*t+18*M ≤ 4*k+36 := by omega

theorem failure_lower (k a d G u V n20 n22 c t delta r v M F : Int)
    (rows : 2*k = a+2*(d+G+u+V+n20+n22+2*c)+3*t)
    (deficit : r = 2*d+a-2*u-4*n22-delta)
    (triple : v = t-a)
    (route : a+22*d+20*V+18*n20-2*n22+20*c+23*t+18*M ≤ 4*k+36)
    (color : 3*M ≥ G-2*n22-F) :
    18*F ≥ 6*k-108+24*r+42*v+12*a+30*u+42*V+36*n20+36*n22+24*delta+24*c := by omega

theorem sparsity (k a d u V n20 n22 c t delta r v F N : Int)
    (hu : 0 ≤ u) (hV : 0 ≤ V) (hn22 : 0 ≤ n22) (hc : 0 ≤ c) (hd : 0 ≤ delta)
    (deficit : r = 2*d+a-2*u-4*n22-delta)
    (triple : v = t-a) (host : d ≤ t+u+n22) (single : a ≤ V+2*n20)
    (lo : 18*F ≥ 6*k-108+24*r+42*v+12*a+30*u+42*V+36*n20+36*n22+24*delta+24*c)
    (hi : F ≤ 2*r+N-2*a) : k+3*v+5*a ≤ 18+3*N := by omega

theorem separated (k a d u V n20 n22 c t delta r v F N : Int)
    (deficit : r = 2*d+a-2*u-4*n22-delta)
    (triple : v = t-a)
    (lo : 18*F ≥ 6*k-108+24*r+42*v+12*a+30*u+42*V+36*n20+36*n22+24*delta+24*c)
    (hi : F ≤ 2*r+N-2*a)
    (hi2 : F ≤ N+3*t-2*d+3*u+2*n22) :
    9*N ≥ 3*k-54+15*v+12*a+13*u+21*V+18*n20+22*n22+14*delta+12*c := by omega

theorem mixed_cases (k a v u V n20 n22 delta c N : Int)
    (hk : k ≥ 47) (hN : N ≤ 13) (ha : 0 ≤ a) (hv : 0 ≤ v) (even : v%2 = 0)
    (hu : 0 ≤ u) (hV : 0 ≤ V) (hn : 0 ≤ n20) (hn22 : 0 ≤ n22)
    (hd : 0 ≤ delta) (hc : 0 ≤ c) (single : a ≤ V+2*n20)
    (sep : 9*N ≥ 3*k-54+15*v+12*a+13*u+21*V+18*n20+22*n22+14*delta+12*c) :
    (a=0 ∧ v=0) ∨ (a=1 ∧ v=0) ∨
    (a=0 ∧ v=2 ∧ k=47 ∧ N=13 ∧ u=0 ∧ V=0 ∧ n20=0 ∧ n22=0 ∧ delta=0 ∧ c=0) := by omega

theorem mixed_singleton (k a v u V n20 n22 delta c N d t r F : Int)
    (hk : k ≥ 47) (hN : N ≤ 13) (ha : a=1) (hv : v=0)
    (hu : 0 ≤ u) (hV : 0 ≤ V) (_hn : 0 ≤ n20) (hn22 : 0 ≤ n22)
    (hd : 0 ≤ delta) (hc : 0 ≤ c) (single : a ≤ V+2*n20)
    (triple : t=a+v) (host1 : a+2*u+3*n22+delta ≤ d)
    (_host2 : d ≤ t+u+n22) (_host3 : u+2*n22+delta ≤ v)
    (deficit : r = 2*d+a-2*u-4*n22-delta)
    (lo : 18*F ≥ 6*k-108+24*r+42*v+12*a+30*u+42*V+36*n20+36*n22+24*delta+24*c)
    (hi2 : F ≤ N+3*t-2*d+3*u+2*n22) : False := by omega

theorem two_triple (d r F : Int) (hd : 0 ≤ d) (hd2 : d ≤ 2)
    (deficit : r=2*d) (lo : 18*F ≥ 258+48*d)
    (hi : F ≤ 13+4*d) (hi2 : F ≤ 19-2*d) : d=1 ∧ r=2 ∧ F=17 := by omega

theorem incidence (k m r v F : Int) (hk:k=47) (hm:m=46) (hr:r=2) (hv:v=2) (hF:F=17)
    (bound : 48*k+4*F ≤ m*m+16*r+48*v) : False := by
  subst k; subst m; subst r; subst v; subst F; omega

theorem all_double_score (k c M B D S C W : Int)
    (cost : C ≤ k-c-(M-B)-S) (disc : W ≤ 2*k-B+S)
    (omissions : S ≤ M-D) (hard : 10*C+11*W-30*k ≥ -18) :
    9*M+B+D ≤ 2*k+18-10*c := by omega

theorem all_double_profiles (k c F n M : Int)
    (hk : 52 ≤ k) (hk2 : k ≤ 57) (even : k%2=0)
    (hc : 0 ≤ c) (hf : 0 ≤ F) (hf2 : F ≤ 13)
    (hn : n=k-2*c-F) (hm : M=(n+2)/3)
    (score : 9*M ≤ 2*k+18-10*c) :
    c=0 ∧ ((k=52 ∧ F=13 ∧ n=39 ∧ M=13) ∨
    (k=54 ∧ (F=12 ∨ F=13) ∧ (n=42 ∨ n=41) ∧ M=14)) := by
  have cm : 3*M ≥ n := by omega
  have cmax : c ≤ 1 := by omega
  have cs : c=0 ∨ c=1 := by omega
  have ks : k=52 ∨ k=54 ∨ k=56 := by omega
  rcases cs with h|h <;> rcases ks with h1|h1|h1 <;> omega

theorem k54_bonus (n M : Int) (hn : n=41 ∨ n=42)
    (hm : M ≥ 2+(n-7+2)/3) : 9*M+1 > 126 := by omega

theorem k52_equality (b s total : Int) (hb : 0 ≤ b) (hs : s ≤ b)
    (reward : total ≥ 39-s+2*b) : total > 6*5 := by omega

#print axioms threshold
#print axioms expansion
#print axioms failure_lower
#print axioms sparsity
#print axioms separated
#print axioms mixed_cases
#print axioms mixed_singleton
#print axioms two_triple
#print axioms incidence
#print axioms all_double_score
#print axioms all_double_profiles
#print axioms k54_bonus
#print axioms k52_equality
end CapThirteenEleven60
