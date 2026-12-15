import Std

namespace SunInversion56

def sgn (t x : Int) : Int := if t % 2 = 0 then x else -x

@[simp] theorem sgn_zero (x : Int) : sgn 0 x = x := by simp [sgn]
@[simp] theorem sgn_one (x : Int) : sgn 1 x = -x := by simp [sgn]
@[simp] theorem sgn_add (t x y : Int) : sgn t (x+y) = sgn t x + sgn t y := by
  unfold sgn
  split <;> omega
@[simp] theorem sgn_comp (t u x : Int) : sgn t (sgn u x) = sgn (t+u) x := by
  have ht : t % 2 = 0 ∨ t % 2 = 1 := by omega
  have hu : u % 2 = 0 ∨ u % 2 = 1 := by omega
  rcases ht with ht|ht <;> rcases hu with hu|hu
  · have h : (t+u)%2=0 := by omega
    simp [sgn, ht, hu, h]
  · have h : (t+u)%2≠0 := by omega
    simp [sgn, ht, hu, h]
  · have h : (t+u)%2≠0 := by omega
    simp [sgn, ht, hu, h]
  · have h : (t+u)%2=0 := by omega
    simp [sgn, ht, hu, h]

theorem sgn_mod (p t x y : Int) : (x + sgn t (y%p))%p = (x + sgn t y)%p := by
  unfold sgn
  split
  · exact Int.add_emod_emod _ _ _
  · simp only [← Int.sub_eq_add_neg, Int.sub_emod_emod]

structure Point (p : Int) where
  x : Int
  t : Int
  nonneg : 0 ≤ x
  lt : x < p

@[ext] theorem Point.ext {p : Int} {a b : Point p} (hx : a.x = b.x) (ht : a.t = b.t) : a=b := by
  cases a; cases b; simp_all

def mk (p : Int) (hp : 0 < p) (x t : Int) : Point p :=
  ⟨x%p,t,Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ hp⟩

def mul {p : Int} (hp : 0 < p) (a b : Point p) : Point p := mk p hp (a.x + sgn a.t b.x) (a.t+b.t)
def one {p : Int} (hp : 0 < p) : Point p := mk p hp 0 0
def inv {p : Int} (hp : 0 < p) (a : Point p) : Point p := mk p hp (-sgn (-a.t) a.x) (-a.t)

theorem mul_assoc {p : Int} (hp : 0 < p) (a b c : Point p) :
  mul hp (mul hp a b) c = mul hp a (mul hp b c) := by
  apply Point.ext
  · change (((a.x + sgn a.t b.x)%p + sgn (a.t+b.t) c.x)%p) =
      ((a.x + sgn a.t ((b.x + sgn b.t c.x)%p))%p)
    rw [Int.emod_add_emod,sgn_mod,sgn_add,sgn_comp,Int.add_assoc]
  · change (a.t+b.t)+c.t = a.t+(b.t+c.t)
    omega

theorem one_mul {p : Int} (hp : 0 < p) (a : Point p) : mul hp (one hp) a=a := by
  apply Point.ext
  · change (0%p + sgn 0 a.x)%p = a.x
    simp [Int.emod_eq_of_lt a.nonneg a.lt]
  · change 0+a.t=a.t
    omega

theorem mul_one {p : Int} (hp : 0 < p) (a : Point p) : mul hp a (one hp)=a := by
  apply Point.ext
  · change (a.x + sgn a.t (0%p))%p = a.x
    simp [sgn,Int.emod_eq_of_lt a.nonneg a.lt]
  · change a.t+0=a.t
    omega

theorem sgn_neg (t x : Int) : sgn t (-x) = -sgn t x := by
  unfold sgn; split <;> omega

theorem mul_inv {p : Int} (hp : 0 < p) (a : Point p) : mul hp a (inv hp a)=one hp := by
  apply Point.ext
  · change (a.x + sgn a.t ((-sgn (-a.t) a.x)%p))%p = 0%p
    rw [sgn_mod,sgn_neg,sgn_comp]
    have h : a.t + -a.t = 0 := by omega
    rw [h,sgn_zero]
    rw [show a.x + -a.x = 0 by omega]
  · change a.t + -a.t = 0; omega

theorem inv_mul {p : Int} (hp : 0 < p) (a : Point p) : mul hp (inv hp a) a=one hp := by
  apply Point.ext
  · change ((-sgn (-a.t) a.x)%p + sgn (-a.t) a.x)%p = 0%p
    rw [Int.emod_add_emod]
    rw [show -sgn (-a.t) a.x + sgn (-a.t) a.x = 0 by omega]
  · change -a.t + a.t = 0; omega

def pow {p : Int} (hp : 0 < p) (a : Point p) : Nat → Point p
  | 0 => one hp
  | n+1 => mul hp (pow hp a n) a

theorem pow_grade {p : Int} (hp : 0 < p) (a : Point p) (n : Nat) : (pow hp a n).t = (n:Int)*a.t := by
  induction n with
  | zero => simp [pow,one,mk]
  | succ n ih =>
    change (pow hp a n).t + a.t = (Int.ofNat (n+1))*a.t
    have hc : Int.ofNat (n+1) = (n:Int)+1 := by
      change ((n+1 : Nat):Int) = (n:Int)+1
      exact Int.natCast_succ n
    rw [ih,hc,Int.add_mul]
    simp

