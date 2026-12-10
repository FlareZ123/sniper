import Std

namespace CofactorRankTwo5

def original (p u m l : Int) : Int :=
  u*(u-1)*(m-1)*(m-2)-(p-1)*l*((p+2*u)*m-4*u-2*p*l)

def centered (p u m w : Int) : Int :=
  2*(p-1)*w^2-(p-1)*(p+2*u)*m*w+p*u*(u-1)*m^2+
    (p+2)*u*(p-u)*m-2*u*(p-u)

theorem centered_identity (p u m l : Int) :
    p*original p u m l=centered p u m (p*l+u) := by
  grind [original,centered]

theorem complement_identity (p u m l : Int) :
    original p (p-u) m (m-l-1)=original p u m l := by
  grind [original]

theorem complement_digit (p u m l j d : Int) (hm : m=d*p)
    (h : 2*l=u-1+j*p) : 2*(m-l-1)=(p-u)-1+(2*d-j-1)*p := by
  grind

def cc (a b p : Int) : Int := b*(a*p+b)
def aa (a b p : Int) : Int := (3*a+b)*p+2*b
def ff (a b p m t : Int) : Int :=
  2*t^2-2*cc a b p+m*((p+2)*cc a b p-aa a b p*t)+p*a*(a*p+b)*m^2

theorem affine_identity (a b q m w : Int) :
    (a+b)^2 * centered ((a+b)*q+1) (a*q+1) m w =
      ((a+b)*q) * ff a b ((a+b)*q+1) m ((a+b)*w) := by
  simp only [centered,ff,aa,cc]
  grind

def D (a b d j : Int) : Int := (a+b)*j-a*(d-1)
def K0 (a b d j : Int) : Int := a^2+4*b*D a b d j
def K1 (a b d j : Int) : Int := 2*(a-b*d)*D a b d j+a*(b-a)*d
def K2 (a b d j : Int) : Int := (D a b d j)^2-(a+b)*d*D a b d j-a*b*d^2

def Q (a b d j p : Int) : Int := K2 a b d j*p^2+K1 a b d j*p+K0 a b d j

def twiceT (a b p j : Int) : Int := ((a+b)*j+a)*p^2+a*p+2*b

theorem twiceT_identity (a b q p u l j : Int) (hp : p=(a+b)*q+1)
    (hu : u=a*q+1) (hj : 2*l=u-1+j*p) :
    2*((a+b)*(p*l+u))=twiceT a b p j := by
  grind [twiceT]

theorem quadratic_identity (a b p d j t : Int) (ht : 2*t=twiceT a b p j) :
    2*ff a b p (d*p) t=p^2*Q a b d j p := by
  have h : 2*ff a b p (d*p) t=(2*t)^2-4*cc a b p+2*(d*p)*(p+2)*cc a b p-
      (d*p)*aa a b p*(2*t)+2*p*a*(a*p+b)*(d*p)^2 := by grind [ff]
  rw [h,ht]
  simp only [twiceT,cc,aa,Q,K0,K1,K2,D]
  grind

theorem scalar_to_quadratic (a b q p d u l j : Int)
    (hp : p=(a+b)*q+1) (hu : u=a*q+1) (hP : 1<p)
    (hj : 2*l=u-1+j*p) (hs : original p u (d*p) l=0) : Q a b d j p=0 := by
  have hc : centered p u (d*p) (p*l+u)=0 := by rw [← centered_identity,hs]; simp
  have ha := affine_identity a b q (d*p) (p*l+u)
  rw [← hp, ← hu, hc] at ha
  have hq : (a+b)*q=p-1 := by omega
  rw [hq] at ha
  have hf : ff a b p (d*p) ((a+b)*(p*l+u))=0 := by
    have hz : (p-1)*ff a b p (d*p) ((a+b)*(p*l+u))=0 := by omega
    exact (Int.mul_eq_zero.mp hz).resolve_left (by omega)
  have he := quadratic_identity a b p d j ((a+b)*(p*l+u)) (twiceT_identity a b q p u l j hp hu hj)
  rw [hf] at he
  have hz : p^2*Q a b d j p=0 := by omega
  have hp2 : p^2≠0 := by
    rw [Int.pow_succ,Int.pow_one]
    exact Int.mul_ne_zero (by omega) (by omega)
  exact (Int.mul_eq_zero.mp hz).resolve_left hp2

theorem constant_divides (a b d j p : Int) (h : Q a b d j p=0) : p ∣ K0 a b d j := by
  refine ⟨-(K2 a b d j*p+K1 a b d j),?_⟩
  grind [Q]

