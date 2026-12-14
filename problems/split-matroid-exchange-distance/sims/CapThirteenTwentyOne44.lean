import Std.Tactic
set_option warningAsError true
set_option maxHeartbeats 800000
namespace CapThirteenTwentyOne44

-- All mixed profiles are reduced to two by the established P=12 inequalities.
theorem mixed21 (k m a d G u V n20 n22 c t delta r v M F N : Int)
    (hk : k ≥ 47) (hN : N ≤ 21)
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
    (incidence : 48*k+4*F ≤ m*m+16*r+48*v) :
    (a=0 ∧ v=0) ∨
    (a=0 ∧ v=2 ∧ u=0 ∧ V=0 ∧ n20=0 ∧ n22=0 ∧ delta=0 ∧ c=0 ∧
      t=2 ∧ d=1 ∧ r=2 ∧ F=25 ∧ N=21 ∧ (k=50 ∨ k=53)) := by
  have cases : v=0 ∨ (v=2 ∧ 47≤k ∧ k≤53) := by omega
  rcases cases with h|h
  · have u0 : u=0 ∧ n22=0 ∧ delta=0 := by omega
    have dd : d=a := by omega
    have rr : r=3*a := by omega
    have low : 22*F ≥ 10*k-132+96*a+50*V+44*n20+28*c := by omega
    have hiF : F≤21+a := by omega
    by_cases az : a=0
    · exact Or.inl ⟨az,h⟩
    have vb : 1≤V+n20 := by omega
    have a1 : a=1 ∧ k=47 ∧ F=22 ∧ r=3 ∧ m=47 := by omega
    obtain ⟨_,hk47,_,_,hm47⟩ := a1
    subst k; subst m; omega
  · obtain ⟨hv2, hkl, hku⟩ := h
    have a0 : a=0 := by
      by_cases az : a=0
      · exact az
      · have vb : 1≤V+n20 := by omega
        omega
    have t2 : t=2 := by omega
    have rr : 0≤r ∧ r≤4 := by omega
    have ks : k=47 ∨ k=48 ∨ k=49 ∨ (50≤k ∧ k≤53) := by omega
    rcases ks with h|h|h|h
    · have hm : m=46 := by omega
      subst m; subst k; omega
    · have hm : m=47 := by omega
      subst m; subst k; omega
    · have hm : m=48 := by omega
      subst m; subst k
      have r4 : r=4 := by omega
      omega
    · clear incidence
      have zeros : V=0 ∧ n20=0 ∧ n22=0 ∧ delta=0 ∧ u+c≤1 := by omega
      have uz : u=0 := by
        have cases : u=0 ∨ u=1 := by omega
        rcases cases with h0|h1
        · exact h0
        · have ds : d=2 ∨ d=3 := by omega
          rcases ds with hd2|hd3 <;> omega
      have dr : d=1 ∧ r=2 := by omega
      have cz : c=0 := by
        have cases : c=0 ∨ (c=1 ∧ k=50) := by omega
        rcases cases with h0|h1
        · exact h0
        · have mf : M≥7 ∧ F≤25 := by omega
          omega
      have FF : F=25 ∧ N=21 := by omega
      have kk : k=50 ∨ k=53 := by omega
      omega

-- Saturation of the mixed profiles: all long lines charged primarily,
-- all secondary failures charged to the only deficient group.
theorem charge_saturation (F N P S Q m : Int)
    (hF : F=25) (hN : N≤21) (split : F=P+S) (hp : P≤N) (hs : S≤4)
    (hQ : Q≥6*m-2) (cap : F≤12*m-2*Q+N) :
    N=21 ∧ P=21 ∧ S=4 ∧ Q=6*m-2 := by omega

theorem two_triples_same_side (s tSide : Int)
    (hs : s=4) (ht : tSide≤2) (capacity : s≤3*tSide) : tSide=2 := by omega

theorem odd_mixed_excluded (k doubles : Int)
    (hk : k=53) (rows : k=2*doubles) : False := by omega

theorem directional_mixed50 (P_X P_Y dX dY : Int)
    (total : P_X+P_Y=21) (dx : dX=4) (dy : dY=12)
    (capX : 2*P_X≤2*dY) (capY : P_Y≤2*dX) : False := by omega

-- The Dvorak--Sereni--Volec nail averaging gives 8/21 at degree <=2,
-- and 5/14 at every B vertex. For P>=8 both weighted marginals >=P/3.
theorem weighted_marginals (P : Int) (hp : P≥8) :
    16*(P-1)≥14*P ∧ 15*P≥14*P := by omega

theorem universal_score (P n p u t T r scoreR score : Int)
    (hp : P≥8) (hu : u≤6*p) (partition : n=u+6*t+3*T+r)
    (hR : 3*scoreR≥P*r) (hscore : score≥2*P*p+2*P*t+P*T+scoreR) :
    3*score≥P*n := by
  have h : 0≤6*p-u := by omega
  have mul := Int.mul_nonneg (show 0≤P by omega) h
  have eq : P*n = P*u + 6*(P*t) + 3*(P*T) + P*r := by
    rw [partition]
    simp [Int.mul_add, Int.mul_left_comm]
  have up : P*u ≤ 6*(P*p) := by
    rw [Int.mul_sub, Int.mul_left_comm P 6 p] at mul
    omega
  have hs : score≥2*(P*p)+2*(P*t)+P*T+scoreR := by
    simpa [Int.mul_assoc] using hscore
  omega

theorem fractional_score12 (a b s : Int) (_ha : a≥0) (hb : b≥0)
    (weighted : 21*s≥88*a+90*b) :
    21*(s-4*(a+b))≥4*(a+b) := by omega

theorem rounding_one (r s : Int) (_hr : 0≤r) (modr : r%3=1)
    (weighted : 21*(s-4*r)≥4*r) (color : s≥11*((r+2)/3)) :
    s≥4*r+3 := by omega

theorem score_one (n p u t T r scoreR score : Int)
    (hn : n%3=1) (hr : r≥0) (hu : u≤6*p) (partition : n=u+6*t+3*T+r)
    (hR : 21*(scoreR-4*r)≥4*r) (hc : scoreR≥11*((r+2)/3))
    (hscore : score≥24*p+24*t+12*T+scoreR) : score≥4*n+3 := by
  by_cases he : u=6*p
  · have modr : r%3=1 := by omega
    have hs := rounding_one r scoreR hr modr hR hc
    omega
  · omega

theorem double21 (k c F n score : Int)
    (hk : k≥52) (even : k%2=0) (hc : c≥0) (hF : F≤21)
    (hn : n=k-2*c-F) (lower : score≥4*n)
    (budget : score≤2*k+22-12*c) :
    k=52 ∧ c=0 ∧ F=21 ∧ n=31 := by omega

theorem double21_final (score : Int) (lower : score≥4*31+3)
    (upper : score≤2*52+22) : False := by omega

#print axioms mixed21
#print axioms charge_saturation
#print axioms two_triples_same_side
#print axioms odd_mixed_excluded
#print axioms directional_mixed50
#print axioms weighted_marginals
#print axioms universal_score
#print axioms fractional_score12
#print axioms rounding_one
#print axioms score_one
#print axioms double21
#print axioms double21_final
end CapThirteenTwentyOne44
