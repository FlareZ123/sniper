import Std

namespace GeodeticSpectral58

def V (t k : Int) : Int :=
  -(t-2)^2*k^2 + 4*(t^2-3*t+3)*k + t^4-2*t^3-3*t^2+8*t-8

def P (t k : Int) : Int :=
  (t^2-6*t+4)*k^2+(t^3-5*t^2+18*t-12)*k+2*t^3+2*t^2-12*t+8

theorem variance_bound_large (t k : Int) (ht : 5 ≤ t) (hk : 2*t+1 ≤ k) : V t k < 0 := by
  let a := t-5
  let b := k-2*t-1
  have ha : 0 ≤ a := by omega
  have hb : 0 ≤ b := by omega
  have h : V t k = -(3*a^4+4*a^3*b+42*a^3+a^2*b^2+42*a^2*b+204*a^2+6*a*b^2+140*a*b+382*a+9*b^2+146*b+185) := by
    dsimp [V,a,b]
    grind
  have h1 : 0 ≤ 3*a^4 := Int.mul_nonneg (by decide) (Int.pow_nonneg ha)
  have h2 : 0 ≤ 4*a^3*b := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg ha)) hb
  have h3 : 0 ≤ 42*a^3 := Int.mul_nonneg (by decide) (Int.pow_nonneg ha)
  have h4 : 0 ≤ a^2*b^2 := Int.mul_nonneg (Int.pow_nonneg ha) (Int.pow_nonneg hb)
  have h5 : 0 ≤ 42*a^2*b := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg ha)) hb
  have h6 : 0 ≤ 204*a^2 := Int.mul_nonneg (by decide) (Int.pow_nonneg ha)
  have h7 : 0 ≤ 6*a*b^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) ha) (Int.pow_nonneg hb)
  have h8 : 0 ≤ 140*a*b := Int.mul_nonneg (Int.mul_nonneg (by decide) ha) hb
  have h9 : 0 ≤ 382*a := Int.mul_nonneg (by decide) ha
  have h10 : 0 ≤ 9*b^2 := Int.mul_nonneg (by decide) (Int.pow_nonneg hb)
  have h11 : 0 ≤ 146*b := Int.mul_nonneg (by decide) hb
  omega

theorem variance_bound_four (k : Int) (hk : 10 ≤ k) : V 4 k < 0 := by
  let b := k-10
  have hb : 0 ≤ b := by omega
  have h : V 4 k = -(4*b^2+52*b+16) := by dsimp [V,b]; grind
  have h1 : 0 ≤ 4*b^2 := Int.mul_nonneg (by decide) (Int.pow_nonneg hb)
  have h2 : 0 ≤ 52*b := Int.mul_nonneg (by decide) hb
  omega

theorem variance_bound_three (k : Int) (hk : 14 ≤ k) : V 3 k < 0 := by
  let b := k-14
  have hb : 0 ≤ b := by omega
  have h : V 3 k = -(b^2+16*b+12) := by dsimp [V,b]; grind
  have h1 : 0 ≤ b^2 := Int.pow_nonneg hb
  have h2 : 0 ≤ 16*b := Int.mul_nonneg (by decide) hb
  omega

theorem two_level_large (t k : Int) (ht : 6 ≤ t) (hk : 0 ≤ k) : 0 < P t k := by
  let a := t-6
  have ha : 0 ≤ a := by omega
  have h : P t k = a^3*k+2*a^3+a^2*k^2+13*a^2*k+38*a^2+6*a*k^2+66*a*k+228*a+4*k^2+132*k+440 := by
    dsimp [P,a]
    grind
  have h1 : 0 ≤ a^3*k := Int.mul_nonneg (Int.pow_nonneg ha) hk
  have h2 : 0 ≤ 2*a^3 := Int.mul_nonneg (by decide) (Int.pow_nonneg ha)
  have h3 : 0 ≤ a^2*k^2 := Int.mul_nonneg (Int.pow_nonneg ha) (Int.pow_nonneg hk)
  have h4 : 0 ≤ 13*a^2*k := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg ha)) hk
  have h5 : 0 ≤ 38*a^2 := Int.mul_nonneg (by decide) (Int.pow_nonneg ha)
  have h6 : 0 ≤ 6*a*k^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) ha) (Int.pow_nonneg hk)
  have h7 : 0 ≤ 66*a*k := Int.mul_nonneg (Int.mul_nonneg (by decide) ha) hk
  have h8 : 0 ≤ 228*a := Int.mul_nonneg (by decide) ha
  have h9 : 0 ≤ 4*k^2 := Int.mul_nonneg (by decide) (Int.pow_nonneg hk)
  have h10 : 0 ≤ 132*k := Int.mul_nonneg (by decide) hk
  omega

