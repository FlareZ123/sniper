import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace DicksonCritic

-- All analytic local-count inputs are explicit; no finite-field library needed.
theorem three_factor (a b c x y z : Nat)
    (ha : 10*a <= 3*x) (hb : 10*b <= 3*y) (hc : 10*c <= 3*z) :
    1000*(a*b*c) <= 27*(x*y*z) := by
  have h := Nat.mul_le_mul (Nat.mul_le_mul ha hb) hc
  grind

theorem extra_factor (A T a t : Nat)
    (h : 1000*A <= 27*T) (h' : a <= t) :
    1000*(A*a) <= 27*(T*t) := by
  have hh := Nat.mul_le_mul h h'
  grind

theorem many_factor (A T K D : Nat)
    (h : 1000*A <= 27*T) (hk : 15*K <= T) (hd : 4*D+K >= T) :
    3500*A <= 405*D := by omega

-- q-1 or q+1, the factor eligible for trace roots. These local
-- bounds include repeated-prime free-lift denominators as extra factors.
theorem local_factor (q A : Nat) (hq : 17 <= q) (ha : 4*A <= q+1) :
    10*A <= 3*(q-2) := by omega

theorem repeat_factor (q : Nat) (hq : 17 <= q) : 10*1 <= 3*q := by omega

-- Coprime quotient parameters not equal to (1,2) (up to order).
-- Direct denominator bound valid for both split and nonsplit.
theorem other_semiprime (g a b : Int) (hg : 16 <= g) (ha : 1 <= a)
    (hb : 1 <= b) (hab : 4 <= a*b) :
    49*g^2 <= 16*(g^2*a*b - 3*g*(a+b)+8) := by
  have h1 : a+b <= a*b+1 := by
    have h := Int.mul_nonneg (show 0 <= a-1 by omega) (show 0 <= b-1 by omega)
    grind
  have h2 : 16*(g^2*a*b-3*g*(a+b)+8) >= 16*g^2*a*b-48*g*(a*b+1)+128 := by
    have h := Int.mul_le_mul_of_nonneg_left h1 (show 0<=48*g by omega)
    grind
  have h3 : 16*g^2*a*b-48*g*(a*b+1)+128 >= 49*g^2 := by
    have hp : 0 <= (a*b-4)*(16*g^2-48*g) := by
      apply Int.mul_nonneg (by omega)
      have h := Int.mul_nonneg (show 0<=g by omega) (show 0<=16*g-48 by omega)
      grind
    have hq : 0 <= g*(15*g-240) := Int.mul_nonneg (by omega) (by omega)
    grind
  omega

theorem split_extreme (g : Int) (hg : 96 <= g) :
    63*g^2 <= 32*(2*g^2-3*g) := by
  have h := Int.mul_nonneg (show 0<=g by omega) (show 0<=g-96 by omega)
  grind

theorem nonsplit_extreme (g : Int) (hg : 192 <= g) :
    9001*g^2 <= 4608*(2*g^2-9*g+8) := by
  have h := Int.mul_nonneg (show 0<=g-192 by omega) (show 0<=215*g-192 by omega)
  grind

theorem split_minimum (g : Nat) (hg : 16 <= g) (hmod : g%48=0)
    (h49 : Not (g+1=49)) : 96 <= g := by omega

theorem nonsplit_minimum (g : Nat) (hg : 16 <= g) (hmod : g%48=0)
    (h95 : Not (2*g-1=95)) (h95' : Not (g-1=95)) (h143 : Not (g-1=143)) :
    192 <= g := by omega

-- Bounded divisor primality, used only for the explicit sharpness examples.
def Prime (p : Nat) : Prop := 1<p /\ forall d : Fin p, 2<=d.val -> Not (p%d.val=0)
instance (p : Nat) : Decidable (Prime p) := inferInstanceAs (Decidable (_ /\ _))

theorem sharp_split_arithmetic : Prime 97 /\ Prime 193 /\
    97*193=18721 /\ 97-1=96 /\ 193-1=192 /\
    18721-1=32*585 /\ 63*(24*24)=8*4536 := by decide

theorem sharp_nonsplit_arithmetic : Prime 191 /\ Prime 383 /\
    191*383=73153 /\ 191+1=192 /\ 383+1=384 /\
    73153-1=64*1143 /\ 9001*(48*48)=1152*18002 := by decide

-- Scalar strengthening in the split case and the three-factor count.
theorem other_split (g a b : Int) (hg : 16 <= g) (ha : 1 <= a)
    (hb : 1 <= b) (hab : 4 <= a*b) :
    59*g^2 <= 16*(g^2*a*b - g*(a+b)) := by
  have h1 : a+b <= a*b+1 := by
    have h := Int.mul_nonneg (show 0 <= a-1 by omega) (show 0 <= b-1 by omega)
    grind
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0<=16*g by omega)
  have hp : 0 <= (a*b-4)*(16*g^2-16*g) := by
    apply Int.mul_nonneg (by omega)
    have h := Int.mul_nonneg (show 0<=g by omega) (show 0<=16*g-16 by omega)
    grind
  have hq : 0 <= g*(5*g-80) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem split_local (q A : Nat) (hq : 17 <= q) (ha : 4*A <= q-1) :
    15*A <= 4*(q-2) := by omega

theorem split_local2 (q A : Nat) (hq : 33 <= q) (ha : 4*A <= q-1) :
    31*A <= 8*(q-2) := by omega

theorem split_local3 (q A : Nat) (hq : 49 <= q) (ha : 4*A <= q-1) :
    47*A <= 12*(q-2) := by omega

theorem three_distinct_split (a b c x y z D : Nat)
    (ha : 15*a <= 4*x) (hb : 31*b <= 8*y) (hc : 47*c <= 12*z)
    (hd : x*y*z <= 4*D) (hD : 0<D) : 14*(a*b*c)<D := by
  have h := Nat.mul_le_mul (Nat.mul_le_mul ha hb) hc
  have hh : 21855*(a*b*c)<=384*(x*y*z) := by grind
  omega

theorem four_split (a b c d x y z w : Nat)
    (ha : 15*a <= 4*x) (hb : 15*b <= 4*y)
    (hc : 15*c <= 4*z) (hd : 15*d <= 4*w) :
    50625*(a*b*c*d)<=256*(x*y*z*w) := by
  have h := Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul ha hb) hc) hd
  grind

