import Std
namespace PairedGeneral14

def F (m : Int) : Int := 1+(m+1)*(m+1)/4
private theorem sq_nonneg (a : Int) : 0 <= a*a := by
  by_cases h : 0 <= a
  · exact Int.mul_nonneg h h
  · have h' : 0 <= -a := by omega
    have hp := Int.mul_nonneg h' h'
    grind

/-- Universal small-lift quadratic estimate, retaining extraction cost. -/
theorem small_cost (m a b h c : Int)
    (hm : 512 <= m) (ha : 0 <= a) (hb : 0 <= b)
    (hh0 : 0 <= h) (hh : h <= m) (ha2 : a*a <= 4*h)
    (hbcap : 40*b <= 11*m) (hc : m-a-b <= c) :
    (m-b)*(m-b)-8*m <= c*c+h*c := by
  have hm0 : 0 <= m := by omega
  have hab : 5*a <= m := by
    by_cases hn : 5*a <= m
    · exact hn
    · exfalso
      have hp := Int.mul_pos (show 0 < 5*a-m by omega) (show 0 < 5*a+m by omega)
      have he : (5*a-m)*(5*a+m)=25*(a*a)-m*m := by grind
      have hh2 := Int.mul_nonneg (show 0 <= m-100 by omega) hm0
      have he2 : (m-100)*m=m*m-100*m := by grind
      omega
  have hc2 : m <= 2*c := by omega
  have hs := Int.mul_nonneg (show 0 <= c-(m-b-a) by omega) (show 0 <= c+(m-b-a) by omega)
  have he : (c-(m-b-a))*(c+(m-b-a)) = c*c-(m-b-a)*(m-b-a) := by grind
  have hsq := sq_nonneg a
  have habp := Int.mul_nonneg hb ha
  have he2 : (m-b-a)*(m-b-a)=(m-b)*(m-b)-2*(m*a)+2*(b*a)+a*a := by grind
  have hc3 := Int.mul_nonneg (show 0 <= 2*c-m by omega) hh0
  have he3 : (2*c-m)*h=2*(h*c)-m*h := by grind
  have h8 : 4*a <= h+16 := by
    have hs8 := sq_nonneg (a-8)
    have he8 : (a-8)*(a-8)=a*a-16*a+64 := by grind
    omega
  have h8m := Int.mul_nonneg (show 0 <= h+16-4*a by omega) hm0
  have he8m : (h+16-4*a)*m=m*h+16*m-4*(m*a) := by grind
  omega

/-- Half-cap extraction threshold for rank two and balanced cyclic bins. -/
theorem half_cap (m a b h c : Int)
    (hm : 512 <= m) (ha : 0 <= a) (hb : 0 <= b)
    (hh0 : 0 <= h) (hh : h <= m) (ha2 : a*a <= 4*h)
    (hbcap : 40*b <= 11*m) (hc : m-a-b <= c) :
    m*m+8*m+20 < 2*(c*c+h*c) := by
  have hbase := small_cost m a b h c hm ha hb hh0 hh ha2 hbcap hc
  have hbb := Int.mul_nonneg (show 0 <= 40*(m-b)-29*m by omega) (show 0 <= 40*(m-b)+29*m by omega)
  have hebb : (40*(m-b)-29*m)*(40*(m-b)+29*m)=1600*((m-b)*(m-b))-841*(m*m) := by grind
  have hm512 := Int.mul_nonneg (show 0 <= m-512 by omega) (show 0 <= m by omega)
  have he512 : (m-512)*m=m*m-512*m := by grind
  omega

