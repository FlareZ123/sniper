import Std
open Lean.Grind Std
namespace EqualInradiusSquare33
section Algebra
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem cancel_positive (a b : R) (ha : 0 < a) (h : a*b = 0) : b = 0 := by
  by_cases hb : b = 0
  · exact hb
  · by_cases hp : 0 < b
    · have hpos := OrderedRing.mul_pos ha hp
      grind
    · have hn : 0 < -b := by grind
      have hpos := OrderedRing.mul_pos ha hn
      grind

-- Elementary sign-character projection.  If a zero relation and its
-- image under a sign-changing automorphism are both zero, the positive
-- and negative eigenspace subrelations vanish separately.  Iterating
-- these splits isolates distinct characters (the field argument in prose).
def positivePart (l : List (Bool × R)) : R :=
  ((l.filter fun x => x.1).map Prod.snd).sum

def negativePart (l : List (Bool × R)) : R :=
  ((l.filter fun x => !x.1).map Prod.snd).sum

def signedTotal (l : List (Bool × R)) : R :=
  (l.map fun x => if x.1 then x.2 else -x.2).sum

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem sign_split_identities (l : List (Bool × R)) :
    positivePart l + negativePart l = (l.map Prod.snd).sum ∧
    positivePart l - negativePart l = signedTotal l := by
  induction l with
  | nil => simp [positivePart, negativePart, signedTotal]; grind
  | cons z zs ih =>
    obtain ⟨b,v⟩ := z
    cases b <;> simp [positivePart, negativePart, signedTotal] at * <;> grind

theorem sign_projection (l : List (Bool × R))
    (h0 : (l.map Prod.snd).sum = 0) (h1 : signedTotal l = 0) :
    positivePart l = 0 ∧ negativePart l = 0 := by
  obtain ⟨ha,hb⟩ := sign_split_identities l
  grind

-- All three side-class components scale by t; double area scales by t^2.
-- Equal radii then force scale 1. No restriction on the positive real scale.
theorem three_class_scale (r p d t : R) (hr : 0 < r) (hp : 0 < p) (ht : 0 < t)
    (h0 : d = r*p) (h1 : t*t*d = r*(t*p)) : t = 1 := by
  have h : t*(r*p)*(t-1)=0 := by grind
  have hpos := OrderedRing.mul_pos ht (OrderedRing.mul_pos hr hp)
  have hzero := cancel_positive (t*(r*p)) (t-1) hpos h
  grind

-- A positive common scalar does not reverse the two class-total orders.
theorem opposite_singletons_impossible (U V s t : R)
    (hs : 0 < s) (ht : 0 < t) (h1 : s*U < s*V) (h2 : t*V < t*U) : False := by
  have hUV : U < V := by
    by_cases hlt : U < V
    · exact hlt
    · have h := OrderedRing.mul_le_mul_of_nonneg_left (show V <= U by grind) (show 0 <= s by grind)
      grind
  have h := OrderedRing.mul_le_mul_of_nonneg_left (show U <= V by grind) (show 0 <= t by grind)
  grind

-- All triangles with two side classes have one fixed singleton class.
-- Their altitude h over that side is exactly r times one plus the
-- class-total ratio. This denominator-cleared identity is universal.
theorem common_altitude (r U V t h : R) (ht : 0 < t)
    (hD : (t*V)*h = r*(t*U+t*V)) : V*h=r*(U+V) := by
  have h0 : t*(V*h-r*(U+V))=0 := by grind
  have hz := cancel_positive t (V*h-r*(U+V)) ht h0
  grind

-- Heron's identity from squared lengths, in arbitrary coordinate algebra.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem heron_coordinate (x y u v a b c D : R)
    (ha : a*a=x*x+y*y) (hb : b*b=u*u+v*v)
    (hc : c*c=(x-u)*(x-u)+(y-v)*(y-v)) (hD : D=x*v-y*u) :
    4*D*D=((a+b)*(a+b)-c*c)*(c*c-(a-b)*(a-b)) := by
  calc
    4*D*D = 4*(x*v-y*u)*(x*v-y*u) := by grind
    _ = 2*(x*x+y*y)*(u*u+v*v)+2*(x*x+y*y)*((x-u)*(x-u)+(y-v)*(y-v))+
        2*(u*u+v*v)*((x-u)*(x-u)+(y-v)*(y-v))-
        (x*x+y*y)*(x*x+y*y)-(u*u+v*v)*(u*u+v*v)-
        ((x-u)*(x-u)+(y-v)*(y-v))*((x-u)*(x-u)+(y-v)*(y-v)) := by grind
    _ = 2*(a*a)*(b*b)+2*(a*a)*(c*c)+2*(b*b)*(c*c)-(a*a)*(a*a)-(b*b)*(b*b)-(c*c)*(c*c) := by rw [ha,hb,hc]
    _ = ((a+b)*(a+b)-c*c)*(c*c-(a-b)*(a-b)) := by grind

