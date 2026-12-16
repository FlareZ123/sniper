import Std

namespace PairRelation21

-- All bilinear values are in F2. These algebra lemmas are dimension independent.
theorem pair_isotropic {V : Type} (add : V -> V -> V)
    (omega : V -> V -> Bool) (H : V -> V)
    (linR : forall x y z, omega x (add y z) = Bool.xor (omega x y) (omega x z))
    (linL : forall x y z, omega (add x y) z = Bool.xor (omega x z) (omega y z))
    (symmetr : forall y v, Bool.xor (omega y (H v)) (omega (H y) v) = omega y v)
    (y v r s : V) (hs : omega y s = false) (hr : omega r v = false) :
    Bool.xor (Bool.xor (omega y (add (H v) s)) (omega (add (H y) r) v)) (omega y v) = false := by
  rw [linR, linL, hs, hr]
  simp only [Bool.xor_false]
  rw [symmetr]
  cases omega y v <;> rfl

-- The three projection kernels that enter the dimension bound.
theorem second_kernel_isotropic {V : Type} (omega : V -> V -> Bool) (zero : V)
    (zL : forall v, omega zero v = false) (zR : forall v, omega v zero = false)
    (y v : V)
    (h : Bool.xor (Bool.xor (omega y zero) (omega zero v)) (omega y v) = false) :
    omega y v = false := by simpa [zL, zR] using h

theorem sum_kernel_isotropic {V : Type} (omega : V -> V -> Bool) (y v : V)
    (h : Bool.xor (Bool.xor (omega y v) (omega y v)) (omega y v) = false) :
    omega y v = false := by
  cases e : omega y v <;> simp_all

-- Pair form is nondegenerate whenever the original symplectic form is.
theorem pair_nondegenerate {V : Type} (omega : V -> V -> Bool) (zero : V)
    (zL : forall v, omega zero v = false) (zR : forall v, omega v zero = false)
    (nd : forall x, (forall v, omega x v = false) -> x = zero)
    (y z : V)
    (h : forall a b, Bool.xor (Bool.xor (omega y b) (omega z a)) (omega y a) = false) :
    y = zero /\ z = zero := by
  have hy : y = zero := nd y (by
    intro b
    simpa [zR] using h zero b)
  subst y
  exact ⟨rfl, nd z (by intro a; simpa [zL,zR] using h a zero)⟩

-- q(v)=omega(v,Hv) is a quadratic refinement of omega.
theorem quadratic_polar {V : Type} (add : V -> V -> V)
    (omega : V -> V -> Bool) (H : V -> V)
    (linR : forall x y z, omega x (add y z) = Bool.xor (omega x y) (omega x z))
    (linL : forall x y z, omega (add x y) z = Bool.xor (omega x z) (omega y z))
    (hlin : forall x y, H (add x y) = add (H x) (H y))
    (symmetr : forall y v, Bool.xor (omega y (H v)) (omega v (H y)) = omega y v)
    (y v : V) :
    omega (add y v) (H (add y v)) =
      Bool.xor (Bool.xor (omega y (H y)) (omega v (H v))) (omega y v) := by
  rw [hlin, linL, linR, linR, ← symmetr y v]
  generalize omega y (H y) = a
  generalize omega y (H v) = b
  generalize omega v (H y) = c
  generalize omega v (H v) = d
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

-- Consequences of the independently derived kernel identity.
theorem low_rank_tail (n d t rho r q : Nat)
    (h : r + 2*t = n+d+rho) (ht : t <= q) :
    n+d <= r+2*q := by omega

theorem high_rank_tail (n u v r q : Nat)
    (h : r+u+v=2*n) (hu : u<=q) (hv : v<=q) :
    2*n <= r+2*q := by omega

theorem joint_intersection_threshold (n d t rho u r : Nat)
    (hd : d <= 2*n) (h : r+2*t=n+d+rho)
    (hu : u+d=n+t) (hr : r<=n+1) :
    (2*n-d)/2 <= u := by omega

end PairRelation21

#print axioms PairRelation21.pair_isotropic
#print axioms PairRelation21.second_kernel_isotropic
#print axioms PairRelation21.sum_kernel_isotropic
#print axioms PairRelation21.pair_nondegenerate
#print axioms PairRelation21.quadratic_polar
#print axioms PairRelation21.low_rank_tail
#print axioms PairRelation21.high_rank_tail
#print axioms PairRelation21.joint_intersection_threshold
