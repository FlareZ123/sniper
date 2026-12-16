import Std

/-! Independent generic coordinate kernel for HPPSZ Q3.8.
The six coordinates are the 12,23,34,13,24,14 entries of a unitriangular
4 by 4 matrix. No matrix/group library or native-decide dependency is used. -/
namespace HalasiCompact75
open Lean.Grind

structure UT (R : Type) where
  a : R
  b : R
  c : R
  d : R
  e : R
  f : R
  deriving DecidableEq

variable {R : Type} [CommRing R]

def one : UT R := ⟨0,0,0,0,0,0⟩
def mul (x y : UT R) : UT R :=
  ⟨x.a+y.a, x.b+y.b, x.c+y.c,
   x.d+y.d+x.a*y.b, x.e+y.e+x.b*y.c,
   x.f+y.f+x.a*y.e+x.d*y.c⟩
def inv (x : UT R) : UT R :=
  ⟨-x.a, -x.b, -x.c, -x.d+x.a*x.b, -x.e+x.b*x.c,
   -x.f+x.a*x.e+x.d*x.c-x.a*x.b*x.c⟩
def comm (x y : UT R) : UT R := mul (mul (mul (inv x) (inv y)) x) y

theorem assoc (x y z : UT R) : mul (mul x y) z = mul x (mul y z) := by
  cases x; cases y; cases z
  simp [mul]
  grind

theorem one_left (x : UT R) : mul one x = x := by
  cases x
  simp [one,mul]
  grind

theorem one_right (x : UT R) : mul x one = x := by
  cases x
  simp [one,mul]
  grind

theorem inv_left (x : UT R) : mul (inv x) x = one := by
  cases x
  simp [one,mul,inv]
  grind

theorem inv_right (x : UT R) : mul x (inv x) = one := by
  cases x
  simp [one,mul,inv]
  grind

theorem triple (x y z : UT R) : comm (comm x y) z =
  ⟨0,0,0,0,0,(x.a*y.b-y.a*x.b)*z.c-z.a*(x.b*y.c-y.b*x.c)⟩ := by
  cases x; cases y; cases z
  simp [comm,mul,inv]
  grind

