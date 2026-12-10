import Std
open Lean.Grind

namespace ActiveBridge77

-- Support digits in the diagonal binary cubic: 1=x-axis, 2=y-axis, 3=both.
def bases : List (Nat × Nat) := [(1,2),(1,3),(2,1),(2,3),(3,1),(3,2),(3,3)]
def supportGood (a b c : Nat × Nat) : Bool :=
  (a.1 &&& b.1 &&& c.1 != 0) && (a.2 &&& b.2 &&& c.2 != 0) &&
  [a.1 &&& b.2 &&& c.2, a.2 &&& b.1 &&& c.2, a.2 &&& b.2 &&& c.1].all
    (fun z => z == 0 || z == 3)
def swapDigit (x : Nat) : Nat := ((x &&& 1) <<< 1) ||| ((x &&& 2) >>> 1)
def swapPair (x : Nat × Nat) : Nat × Nat := (swapDigit x.1, swapDigit x.2)
def codePair (x : Nat × Nat) : Nat := 4*x.1+x.2
def key (a b c : Nat × Nat) : Nat :=
  let u := codePair a
  let v := codePair b
  let w := codePair c
  let lo := min u (min v w)
  let hi := max u (max v w)
  lo*256+(u+v+w-lo-hi)*16+hi
def canonical (a b c : Nat × Nat) : Nat :=
  min (key a b c) (key (swapPair a) (swapPair b) (swapPair c))

theorem diagonal_support_table :
  bases.all (fun a => bases.all (fun b => bases.all (fun c =>
    !supportGood a b c || [1638,1639,1918,4095].contains (canonical a b c)))) = true := by decide

-- Universal polynomial identities over an arbitrary commutative ring.
def concD {K : Type} [CommRing K] (a b c d : K) : K :=
  a*b*c-a*b*d-a*c*d+a*d+b*c*d-b*c

theorem diagonal_cycle_identity {K : Type} [CommRing K] (a b c d t : K) :
    (t^2*(1-a)^2*b-(1-b)^2*a)*(a*d-b*c)*(c-d) +
    (t^2*(a-c)^2*b*d-(b-d)^2*a*c)*(c-d)*(b-a) +
    (t^2*(c-1)^2*d-(d-1)^2*c)*(b-a)*(a*d-b*c) =
    -(t^2-1)*(concD a b c d)^2 := by
  unfold concD
  grind

theorem diagonal_concurrency {K : Type} [Field K] (a b c d t u v w : K)
    (ht : t^2-1 ≠ 0)
    (h12 : t^2*(b-a)*(u-v)=t^2*(1-a)^2*b-(1-b)^2*a)
    (h23 : t^2*(a*d-b*c)*(v-w)=t^2*(a-c)^2*b*d-(b-d)^2*a*c)
    (h31 : t^2*(c-d)*(w-u)=t^2*(c-1)^2*d-(d-1)^2*c) :
    concD a b c d=0 := by
  have h : -(t^2-1)*(concD a b c d)^2=0 := by
    rw [← diagonal_cycle_identity]
    rw [← h12, ← h23, ← h31]
    grind
  grind

-- Explicit intersection in the nonparallel case after m1=(1,1).
theorem diagonal_intersection {K : Type} [Field K] (a b c d t : K)
    (ht : t≠0) (hab : a-b≠0) (h : concD a b c d=0) :
    let x := a*(b-1)*(1-t)/(t*(a-b))
    let y := b*(a-1)*(1-t)/(a-b)
    y-1=t*(x-1) ∧ a*(y-b)=t*b*(x-a) ∧ c*(y-d)=t*d*(x-c) := by
  dsimp
  unfold concD at h
  grind

-- Cleared mean equations. The product condition is the mixed two-mode
-- zero condition for the weighted diagonal cubic.
theorem diagonal_mean_pair {K : Type} [Field K]
    (xi xj xk yi yj yk t rho sj sk : K) (hxi : xi≠0)
    (hprod : rho*t^2*yi*yj*yk= -xi*xj*xk)
    (hm : xi*(xj^2*(1-sj)+xk^2*(1-sk))+
       rho*yi*(yj^2*(1-t^2*sj)+yk^2*(1-t^2*sk)) =
       2*(xi*xj*xk+rho*yi*yj*yk)) :
    t^2*(xj*yk-xk*yj)*(xj*yj*sj-xk*yk*sk) =
      t^2*(xj-xk)^2*yj*yk-(yj-yk)^2*xj*xk := by
  have h : xi*(t^2*(xj*yk-xk*yj)*(xj*yj*sj-xk*yk*sk) -
      (t^2*(xj-xk)^2*yj*yk-(yj-yk)^2*xj*xk)) =
      -(t^2*yj*yk)*(xi*(xj^2*(1-sj)+xk^2*(1-sk))+
       rho*yi*(yj^2*(1-t^2*sj)+yk^2*(1-t^2*sk))-
       2*(xi*xj*xk+rho*yi*yj*yk)) +
      (rho*t^2*yi*yj*yk+xi*xj*xk)*
      (yj^2*(1-t^2*sj)+yk^2*(1-t^2*sk)-2*yj*yk) := by grind
  rw [hprod, hm] at h
  grind

