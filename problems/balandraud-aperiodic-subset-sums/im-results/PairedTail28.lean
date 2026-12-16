import Std

/-! Independent all-integer scalar tail exclusion for the paired BGGH
lifts, with separate cutoffs 23 and 28. Group-theoretic hypotheses are
supplied by the paired proof. No Mathlib or native_decide. -/
namespace PairedTail28

def F (n : Int) : Int := 1 + (n+1)*(n+1)/4

theorem bounds (n : Int) :
    n*n+2*n+4 <= 4*F n /\ 4*F n <= n*n+2*n+5 := by
  unfold F
  let q := n / 2
  have he : n = 2*q \/ n = 2*q+1 := by dsimp [q]; omega
  rcases he with he | ho
  · have h : (n+1)*(n+1) = 4*(q*q+q)+1 := by grind
    have h' : n*n+2*n = 4*(q*q+q) := by grind
    omega
  · have h : (n+1)*(n+1) = 4*((q+1)*(q+1)) := by grind
    have h' : n*n+2*n = 4*((q+1)*(q+1))-1 := by grind
    omega

theorem sq (x : Int) : 0 <= x*x := by
  have p := Int.sq_nonneg x
  simpa [Int.pow_succ] using p

theorem scaledOrigin (m a q k : Int) (ha : 0 <= a)
    (hq : k <= q) (h : q*F a < F m) : k*F a < F m := by
  have fa := bounds a
  have aa := sq a
  have fp : 0 <= F a := by omega
  have p := Int.mul_nonneg (show 0 <= q-k by omega) fp
  have pe : (q-k)*F a = q*F a-k*F a := by grind
  omega

theorem originTwo (m a : Int) (hm : 0 <= m) (ha : 0 <= a)
    (h : 2*F a < F m) : 4*a < 3*m := by
  have fa := bounds a
  have fm := bounds m
  by_cases hn : 4*a < 3*m
  · exact hn
  have p := Int.mul_nonneg (show 0 <= 4*a-3*m by omega) (show 0 <= 4*a+3*m by omega)
  have pe : (4*a-3*m)*(4*a+3*m) = 16*(a*a)-9*(m*m) := by grind
  have mm := sq m
  omega

theorem originFour (m a : Int) (hm : 0 <= m) (ha : 0 <= a)
    (h : 4*F a < F m) : 2*a < m := by
  have fa := bounds a
  have fm := bounds m
  by_cases hn : 2*a < m
  · exact hn
  have p := Int.mul_nonneg (show 0 <= 2*a-m by omega) (show 0 <= 2*a+m by omega)
  have pe : (2*a-m)*(2*a+m) = 4*(a*a)-m*m := by grind
  omega

theorem originNine (m a : Int) (hm : 0 <= m) (ha : 0 <= a)
    (h : 9*F a < F m) : 3*a < m := by
  have fa := bounds a
  have fm := bounds m
  by_cases hn : 3*a < m
  · exact hn
  have p := Int.mul_nonneg (show 0 <= 3*a-m by omega) (show 0 <= 3*a+m by omega)
  have pe : (3*a-m)*(3*a+m) = 9*(a*a)-m*m := by grind
  omega

theorem Mcredit (m M : Int) (h : F (m-1) < M) : m*m+7 <= 4*M := by
  unfold F at h
  have e : (m-1+1)*(m-1+1)=m*m := by grind
  rw [e] at h
  have rem : m*m%4=0 \/ m*m%4=1 := by
    let k := m/2
    have parity : m=2*k \/ m=2*k+1 := by dsimp [k]; omega
    rcases parity with he|ho
    · have eq : m*m=4*(k*k) := by grind
      omega
    · have eq : m*m=4*(k*k+k)+1 := by grind
      omega
  omega

-- Origin credit needed for phase one. Only the seven a=0,...,6
-- cases use divisibility; larger a follows by a positive quadratic.
theorem firstOrigin (h a : Int) (ha : 0 <= a) (hh : 4 <= h)
    (h4 : h%4=0) (hfa : F a < h) (hcap : 4*a+12 <= 3*h) :
    a*a+22*a+45 <= 15*h := by
  have fa := bounds a
  by_cases hs : 7 <= a
  · have p := Int.mul_nonneg (show 0 <= a-7 by omega) (show 0 <= 11*a+19 by omega)
    have e : (a-7)*(11*a+19)=11*(a*a)-58*a-133 := by grind
    omega
  have cases : a=0 \/ a=1 \/ a=2 \/ a=3 \/ a=4 \/ a=5 \/ a=6 := by omega
  rcases cases with h0|h1|h2|h3|h5|h6|h7 <;> subst a <;> omega

