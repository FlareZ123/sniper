import Std
open Lean.Grind

set_option linter.unusedSectionVars false
namespace PrimeOrderEven16

variable {R : Type} [CommRing R]

structure V (R : Type) where
  x : R
  u : R
  v : R
  z : R
  deriving DecidableEq

theorem V.ext' {x y : V R} (h1 : x.x = y.x) (h2 : x.u = y.u)
    (h3 : x.v = y.v) (h4 : x.z = y.z) : x = y := by
  cases x; cases y; simp_all

def add (x y : V R) : V R := ⟨x.x+y.x,x.u+y.u,x.v+y.v,x.z+y.z⟩
def sub (x y : V R) : V R := ⟨x.x-y.x,x.u-y.u,x.v-y.v,x.z-y.z⟩
def smul (c : R) (x : V R) : V R := ⟨c*x.x,c*x.u,c*x.v,c*x.z⟩

-- Common one-dimensional zero quotient, two disjoint square-zero blocks.
-- p,q and r,s include central contributions from arbitrary shifts in the lifts.
def nilMul (a b t h eta p q r s i C D : R) (x y : V R) : V R :=
  ⟨0, a*t*t*x.x*y.x+b*t*(x.x*y.u+x.u*y.x),
      a*h*h*x.x*y.x+b*h*(x.x*y.v+x.v*y.x),
      eta*x.x*y.x+p*x.x*y.u+q*x.u*y.x+r*x.x*y.v+s*x.v*y.x+
        i*(C*x.u*y.u+D*x.v*y.v)⟩

def leftWord (mul : V R → V R → V R) (x : V R) : Nat → V R
  | 0 => mul x x
  | n+1 => mul x (leftWord mul x n)

def amp (a b t x : R) : Nat → R
  | 0 => a*t*t*x*x
  | n+1 => b*t*x*amp a b t x n

theorem amp_closed (a b t x : R) (n : Nat) :
    amp a b t x n = a*b^n*(t*x)^(n+2) := by
  induction n with
  | zero => simp [amp, Semiring.pow_two]; grind
  | succ n ih =>
    rw [amp, ih]
    rw [show n + 1 + 2 = (n+2)+1 by omega, Semiring.pow_succ, Semiring.pow_succ b n]
    grind

theorem nil_word (a b t h eta p q r s i C D : R) (x : V R)
    (hc : ∀ z : R, z+z=0) (n : Nat) :
    let y := leftWord (nilMul a b t h eta p q r s i C D) x n
    y.x=0 ∧ y.u=amp a b t x.x n ∧ y.v=amp a b h x.x n := by
  induction n with
  | zero =>
    dsimp [leftWord,nilMul,amp]
    have hu := hc (x.x*x.u)
    have hv := hc (x.x*x.v)
    refine ⟨rfl,?_,?_⟩ <;> grind
  | succ n ih =>
    dsimp [leftWord, nilMul, amp] at *
    obtain ⟨hx,hu,hv⟩ := ih
    refine ⟨rfl,?_,?_⟩ <;> simp only [hx,hu,hv] <;> grind

theorem nil_word_product (a b t h eta p q r s i C D : R) (x : V R)
    (hc : ∀ z : R, z+z=0) (m n : Nat) :
    let M := nilMul a b t h eta p q r s i C D
    M (leftWord M x m) (leftWord M x n) =
      ⟨0,0,0,i*(C*amp a b t x.x m*amp a b t x.x n+
                    D*amp a b h x.x m*amp a b h x.x n)⟩ := by
  have hm := nil_word a b t h eta p q r s i C D x hc m
  have hn := nil_word a b t h eta p q r s i C D x hc n
  dsimp only at hm hn ⊢
  obtain ⟨hm0,hm1,hm2⟩ := hm
  obtain ⟨hn0,hn1,hn2⟩ := hn
  apply V.ext' <;> dsimp only [nilMul] <;>
    simp only [hm0,hn0,hm1,hm2,hn1,hn2] <;> grind