/-- The seven-eighths cap suffices for constant-size cyclic extractions. -/
theorem seven_eighths_cap (m a b h c : Int)
    (hm : 512 <= m) (ha : 0 <= a) (hb : 0 <= b)
    (hh0 : 0 <= h) (hh : h <= m) (ha2 : a*a <= 4*h)
    (hbcap : 32*b <= m) (hc : m-a-b <= c) :
    7*(m*m+2*m+5) < 8*(c*c+h*c) := by
  have hbcap' : 40*b <= 11*m := by omega
  have hbase := small_cost m a b h c hm ha hb hh0 hh ha2 hbcap' hc
  have hbb := Int.mul_nonneg (show 0 <= 32*(m-b)-31*m by omega) (show 0 <= 32*(m-b)+31*m by omega)
  have hebb : (32*(m-b)-31*m)*(32*(m-b)+31*m)=1024*((m-b)*(m-b))-961*(m*m) := by grind
  have hm512 := Int.mul_nonneg (show 0 <= m-512 by omega) (show 0 <= m by omega)
  have he512 : (m-512)*m=m*m-512*m := by grind
  omega

/-- Large lift arithmetic; q is the index, a origin occupancy. -/
theorem large_lift (m a b q c : Int)
    (hm : 512 <= m) (_ha : 0 <= a) (hb : 0 <= b)
    (hq : 2 <= q) (hqcap : 4*q < m+5)
    (horigin : q*((a+1)*(a+1)) < (m+2)*(m+2))
    (hbcap : 40*b <= 11*m) (hc : m-a-b <= c) : q < c+1 := by
  by_cases hn : q < c+1
  · exact hn
  · exfalso
    have hA := sq_nonneg (a+1)
    have hM : 0 <= m := by omega
    have hM2 := Int.mul_nonneg (show 0 <= m-512 by omega) hM
    have hM2e : (m-512)*m=m*m-512*m := by grind
    have heM : (m+2)*(m+2)=m*m+4*m+4 := by grind
    by_cases hq2 : q=2
    · have hx : 29*m <= 40*(a+1) := by omega
      have hprod := Int.mul_nonneg (show 0 <= 40*(a+1)-29*m by omega) (show 0 <= 40*(a+1)+29*m by omega)
      have he : (40*(a+1)-29*m)*(40*(a+1)+29*m) = 1600*((a+1)*(a+1))-841*(m*m) := by grind
      subst q
      omega
    · by_cases hqsmall : 10*q <= m
      · have h3 : 3 <= q := by omega
        have hx : 5*m+16 <= 8*(a+1) := by omega
        have hprod := Int.mul_nonneg (show 0 <= 8*(a+1)-(5*m+16) by omega) (show 0 <= 8*(a+1)+(5*m+16) by omega)
        have he : (8*(a+1)-(5*m+16))*(8*(a+1)+(5*m+16)) = 64*((a+1)*(a+1))-(25*(m*m)+160*m+256) := by grind
        have hh := Int.mul_le_mul_of_nonneg_right h3 hA
        omega
      · have h5 : 5 <= q := by omega
        have hx : 19*m <= 40*(a+1) := by omega
        have hprod := Int.mul_nonneg (show 0 <= 40*(a+1)-19*m by omega) (show 0 <= 40*(a+1)+19*m by omega)
        have he : (40*(a+1)-19*m)*(40*(a+1)+19*m) = 1600*((a+1)*(a+1))-361*(m*m) := by grind
        have hh := Int.mul_le_mul_of_nonneg_right h5 hA
        omega

/-- Exact floor-square bounds. -/
theorem F_bounds (m : Int) : m*m+2*m+4 <= 4*F m ∧ 4*F m <= m*m+2*m+5 := by
  have he : (m+1)*(m+1) = m*m+2*m+1 := by grind
  have hdiv : 4*((m+1)*(m+1)/4)+(m+1)*(m+1)%4=(m+1)*(m+1) := by omega
  let n := (m+1)/2
  have hr : m+1=2*n ∨ m+1=2*n+1 := by omega
  have hmod : (m+1)*(m+1)%4 <= 1 := by
    rcases hr with h | h
    · have hsq : (m+1)*(m+1)=4*(n*n) := by grind
      omega
    · have hsq : (m+1)*(m+1)=4*(n*n+n)+1 := by grind
      omega
  have hm0 : 0 <= (m+1)*(m+1)%4 := by omega
  unfold F
  omega

