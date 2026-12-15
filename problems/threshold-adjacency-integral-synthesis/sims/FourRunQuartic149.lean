import Std

namespace FourRunQuartic149

def Square (a : Int) : Prop := ∃ z : Int, z^2=a

def QuadSplit (m b : Int) : Prop := ∃ r s : Int, r+s=m ∧ r*s=b

theorem square_mod_two (x : Int) : x*x%2=x%2 := by
  rw [Int.mul_emod]
  have h : x%2=0 ∨ x%2=1 := by omega
  rcases h with h | h <;> simp [h]

theorem quad_split_iff_square (m b : Int) : QuadSplit m b ↔ Square (m^2-4*b) := by
  constructor
  · rintro ⟨r,s,hs,hp⟩
    exact ⟨r-s, by grind⟩
  · rintro ⟨z,hz⟩
    have he : z%2=m%2 := by
      have hh : z*z%2=m*m%2 := by
        have heq : z*z=m*m-4*b := by grind
        rw [heq]
        omega
      simpa only [square_mod_two] using hh
    let r : Int := (m+z)/2
    let s : Int := (m-z)/2
    have hs : r+s=m := by dsimp [r,s]; omega
    have hd : r-s=z := by dsimp [r,s]; omega
    have hp : r*s=b := by grind
    exact ⟨r,s,hs,hp⟩

def Splits (T U V W : Int) : Prop := ∃ r s t u : Int,
  r+s+t+u=T ∧ r*s+r*t+r*u+s*t+s*u+t*u=U ∧
  r*s*t+r*s*u+r*t*u+s*t*u=V ∧ r*s*t*u=W

def PairCertificate (T U V W : Int) : Prop := ∃ m n b d : Int,
  m+n=T ∧ b+d+m*n=U ∧ m*d+n*b=V ∧ b*d=W ∧
  Square (m^2-4*b) ∧ Square (n^2-4*d)

theorem splits_iff_pair (T U V W : Int) : Splits T U V W ↔ PairCertificate T U V W := by
  constructor
  · rintro ⟨r,s,t,u,hT,hU,hV,hW⟩
    refine ⟨r+s,t+u,r*s,t*u,by grind,by grind,by grind,by grind,?_,?_⟩
    · exact (quad_split_iff_square _ _).mp ⟨r,s,rfl,rfl⟩
    · exact (quad_split_iff_square _ _).mp ⟨t,u,rfl,rfl⟩
  · rintro ⟨m,n,b,d,hT,hU,hV,hW,hb,hd⟩
    obtain ⟨r,s,hrs,hrp⟩ := (quad_split_iff_square _ _).mpr hb
    obtain ⟨t,u,htu,htp⟩ := (quad_split_iff_square _ _).mpr hd
    exact ⟨r,s,t,u,by grind,by grind,by grind,by grind⟩

def K (T U V : Int) : Int := T^3-4*T*U+8*V

theorem k_pair (m n b d : Int) :
  K (m+n) (b+d+m*n) (m*d+n*b) =
  (m-n)*((m+n)*(m-n)-4*(b-d)) := by
  unfold K
  grind

theorem k_roots (r s t u : Int) :
  K (r+s+t+u) (r*s+r*t+r*u+s*t+s*u+t*u) (r*s*t+r*s*u+r*t*u+s*t*u) =
  (r+s-t-u)*(r+t-s-u)*(r+u-s-t) := by
  unfold K
  grind

-- All equations used by the positive-divisor branch, with no division.
def NonzeroCertificate (T U V W : Int) : Prop := ∃ m n b d : Int,
  m+n=T ∧ m-n>0 ∧ b+d+m*n=U ∧
  (m-n) ∣ K T U V ∧ 4*(m-n)*(b-d)=T*(m-n)^2-K T U V ∧ b*d=W ∧
  Square (m^2-4*b) ∧ Square (n^2-4*d)

