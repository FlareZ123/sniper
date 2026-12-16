import Std

set_option warningAsError true
set_option maxHeartbeats 1000000

namespace MatricialCubic113

-- Coordinates modulo X^3 + c X^2 + b X + a, with constant coordinate retained.
abbrev Vec := Int × Int × Int

def mul (a b c : Int) (x y : Vec) : Vec :=
  let r0 := x.1*y.1
  let r1 := x.1*y.2.1+x.2.1*y.1
  let r2 := x.1*y.2.2+x.2.1*y.2.1+x.2.2*y.1
  let r3 := x.2.1*y.2.2+x.2.2*y.2.1
  let r4 := x.2.2*y.2.2
  (r0-a*r3+c*a*r4, r1-b*r3+(b*c-a)*r4, r2-c*r3+(c*c-b)*r4)

def coeffTest (u v w : Int) (x : Vec) : Prop :=
  w ∣ x.2.2 ∧ u*w ∣ w*x.2.1-v*x.2.2

def subringParams (a b c u v w : Int) : Prop :=
  (w ∣ u*u) ∧ (w ∣ u*v) ∧ (w ∣ v*v) ∧
  (u*w ∣ w*w*w*(b*c-a)-v*w*w*(b+c*c)+2*v*v*w*c-v*v*v)

def h1 (u : Int) : Vec := (0,u,0)
def h2 (v w : Int) : Vec := (0,v,w)

-- Certificate of the exact products whose membership controls subring closure.
theorem product11 (a b c u : Int) :
  mul a b c (h1 u) (h1 u) = (0,0,u*u) := by simp [mul,h1]

theorem product12 (a b c u v w : Int) :
  mul a b c (h1 u) (h2 v w) = (-a*u*w,-b*u*w,u*v-c*u*w) := by
  simp [mul,h1,h2]
  grind

theorem product22 (a b c v w : Int) :
  mul a b c (h2 v w) (h2 v w) =
  (-2*a*v*w+c*a*w*w, (b*c-a)*w*w-2*b*v*w, v*v-2*c*v*w+(c*c-b)*w*w) := by
  simp [mul,h2]
  grind

-- Key numerator equality; no division by w.
theorem product22_numerator (a b c v w : Int) :
  w*((b*c-a)*w*w-2*b*v*w)-v*(v*v-2*c*v*w+(c*c-b)*w*w) =
    w*w*w*(b*c-a)-v*w*w*(b+c*c)+2*v*v*w*c-v*v*v := by
  grind

-- Basic divisibility simplifications with arbitrary nonzero u,w.
theorem cancel_dvd (k x y : Int) (hk : k ≠ 0) :
    k*x ∣ k*y ↔ x ∣ y := by
  constructor
  · rintro ⟨q,hq⟩
    refine ⟨q, ?_⟩
    apply Int.eq_of_mul_eq_mul_left hk
    simpa [Int.mul_assoc] using hq
  · rintro ⟨q,hq⟩
    exact ⟨q, by simp [hq,Int.mul_assoc]⟩

-- Membership in the HNF lattice, arbitrary integer coordinates.
theorem hnf_membership (u v w x y : Int) (hw : w ≠ 0) :
  (w ∣ y ∧ u*w ∣ w*x-v*y) ↔ ∃ k l : Int, x = u*k+v*l ∧ y = w*l := by
  constructor
  · rintro ⟨⟨l,hl⟩,⟨k,hk⟩⟩
    refine ⟨k,l,?_,hl⟩
    apply Int.eq_of_mul_eq_mul_left hw
    grind
  · rintro ⟨k,l,rfl,rfl⟩
    refine ⟨⟨l,rfl⟩,⟨k,?_⟩⟩
    grind

theorem dvd_shift (w x k : Int) : w ∣ x + w*k ↔ w ∣ x := by
  constructor
  · intro h
    have hh := Int.dvd_sub h (Int.dvd_mul_right w k)
    simpa using hh
  · intro h
    exact Int.dvd_add h (Int.dvd_mul_right w k)