-- The central part of the commutator is insensitive to a common lift shift.
theorem nil_commutator (a b t h eta p q r s C D g d : R) (x : V R)
    (hc : ∀ z : R, z+z=0) (n : Nat)
    (hp : p-q=(g-d)*t*C) (hr : r-s=(g-d)*h*D) :
    let M := nilMul a b t h eta p q r s 0 C D
    let y := leftWord M x n
    sub (M x y) (M y x) =
      ⟨0,0,0,(g-d)*x.x*(t*C*amp a b t x.x n+h*D*amp a b h x.x n)⟩ := by
  have hy := nil_word a b t h eta p q r s 0 C D x hc n
  dsimp only at hy ⊢
  obtain ⟨hy0,hy1,hy2⟩ := hy
  apply V.ext' <;> dsimp only [sub,nilMul] <;>
    (try simp only [hy0,hy1,hy2]) <;> grind

-- Cancellation of the weight of a nil block makes its lift a split ideal.
theorem nil_split (a b t h eta p q r s i D d : R) (x : V R)
    (hp : p=b*t*d) (hq : q=p) :
    let M := nilMul a b t h eta p q r s i 0 D
    let u : V R := ⟨0,1,0,d⟩
    M x u=smul (b*t*x.x) u ∧ M u x=smul (b*t*x.x) u := by
  dsimp only
  constructor <;> apply V.ext' <;> dsimp [nilMul,smul] <;> grind

-- Common scalar quotient with two orthogonal idempotent blocks.
def idemMul (a b c t h eta g d C D : R) (x y : V R) : V R :=
  ⟨0, a*t*t*x.x*y.x+b*t*x.x*y.u+c*t*x.u*y.x+x.u*y.u,
      a*h*h*x.x*y.x+b*h*x.x*y.v+c*h*x.v*y.x+x.v*y.v,
      eta*x.x*y.x+C*t*(g*x.x*y.u+d*x.u*y.x)+D*h*(g*x.x*y.v+d*x.v*y.x)⟩

theorem idem_square (a b c t h eta g d C D : R) (x : V R) :
    let y := idemMul a b c t h eta g d C D x x
    y.x=0 ∧ y.u=a*(t*x.x)^2+(b+c)*(t*x.x)*x.u+x.u^2 ∧
      y.v=a*(h*x.x)^2+(b+c)*(h*x.x)*x.v+x.v^2 := by
  dsimp [idemMul,Semiring.pow_two]
  refine ⟨rfl,?_,?_⟩ <;> grind

def power (M : V R → V R → V R) (x : V R) : Nat → V R
  | 0 => x
  | n+1 => M (power M x n) x

theorem idem_zero_power (a b c t h eta g d C D u v z : R) (n : Nat) :
    power (idemMul a b c t h eta g d C D) ⟨0,u,v,z⟩ (n+1)=
      ⟨0,u^(n+2),v^(n+2),0⟩ := by
  induction n with
  | zero => apply V.ext' <;> dsimp [power,idemMul,Semiring.pow_two] <;> grind
  | succ n ih =>
    rw [power,ih]
    apply V.ext' <;> dsimp [idemMul] <;> simp [Semiring.pow_succ] <;> grind

theorem idem_commutator (a b c t h eta g d C D : R) (x : V R) :
    let M := idemMul a b c t h eta g d C D
    let H : V R := ⟨0,1,1,0⟩
    let y := sub (M x H) (M H x)
    y.x=0 ∧ y.u=(b-c)*t*x.x ∧ y.v=(b-c)*h*x.x := by
  dsimp [idemMul,sub]
  refine ⟨?_,?_,?_⟩ <;> grind

theorem idem_commutator_zero (a b c t h eta g d C D u v z u' v' : R) :
    let M := idemMul a b c t h eta g d C D
    sub (M ⟨0,u,v,z⟩ ⟨0,u',v',0⟩) (M ⟨0,u',v',0⟩ ⟨0,u,v,z⟩)=⟨0,0,0,0⟩ := by
  apply V.ext' <;> dsimp [idemMul,sub] <;> grind

theorem idem_extract_left (a b c t h eta g d C D : R) (x : V R) (u v : R) :
    let M := idemMul a b c t h eta g d C D
    let y := M x ⟨0,u,v,0⟩
    sub y ⟨0,y.u,y.v,0⟩=⟨0,0,0,g*x.x*(C*t*u+D*h*v)⟩ := by
  apply V.ext' <;> dsimp [idemMul,sub] <;> grind

theorem idem_extract_right (a b c t h eta g d C D : R) (x : V R) (u v : R) :
    let M := idemMul a b c t h eta g d C D
    let y := M ⟨0,u,v,0⟩ x
    sub y ⟨0,y.u,y.v,0⟩=⟨0,0,0,d*x.x*(C*t*u+D*h*v)⟩ := by
  apply V.ext' <;> dsimp [idemMul,sub] <;> grind