theorem triple_diagonal_left (a b d e f a' b' d' e' f' t u v w z : R) :
  comm (comm (⟨a,a,b,d,e,f⟩ : UT R) ⟨a',a',b',d',e',f'⟩) ⟨t,t,u,v,w,z⟩ =
  ⟨0,0,0,0,0,-t*(a*b'-a'*b)⟩ := by
  rw [triple]
  congr 1
  grind

theorem triple_diagonal_right (a b d e f a' b' d' e' f' t u v w z : R) :
  comm (comm (⟨a,b,b,d,e,f⟩ : UT R) ⟨a',b',b',d',e',f'⟩) ⟨t,u,u,v,w,z⟩ =
  ⟨0,0,0,0,0,(a*b'-a'*b)*u⟩ := by
  rw [triple]
  congr 1
  grind

-- A nonzero alternating determinant prevents class two, including char 2.
-- The assumptions are stated explicitly (no zero divisors and nonzero determinant),
-- and apply to every field without importing a field library.
theorem left_determinant_obstruction (x y : UT R) (hx : x.a = x.b) (hy : y.a = y.b)
    (domain : ∀ a b : R, a*b = 0 → a=0 ∨ b=0)
    (hdet : x.a*y.c-y.a*x.c ≠ 0) :
    comm (comm x y) x ≠ one ∨ comm (comm x y) y ≠ one := by
  classical
  by_cases hx0 : comm (comm x y) x = one
  · right
    intro hy0
    have h1 := congrArg UT.f hx0
    have h2 := congrArg UT.f hy0
    rw [triple] at h1 h2
    simp [one] at h1 h2
    rw [← hx, ← hy] at h1 h2
    have e1 : x.a * (x.a*y.c-y.a*x.c)=0 := by grind
    have e2 : y.a * (x.a*y.c-y.a*x.c)=0 := by grind
    have z1 : x.a=0 := (domain _ _ e1).resolve_right hdet
    have z2 : y.a=0 := (domain _ _ e2).resolve_right hdet
    exact hdet (by rw [z1,z2]; grind)
  · exact Or.inl hx0

theorem right_determinant_obstruction (x y : UT R) (hx : x.b = x.c) (hy : y.b = y.c)
    (domain : ∀ a b : R, a*b = 0 → a=0 ∨ b=0)
    (hdet : x.a*y.b-y.a*x.b ≠ 0) :
    comm (comm x y) x ≠ one ∨ comm (comm x y) y ≠ one := by
  classical
  by_cases hx0 : comm (comm x y) x = one
  · right
    intro hy0
    have h1 := congrArg UT.f hx0
    have h2 := congrArg UT.f hy0
    rw [triple] at h1 h2
    simp [one] at h1 h2
    rw [← hx, ← hy] at h1 h2
    have e1 : (x.a*y.b-y.a*x.b)*x.b=0 := by grind
    have e2 : (x.a*y.b-y.a*x.b)*y.b=0 := by grind
    have z1 : x.b=0 := (domain _ _ e1).resolve_left hdet
    have z2 : y.b=0 := (domain _ _ e2).resolve_left hdet
    exact hdet (by rw [z1,z2]; grind)
  · exact Or.inl hx0

-- If q>0 and q*p divides q*x, then p divides x. This is the cyclic
-- coordinate of the exponent trap (take q=p^(r-1)).
theorem exponent_trap (q p x : Nat) (hq : 0 < q)
    (h : (q*x) % (q*p) = 0) : x % p = 0 := by
  rw [Nat.mul_mod_mul_left] at h
  exact (Nat.mul_eq_zero.mp h).resolve_left (Nat.ne_of_gt hq)

-- Exact p=2, r=2 compact instance. A,B are the two C4 coordinates,
-- U,V the two central/derived C2 coordinates. The representation is
-- (first three entries a,a,b), 13 entry choose(A,2) mod 2.
structure G64 where
  A : Fin 4
  B : Fin 4
  U : Fin 2
  V : Fin 2
  deriving DecidableEq, Repr

def red (a : Fin 4) : Fin 2 := ⟨a.val%2, Nat.mod_lt _ (by decide)⟩
def binom2 (a : Fin 4) : Fin 2 := ⟨(a.val/2)%2, Nat.mod_lt _ (by decide)⟩
def mat64 (x : G64) : UT (Fin 2) :=
  ⟨red x.A,red x.A,red x.B,binom2 x.A,x.U,x.V⟩
def mul64 (x y : G64) : G64 :=
  ⟨x.A+y.A,x.B+y.B,x.U+y.U+red x.A*red y.B,
   x.V+y.V+red x.A*y.U+binom2 x.A*red y.B⟩

theorem red_add (a b : Fin 4) : red (a+b)=red a+red b := by decide +revert

theorem binom_add (a b : Fin 4) : binom2 (a+b)=binom2 a+binom2 b+red a*red b := by decide +revert

theorem mat64_mul (x y : G64) : mat64 (mul64 x y)=mul (mat64 x) (mat64 y) := by
  cases x; cases y
  simp [mat64,mul64,mul,red_add,binom_add]

theorem binary_independence (a b c d : Fin 2) :
  a*d-c*b ≠ 0 → (a*d-c*b)*a ≠ 0 ∨ (a*d-c*b)*c ≠ 0 := by decide +revert

-- Literal group structure of the smallest binary witness.
def one64 : G64 := ⟨0,0,0,0⟩
def inv64 (x : G64) : G64 :=
  let u := -x.U+red x.A*red x.B
  ⟨-x.A,-x.B,u,-x.V-red x.A*u+binom2 x.A*red x.B⟩
def comm64 (x y : G64) : G64 := mul64 (mul64 (mul64 (inv64 x) (inv64 y)) x) y

theorem coords_injective (x y : G64) (ha : x.A=y.A) (hb : x.B=y.B)
    (hm : mat64 x=mat64 y) : x=y := by
  cases x; cases y
  simp [mat64] at hm
  grind

theorem assoc64 (x y z : G64) : mul64 (mul64 x y) z = mul64 x (mul64 y z) := by
  apply coords_injective
  · simp [mul64]; grind
  · simp [mul64]; grind
  · simp only [mat64_mul]; exact assoc _ _ _

theorem one_left64 (x : G64) : mul64 one64 x=x := by
  cases x; decide +revert

theorem one_right64 (x : G64) : mul64 x one64=x := by
  cases x; decide +revert

theorem inv_left64 (x : G64) : mul64 (inv64 x) x=one64 := by
  cases x; decide +revert

theorem inv_right64 (x : G64) : mul64 x (inv64 x)=one64 := by
  cases x; decide +revert

theorem mat64_one : mat64 one64=one := by decide

theorem mat64_inv (x : G64) : mat64 (inv64 x)=inv (mat64 x) := by
  cases x; decide +revert

theorem mat64_comm (x y : G64) : mat64 (comm64 x y)=comm (mat64 x) (mat64 y) := by
  simp [comm64,comm,mat64_mul,mat64_inv]

def delta64 (x : G64) : Fin 2 × Fin 2 := (red x.A,red x.B)

def target64 (x : G64) : Fin 4 × Fin 4 := (x.A,x.B)

def addTarget (x y : Fin 4 × Fin 4) : Fin 4 × Fin 4 := (x.1+y.1,x.2+y.2)

theorem delta64_mul (x y : G64) : delta64 (mul64 x y)=
    ((delta64 x).1+(delta64 y).1,(delta64 x).2+(delta64 y).2) := by
  simp [delta64,mul64,red_add]

theorem target64_mul (x y : G64) : target64 (mul64 x y)=addTarget (target64 x) (target64 y) := by rfl

theorem target64_surj : ∀ t : Fin 4 × Fin 4, ∃ x : G64, target64 x=t := by
  intro t; exact ⟨⟨t.1,t.2,0,0⟩,rfl⟩

theorem exp4_64 (x : G64) : mul64 (mul64 x x) (mul64 x x)=one64 := by
  cases x; decide +revert

theorem kernel_square64 (x : G64) (hx : delta64 x=(0,0)) : mul64 x x=one64 := by
  cases x; revert hx; decide +revert

theorem target_square_zero_iff (a : Fin 4) : a+a=0 ↔ red a=0 := by decide +revert

theorem delta_equal_product_zero (x y : G64) (h : delta64 x=delta64 y) :
    delta64 (mul64 x y)=(0,0) := by
  rw [delta64_mul,h]
  have t : ∀ a : Fin 2, a+a=0 := by decide
  rw [t,t]

theorem nonzero_distinct_det (a b c d : Fin 2) :
    (a,b) ≠ (0,0) → (c,d) ≠ (0,0) → (a,b) ≠ (c,d) → a*d-c*b ≠ 0 := by decide +revert

theorem determinant64 (x y : G64) (h : red x.A*red y.B-red y.A*red x.B ≠ 0) :
    comm64 (comm64 x y) x ≠ one64 ∨ comm64 (comm64 x y) y ≠ one64 := by
  have domain : ∀ a b : Fin 2, a*b=0 → a=0 ∨ b=0 := by decide
  have h' := left_determinant_obstruction (mat64 x) (mat64 y) rfl rfl domain h
  cases h' with
  | inl hl =>
    left; intro heq
    have hm := congrArg mat64 heq
    rw [mat64_comm,mat64_comm,mat64_one] at hm
    exact hl hm
  | inr hr =>
    right; intro heq
    have hm := congrArg mat64 heq
    rw [mat64_comm,mat64_comm,mat64_one] at hm
    exact hr hm

-- A genuine quotient obstruction, not just a determinant calculation.
-- S can be any subgroup (even just a multiplication-closed subset).
-- f is an arbitrary function on the ambient type, homomorphic on S.
-- A surjective homomorphism on S necessarily takes the identity to (0,0).
-- We keep that last property explicit, as it is automatic for group maps.
theorem no_class_two_quotient64
    (S : G64 → Prop) (f : G64 → Fin 4 × Fin 4)
    (closed : ∀ x y, S x → S y → S (mul64 x y))
    (hom : ∀ x y, S x → S y → f (mul64 x y)=addTarget (f x) (f y))
    (idmap : f one64=(0,0))
    (class2 : ∀ x y z, S x → S y → S z → comm64 (comm64 x y) z=one64)
    (surj : ∀ t : Fin 4 × Fin 4, ∃ x, S x ∧ f x=t) : False := by
  obtain ⟨x,hx,fx⟩ := surj (1,0)
  obtain ⟨y,hy,fy⟩ := surj (0,1)
  have key : ∀ z, S z → delta64 z=(0,0) → addTarget (f z) (f z)=(0,0) := by
    intro z hz hdz
    rw [← hom z z hz hz,kernel_square64 z hdz,idmap]
  have dx : delta64 x ≠ (0,0) := by
    intro h
    have e := key x hx h
    rw [fx] at e
    exact (by decide : addTarget (1,0) (1,0) ≠ (0,0)) e
  have dy : delta64 y ≠ (0,0) := by
    intro h
    have e := key y hy h
    rw [fy] at e
    exact (by decide : addTarget (0,1) (0,1) ≠ (0,0)) e
  have dxy : delta64 x ≠ delta64 y := by
    intro h
    have e := key (mul64 x y) (closed x y hx hy) (delta_equal_product_zero x y h)
    rw [hom x y hx hy,fx,fy] at e
    exact (by decide : addTarget (addTarget (1,0) (0,1)) (addTarget (1,0) (0,1)) ≠ (0,0)) e
  have hd := nonzero_distinct_det (red x.A) (red x.B) (red y.A) (red y.B) dx dy dxy
  rcases determinant64 x y hd with h|h
  · exact h (class2 x y x hx hy hx)
  · exact h (class2 x y y hx hy hy)

-- Explicit enumeration/bijection of the 64-element domain.
def pack64 (x : G64) : Fin 64 :=
  ⟨x.A.val+4*x.B.val+16*x.U.val+32*x.V.val,by omega⟩
def unpack64 (x : Fin 64) : G64 :=
  ⟨⟨x.val%4,by omega⟩,⟨(x.val/4)%4,by omega⟩,
   ⟨(x.val/16)%2,by omega⟩,⟨(x.val/32)%2,by omega⟩⟩

theorem pack_unpack64 (x : Fin 64) : pack64 (unpack64 x)=x := by decide +revert

theorem unpack_pack64 (x : G64) : unpack64 (pack64 x)=x := by
  cases x; decide +revert

#print axioms assoc
#print axioms one_left
#print axioms one_right
#print axioms inv_left
#print axioms inv_right
#print axioms triple
#print axioms triple_diagonal_left
#print axioms triple_diagonal_right
#print axioms left_determinant_obstruction
#print axioms right_determinant_obstruction
#print axioms exponent_trap
#print axioms red_add
#print axioms binom_add
#print axioms mat64_mul
#print axioms binary_independence
#print axioms assoc64
#print axioms one_left64
#print axioms one_right64
#print axioms inv_left64
#print axioms inv_right64
#print axioms target64_mul
#print axioms target64_surj
#print axioms exp4_64
#print axioms kernel_square64
#print axioms determinant64
#print axioms no_class_two_quotient64
#print axioms pack_unpack64
#print axioms unpack_pack64
end HalasiCompact75
