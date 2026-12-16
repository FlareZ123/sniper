import Std
namespace BiroNdegree49

theorem gap_two (t p a : Int) (_ht : t>0)
    (hp : p=t+1 ∨ p=2*t+1 ∨ p≥3*t+1) (ha : 2*t+2<a) (hb : a<3*t) : a%p≠0 := by
  rcases hp with hp | hp | hp
  · have h1 : 0<a-2*p := by omega
    have h2 : a-2*p<p := by omega
    have hr : (a-2*p)%p=a%p := by
      rw [show a-2*p=a+p*(-2) by omega]
      simp
    rw [Int.emod_eq_of_lt (by omega : 0≤a-2*p) h2] at hr
    omega
  · have h1 : 0<a-p := by omega
    have h2 : a-p<p := by omega
    have hr : (a-p)%p=a%p := by simp
    rw [Int.emod_eq_of_lt (by omega : 0≤a-p) h2] at hr
    omega
  · rw [Int.emod_eq_of_lt (by omega : 0≤a) (by omega : a<p)]
    omega

theorem dw_nonresonant (e w k t h dw p g : Int)
    (hw : 0≤w) (he : e>11*w+14)
    (hklo : e-w≤k) (hkhi : 2*k≤2*e+w)
    (ht : t=9*e-4*w) (hh : h=2*e-w)
    (hdw : 2*dw=5*k-4*e+w)
    (hg : 1≤g) (hp : p=g*t+1) :
    dw>w+2 ∧ (dw+9*h)%p≠0 := by
  have hlow : dw>w+2 := by omega
  have hupper : dw<e-w := by omega
  have hvalLo : 2*t+2<dw+9*h := by omega
  have hvalHi : dw+9*h<3*t := by omega
  have htpos : t>0 := by omega
  have hpcases : p=t+1 ∨ p=2*t+1 ∨ p≥3*t+1 := by
    by_cases h1 : g=1
    · left
      subst g
      simpa using hp
    · by_cases h2 : g=2
      · right
        left
        subst g
        simpa using hp
      · right
        right
        have hg3 : g≥3 := by omega
        have hmul : 3*t≤g*t := Int.mul_le_mul_of_nonneg_right hg3 (by omega)
        omega
  exact ⟨hlow, gap_two t p (dw+9*h) htpos hpcases hvalLo hvalHi⟩

#print axioms dw_nonresonant
end BiroNdegree49