-- General two-block table with arbitrary square and central coefficients.
-- No cross block products: the common e-coordinate splits over the base line.
def blockMul (k a a' b b' c c' d d' eta p q r s i j : R) (x y : V R) : V R :=
  ⟨k*x.x*y.x,
   a*x.x*y.x+b*x.x*y.u+c*x.u*y.x+d*x.u*y.u,
   a'*x.x*y.x+b'*x.x*y.v+c'*x.v*y.x+d'*x.v*y.v,
   eta*x.x*y.x+p*x.x*y.u+q*x.u*y.x+r*x.x*y.v+s*x.v*y.x+i*x.u*y.u+j*x.v*y.v⟩

def left (x u z : R) : V R := ⟨x,u,0,z⟩
def right (x v z : R) : V R := ⟨x,0,v,z⟩
def base (x z : R) : V R := ⟨x,0,0,z⟩
def join (x y z : V R) : V R := sub (add x y) z

theorem join_coordinates (x u v z1 z2 z0 : R) :
    join (left x u z1) (right x v z2) (base x z0)=⟨x,u,v,z1+z2-z0⟩ := by
  apply V.ext' <;> dsimp [join,add,sub,left,right,base] <;> grind

theorem join_mul (k a a' b b' c c' d d' eta p q r s i j x y u v u' v' z1 z2 z0 w1 w2 w0 : R) :
    let M := blockMul k a a' b b' c c' d d' eta p q r s i j
    M (join (left x u z1) (right x v z2) (base x z0))
      (join (left y u' w1) (right y v' w2) (base y w0))=
      join (M (left x u z1) (left y u' w1))
        (M (right x v z2) (right y v' w2))
        (M (base x z0) (base y w0)) := by
  dsimp only
  rw [join_coordinates,join_coordinates]
  apply V.ext' <;> dsimp [blockMul,join,add,sub,left,right,base] <;> grind

theorem root_shift (a b c t h eta g d C D rho : R)
    (hr : a+(b+c)*rho+rho*rho=0) :
    let e : V R := ⟨1,rho*t,rho*h,0⟩
    let y := idemMul a b c t h eta g d C D e e
    y.x=0 ∧ y.u=0 ∧ y.v=0 := by
  dsimp [idemMul]
  refine ⟨rfl,?_,?_⟩ <;> grind

-- Nonmonogenic alternating quotient: simultaneous character grouping.
-- Subtracting the sole surviving block from the kernel-alpha generator
-- makes its coordinate exactly zero on that block, hence both mixed
-- products with that supported block vanish, including central terms.
structure P (R : Type) where
  x : R
  u : R
  z : R

def altMul (eta p q i : R) (x y : P R) : P R :=
  ⟨0,x.x*y.u+x.u*y.x,eta*x.x*y.x+p*x.x*y.u+q*x.u*y.x+i*x.u*y.u⟩

theorem alt_remove (eta p q i b k w s z : R) (h : b=k*w) :
    let f : P R := ⟨0,b-k*w,s⟩
    let u : P R := ⟨0,w,z⟩
    altMul eta p q i f u=⟨0,0,0⟩ ∧ altMul eta p q i u f=⟨0,0,0⟩ := by
  simp [altMul,h]
  grind

-- Scalar cancellation, without pretending that group order was formalized.
theorem moment_cancel (C D x y r : R) (h1 : x=r*y) (h2 : C*r+D=0) :
    C*x+D*y=0 := by rw [h1]; grind

theorem three_weight_moment (C t s : R) (h : (1:R)+t ≠ C*s) (hc : ∀ x:R, x+x=0) :
    1+t+C*s ≠ 0 := by
  intro h0
  have hz := hc (C*s)
  apply h
  grind

#print axioms amp_closed
#print axioms nil_word
#print axioms nil_word_product
#print axioms nil_commutator
#print axioms nil_split
#print axioms idem_square
#print axioms idem_zero_power
#print axioms idem_commutator
#print axioms idem_commutator_zero
#print axioms idem_extract_left
#print axioms idem_extract_right
#print axioms join_coordinates
#print axioms join_mul
#print axioms root_shift
#print axioms alt_remove
#print axioms moment_cancel
#print axioms three_weight_moment
end PrimeOrderEven16