-- Four-term extraction, continuous layer bound scaled by 24.
theorem phaseOne (m h q a c M N : Int)
    (hm : 23 <= m) (hh : 4 <= h) (h4 : h%4=0) (hq : 2 <= q) (ha : 0 <= a)
    (hfa : F a < h) (ho : q*F a < F m) (hcap : 4*a+12 <= 3*h)
    (hc : m-a-4 <= c) (hqc : c+2 <= q) (hM : F (m-1)<M)
    (hN : 12*M+12*h+4*(c*c)+6*(h*c) <= 24*N) : F m <= N := by
  have o2 := originTwo m a (by omega) ha (scaledOrigin m a q 2 ha hq ho)
  have q4 : 4 <= q := by omega
  have o4 := originFour m a (by omega) ha (scaledOrigin m a q 4 ha q4 ho)
  have c8 : 8 <= c := by omega
  have cred := firstOrigin h a ha hh h4 hfa hcap
  have p := Int.mul_nonneg (show 0 <= 3*h-4*a-12 by omega) (show 0 <= c-8 by omega)
  have pe : (3*h-4*a-12)*(c-8)=3*(h*c)-4*(a*c)-12*c-24*h+32*a+96 := by grind
  have s := Int.mul_nonneg (show 0 <= a+c-(m-4) by omega) (show 0 <= a+c+(m-4) by omega)
  have se : (a+c-(m-4))*(a+c+(m-4))=a*a+2*(a*c)+c*c-m*m+8*m-16 := by grind
  have t := Int.mul_nonneg (show 0 <= m-23 by omega) (show 0 <= m+3 by omega)
  have te : (m-23)*(m+3)=m*m-20*m-69 := by grind
  have mc := Mcredit m M hM
  have fm := bounds m
  omega

theorem vQuarter (m v : Int) (hm : 28 <= m) (_hv : 0 <= v)
    (hv2 : v*v <= 2*m-7) : 4*v <= m := by
  by_cases hn : 4*v <= m
  · exact hn
  have p := Int.mul_nonneg (show 0 <= 4*v-m by omega) (show 0 <= 4*v+m by omega)
  have pe : (4*v-m)*(4*v+m)=16*(v*v)-m*m := by grind
  have q := Int.mul_nonneg (show 0 <= m-28 by omega) (show 0 <= m-4 by omega)
  have qe : (m-28)*(m-4)=m*m-32*m+112 := by grind
  have d := Int.mul_pos (show 0 < 4*v-m by omega) (show 0 < 4*v+m by omega)
  omega

theorem secondOrigin (h a : Int) (ha : 7 <= a) (h4 : h%4=0)
    (hfa : F a < h) : 3*a-1 <= h := by
  have fa := bounds a
  by_cases hb : 9 <= a
  · have p := Int.mul_nonneg (show 0 <= a-9 by omega) (show 0 <= a-1 by omega)
    have pe : (a-9)*(a-1)=a*a-10*a+9 := by grind
    omega
  have cases : a=7 \/ a=8 := by omega
  rcases cases with he|he <;> subst a <;> omega

-- Convexity at two nonnegative rational slots. P and R are scaled
-- by four to keep every identity over Int.
theorem twoSlots (p r P R : Int) (hp : P <= 4*p)
    (hc : P+R <= 4*(p+r)) (hR : 0 <= R) (hPR : R <= P) :
    P*P+R*R <= 16*(p*p+r*r) := by
  have s1 := sq (4*p-P)
  have s2 := sq (4*r-R)
  have s3 := Int.mul_nonneg (show 0 <= P-R by omega) (show 0 <= 4*p-P by omega)
  have s4 := Int.mul_nonneg hR (show 0 <= 4*(p+r)-P-R by omega)
  have e : (4*p-P)*(4*p-P)+(4*r-R)*(4*r-R)+2*((P-R)*(4*p-P))+2*(R*(4*(p+r)-P-R))=
      16*(p*p+r*r)-P*P-R*R := by grind
  omega