theorem nonzero_certificate_iff (T U V W : Int) (hk : K T U V ≠ 0) :
  Splits T U V W ↔ NonzeroCertificate T U V W := by
  constructor
  · intro hs
    obtain ⟨m,n,b,d,hT,hU,hV,hW,hb,hd⟩ := (splits_iff_pair _ _ _ _).mp hs
    have hk' : K T U V=(m-n)*(T*(m-n)-4*(b-d)) := by
      rw [← hT,← hU,← hV,k_pair]
    have hne : m≠n := by
      intro he
      apply hk
      rw [hk',he,Int.sub_self,Int.zero_mul]
    by_cases h : m>n
    · refine ⟨m,n,b,d,hT,by omega,hU,⟨T*(m-n)-4*(b-d),hk'⟩,by grind,hW,hb,hd⟩
    · have hks : K T U V=(n-m)*(T*(n-m)-4*(d-b)) := by grind
      refine ⟨n,m,d,b,by omega,by omega,by grind,⟨T*(n-m)-4*(d-b),hks⟩,by grind,by grind,hd,hb⟩
  · rintro ⟨m,n,b,d,hT,hh,hU,_,hK,hW,hb,hd⟩
    have hk' : K (m+n) (b+d+m*n) (m*d+n*b) = K T U V := by
      rw [k_pair,hT]
      grind
    rw [hT,hU] at hk'
    have hV : m*d+n*b=V := by unfold K at hk'; omega
    exact (splits_iff_pair _ _ _ _).mpr ⟨m,n,b,d,hT,hU,hV,hW,hb,hd⟩

-- The zero branch has two quadratics with equal root sum.
def ZeroCertificate (T U W : Int) : Prop := ∃ m b d : Int,
  2*m=T ∧ b+d+m^2=U ∧ b*d=W ∧
  Square (m^2-4*b) ∧ Square (m^2-4*d)

theorem zero_certificate_iff (T U V W : Int) (hk : K T U V=0) :
  Splits T U V W ↔ ZeroCertificate T U W := by
  constructor
  · rintro ⟨r,s,t,u,hT,hU,hV,hW⟩
    have hp : (r+s-t-u)*(r+t-s-u)*(r+u-s-t)=0 := by
      rw [← k_roots,hT,hU,hV,hk]
    rcases Int.mul_eq_zero.mp hp with h12 | h3
    · rcases Int.mul_eq_zero.mp h12 with h1 | h2
      · refine ⟨r+s,r*s,t*u,by omega,by grind,by grind,?_,?_⟩
        · exact (quad_split_iff_square _ _).mp ⟨r,s,rfl,rfl⟩
        · exact (quad_split_iff_square _ _).mp ⟨t,u,by omega,rfl⟩
      · refine ⟨r+t,r*t,s*u,by omega,by grind,by grind,?_,?_⟩
        · exact (quad_split_iff_square _ _).mp ⟨r,t,rfl,rfl⟩
        · exact (quad_split_iff_square _ _).mp ⟨s,u,by omega,rfl⟩
    · refine ⟨r+u,r*u,s*t,by omega,by grind,by grind,?_,?_⟩
      · exact (quad_split_iff_square _ _).mp ⟨r,u,rfl,rfl⟩
      · exact (quad_split_iff_square _ _).mp ⟨s,t,by omega,rfl⟩
  · rintro ⟨m,b,d,hT,hU,hW,hb,hd⟩
    have he : K (m+m) (b+d+m*m) (m*d+m*b)=0 := by
      rw [k_pair]
      simp
    have hT' : m+m=T := by omega
    have hU' : b+d+m*m=U := by grind
    rw [hT',hU'] at he
    have hV : m*d+m*b=V := by unfold K at he hk; omega
    exact (splits_iff_pair _ _ _ _).mpr ⟨m,m,b,d,hT',hU',hV,hW,hb,hd⟩

-- Cubic determinant and rank-one last-block extension.
def det3 (a b c d e f g h i : Int) : Int := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
def det4 (a b c d e f g h i j k l m n o p : Int) : Int :=
  a*det3 f g h j k l n o p-b*det3 e g h i k l m o p+
  c*det3 e f h i j l m n p-d*det3 e f g i j k m n o

theorem rank_one_last (x a b c d b11 b12 b13 b21 b22 b23 b31 b32 b33 : Int) :
  det4 (x-b11-a) (-b12-b) (-b13-c) (-d)
       (-b21-a) (x-b22-b) (-b23-c) (-d)
       (-b31-a) (-b32-b) (x-b33-c) (-d)
       (-a) (-b) (-c) (x-d)
   = x*det3 (x-b11-a) (-b12-b) (-b13-c)
             (-b21-a) (x-b22-b) (-b23-c)
             (-b31-a) (-b32-b) (x-b33-c)
     - d*det3 (x-b11) (-b12) (-b13) (-b21) (x-b22) (-b23) (-b31) (-b32) (x-b33) := by
  unfold det4 det3
  grind

theorem weighted_base (x a b c l : Int) :
    det3 (x-l*(a-1)) 0 (-l*c) 0 x (-l*c) (-l*a) (-l*b) (x-l*(c-1))
    = x^3-l*(a+c-2)*x^2-l^2*(a+b*c+c-1)*x+l^3*b*c*(a-1) := by
  unfold det3
  grind

theorem weighted_update (x a b c l : Int) :
    det3 (x-a-l*(a-1)) (-b) (-(1+l)*c) (-a) (x-b) (-(1+l)*c)
      (-(1+l)*a) (-(1+l)*b) (x-c-l*(c-1))
    = x^3-(a+b+c+l*(a+c-2))*x^2+
      l*(b*(a-2)-(l+1)*(a+b*c+c-1)-1)*x+b*l^2*(a-1)*((l+1)*c+1) := by
  unfold det3
  grind

theorem dq_base (x a b c h : Int) (hh : h=a+c-2) :
    det3 (x-a-h) 0 (-c) 0 (x-c) (-c) (-a) (-b) (x-b-c-h)
    = x^3-(a+b+2*c+2*h)*x^2+
      ((a+h)*(b+c+h)+c*(c+2*h))*x-2*c*h*(h+1) := by
  unfold det3
  grind

theorem dq_update (x a b c h : Int) :
    det3 (x-2*a-h) (-b) (-2*c) (-a) (x-b-c) (-2*c) (-2*a) (-2*b) (x-b-2*c-h)
    = x^3-(2*a+2*b+3*c+2*h)*x^2+
      ((2*a+h)*(b+c)-a*b+(2*a+h)*(b+2*c+h)-4*a*c+
         (b+c)*(b+2*c+h)-4*b*c)*x-
      ((2*a+h)*((b+c)*(b+2*c+h)-4*b*c)-a*b*(b-2*c+h)-4*a*c^2) := by
  unfold det3
  grind

theorem min_base (x a b c : Int) :
    det3 (x-a+1) b (-c) a (x-1+b) (-c) (-a) (-b) (x-c+1)
    = x^3-(a-b+c-1)*x^2+(-2*b*(a+c-1)-1)*x+
      b*(2*a-1)*(2*c-1)+(a+c-1) := by
  unfold det3
  grind

theorem min_update (x a b c : Int) :
    det3 (x-2*a+1) 0 (-2*c) 0 (x-1) (-2*c) (-2*a) (-2*b) (x-2*c+1)
    = x^3-(2*a+2*c-1)*x^2+(-4*b*c-1)*x+4*b*c*(2*a-1)+2*a+2*c-1 := by
  unfold det3
  grind

#print axioms square_mod_two
#print axioms quad_split_iff_square
#print axioms splits_iff_pair
#print axioms k_pair
#print axioms k_roots
#print axioms nonzero_certificate_iff
#print axioms zero_certificate_iff
#print axioms rank_one_last
#print axioms weighted_base
#print axioms weighted_update
#print axioms dq_base
#print axioms dq_update
#print axioms min_base
#print axioms min_update
end FourRunQuartic149
