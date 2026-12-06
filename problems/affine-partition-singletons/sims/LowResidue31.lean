import Std
namespace LowResidue31

theorem range (m q : Int) (hm : 5 ≤ m) (hq : m*m-m-1 ≤ q) :
    4*m-1 ≤ q ∧ (m-1)*(m-1) < q ∧ m < q := by
  have h := Int.mul_nonneg (show 0 ≤ m by omega) (show 0 ≤ m-5 by omega)
  simp only [Int.mul_sub] at h
  have hh : (m-1)*(m-1)=m*m-2*m+1 := by grind
  omega

theorem partner (m q s d : Int) (hm : 5 ≤ m) (hq : m*m-m-1 ≤ q)
    (hs : 1 ≤ s) (hsm : s ≤ m-2) (hd : d ≤ m-1) :
    s*q ≤ 2*(s*(q-m)-d)-s*(s-1) := by
  have h := (range m q hm hq).1
  have h1 := Int.mul_nonneg (show 0 ≤ s-1 by omega) (show 0 ≤ q-2*m-s by omega)
  have he : s*(q-2*m-s+1)-(q-2*m)=(s-1)*(q-2*m-s) := by
    grind
  have h2 : 2*d ≤ q-2*m := by omega
  calc
    s*q ≤ s*q+s*(q-2*m-s+1)-2*d := by omega
    _ = _ := by grind

theorem defect (m q l n B : Int) (hm : 5 ≤ m) (hq : m*m-m-1 ≤ q)
    (_hl : 1 ≤ l) (hln : l+n=m) (hn : 1 ≤ n) (hB : B ≤ l*(m-1)) :
    B+n+1 < q := by
  have h1 := Int.mul_le_mul_of_nonneg_right (show l≤m-1 by omega) (show 0≤m-2 by omega)
  have h2 : l*(m-1)+n+1=l*(m-2)+m+1 := by grind
  have h3 : (m-1)*(m-2)+m+1=m*m-2*m+3 := by grind
  omega

theorem pairRatio (m q : Int) (hm : 5 ≤ m) (hq : m*m-m-1 ≤ q) :
    m*(m*q-1)<(q-1)*(m*m+2) := by
  have h1 := Int.mul_nonneg (show 0≤m by omega) (show 0≤m-5 by omega)
  have h2 : m*(m*q-1)=(m*m)*q-m := by grind
  have h3 : (q-1)*(m*m+2)=(m*m)*q+2*q-m*m-2 := by grind
  simp only [Int.mul_sub] at h1
  omega

theorem squareGap (m q : Int) (hm : 5 ≤ m) (hq : m*m-m-1 ≤ q) :
    (2*m-1)*(m*m+2)<q*q := by
  let a := m-5
  have ha : 0≤a := by dsimp [a]; omega
  have h1 := Int.mul_nonneg ha ha
  have h2 := Int.mul_nonneg h1 ha
  have h3 := Int.mul_nonneg h2 ha
  have hid : (m-1)*(m-1)*((m-1)*(m-1))-(2*m-1)*(m*m+2) =
       a*a*a*a+14*(a*a*a)+67*(a*a)+112*a+13 := by dsimp [a]; grind
  have hs : (m-1)*(m-1)<q := (range m q hm hq).2.1
  have hp := Int.mul_nonneg (show 0≤m-1 by omega) (show 0≤m-1 by omega)
  have h4 := Int.mul_le_mul_of_nonneg_left (show (m-1)*(m-1)≤q by omega) hp
  have h5 := Int.mul_le_mul_of_nonneg_right (show (m-1)*(m-1)≤q by omega) (show 0≤q by omega)
  omega

theorem nOneGap (q B : Int) (hq : 5 ≤ q) (hB : 0≤B) (hb : B<q) :
    (q+B)*(q+B-1) < 4*q*(q-1) ∧ 4*(q+1)<q*q := by
  have h1 := Int.mul_le_mul_of_nonneg_left (show q+B-1≤2*q-2 by omega) (show 0≤q+B by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right (show q+B≤2*q-1 by omega) (show 0≤2*q-2 by omega)
  have h3 : (2*q-1)*(2*q-2)=4*q*(q-1)-2*(q-1) := by grind
  have h4 := Int.mul_nonneg (show 0≤q-5 by omega) (show 0≤q+1 by omega)
  have h5 : (q-5)*(q+1)=q*q-4*q-5 := by grind
  omega

theorem eZero (m q e : Int) (hm : 5≤m) (hq : m*m-m-1≤q) (he : 0≤e)
    (h : (q-m+3)*(m*(q+1)+q*e)≤m*q*q-m*m) : e=0 := by
  have hqr : m<q := (range m q hm hq).2.2
  by_cases he1 : 1≤e
  · exfalso
    have h1 := Int.mul_le_mul_of_nonneg_left (show 1≤e by omega) (show 0≤q by omega)
    simp only [Int.mul_one] at h1
    have h2 := Int.mul_le_mul_of_nonneg_left (show m*(q+1)+q≤m*(q+1)+q*e by omega)
        (show 0≤q-m+3 by omega)
    have h3 : (q-m+3)*(m*(q+1)+q)-(m*q*q-m*m) =
         q*(q-m*m+3*m+3)+3*m := by grind
    have h4 := Int.mul_nonneg (show 0≤q by omega) (show 0≤q-m*m+3*m+3 by omega)
    omega
  · omega

theorem unitRich (m q : Int) (hm : 0<m) (hq : m<q) :
    m*q*q-m*m < (2*q-m)*(m*(q+1)) := by
  have h1 : (2*q-m)*(m*(q+1))-(m*q*q-m*m)=m*q*(q+2-m) := by grind
  have h2 := Int.mul_pos (Int.mul_pos hm (show 0<q by omega)) (show 0<q+2-m by omega)
  omega

theorem localPairs (m q r l : Int) (hm : 5≤m) (hq : m*m-m-1≤q)
    (hr : 3≤r) (hrm : r≤m) (hl : l≤m-r) :
    l*(m-1)*(q+r)+(q+1-l)*m*r < (q+r)*(q+r-1) := by
  have hqr : m<q := (range m q hm hq).2.2
  have h1 := Int.mul_nonneg (show 0≤m-2 by omega) (show 0≤q by omega)
  have hc : 0≤(m-1)*q-r := by simp only [Int.sub_mul, Int.one_mul] at h1 ⊢; omega
  have h2 := Int.mul_le_mul_of_nonneg_right hl hc
  have h3 : l*(m-1)*(q+r)+(q+1-l)*m*r =
       l*((m-1)*q-r)+(q+1)*m*r := by grind
  have h4 : (q+r)*(q+r-1)-
      ((m-r)*((m-1)*q-r)+(q+1)*m*r) =
      q*(q-m*m+m+r-1)-r := by grind
  have h5 := Int.mul_le_mul_of_nonneg_left (show 1≤q-m*m+m+r-1 by omega) (show 0≤q by omega)
  simp only [Int.mul_one] at h5
  omega

#print axioms range
#print axioms partner
#print axioms defect
#print axioms pairRatio
#print axioms squareGap
#print axioms nOneGap
#print axioms eZero
#print axioms unitRich
#print axioms localPairs
end LowResidue31