theorem pow_zero_grade {p : Int} (hp : 0 < p) (a : Point p) (ha : a.t=0) (n : Nat) :
  (pow hp a n).x = ((n:Int)*a.x)%p := by
  induction n with
  | zero => simp [pow,one,mk]
  | succ n ih =>
    have ht : (pow hp a n).t = 0 := by rw [pow_grade,ha]; simp
    change ((pow hp a n).x + sgn (pow hp a n).t a.x)%p = ((Int.ofNat (n+1))*a.x)%p
    have hc : Int.ofNat (n+1) = (n:Int)+1 := by
      change ((n+1 : Nat):Int) = (n:Int)+1
      exact Int.natCast_succ n
    rw [ih,ht,sgn_zero,Int.emod_add_emod,hc,Int.add_mul]
    simp

theorem torsion_grade_zero {p : Int} (hp : 0 < p) (a : Point p) {n : Nat}
  (hn : 0 < n) (h : pow hp a n = one hp) : a.t=0 := by
  have ht := congrArg Point.t h
  rw [pow_grade] at ht
  change (n:Int)*a.t=0 at ht
  rcases Int.mul_eq_zero.mp ht with hzero|hzero
  · omega
  · exact hzero

-- A prime may be characterized by all smaller positive residues being coprime to it.
-- This formulation uses only Lean core's Nat gcd/coprimality.
theorem no_small_torsion {p : Nat} (hp : 1<p)
  (hprime : ∀ x : Nat, 0<x → x<p → Nat.Coprime p x)
  (a : Point (p:Int)) {n : Nat} (hn : 0<n) (hnp : n<p)
  (h : pow (by omega : 0 < (p:Int)) a n = one (by omega : 0 < (p:Int))) :
  a = one (by omega : 0 < (p:Int)) := by
  have ht := torsion_grade_zero (by omega : 0 < (p:Int)) a hn h
  apply Point.ext
  · change a.x = 0%(p:Int)
    have hx := congrArg Point.x h
    rw [pow_zero_grade (by omega : 0 < (p:Int)) a ht] at hx
    change ((n:Int)*a.x)%(p:Int)=0%(p:Int) at hx
    have h0 : ((n:Int)*a.x)%(p:Int)=0 := by simpa using hx
    have hn0 : n ≠ 0 := by omega
    have ha0 := a.nonneg
    have hap := a.lt
    by_cases hz : a.x = 0
    · simp [hz]
    exfalso
    have hxpos : 0<a.x.toNat := by omega
    have hxlt : a.x.toNat<p := by omega
    have hcast : ((a.x.toNat:Nat):Int)=a.x := Int.toNat_of_nonneg ha0
    have hd : p ∣ n*a.x.toNat := by
      have hd' : (p:Int) ∣ (n:Int)*a.x := Int.dvd_of_emod_eq_zero h0
      rw [← hcast,← Int.natCast_mul] at hd'
      exact Int.natCast_dvd_natCast.mp hd'
    have hd2 : p ∣ n := Nat.Coprime.dvd_of_dvd_mul_right (hprime _ hxpos hxlt) hd
    have := Nat.le_of_dvd hn hd2
    omega
  · exact ht

theorem element_order_p {p : Nat} (hp : 1<p) :
  let a := mk (p:Int) (by omega) 1 0
  a ≠ one (by omega) ∧ pow (by omega) a p = one (by omega) := by
  dsimp only
  constructor
  · intro h
    have hx := congrArg Point.x h
    change 1%(p:Int)=0%(p:Int) at hx
    rw [Int.emod_eq_of_lt (by omega : 0≤(1:Int)) (by omega : (1:Int)<p)] at hx
    simp at hx
  · apply Point.ext
    · rw [pow_zero_grade (by omega : 0 < (p:Int)) _ rfl]
      change ((p:Int)*(1%(p:Int)))%(p:Int)=0%(p:Int)
      simp
    · rw [pow_grade]
      rfl

-- The literal image of all distinct pairs in the full grade-one coset.
def pairImage {p : Int} (hp : 0<p) (z : Point p) : Prop :=
  ∃ a b : Point p, a.t=1 ∧ b.t=1 ∧ a≠b ∧ mul hp a b=z

theorem pair_image_exact {p : Int} (hp : 1<p) (z : Point p) :
  pairImage (by omega : 0<p) z ↔ z.t=2 ∧ z.x≠0 := by
  constructor
  · rintro ⟨a,b,ha,hb,hab,hprod⟩
    constructor
    · rw [← hprod]; change a.t+b.t=2; omega
    · intro hz
      have hx := congrArg Point.x hprod
      change (a.x + sgn a.t b.x)%p=z.x at hx
      rw [ha,sgn_one,hz,← Int.sub_eq_add_neg,← Int.emod_eq_emod_iff_emod_sub_eq_zero] at hx
      rw [Int.emod_eq_of_lt a.nonneg a.lt, Int.emod_eq_of_lt b.nonneg b.lt] at hx
      exact hab (Point.ext hx (ha.trans hb.symm))
  · rintro ⟨ht,hx⟩
    let a : Point p := ⟨z.x,1,z.nonneg,z.lt⟩
    let b : Point p := ⟨0,1,by omega,by omega⟩
    refine ⟨a,b,rfl,rfl,?_,?_⟩
    · intro he; exact hx (congrArg Point.x he)
    · apply Point.ext
      · change (z.x + sgn 1 0)%p=z.x
        simp [Int.emod_eq_of_lt z.nonneg z.lt]
      · exact ht.symm

#print axioms sgn_comp
#print axioms mul_assoc
#print axioms one_mul
#print axioms mul_one
#print axioms mul_inv
#print axioms inv_mul
#print axioms pow_grade
#print axioms pow_zero_grade
#print axioms torsion_grade_zero
#print axioms no_small_torsion
#print axioms element_order_p
#print axioms pair_image_exact

end SunInversion56