-- The exact two-class shape relation; k=(a+b)/c and h is altitude to c.
theorem two_class_hyperbola (a b c k h : R) (hc : 0 < c)
    (hs : a+b=k*c)
    (hH : 4*(c*h)*(c*h)=((a+b)*(a+b)-c*c)*(c*c-(a-b)*(a-b))) :
    4*h*h=(k*k-1)*(c*c-(a-b)*(a-b)) := by
  have hzero : c*c*(4*h*h-(k*k-1)*(c*c-(a-b)*(a-b)))=0 := by
    calc
      c*c*(4*h*h-(k*k-1)*(c*c-(a-b)*(a-b))) =
        4*(c*h)*(c*h)-((k*c)*(k*c)-c*c)*(c*c-(a-b)*(a-b)) := by grind
      _ = 0 := by rw [← hs]; grind
  have hpos := OrderedRing.mul_pos hc hc
  have hz := cancel_positive (c*c) (4*h*h-(k*k-1)*(c*c-(a-b)*(a-b))) hpos hzero
  grind

theorem two_class_base_min (c d k h : R) (hk : 1 < k)
    (hH : 4*h*h=(k*k-1)*(c*c-d*d)) : 4*h*h <= (k*k-1)*c*c := by
  have hk2 := OrderedRing.mul_pos (show 0 < k-1 by grind) (show 0 < k+1 by grind)
  have hd : 0 <= d*d := by
    by_cases hn : 0 <= d
    · exact OrderedRing.mul_nonneg hn hn
    · have h := OrderedRing.mul_nonneg (show 0 <= -d by grind) (show 0 <= -d by grind)
      grind
  have h := OrderedRing.mul_nonneg (show 0 <= k*k-1 by grind) hd
  grind
-- Factor squared lengths over the two isotropic coordinates modulo p^2.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem isotropic_factor (x y s : R) (hs : s*s = -1) :
    (x+s*y)*(x-s*y)=x*x+y*y := by grind
end Algebra

-- Explicit rational quadrilateral, with four different prime squared
-- edge lengths. Strict convexity follows from these positive crosses.
def edges : List (Int × Int) := [(-3,-2),(6,-1),(-1,4),(-2,-1)]
def normSq (a : Int × Int) : Int := a.1*a.1+a.2*a.2
def cross (a b : Int × Int) : Int := a.1*b.2-a.2*b.1
theorem four_prime_norms : edges.map normSq = [13,37,17,5] := by decide
theorem four_positive_turns : [cross (-3,-2) (6,-1), cross (6,-1) (-1,4),
    cross (-1,4) (-2,-1), cross (-2,-1) (-3,-2)] = [15,23,9,1] := by decide

-- The full degree argument is multiquadratic Galois theory; this checks
-- the final arithmetic when the joint boundary-length degree is 2^d,
-- the radius degree over the coordinate field is at most 4, and d>=2.
theorem degree_lower (d D e : Nat) (hd : 2 <= d) (he : e <= 4)
    (h : 2^d <= D*e) : 2^(d-2) <= D := by
  have hpow : 2^d = 2^(d-2)*4 := by
    have hsum : d = (d-2)+2 := by omega
    calc
      2^d = 2^((d-2)+2) := congrArg (fun n : Nat => 2^n) hsum
      _ = 2^(d-2)*4 := by rw [Nat.pow_add]
  have hm := Nat.mul_le_mul_left D he
  omega

#print axioms sign_split_identities
#print axioms sign_projection
#print axioms isotropic_factor
#print axioms three_class_scale
#print axioms opposite_singletons_impossible
#print axioms common_altitude
#print axioms heron_coordinate
#print axioms two_class_hyperbola
#print axioms two_class_base_min
#print axioms four_prime_norms
#print axioms four_positive_turns
#print axioms degree_lower
end EqualInradiusSquare33
