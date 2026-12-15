import Lean

/-! Core exact arithmetic for the mixed-sign saturation family.
The prime sieve, lattice count and asymptotic theorem are not asserted in Lean. -/
namespace TwoRayGap51

def Y (y1 y2 : Int) := y1+y2
def Z (x1 x2 x3 : Int) := x1+x3-x2
def Snum (x1 x2 x3 y1 y2 : Int) := x2*Y y1 y2 + Z x1 x2 x3*y1
def Tnum (x1 _x2 _x3 y1 y2 : Int) := x1*Y y1 y2

def minor (a b c d : Int) := a*d-b*c

-- The actual mixed-sign columns. All conclusions are literal identities of
-- the 2-by-5 integer row matrix, not a separately assumed parameter model.
theorem row_totals (s t x1 x2 x3 y1 y2 u : Int) :
    (s-x2)+(-s+x1+x3)+(-x1)+x2+(-x3)=0 ∧
    (-y1)+(-y2)+t+(-u)+(-t+y1+y2+u)=0 := by omega

theorem mixed_weight (s t x1 x2 x3 y1 y2 u : Int)
    (hx1 : 0≤x1) (hx2 : 0≤x2) (hx3 : 0≤x3)
    (hy1 : 0≤y1) (hy2 : 0≤y2) (hu : 0≤u)
    (hs : x2≤s) (hs' : x1+x3≤s) (ht : 0≤t) (ht' : y1+y2+u≤t) :
    max (s-x2) 0 + max (-s+x1+x3) 0 + max (-x1) 0 + max x2 0 + max (-x3) 0=s ∧
    max (-y1) 0+max (-y2) 0+max t 0+max (-u) 0+max (-t+y1+y2+u) 0=t := by
  have h1 : 0≤s-x2 := by omega
  have h2 : -s+x1+x3≤0 := by omega
  have h3 : -x1≤0 := by omega
  have h4 : -x3≤0 := by omega
  have h5 : -y1≤0 := by omega
  have h6 : -y2≤0 := by omega
  have h7 : -u≤0 := by omega
  have h8 : -t+y1+y2+u≤0 := by omega
  rw [Int.max_eq_left h1]
  simp [Int.max_eq_left, Int.max_eq_right,h2,h3,hx2,h4,h5,h6,ht,h7,h8] <;> omega

-- If all ordinary column minors vanish mod p, the three summed-column
-- minors vanish. Their exact target equations follow without field division.
theorem rank_targets (p s t x1 x2 x3 y1 y2 u : Int)
    (h12 : p ∣ minor (s-x2) (-y1) (-s+x1+x3) (-y2))
    (h13 : p ∣ minor (s-x2) (-y1) (-x1) t)
    (h23 : p ∣ minor (-s+x1+x3) (-y2) (-x1) t)
    (h14 : p ∣ minor (s-x2) (-y1) x2 (-u))
    (h24 : p ∣ minor (-s+x1+x3) (-y2) x2 (-u)) :
    (p ∣ s*Y y1 y2-Snum x1 x2 x3 y1 y2) ∧
    (p ∣ t*Z x1 x2 x3-Tnum x1 x2 x3 y1 y2) ∧
    (p ∣ Z x1 x2 x3*u-x2*Y y1 y2) := by
  have hS : s*Y y1 y2-Snum x1 x2 x3 y1 y2 = -minor (s-x2) (-y1) (-s+x1+x3) (-y2) := by
    simp only [Y,Z,Snum,minor]; grind
  have hT : t*Z x1 x2 x3-Tnum x1 x2 x3 y1 y2 = minor (s-x2) (-y1) (-x1) t + minor (-s+x1+x3) (-y2) (-x1) t := by
    simp only [Y,Z,Tnum,minor]; grind
  have hU : Z x1 x2 x3*u-x2*Y y1 y2 = -(minor (s-x2) (-y1) x2 (-u)+minor (-s+x1+x3) (-y2) x2 (-u)) := by
    simp only [Y,Z,minor]; grind
  rw [hS,hT,hU]
  exact ⟨Int.dvd_neg.mpr h12,Int.dvd_add h13 h23,Int.dvd_neg.mpr (Int.dvd_add h14 h24)⟩

