import Std

/-! Scalar arithmetic for the order >=5 strong triangle payment. -/

def F (a : Nat) : Nat := 1+(a+1)*(a+1)/4
def T (a : Nat) : Nat := a*(a+1)/2

def leastPrime (h : Nat) : Nat :=
  ((List.range (h-1)).map (·+2)).find? (fun p => h%p==0) |>.getD h

def sqrCap (h : Nat) : Nat :=
  ((List.range (2*h)).reverse.find? (fun b => b*b<=4*h-5)).getD 0

def originCredit (h a : Nat) : Nat :=
  let small := if a>=4 && h%9!=0 then a+5 else if a>=3 then a+4 else 0
  max (max ((h+1)/2) (F a)) (max small (if leastPrime h==h then T a+1 else 0))

-- A polynomial A*s^2+B*s+C, scaled by a positive denominator.
structure Poly where
  A : Int
  B : Int
  C : Int
  deriving Repr

def plus (p q : Poly) : Poly := ⟨p.A+q.A,p.B+q.B,p.C+q.C⟩
def value (p : Poly) (s : Int) : Int := p.A*s*s+p.B*s+p.C

def scaledLayer (a b w e : Int) : Poly :=
  ⟨w, 2*w*(b-a), w*(a*a-2*b*a+4*b*(e+1))⟩

def target (b : Int) : Poly := ⟨-2*b,-2*b,-4*b⟩

def compositePoly (a b C e : Int) : Poly :=
  plus (scaledLayer (a+e) b C e) (target b)

def primePoly (h a b C : Int) : Poly :=
  let d := if b==2 then min (h-C) 1 else 0
  plus (plus (scaledLayer a b C 0) (scaledLayer (a+2) b d 0)) (target b)

def linearPoly (a C : Int) : Poly := ⟨-1,2*C-1,2*C*(1-a)-2⟩

def unboundedOK (p : Poly) (s0 : Int) : Bool :=
  p.A>=0 && (if 2*p.A*s0+p.B>=0 then value p s0>=0 else p.A>0 && 4*p.A*p.C-p.B*p.B>=0)

def boundedConcaveOK (p : Poly) (lo hi : Int) : Bool :=
  p.A<=0 && value p lo>=0 && value p hi>=0

def profileOK (h a : Nat) : Bool :=
  let l := leastPrime h
  let C := originCredit h a
  let s0 := max 4 (max ((h+1)/2) (2*a+1))
  if h%2==0 || a==0 || 2*a+1>h || F a>=h then true
  else if l==h then
    if T a+1>=h || 2^(a+1)<=h then true else
      let bmax := if h==5 && a==2 then 1 else (sqrCap h+1)/2
      (List.range bmax).all (fun b => unboundedOK (primePoly h a (b+1) C) s0)
  else
    let b := (h/l+1)/2
    let e := if l==3 then 0 else l-2
    let threshold := if l==3 then s0 else 4*(l-1)+1
    let lo := max s0 threshold
    (if s0<threshold then boundedConcaveOK (linearPoly a C) s0 (threshold-1) else true) &&
      unboundedOK (compositePoly a b C e) lo

def finiteOK : Bool :=
  (List.range 140).all (fun j =>
    let h := j+5
    (List.range ((h-1)/2+1)).all (fun a => profileOK h a))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_profiles : finiteOK=true := by decide

-- The exact polynomial test is sufficient throughout its indicated interval.
theorem unbounded_sound (p : Poly) (s s0 : Int) (hs : s0<=s)
    (ha : p.A>=0) (h : (2*p.A*s0+p.B>=0 ∧ value p s0>=0) ∨
      (p.A>0 ∧ 4*p.A*p.C-p.B*p.B>=0)) : value p s>=0 := by
  rcases h with ⟨hd,hv⟩|⟨hap,hdisc⟩
  · have hm := Int.mul_nonneg (show 0<=s-s0 by omega) (show 0<=p.A*(s-s0) by exact Int.mul_nonneg ha (by omega))
    have he := Int.mul_nonneg (show 0<=s-s0 by omega) hd
    have hid : value p s = value p s0+(s-s0)*(p.A*(s-s0))+(s-s0)*(2*p.A*s0+p.B) := by unfold value; grind
    rw [hid]
    omega
  · have hm := Int.sq_nonneg (2*p.A*s+p.B)
    have hid : 4*p.A*(value p s)=(2*p.A*s+p.B)^2+(4*p.A*p.C-p.B*p.B) := by unfold value; grind
    have hp : 4*p.A*(value p s)>=0 := by rw [hid]; omega
    by_cases hn : value p s>=0
    · exact hn
    · have hn' : value p s<0 := by omega
      have hh := Int.mul_neg_of_pos_of_neg (show 0<4*p.A by omega) hn'
      omega