theorem product11_test (a b c u v w : Int) (hu : u ≠ 0) :
  coeffTest u v w (mul a b c (h1 u) (h1 u)) ↔
    w ∣ u*u ∧ w ∣ u*v := by
  rw [product11]
  unfold coeffTest
  simp only [Int.mul_zero,Int.zero_sub]
  have he : -(v*(u*u)) = u * (-(u*v)) := by grind
  rw [he, cancel_dvd u w (-(u*v)) hu]
  simp

theorem product12_test (a b c u v w : Int) (hu : u ≠ 0) :
  coeffTest u v w (mul a b c (h1 u) (h2 v w)) ↔
    w ∣ u*v ∧ w ∣ v*v := by
  rw [product12]
  unfold coeffTest
  have hfirst : u*v-c*u*w = u*v+w*(-c*u) := by grind
  have hsecond : w*(-b*u*w)-v*(u*v-c*u*w) =
    u*(-(v*v)+w*(-b*w+c*v)) := by grind
  rw [hsecond, cancel_dvd u w _ hu, dvd_shift]
  change (w ∣ u*v-c*u*w ∧ w ∣ -(v*v)) ↔ _
  rw [hfirst, dvd_shift]
  simp

theorem product22_test (a b c u v w : Int) :
  coeffTest u v w (mul a b c (h2 v w) (h2 v w)) ↔
    (w ∣ v*v) ∧ (u*w ∣ w*w*w*(b*c-a)-v*w*w*(b+c*c)+2*v*v*w*c-v*v*v) := by
  rw [product22]
  unfold coeffTest
  rw [product22_numerator]
  have he : v*v-2*c*v*w+(c*c-b)*w*w = v*v+w*(-2*c*v+(c*c-b)*w) := by grind
  rw [he, dvd_shift]

theorem three_products_iff (a b c u v w : Int) (hu : u ≠ 0) :
  (coeffTest u v w (mul a b c (h1 u) (h1 u)) ∧
   coeffTest u v w (mul a b c (h1 u) (h2 v w)) ∧
   coeffTest u v w (mul a b c (h2 v w) (h2 v w))) ↔ subringParams a b c u v w := by
  rw [product11_test a b c u v w hu, product12_test a b c u v w hu, product22_test]
  unfold subringParams
  grind

-- Universal closure for all integer vectors in the lattice, not just basis checks.
theorem subring_closed (a b c u v w : Int) (hu : u ≠ 0) (hw : w ≠ 0)
    (hp : subringParams a b c u v w) (x y : Vec)
    (hx : coeffTest u v w x) (hy : coeffTest u v w y) :
    coeffTest u v w (mul a b c x y) := by
  obtain ⟨kx,lx,hx1,hx2⟩ := (hnf_membership u v w x.2.1 x.2.2 hw).mp hx
  obtain ⟨ky,ly,hy1,hy2⟩ := (hnf_membership u v w y.2.1 y.2.2 hw).mp hy
  have h := (three_products_iff a b c u v w hu).mpr hp
  obtain ⟨k11,l11,h11a,h11b⟩ := (hnf_membership u v w _ _ hw).mp h.1
  obtain ⟨k12,l12,h12a,h12b⟩ := (hnf_membership u v w _ _ hw).mp h.2.1
  obtain ⟨k22,l22,h22a,h22b⟩ := (hnf_membership u v w _ _ hw).mp h.2.2
  rw [product11] at h11a h11b
  rw [product12] at h12a h12b
  rw [product22] at h22a h22b
  change 0 = u*k11+v*l11 at h11a
  change u*u = w*l11 at h11b
  change -b*u*w = u*k12+v*l12 at h12a
  change u*v-c*u*w = w*l12 at h12b
  change (b*c-a)*w*w-2*b*v*w = u*k22+v*l22 at h22a
  change v*v-2*c*v*w+(c*c-b)*w*w = w*l22 at h22b
  apply (hnf_membership u v w _ _ hw).mpr
  refine ⟨x.1*ky+y.1*kx+kx*ky*k11+(kx*ly+lx*ky)*k12+lx*ly*k22,
    x.1*ly+y.1*lx+kx*ky*l11+(kx*ly+lx*ky)*l12+lx*ly*l22,?_,?_⟩
  · calc
      _ = x.1*(u*ky+v*ly)+y.1*(u*kx+v*lx)+kx*ky*0+
          (kx*ly+lx*ky)*(-b*u*w)+lx*ly*((b*c-a)*w*w-2*b*v*w) := by
        simp only [mul,hx1,hx2,hy1,hy2]
        clear hp hx hy h h11a h11b h12a h12b h22a h22b
        grind (splits := 0)
      _ = _ := by
        rw [h12a,h22a,h11a]
        clear hp hx hy h h11b h12b h22b
        grind (splits := 0)
  · calc
      _ = x.1*(w*ly)+y.1*(w*lx)+kx*ky*(u*u)+
          (kx*ly+lx*ky)*(u*v-c*u*w)+lx*ly*(v*v-2*c*v*w+(c*c-b)*w*w) := by
        simp only [mul,hx1,hx2,hy1,hy2]
        clear hp hx hy h h11a h11b h12a h12b h22a h22b
        grind (splits := 0)
      _ = _ := by
        rw [h11b,h12b,h22b]
        clear hp hx hy h h11a h12a h22a
        grind (splits := 0)