-- Two bounded rational numbers cannot have the same reduction modulo a
-- larger integer unless they are equal (cross-product formulation).
theorem rational_target_unique (p r n1 n2 d1 d2 : Int)
    (hp : 0<p) (hb1 : -(p) < n1*d2-n2*d1) (hb2 : n1*d2-n2*d1 < p)
    (h1 : p ∣ r*d1-n1) (h2 : p ∣ r*d2-n2) : n1*d2=n2*d1 := by
  obtain ⟨a,ha⟩ := h1
  obtain ⟨b,hb⟩ := h2
  have he : n1*d2-n2*d1=p*(b*d1-a*d2) := by grind
  have hzero : b*d1-a*d2=0 := by
    by_cases hn : b*d1-a*d2=0
    · exact hn
    exfalso
    have H : b*d1-a*d2≤-1 ∨ 1≤b*d1-a*d2 := by omega
    rcases H with H|H
    · have h := Int.mul_le_mul_of_nonneg_left H (Int.le_of_lt hp)
      simp at h
      omega
    · have h := Int.mul_le_mul_of_nonneg_left H (Int.le_of_lt hp)
      simp at h
      omega
  rw [hzero,Int.mul_zero] at he
  omega

theorem cubic_cutoff (g p n1 n2 d1 d2 : Int)
    (hg : 0<g) (hp : 4*g*g*g<p)
    (hn1 : 0≤n1) (hn2 : 0≤n2) (hb1 : n1≤2*g*g) (hb2 : n2≤2*g*g)
    (hd1 : 0≤d1) (hd2 : 0≤d2) (hb3 : d1≤g) (hb4 : d2≤g) :
    -p<n1*d2-n2*d1 ∧ n1*d2-n2*d1<p := by
  have h1 := Int.mul_le_mul_of_nonneg_right hb1 hd2
  have h2 := Int.mul_le_mul_of_nonneg_right hb2 hd1
  have hg2 : 0≤2*g*g := Int.mul_nonneg (by omega) (by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left hb4 hg2
  have h4 := Int.mul_le_mul_of_nonneg_left hb3 hg2
  have h5 := Int.mul_nonneg hn1 hd2
  have h6 := Int.mul_nonneg hn2 hd1
  have h7 : 4*g*g*g=2*(2*g*g*g) := by grind
  omega

-- In the bounded-gcd filter the denominators are controlled by the original
-- coprimality. The integer shift x2 does not change the first denominator.
theorem denominator_gcd (a b x1 x2 y1 : Nat) (hab : Nat.gcd a b=1) :
    Nat.gcd (x2*b+a*y1) b=Nat.gcd y1 b ∧
    Nat.gcd (x1*b) a=Nat.gcd x1 a := by
  have hba : Nat.gcd b a=1 := by rwa [Nat.gcd_comm]
  constructor
  · rw [Nat.gcd_mul_right_add_left, Nat.gcd_mul_right_left_of_gcd_eq_one hab]
  · exact Nat.gcd_mul_left_left_of_gcd_eq_one hba

-- If a/b is reduced, equality of S values forces a congruence in y1.
-- This is the last step removing the remaining free short parameter.
theorem fixed_profile_residue (a b x2 x2' y1 y1' : Nat)
    (hab : Nat.Coprime b a)
    (he : x2*b+a*y1=x2'*b+a*y1') : y1%b=y1'%b := by
  by_cases h : y1'≤y1
  · have hdiv : b ∣ a*(y1-y1') := by
      rw [Nat.mul_sub]
      have hh : a*y1-a*y1'=x2'*b-x2*b := by omega
      rw [hh,←Nat.sub_mul]
      exact Nat.dvd_mul_left b (x2'-x2)
    have hdiv' := hab.dvd_of_dvd_mul_left hdiv
    have he' : y1=y1'+(y1-y1') := by omega
    calc
      y1%b = (y1'+(y1-y1'))%b := congrArg (·%b) he'
      _ = y1'%b := by rw [Nat.add_mod,Nat.mod_eq_zero_of_dvd hdiv',Nat.add_zero,Nat.mod_mod]
  · have hdiv : b ∣ a*(y1'-y1) := by
      rw [Nat.mul_sub]
      have hh : a*y1'-a*y1=x2*b-x2'*b := by omega
      rw [hh,←Nat.sub_mul]
      exact Nat.dvd_mul_left b (x2-x2')
    have hdiv' := hab.dvd_of_dvd_mul_left hdiv
    have he' : y1'=y1+(y1'-y1) := by omega
    symm
    calc
      y1'%b = (y1+(y1'-y1))%b := congrArg (·%b) he'
      _ = y1%b := by rw [Nat.add_mod,Nat.mod_eq_zero_of_dvd hdiv',Nat.add_zero,Nat.mod_mod]

#print axioms row_totals
#print axioms mixed_weight
#print axioms rank_targets
#print axioms rational_target_unique
#print axioms cubic_cutoff
#print axioms denominator_gcd
#print axioms fixed_profile_residue
end TwoRayGap51