theorem second_divides (a b d j p : Int) (hp : p≠0) (h : Q a b d j p=0)
    (h0 : K0 a b d j=0) : p ∣ K1 a b d j := by
  have hz : p*(K2 a b d j*p+K1 a b d j)=0 := by grind [Q]
  have hz' := (Int.mul_eq_zero.mp hz).resolve_left hp
  refine ⟨-K2 a b d j,?_⟩
  grind

theorem zero_constant_bdiv (a b d j : Int) (h : K0 a b d j=0) : b ∣ a^2 := by
  refine ⟨-4*D a b d j,?_⟩
  grind [K0]

theorem zero_constant_id1 (a d j : Int) (h : K0 a 1 d j=0) :
    2*K1 a 1 d j= -a*(a^2+d*(a-2)) := by
  grind [K0,K1,D]

theorem zero_constant_id2 (a d j : Int) (h : K0 a 1 d j=0) :
    16*K2 a 1 d j=a*(a^3+4*a^2*d+4*a*d-16*d^2) := by
  have hD : 4*D a 1 d j= -a^2 := by grind [K0]
  grind [K2]

theorem zero_constant_even (a d j : Int) (h : K0 a 1 d j=0) : a%2=0 := by
  have hh : (a*a)%4=0 := by
    have hD : a*a= -4*D a 1 d j := by grind [K0]
    rw [hD]; omega
  by_cases hn : a%2=0
  · exact hn
  · have hz : a%4=1 ∨ a%4=3 := by omega
    rw [Int.mul_emod] at hh
    rcases hz with hh'|hh' <;> rw [hh'] at hh <;> omega

theorem zero_constant_small_margin (a d : Int) (ha : 2≤a) (had : a≤d-1) (hd : 3≤d) :
    0<a^2+d*(a-2) ∧ a^2+d*(a-2)<2*d^2 := by
  have h1 : 0≤d*(a-2) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0<a*a := Int.mul_pos (by omega) (by omega)
  have h3 : 0<(d-a)*(d+a) := Int.mul_pos (by omega) (by omega)
  have h4 : 0<d*(d-a+2) := Int.mul_pos (by omega) (by omega)
  grind

theorem zero_constant_large_margin (a d : Int) (ha : 4≤a) (hd : 3≤d) (had : d≤a) :
    a^3≤a^3+4*a^2*d+4*a*d-16*d^2 ∧
    8*(a^2+d*(a-2))≤16*a^2 := by
  have h1 : 0≤a*(a-4) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0≤4*(a-d) := by omega
  have h3 : 0≤d*(a^2-4*d) := by
    apply Int.mul_nonneg (by omega)
    grind
  have h4 : 0≤a*d := Int.mul_nonneg (by omega) (by omega)
  have h5 : 0≤(a-d)*(a-2) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem positive_bracket (p u m l : Int) (hp : 1<p) (hu : 1<u)
    (hm : 2<m) (hl : 0<l) (h : original p u m l=0) :
    0<(p+2*u)*m-4*u-2*p*l := by
  have h1 : 0<u*(u-1)*(m-1)*(m-2) :=
    Int.mul_pos (Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)) (by omega)
  have h2 : 0<(p-1)*l := Int.mul_pos (by omega) hl
  by_cases hn : 0<(p+2*u)*m-4*u-2*p*l
  · exact hn
  · have h3 : (p-1)*l*((p+2*u)*m-4*u-2*p*l)≤0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)
    simp only [original] at h
    omega

theorem digit_upper_identity (a b p d j u l : Int) (hu : (a+b)*u=a*p+b)
    (hj : 2*l=u-1+j*p) :
    (a+b)*((p+2*u)*(d*p)-4*u-2*p*l)=
      p^2*(d*(a+b+a)-D a b d j)+p*(2*d*b-3*a)-4*b := by
  grind [D]

theorem K0_upper_identity (a b d j p : Int) :
    p^2*(4*d*(a+b)^2-K0 a b d j)+8*d*b^2*p =
      4*b*(p^2*(d*(a+b+a)-D a b d j)+p*(2*d*b-3*a)-4*b)+
      (4*d-1)*a^2*p^2+12*a*b*p+16*b^2 := by
  grind [K0,D]

#print axioms centered_identity
#print axioms complement_identity
#print axioms complement_digit
#print axioms affine_identity
#print axioms twiceT_identity
#print axioms quadratic_identity
#print axioms scalar_to_quadratic
#print axioms constant_divides
#print axioms second_divides
#print axioms zero_constant_bdiv
#print axioms zero_constant_id1
#print axioms zero_constant_id2
#print axioms zero_constant_even
#print axioms zero_constant_small_margin
#print axioms zero_constant_large_margin
#print axioms positive_bracket
#print axioms digit_upper_identity
#print axioms K0_upper_identity
end CofactorRankTwo5