theorem mul_associative (a b c : Int) (x y z : Vec) :
    mul a b c (mul a b c x y) z = mul a b c x (mul a b c y z) := by
  rcases x with ⟨x0,x1,x2⟩
  rcases y with ⟨y0,y1,y2⟩
  rcases z with ⟨z0,z1,z2⟩
  simp [mul]
  grind

theorem mul_one_left (a b c : Int) (x : Vec) : mul a b c (1,0,0) x = x := by
  rcases x with ⟨x0,x1,x2⟩
  simp [mul]

def power (a b c : Int) : Nat → Vec
  | 0 => (1,0,0)
  | n+1 => mul a b c (power a b c n) (0,1,0)

theorem power_add (a b c : Int) (m n : Nat) :
    power a b c (m+n) = mul a b c (power a b c m) (power a b c n) := by
  induction n with
  | zero =>
    rcases power a b c m with ⟨x0,x1,x2⟩
    simp [power,mul]
  | succ n ih =>
    change mul a b c (power a b c (m+n)) (0,1,0) =
      mul a b c (power a b c m) (mul a b c (power a b c n) (0,1,0))
    rw [ih,mul_associative]

theorem allowed_zero (a b c u v w : Int) : coeffTest u v w (power a b c 0) := by
  simp [power,coeffTest]

theorem allowed_add (a b c u v w : Int) (hu : u ≠ 0) (hw : w ≠ 0)
    (hp : subringParams a b c u v w) (m n : Nat)
    (hm : coeffTest u v w (power a b c m)) (hn : coeffTest u v w (power a b c n)) :
    coeffTest u v w (power a b c (m+n)) := by
  rw [power_add]
  exact subring_closed a b c u v w hu hw hp _ _ hm hn

end MatricialCubic113
#print axioms MatricialCubic113.product11
#print axioms MatricialCubic113.product12
#print axioms MatricialCubic113.product22
#print axioms MatricialCubic113.product22_numerator
#print axioms MatricialCubic113.cancel_dvd
#print axioms MatricialCubic113.hnf_membership

#print axioms MatricialCubic113.dvd_shift
#print axioms MatricialCubic113.product11_test
#print axioms MatricialCubic113.product12_test
#print axioms MatricialCubic113.product22_test
#print axioms MatricialCubic113.three_products_iff

#print axioms MatricialCubic113.subring_closed
#print axioms MatricialCubic113.mul_associative
#print axioms MatricialCubic113.mul_one_left
#print axioms MatricialCubic113.power_add
#print axioms MatricialCubic113.allowed_zero
#print axioms MatricialCubic113.allowed_add