-- Uniform correction for origin a. The extra h beyond 2a+4 absorbs
-- the possibly negative quadratic when a>=7.
theorem secondCorrection (m a h v : Int) (hm : 28 <= m) (ha : 0 <= a)
    (ha3 : 3*a <= m) (hv : 0 <= v) (hv4 : 4*v <= m)
    (h4 : h%4=0) (hfa : F a < h) (hcap : 2*a+4 <= h) :
    0 <= a*(2*m-7*a-2*v)+2*((h-2*a-4)*(3*(m-a)-v)) := by
  by_cases hs : a <= 6
  · have p := Int.mul_nonneg ha (show 0 <= 2*m-7*a-2*v by omega)
    have q := Int.mul_nonneg (show 0 <= h-2*a-4 by omega) (show 0 <= 3*(m-a)-v by omega)
    omega
  have hlarge := secondOrigin h a (by omega) h4 hfa
  have p := Int.mul_nonneg ha (show 0 <= 17*m-42*a-12*v by omega)
  have pe : a*(17*m-42*a-12*v)=6*(a*(2*m-7*a-2*v))+5*(m*a) := by grind
  have q := Int.mul_nonneg (show 0 <= h-2*a-4 by omega) (show 0 <= 4*(3*(m-a)-v)-7*m by omega)
  have qe : (h-2*a-4)*(4*(3*(m-a)-v)-7*m)=4*((h-2*a-4)*(3*(m-a)-v))-7*(m*(h-2*a-4)) := by grind
  have r := Int.mul_nonneg (show 0 <= m by omega) (show 0 <= (h-2*a-4)-(a-5) by omega)
  have re : m*((h-2*a-4)-(a-5))=m*(h-2*a-4)-m*a+5*m := by grind
  have s := Int.mul_nonneg (show 0 <= m by omega) (show 0 <= 16*a-105 by omega)
  have se : m*(16*a-105)=16*(m*a)-105*m := by grind
  omega

-- Repeated-layer extraction, scaled full-fibre payment 32N.
theorem phaseTwo (m h q a p r c v M N : Int)
    (hm : 28 <= m) (hh : 4 <= h) (h4 : h%4=0) (hq : 2 <= q) (ha : 0 <= a)
    (hfa : F a < h) (ho : q*F a < F m) (hcap : 2*a+4 <= h)
    (hv : 0 <= v) (hv2 : v*v <= 2*m-7) (hc : c=p+r)
    (hp : m-a <= 2*(p+1)) (hcl : 3*(m-a)-v <= 4*(c+2))
    (hqc : c+2 <= q) (hM : F (m-1)<M)
    (hN : 16*M+16*h+16*(p*p+r*r)+8*(h*c) <= 32*N) : F m <= N := by
  have vs := vQuarter m v hm hv hv2
  have o2 := originTwo m a (by omega) ha (scaledOrigin m a q 2 ha hq ho)
  have q4 : 4 <= q := by omega
  have o4 := originFour m a (by omega) ha (scaledOrigin m a q 4 ha q4 ho)
  have q9 : 9 <= q := by omega
  have o9 := originNine m a (by omega) ha (scaledOrigin m a q 9 ha q9 ho)
  let x := m-a
  let P := 2*(x-2)
  let R := x-v-4
  have slots := twoSlots p r P R (by dsimp [P,x]; omega) (by dsimp [P,R,x]; omega)
    (by dsimp [R,x]; omega) (by dsimp [P,R,x]; omega)
  have e1 : P*P+R*R=4*((x-2)*(x-2))+(x-v-4)*(x-v-4) := by dsimp [P,R]; grind
  have pay := Int.mul_nonneg (show 0 <= h by omega) (show 0 <= 4*c-3*x+v+8 by dsimp [x]; omega)
  have e2 : h*(4*c-3*x+v+8)=4*(h*c)-h*(3*x-v)+8*h := by grind
  have corr := secondCorrection m a h v hm ha (by omega) hv vs h4 hfa hcap
  have e3 : 4*((x-2)*(x-2))+(x-v-4)*(x-v-4)+2*(h*(3*x-v))=
      5*(m*m)-2*(m*v)+v*v+32+a*(2*m-7*a-2*v)+2*((h-2*a-4)*(3*(m-a)-v)) := by
    dsimp [x]; grind
  have mc := Mcredit m M hM
  have fm := bounds m
  have s := Int.mul_nonneg (show 0 <= m-4*v by omega) (show 0 <= 7*m-4*v by omega)
  have se : (m-4*v)*(7*m-4*v)=16*((m-v)*(m-v))-9*(m*m) := by grind
  have s2 := Int.mul_nonneg (show 0 <= m-28 by omega) (show 0 <= 9*m-4 by omega)
  have e4 : (m-28)*(9*m-4)=9*(m*m)-256*m+112 := by grind
  have e5 : (m-v)*(m-v)=m*m-2*(m*v)+v*v := by grind
  omega

end PairedTail28
#print axioms PairedTail28.phaseOne
#print axioms PairedTail28.phaseTwo