theorem bounded_concave_sound (p : Poly) (s lo hi : Int) (hl : lo<=s) (hh : s<=hi)
    (ha : p.A<=0) (hv1 : value p lo>=0) (hv2 : value p hi>=0) : value p s>=0 := by
  by_cases h : p.A*(s+lo)+p.B>=0
  · have hm := Int.mul_nonneg (show 0<=s-lo by omega) h
    have he : value p s-value p lo=(s-lo)*(p.A*(s+lo)+p.B) := by unfold value; grind
    rw [←he] at hm
    omega
  · have hd := Int.mul_nonneg (show 0<=-p.A by omega) (show 0<=hi-lo by omega)
    have hd' : (-p.A)*(hi-lo)=p.A*(s+lo)-p.A*(s+hi) := by grind
    rw [hd'] at hd
    have hm := Int.mul_nonneg (show 0<=hi-s by omega) (show 0<=-(p.A*(s+hi)+p.B) by omega)
    have he : value p s-value p hi=(hi-s)*(-(p.A*(s+hi)+p.B)) := by unfold value; grind
    omega

-- Large origin, at least two outside terms: origin F credit alone.
theorem large_origin (a x : Int) (ha : 5<=a) (hx : 2<=x) (hax : x<=a) :
    (x+1)*(a*a+2*a+4)>2*(a+x)*(a+x)+2*(a+x)+4 := by
  have he : (x+1)*(a*a+2*a+4)- (2*(a+x)*(a+x)+2*(a+x)+4) = (x-1)*(a*a)-2*x*a-2*(x*x)+2*x := by grind
  have hp : (x-1)*(a*a)-2*x*a-2*(x*x)+2*x>0 := by
    by_cases h : x>=5
    · have h1 := Int.mul_nonneg (show 0<=x-1 by omega) (show 0<=a-5 by omega)
      have h1' : (x-1)*(a-5)=(x-1)*a-5*x+5 := by grind
      rw [h1'] at h1
      have h2 := Int.mul_nonneg (show 0<=a by omega) (show 0<=(x-1)*a-4*x by omega)
      have h3 := Int.mul_nonneg (show 0<=2*x by omega) (show 0<=a-x by omega)
      have h4 : (x-1)*(a*a)-2*x*a-2*(x*x)+2*x=a*((x-1)*a-4*x)+2*x*(a-x)+2*x := by grind
      rw [h4]
      omega
    · have hs : x=2 ∨ x=3 ∨ x=4 := by omega
      rcases hs with rfl|rfl|rfl
      · have h1 := Int.mul_nonneg (show 0<=a-5 by omega) (show 0<=a+1 by omega)
        have h1' : (a-5)*(a+1)=a*a-4*a-5 := by grind
        rw [h1'] at h1
        omega
      · have h1 := Int.mul_nonneg (show 0<=a-5 by omega) (show 0<=2*a+4 by omega)
        have h1' : (a-5)*(2*a+4)=2*(a*a)-6*a-20 := by grind
        rw [h1'] at h1
        omega
      · have h1 := Int.mul_nonneg (show 0<=a-5 by omega) (show 0<=3*a+7 by omega)
        have h1' : (a-5)*(3*a+7)=3*(a*a)-8*a-35 := by grind
        rw [h1'] at h1
        omega
  omega

theorem outside_one_seven (s f : Int) (hs : 6<=s) (hf : s*s+3<=4*f) :
    7*f>(s+2)*(s+2) := by
  have h := Int.mul_nonneg (show 0<=s-6 by omega) (show 0<=3*s+2 by omega)
  have he : (s-6)*(3*s+2)=3*(s*s)-16*s-12 := by grind
  rw [he] at h
  have h2 : (s+2)*(s+2)=s*s+4*s+4 := by grind
  rw [h2]
  omega

-- The two large subgroup tail bounds, after the lower bounds on the
-- coefficient, linear term, and constant have been established.
theorem tail_sixth (h u : Int) (hh : 145<=h) (hu : h<=3*u) :
    2*(u*u)>20*h := by
  have hm := Int.mul_nonneg (show 0<=u by omega) (show 0<=u-48 by omega)
  have he : u*(u-48)=u*u-48*u := by grind
  rw [he] at hm
  omega

theorem tail_quarter (h u : Int) (hh : 145<=h) (hu : h<=4*u) :
    7*(u*u)>48*h := by
  have hm := Int.mul_nonneg (show 0<=u by omega) (show 0<=u-36 by omega)
  have he : u*(u-36)=u*u-36*u := by grind
  rw [he] at hm
  omega

#print axioms finite_profiles
#print axioms unbounded_sound
#print axioms bounded_concave_sound
#print axioms large_origin
#print axioms outside_one_seven
#print axioms tail_sixth
#print axioms tail_quarter
