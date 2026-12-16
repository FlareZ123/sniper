import Std.Tactic
set_option warningAsError true
namespace CapThirteenP1160

theorem threshold (k C W cycles : Int)
    (h : 11*C+12*W-33*k < -22+2*cycles) :
    C+(12*W-2*cycles)/11 ≤ 3*(k-1) := by omega

theorem expansion (k a d G u V n20 n22 c t b C0 W0 C W M : Int)
    (rows : 2*k = a+2*(d+G+u+V+n20+n22+2*c)+3*t)
    (oo : 2*b = a+G+u+V+2*n20+2*n22+4*c)
    (cost : C0 = d+G+u+V+2*t+c)
    (disc : W0 = k+2*b-2*c)
    (route : 22*C+24*W ≤ 22*C0+24*W0-22*V-22*n20-2*a-20*M)
    (hard : 22*C+24*W-66*k ≥ -40) :
    a+24*d+22*V+20*n20-2*n22+22*c+25*t+20*M ≤ 4*k+40 := by omega

theorem failure_lower (k a d G u V n20 n22 c t delta r v M F : Int)
    (rows : 2*k = a+2*(d+G+u+V+n20+n22+2*c)+3*t)
    (deficit : r = 2*d+a-2*u-4*n22-delta)
    (triple : v = t-a)
    (route : a+24*d+22*V+20*n20-2*n22+22*c+25*t+20*M ≤ 4*k+40)
    (color : 3*M ≥ G-2*n22-F) :
    20*F ≥ 8*k-120+26*r+45*v+12*a+32*u+46*V+40*n20+38*n22+26*delta+26*c := by omega

theorem sparsity (k a d u V n20 n22 c t delta r v F N : Int)
    (hu : 0 ≤ u) (hV : 0 ≤ V) (hn22 : 0 ≤ n22) (hc : 0 ≤ c) (hd : 0 ≤ delta)
    (deficit : r = 2*d+a-2*u-4*n22-delta)
    (triple : v = t-a) (host : d ≤ t+u+n22) (single : a ≤ V+2*n20)
    (lo : 20*F ≥ 8*k-120+26*r+45*v+12*a+32*u+46*V+40*n20+38*n22+26*delta+26*c)
    (hi : F ≤ 2*r+N-2*a) :
    8*k+17*v+30*a ≤ 120+20*N := by omega

theorem separated (k a d u V n20 n22 c t delta r v F N : Int)
    (deficit : r = 2*d+a-2*u-4*n22-delta)
    (triple : v = t-a)
    (lo : 20*F ≥ 8*k-120+26*r+45*v+12*a+32*u+46*V+40*n20+38*n22+26*delta+26*c)
    (hi : F ≤ 2*r+N-2*a)
    (hi2 : F ≤ N+3*t-2*d+3*u+2*n22) :
    60*N ≥ 24*k-360+93*v+72*a+82*u+138*V+120*n20+142*n22+92*delta+78*c := by omega

theorem mixed_cases (k a v u V n20 n22 delta c N : Int)
    (hk : k ≥ 47) (hN : N ≤ 16) (ha : 0 ≤ a) (hv : 0 ≤ v) (even : v%2 = 0)
    (hu : 0 ≤ u) (hV : 0 ≤ V) (hn : 0 ≤ n20) (hn22 : 0 ≤ n22)
    (hd : 0 ≤ delta) (hc : 0 ≤ c) (single : a ≤ V+2*n20)
    (sep : 60*N ≥ 24*k-360+93*v+72*a+82*u+138*V+120*n20+142*n22+92*delta+78*c) :
    (a=0 ∧ v=0) ∨ (a=1 ∧ v=0) ∨
    (a=0 ∧ v=2 ∧ k=47 ∧ N=16 ∧ u=0 ∧ V=0 ∧ n20=0 ∧ n22=0 ∧ delta=0 ∧ c=0) := by omega

theorem mixed_singleton (k a v u V n20 n22 delta c N d t r F : Int)
    (hk : k ≥ 47) (hN : N ≤ 16) (ha : a=1) (hv : v=0)
    (hu : 0 ≤ u) (hV : 0 ≤ V) (_hn : 0 ≤ n20) (hn22 : 0 ≤ n22)
    (hd : 0 ≤ delta) (hc : 0 ≤ c) (single : a ≤ V+2*n20)
    (triple : t=a+v) (host1 : a+2*u+3*n22+delta ≤ d)
    (_host2 : d ≤ t+u+n22) (_host3 : u+2*n22+delta ≤ v)
    (deficit : r = 2*d+a-2*u-4*n22-delta)
    (lo : 20*F ≥ 8*k-120+26*r+45*v+12*a+32*u+46*V+40*n20+38*n22+26*delta+26*c)
    (hi2 : F ≤ N+3*t-2*d+3*u+2*n22) : False := by omega

theorem two_triple (k d r F : Int) (hk : k=47) (hd : 0 ≤ d) (hd2 : d ≤ 2)
    (deficit : r=2*d) (lo : 20*F ≥ 8*k-120+52*d+90)
    (hi : F ≤ 16+4*d) (hi2 : F ≤ 22-2*d) : d=1 ∧ r=2 ∧ F=20 := by omega

theorem incidence (k m r v F : Int) (hk : k=47) (hm : m=k-1) (hr:r=2) (hv:v=2) (hF:F=20)
    (bound : 48*k+4*F ≤ m*m+16*r+48*v) : False := by
  subst r; subst v; subst F; subst m
  subst k; omega

theorem all_double_score (k c M B D S C W : Int)
    (cost : C ≤ k-c-(M-B)-S) (disc : W ≤ 2*k-B+S)
    (omissions : S ≤ M-D) (hard : 11*C+12*W-33*k ≥ -20) :
    10*M+B+D ≤ 2*k+20-11*c := by omega

theorem all_double_profiles (k c F n M : Int)
    (hk : 52 ≤ k) (hk2 : k ≤ 55) (even : k%2=0)
    (hc : 0 ≤ c) (hf : 0 ≤ F) (hf2 : F ≤ 16)
    (hn : n=k-2*c-F) (hm : M=(n+2)/3)
    (score : 10*M ≤ 2*k+20-11*c) :
    k=52 ∧ c=0 ∧ F=16 ∧ n=36 ∧ M=12 := by
  have cm : 3*M ≥ n := by omega
  have cmax : c ≤ 1 := by omega
  have cs : c=0 ∨ c=1 := by omega
  have ks : k=52 ∨ k=54 := by omega
  rcases cs with h|h <;> rcases ks with h1|h1 <;> omega

theorem final_reward (b s total : Int) (hb : 0 ≤ b) (hs : s ≤ b)
    (reward : total ≥ 36-s+2*b) : total > 6*4 := by omega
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
#print axioms final_reward
end CapThirteenP1160
