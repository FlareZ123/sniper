import Std.Tactic
set_option warningAsError true
namespace CapThirteenMixed2060

theorem mixed20 (k m a d G u V n20 n22 c t delta r v M F N : Int)
    (hk : k ≥ 47) (hN : N ≤ 20)
    (ha : 0 ≤ a) (hv : 0 ≤ v) (even : v%2 = 0)
    (hu : 0 ≤ u) (hV : 0 ≤ V) (hn : 0 ≤ n20) (hn22 : 0 ≤ n22)
    (hd : 0 ≤ delta) (hc : 0 ≤ c)
    (single : a ≤ V+2*n20)
    (triple : t=a+v)
    (host1 : a+2*u+3*n22+delta ≤ d)
    (host2 : d ≤ t+u+n22) (host3 : u+2*n22+delta ≤ v)
    (deficit : r = 2*d+a-2*u-4*n22-delta)
    (rows : 2*k = a+2*(d+G+u+V+n20+n22+2*c)+3*t)
    (lo : 22*F ≥ 10*k-132+28*r+48*v+12*a+34*u+50*V+44*n20+40*n22+28*delta+28*c)
    (hi : F ≤ 2*r+N-2*a) (hi2 : F ≤ N+3*t-2*d+3*u+2*n22)
    (sep : 33*N ≥ 15*k-198+48*v+36*a+43*u+75*V+66*n20+76*n22+50*delta+42*c)
    (route : a+26*d+24*V+22*n20-2*n22+24*c+27*t+22*M ≤ 4*k+44)
    (color : 3*M ≥ G-2*n22-F)
    (mc : 2*m=2*k-v)
    (incidence : 48*k+4*F ≤ m*m+16*r+48*v) : a=0 ∧ v=0 := by
  have cases : v=0 ∨ (v=2 ∧ a=0 ∧ 47≤k ∧ k≤50) := by omega
  rcases cases with h|h
  · have amax : a≤2 := by omega
    have u0 : u=0 ∧ n22=0 ∧ delta=0 := by omega
    have dd : d=a := by omega
    have rr : r=3*a := by omega
    have low : 22*F ≥ 10*k-132+96*a+50*V+44*n20+28*c := by omega
    have hiF : F≤20+a := by omega
    by_cases az : a=0
    · exact ⟨az,h⟩
    have vb : 1≤V+n20 := by omega
    have az : a=0 := by omega
    exact ⟨az,h⟩
  · obtain ⟨hv2, ha0, hkl, hku⟩ := h
    have V0 : V=0 ∧ n20=0 ∧ n22=0 := by omega
    have udc : u+delta+c≤1 := by omega
    have ks : k=47 ∨ k=48 ∨ k=49 ∨ k=50 := by omega
    exfalso
    rcases ks with h|h|h|h
    · have hm : m=46 := by omega
      subst m; subst k; omega
    · have hm : m=47 := by omega
      subst m; subst k; omega
    · have hm : m=48 := by omega
      subst m; subst k; omega
    · have hm : m=49 := by omega
      have uz : u=0 ∧ delta=0 ∧ c=0 := by omega
      have drf : d=1 ∧ r=2 ∧ F=24 := by omega
      have g : G=46 := by omega
      have mm : M≥8 := by omega
      omega

theorem double20 (k c F n M : Int)
    (hk : 52 ≤ k) (hk2 : k ≤ 57) (even : k%2=0)
    (hc : 0 ≤ c) (hf : 0 ≤ F) (hf2 : F ≤ 20)
    (hn : n=k-2*c-F) (hm : M=(n+2)/3)
    (score : 11*M ≤ 2*k+22-12*c) :
    (k=52 ∧ c=0 ∧ (F=19 ∨ F=20) ∧ (n=33 ∨ n=32) ∧ M=11) ∨
    (k=52 ∧ c=1 ∧ F=20 ∧ n=30 ∧ M=10) ∨
    (k=56 ∧ c=0 ∧ F=20 ∧ n=36 ∧ M=12) := by
  have cm : 3*M ≥ n := by omega
  have cmax : c ≤ 1 := by omega
  have cs : c=0 ∨ c=1 := by omega
  have ks : k=52 ∨ k=54 ∨ k=56 := by omega
  rcases cs with h|h <;> rcases ks with h1|h1|h1 <;> omega
#print axioms mixed20
#print axioms double20
end CapThirteenMixed2060