theorem four_split_extra (A T a t : Nat)
    (h : 50625*A<=256*T) (h' : a<=t) : 50625*(A*a)<=256*(T*t) := by
  have hh := Nat.mul_le_mul h h'
  grind

theorem four_split_bound (A T K D : Nat)
    (h : 50625*A<=256*T) (hk : 15*K<=T) (hd : T<=4*D+K)
    (hD : 0<D) : 14*A<D := by omega

theorem three_repeat_split (a b c x y z D K : Nat)
    (ha : 15*a<=4*x) (hb : 15*b<=4*y) (hc : 17*c<=z)
    (hk : 15*K<=x*y*z) (hd : x*y*z<=4*D+K) (hD : 0<D) :
    14*(a*b*c)<D := by
  have h := Nat.mul_le_mul (Nat.mul_le_mul ha hb) hc
  have hh : 3825*(a*b*c)<=16*(x*y*z) := by grind
  omega

-- All modular obstructions in the classical 2-isogeny rank descent,
-- checking complete residue systems, not a search for integer points.
def loc (m : Nat) (c d : Int) (x y z : Fin m) : Prop :=
    ((z.val:Int)^2)%(m:Int)=(c*(x.val:Int)^4+d*(y.val:Int)^4)%(m:Int)
instance (m : Nat) (c d : Int) (x y z : Fin m) : Decidable (loc m c d x y z) := inferInstanceAs (Decidable (_ = _))

theorem exclude_E3 : forall x y z : Fin 16, Not (x.val%2=0 /\ y.val%2=0) -> Not (loc 16 3 24 x y z) := by decide

theorem exclude_Ep2_first : forall x y z : Fin 3, Not (x.val=0) -> Not (loc 3 2 (-144) x y z) := by decide

theorem exclude_Ep2_second : forall x y z : Fin 3, Not (y.val=0) -> Not (loc 3 18 (-16) x y z) := by decide

theorem exclude_Ep3_odd : forall x y z : Fin 16, Not (x.val%2=0) -> Not (loc 16 3 (-96) x y z) := by decide

theorem exclude_Epneg3_odd : forall x y z : Fin 16, Not (x.val%2=0) -> Not (loc 16 (-3) 96 x y z) := by decide

theorem exclude_Ep3_even : forall x y z : Fin 16, Not (y.val%2=0) -> Not (loc 16 3 (-6) x y z) := by decide

theorem exclude_Epneg3_even : forall x y z : Fin 16, Not (y.val%2=0) -> Not (loc 16 (-3) 6 x y z) := by decide

def curveCount (p : Nat) : Nat := 1+(List.range p).foldl (fun s x =>
    s+(List.range p).countP (fun y => (y*y)%p==(x*x*x+72*x)%p)) 0

theorem curve_counts : curveCount 5=2 /\ curveCount 7=8 := by decide

theorem quartic_map (B Y : Int) (h : Y^2=8*B^4+9) :
    (8*B*Y)^2=(8*B^2)^3+72*(8*B^2) := by grind

theorem extreme_quartic (B g : Int) (h : B^4=g*(2*g+3)) :
    (4*g+3)^2=8*B^4+9 := by grind

#print axioms three_factor
#print axioms extra_factor
#print axioms many_factor
#print axioms local_factor
#print axioms repeat_factor
#print axioms other_semiprime
#print axioms split_extreme
#print axioms nonsplit_extreme
#print axioms split_minimum
#print axioms nonsplit_minimum
#print axioms sharp_split_arithmetic
#print axioms sharp_nonsplit_arithmetic
#print axioms other_split
#print axioms split_local
#print axioms split_local2
#print axioms split_local3
#print axioms three_distinct_split
#print axioms four_split
#print axioms four_split_extra
#print axioms four_split_bound
#print axioms three_repeat_split
#print axioms exclude_E3
#print axioms exclude_Ep2_first
#print axioms exclude_Ep2_second
#print axioms exclude_Ep3_odd
#print axioms exclude_Epneg3_odd
#print axioms exclude_Ep3_even
#print axioms exclude_Epneg3_even
#print axioms curve_counts
#print axioms quartic_map
#print axioms extreme_quartic
end DicksonCritic
