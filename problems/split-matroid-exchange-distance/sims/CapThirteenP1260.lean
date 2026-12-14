import Std.Tactic
set_option warningAsError true
namespace CapThirteenP1260

theorem threshold (k C W cycles : Int)
    (h : 12*C+13*W-36*k < -24+2*cycles) :
    C+(13*W-2*cycles)/12 ≤ 3*(k-1) := by omega

theorem expansion (k a d G u V n20 n22 c t b C0 W0 C W M : Int)
    (rows : 2*k = a+2*(d+G+u+V+n20+n22+2*c)+3*t)
    (oo : 2*b = a+G+u+V+2*n20+2*n22+4*c)
    (cost : C0 = d+G+u+V+2*t+c)
    (disc : W0 = k+2*b-2*c)
    (route : 24*C+26*W ≤ 24*C0+26*W0-24*V-24*n20-2*a-22*M)
    (hard : 24*C+26*W-72*k ≥ -44) :
    a+26*d+24*V+22*n20-2*n22+24*c+27*t+22*M ≤ 4*k+44 := by omega

theorem failure_lower (k a d G u V n20 n22 c t delta r v M F : Int)
    (rows : 2*k = a+2*(d+G+u+V+n20+n22+2*c)+3*t)
    (deficit : r = 2*d+a-2*u-4*n22-delta)
    (triple : v = t-a)
    (route : a+26*d+24*V+22*n20-2*n22+24*c+27*t+22*M ≤ 4*k+44)
    (color : 3*M ≥ G-2*n22-F) :
    22*F ≥ 10*k-132+28*r+48*v+12*a+34*u+50*V+44*n20+40*n22+28*delta+28*c := by omega

theorem sparsity (k a d u V n20 n22 c t delta r v F N : Int)
    (hu : 0 ≤ u) (hV : 0 ≤ V) (hn22 : 0 ≤ n22) (hc : 0 ≤ c) (hd : 0 ≤ delta)
    (deficit : r = 2*d+a-2*u-4*n22-delta)
    (triple : v = t-a) (host : d ≤ t+u+n22) (single : a ≤ V+2*n20)
    (lo : 22*F ≥ 10*k-132+28*r+48*v+12*a+34*u+50*V+44*n20+40*n22+28*delta+28*c)
    (hi : F ≤ 2*r+N-2*a) :
    10*k+16*v+30*a ≤ 132+22*N := by omega

theorem separated (k a d u V n20 n22 c t delta r v F N : Int)
    (deficit : r = 2*d+a-2*u-4*n22-delta)
    (triple : v = t-a)
    (lo : 22*F ≥ 10*k-132+28*r+48*v+12*a+34*u+50*V+44*n20+40*n22+28*delta+28*c)
    (hi : F ≤ 2*r+N-2*a)
    (hi2 : F ≤ N+3*t-2*d+3*u+2*n22) :
    33*N ≥ 15*k-198+48*v+36*a+43*u+75*V+66*n20+76*n22+50*delta+42*c := by omega

theorem mixed_cases (k a v u V n20 n22 delta c N : Int)
    (hk : k ≥ 47) (hN : N ≤ 19) (ha : 0 ≤ a) (hv : 0 ≤ v) (even : v%2 = 0)
    (hu : 0 ≤ u) (hV : 0 ≤ V) (hn : 0 ≤ n20) (hn22 : 0 ≤ n22)
    (hd : 0 ≤ delta) (hc : 0 ≤ c) (single : a ≤ V+2*n20)
    (sep : 33*N ≥ 15*k-198+48*v+36*a+43*u+75*V+66*n20+76*n22+50*delta+42*c) :
    (a=0 ∧ v=0) ∨ (a=1 ∧ v=0) ∨
    (a=0 ∧ v=2 ∧ (k=47 ∨ k=48) ∧ N=19 ∧ u=0 ∧ V=0 ∧ n20=0 ∧ n22=0 ∧ delta=0 ∧ c=0) := by omega

theorem mixed_singleton (k a v u V n20 n22 delta c N d t r F : Int)
    (hk : k ≥ 47) (hN : N ≤ 19) (ha : a=1) (hv : v=0)
    (hu : 0 ≤ u) (hV : 0 ≤ V) (_hn : 0 ≤ n20) (hn22 : 0 ≤ n22)
    (hd : 0 ≤ delta) (hc : 0 ≤ c) (single : a ≤ V+2*n20)
    (triple : t=a+v) (host1 : a+2*u+3*n22+delta ≤ d)
    (_host2 : d ≤ t+u+n22) (_host3 : u+2*n22+delta ≤ v)
    (deficit : r = 2*d+a-2*u-4*n22-delta)
    (lo : 22*F ≥ 10*k-132+28*r+48*v+12*a+34*u+50*V+44*n20+40*n22+28*delta+28*c)
    (hi2 : F ≤ N+3*t-2*d+3*u+2*n22) : False := by omega

theorem two_triple (k d r F : Int) (hk : (k=47 ∨ k=48)) (hd : 0 ≤ d) (hd2 : d ≤ 2)
    (deficit : r=2*d) (lo : 22*F ≥ 10*k-132+56*d+96)
    (hi : F ≤ 19+4*d) (hi2 : F ≤ 25-2*d) : d=1 ∧ r=2 ∧ F=23 := by omega

theorem incidence (k m r v F : Int) (hk : (k=47 ∨ k=48)) (hm : m=k-1) (hr:r=2) (hv:v=2) (hF:F=23)
    (bound : 48*k+4*F ≤ m*m+16*r+48*v) : False := by
  subst r; subst v; subst F; subst m
  rcases hk with h|h <;> subst k <;> omega

theorem all_double_score (k c M B D S C W : Int)
    (cost : C ≤ k-c-(M-B)-S) (disc : W ≤ 2*k-B+S)
    (omissions : S ≤ M-D) (hard : 12*C+13*W-36*k ≥ -22) :
    11*M+B+D ≤ 2*k+22-12*c := by omega

theorem all_double_profiles (k c F n M : Int)
    (hk : 52 ≤ k) (hk2 : k ≤ 55) (even : k%2=0)
    (hc : 0 ≤ c) (hf : 0 ≤ F) (hf2 : F ≤ 19)
    (hn : n=k-2*c-F) (hm : M=(n+2)/3)
    (score : 11*M ≤ 2*k+22-12*c) :
    k=52 ∧ c=0 ∧ F=19 ∧ n=33 ∧ M=11 := by
  have cm : 3*M ≥ n := by omega
  have cmax : c ≤ 1 := by omega
  have cs : c=0 ∨ c=1 := by omega
  have ks : k=52 ∨ k=54 := by omega
  rcases cs with h|h <;> rcases ks with h1|h1 <;> omega

theorem final_reward (b s total : Int) (hb : 0 ≤ b) (hs : s ≤ b)
    (reward : total ≥ 33-s+2*b) : total > 6*5 := by omega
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
end CapThirteenP1260