-- For two solutions of the mean/diff equations, a nonparallel mean pair
-- forces both squared-amplitude differences to vanish.
theorem diagonal_unique_pair {K : Type} [Field K]
    (xi xj xk yi yj yk t rho ej ek : K)
    (hxi : xi≠0) (hxj : xj≠0) (hxk : xk≠0)
    (hyj : yj≠0) (hyk : yk≠0) (ht : t≠0) (htp : t+1≠0)
    (hdet : xj*yk-xk*yj≠0)
    (hprod : rho*t^2*yi*yj*yk = -xi*xj*xk)
    (hm : t^2*(xj*yk-xk*yj)*(xj*yj*ej-xk*yk*ek)=0)
    (hd : xi*(xj^2*ej-xk^2*ek)+rho*t^3*yi*(yj^2*ej-yk^2*ek)=0) :
    ej=0 ∧ ek=0 := by
  have he : xj*yj*ej=xk*yk*ek := by grind
  have h : t^2*xi*(t+1)*(xj*yk-xk*yj)*(xj*yj*ej) =
      t^2*yj*yk*(xi*(xj^2*ej-xk^2*ek)+rho*t^3*yi*(yj^2*ej-yk^2*ek)) -
      t^3*(rho*t^2*yi*yj*yk+xi*xj*xk)*(yj^2*ej-yk^2*ek) +
      t^2*xi*(t*xj*yk-xk*yj)*(xj*yj*ej-xk*yk*ek) := by grind
  rw [hd,hprod,he] at h
  have hz : t^2*xi*(t+1)*(xj*yk-xk*yj)*(xk*yk*ek)=0 := by
    rw [h]
    grind
  clear h hm hd hprod
  have hnon : t^2*xi*(t+1)*(xj*yk-xk*yj) ≠ 0 := by grind
  have hz' : xk*yk*ek=0 := (Field.of_mul_eq_zero hz).resolve_left hnon
  have hxkyk : xk*yk≠0 := by grind
  have hk : ek=0 := (Field.of_mul_eq_zero hz').resolve_left hxkyk
  have hjz : xj*yj*ej=0 := by rw [he,hk]; grind
  have hxjyj : xj*yj≠0 := by grind
  have hj : ej=0 := (Field.of_mul_eq_zero hjz).resolve_left hxjyj
  exact ⟨hj,hk⟩

-- Singular cubic x^2 y, with regular row means and differences.
def concS {K : Type} [CommRing K] (r1 r2 r3 x1 x2 x3 : K) : K :=
  x1*(r2-r3)+x2*(r3-r1)+x3*(r1-r2)
theorem singular_cycle_identity {K : Type} [CommRing K] (r1 r2 r3 x1 x2 x3 : K) :
    (x1-x2)^2*(r2-r3)*(r3-r1) +
    (x2-x3)^2*(r3-r1)*(r1-r2) +
    (x3-x1)^2*(r1-r2)*(r2-r3) =
    -(concS r1 r2 r3 x1 x2 x3)^2 := by
  unfold concS
  grind

theorem singular_concurrency {K : Type} [Field K] (r1 r2 r3 x1 x2 x3 R u v w : K)
    (hR : R≠0)
    (h12 : (r1-r2)*(u-v)=R*(x1-x2)^2)
    (h23 : (r2-r3)*(v-w)=R*(x2-x3)^2)
    (h31 : (r3-r1)*(w-u)=R*(x3-x1)^2) :
    concS r1 r2 r3 x1 x2 x3=0 := by
  have h : R*(-(concS r1 r2 r3 x1 x2 x3)^2)=0 := by
    rw [← singular_cycle_identity]
    have he : R*((x1-x2)^2*(r2-r3)*(r3-r1) +
      (x2-x3)^2*(r3-r1)*(r1-r2)+(x3-x1)^2*(r1-r2)*(r2-r3)) =
      (R*(x1-x2)^2)*(r2-r3)*(r3-r1)+
      (R*(x2-x3)^2)*(r3-r1)*(r1-r2)+(R*(x3-x1)^2)*(r1-r2)*(r2-r3) := by grind
    rw [he,← h12,← h23,← h31]
    grind
  grind

theorem singular_intersection {K : Type} [Field K] (r1 r2 r3 x1 x2 x3 delta : K)
    (hr : r1-r2≠0) (h : concS r1 r2 r3 x1 x2 x3=0) :
    let x := delta*(x1-x2)/(r1-r2)
    let y := (r1+delta)*x-delta*x1
    y=(r2+delta)*x-delta*x2 ∧ y=(r3+delta)*x-delta*x3 := by
  dsimp
  unfold concS at h
  grind

theorem singular_mean_pair {K : Type} [Field K]
    (ri rj rk xj xk delta R sj sk : K)
    (hR : R=ri+rj+rk) (hd : 2*delta= -R)
    (hm : xj^2*(ri+2*rj)*(1-sj)-2*delta*xj^2*sj +
          xk^2*(ri+2*rk)*(1-sk)-2*delta*xk^2*sk = 2*xj*xk*R) :
    (rj-rk)*((xj^2*sj-xj^2)-(xk^2*sk-xk^2))=R*(xj-xk)^2 := by grind

theorem singular_unique_pair {K : Type} [Field K] (rj rk xj xk delta ej ek : K)
    (hdet : rj-rk≠0) (hxj : xj≠0) (hxk : xk≠0) (h2 : (2:K)≠0)
    (hm : (rj-rk)*(xj^2*ej-xk^2*ek)=0)
    (hd : (rj-rk+delta)*xj^2*ej-(rk-rj+delta)*xk^2*ek=0) :
    ej=0 ∧ ek=0 := by grind

-- A common point on the three affine mean/difference lines gives a
-- second solution of the noncross equations. These identities are for
-- an arbitrary symmetric ternary form on a two-dimensional space.
abbrev Vec (K : Type) := K × K
def vsub {K : Type} [Ring K] (x y : Vec K) : Vec K := (x.1-y.1,x.2-y.2)
def tri {K : Type} [CommRing K] (a b c d : K) (u v w : Vec K) : K :=
  a*u.1*v.1*w.1 + b*(u.1*v.1*w.2+u.1*v.2*w.1+u.2*v.1*w.1) +
  c*(u.1*v.2*w.2+u.2*v.1*w.2+u.2*v.2*w.1) + d*u.2*v.2*w.2

theorem common_point_mean {K : Type} [CommRing K] (a b c d : K) (z m n v : Vec K) :
  tri a b c d z m m - tri a b c d z (vsub v m) (vsub v m) +
  tri a b c d z n n - tri a b c d z (vsub v n) (vsub v n) =
  2*tri a b c d z m n - 2*tri a b c d z (vsub v m) (vsub v n) := by
  simp [tri,vsub]
  grind

theorem common_point_difference {K : Type} [CommRing K] (a b c d : K) (z m n v : Vec K) :
  tri a b c d z m m - tri a b c d z (vsub v m) (vsub v m) -
  tri a b c d z n n + tri a b c d z (vsub v n) (vsub v n) =
  2*(tri a b c d z m (vsub v n) - tri a b c d z n (vsub v m)) := by
  simp [tri,vsub]
  grind

theorem square_sign {K : Type} [Field K] (x y : K) (h : x^2=y^2) :
  x=y ∨ x= -y := by
  have hz : (x-y)*(x+y)=0 := by grind
  grind

theorem same_mean_line {K : Type} [Field K] (x y A : K) (hA : A≠0)
    (hm : A*(x^2+y^2)=2*A*x*y) : x=y := by
  have h : A*(x-y)^2=0 := by grind
  grind

-- Third diagonal support orbit: after signs are chosen so the first
-- coordinates of m1+d1 and m2+d2 equal x3, the second coordinates agree
-- and equal one of y3±v3.
theorem diagonal_axis_three {K : Type} [Field K]
    (x1 x2 x3 y3 u1 u2 v1 v2 v3 : K)
    (h2 : (2:K)≠0) (hy3 : y3≠0) (hv1 : v1≠0)
    (hu1 : u1=x3-x1) (hu2 : u2=x3-x2) (hs : v1^2=v2^2)
    (hc : x3*u1*u2+y3*v1*v2=0)
    (hm : x3*(x1^2-u1^2+x2^2-u2^2)-y3*(v1^2+v2^2)=2*x1*x2*x3)
    (hd : u1*(x2^2-u2^2-x3^2)+v1*(-v2^2-y3^2+v3^2)=0) :
    v2=v1 ∧ (v1=y3+v3 ∨ v1=y3-v3) := by
  have h1 : x3*u1*u2= -y3*v1^2 := by grind
  have hEq : y3*v1*(v2-v1)=0 := by grind
  have hne : y3*v1≠0 := by grind
  have hv : v2=v1 := by
    have hz := (Field.of_mul_eq_zero hEq).resolve_left hne
    grind
  have h3 : v1*((v1-y3)^2-v3^2)=0 := by grind
  have h4 := (Field.of_mul_eq_zero h3).resolve_left hv1
  have h5 : (v1-y3)^2=v3^2 := by grind
  rcases square_sign (v1-y3) v3 h5 with h | h <;> grind

#print axioms common_point_mean
#print axioms common_point_difference
#print axioms square_sign
#print axioms same_mean_line
#print axioms diagonal_axis_three
#print axioms diagonal_support_table
#print axioms diagonal_cycle_identity
#print axioms diagonal_concurrency
#print axioms diagonal_intersection
#print axioms diagonal_mean_pair
#print axioms diagonal_unique_pair
#print axioms singular_cycle_identity
#print axioms singular_concurrency
#print axioms singular_intersection
#print axioms singular_mean_pair
#print axioms singular_unique_pair

end ActiveBridge77