theorem two_level_five (k : Int) (hk : 0 ≤ k) (hk' : k ≤ 10) : 0 < P 5 k := by
  have h : P 5 k = k*(78-k)+248 := by dsimp [P]; grind
  have h1 : 0 ≤ 78-k := by omega
  have h2 := Int.mul_nonneg hk h1
  omega

theorem two_level_four (k : Int) (hk : 0 ≤ k) (hk' : k ≤ 8) : 0 < P 4 k := by
  have h : P 4 k = 4*k*(11-k)+120 := by dsimp [P]; grind
  have h1 : 0 ≤ 11-k := by omega
  have h2 := Int.mul_nonneg (Int.mul_nonneg (by decide : 0 ≤ (4:Int)) hk) h1
  omega

-- K and h are substituted from K=k+t-1 and h=K*k+1-l.
theorem variance_identity (t k l : Int)
    (trace : 2*(t-1)*l = (k+t-1)*((t-2)*k+2)) :
    4*(t-1)^2*(((k+t-1)*k+1-l)*(k-1+l)-k^2*l)=k^2*V t k := by
  have h : 4*(t-1)^2*(((k+t-1)*k+1-l)*(k-1+l)-k^2*l)-k^2*V t k =
      (2*(t-1)*l-(k+t-1)*((t-2)*k+2))*(-k^2*t+2*k^2+k*t^2-3*k*t-2*l*t+2*l+2*t-2) := by
    dsimp [V]
    grind
  rw [trace] at h
  simp at h
  omega

theorem two_level_identity (t k l : Int)
    (trace : 2*(t-1)*l = (k+t-1)*((t-2)*k+2)) :
    4*(t-1)^2*((2*(k-t-1)+t)*k*l-(k-t-1)*(k-1)*((k+t-1)*k+1-l)-l*(k-1+l)) =
      k*(k-t-1)*P t k := by
  have h : 4*(t-1)^2*((2*(k-t-1)+t)*k*l-(k-t-1)*(k-1)*((k+t-1)*k+1-l)-l*(k-1+l))-k*(k-t-1)*P t k =
    (2*(t-1)*l-(k+t-1)*((t-2)*k+2))*(5*k^2*t-4*k^2-5*k*t^2-3*k*t+6*k-2*l*t+2*l+2*t^2-2) := by
    dsimp [P]
    grind
  rw [trace] at h
  simp at h
  omega

theorem t3_k6_impossible (a b : Int) (h : a+b=33)
    (m1 : 2*a+5*b=96) (m2 : 4*a+25*b=336) : False := by omega

theorem t3_k8_impossible (a b c : Int) (h : a+b+c=56)
    (m1 : a+4*b+7*c=200) (m2 : a+16*b+49*c=800) : False := by omega

theorem t3_k10_impossible (a b c d : Int) (ha : 0 ≤ a) (hd : 0 ≤ d)
    (h : a+b+c+d=85) (m1 : 3*b+6*c+9*d=360) (m2 : 9*b+36*c+81*d=1620) : False := by omega

theorem t3_k12_impossible (a b c d : Int) (h : a+b+c+d=120)
    (m1 : 2*a+5*b+8*c+11*d=588) (m2 : 4*a+25*b+64*c+121*d=2940) : False := by omega

theorem t4_k9_impossible (a b c : Int) (ha : 0 ≤ a)
    (h : a+b+c=69) (m1 : 4*b+8*c=360) (m2 : 16*b+64*c=1920) : False := by omega

#print axioms variance_identity
#print axioms two_level_identity
#print axioms t3_k6_impossible
#print axioms t3_k8_impossible
#print axioms t3_k10_impossible
#print axioms t3_k12_impossible
#print axioms t4_k9_impossible
#print axioms variance_bound_large
#print axioms variance_bound_four
#print axioms variance_bound_three
#print axioms two_level_large
#print axioms two_level_five
#print axioms two_level_four
end GeodeticSpectral58