/-- A sharp zero-sum-free bound plus injective doubling pays the binary branch. -/
theorem binary_payment (m u k y U : Int) (hm : m=2*u+k)
    (hu : u*u/2+2 <= U) (hy : 2*U+F k-4 <= y) : F m <= 2*y+1 := by
  have hu' : u*u-1 <= 2*(u*u/2) := by omega
  have hF := (F_bounds k).1
  have hM := (F_bounds m).2
  have hs := sq_nonneg (k+1-2*u)
  have he : (k+1-2*u)*(k+1-2*u)=4*(u*u)+k*k+2*k+1-4*u*k-4*u := by grind
  have hm2 : m*m=4*(u*u)+4*u*k+k*k := by grind
  omega

/-- If all three e_i are odd, their square sum beats one quarter of their total square by at least 1. -/
theorem odd_triple (a b c : Int) (ha : a%2=1) (hb : b%2=1) (hc : c%2=1) :
    (a+b+c)*(a+b+c)/4+1 <= a*a+b*b+c*c := by
  have hs1 := sq_nonneg (a-b)
  have hs2 := sq_nonneg (a-c)
  have hs3 := sq_nonneg (b-c)
  have hs : 3*(a*a+b*b+c*c)-(a+b+c)*(a+b+c)=(a-b)*(a-b)+(a-c)*(a-c)+(b-c)*(b-c) := by grind
  have ha1 : 1 <= a*a := by
    by_cases h : 1 <= a
    · have hp := Int.mul_nonneg (show 0 <= a-1 by omega) (show 0 <= a+1 by omega)
      have he : (a-1)*(a+1)=a*a-1 := by grind
      omega
    · have hp := Int.mul_nonneg (show 0 <= -a-1 by omega) (show 0 <= -a+1 by omega)
      have he : (-a-1)*(-a+1)=a*a-1 := by grind
      omega
  have hb1 : 1 <= b*b := by
    by_cases h : 1 <= b
    · have hp := Int.mul_nonneg (show 0 <= b-1 by omega) (show 0 <= b+1 by omega)
      have he : (b-1)*(b+1)=b*b-1 := by grind
      omega
    · have hp := Int.mul_nonneg (show 0 <= -b-1 by omega) (show 0 <= -b+1 by omega)
      have he : (-b-1)*(-b+1)=b*b-1 := by grind
      omega
  have hc1 : 1 <= c*c := by
    by_cases h : 1 <= c
    · have hp := Int.mul_nonneg (show 0 <= c-1 by omega) (show 0 <= c+1 by omega)
      have he : (c-1)*(c+1)=c*c-1 := by grind
      omega
    · have hp := Int.mul_nonneg (show 0 <= -c-1 by omega) (show 0 <= -c+1 by omega)
      have he : (-c-1)*(-c+1)=c*c-1 := by grind
      omega
  omega

/-- Exact parity-aware three-square payment, including odd u and tiny differences. -/
theorem parity_payment (a b c eps : Int) (he : 0 <= eps) (he' : eps <= 1) :
    (a+b+c)*(a+b+c)/4 <= a*a+b*b+c*c+6-4*eps-a%2-b%2-c%2 := by
  have hs1 := sq_nonneg (a-b)
  have hs2 := sq_nonneg (a-c)
  have hs3 := sq_nonneg (b-c)
  have hsa := sq_nonneg a
  have hsb := sq_nonneg b
  have hsc := sq_nonneg c
  have hs : 3*(a*a+b*b+c*c)-(a+b+c)*(a+b+c)=(a-b)*(a-b)+(a-c)*(a-c)+(b-c)*(b-c) := by grind
  by_cases h : a%2=1 ∧ b%2=1 ∧ c%2=1
  · have h1 := odd_triple a b c h.1 h.2.1 h.2.2
    omega
  · have h2 : a%2+b%2+c%2 <= 2 := by omega
    omega

#print axioms small_cost
#print axioms half_cap
#print axioms seven_eighths_cap
#print axioms large_lift
#print axioms F_bounds
#print axioms binary_payment
#print axioms odd_triple
#print axioms parity_payment
end PairedGeneral14
