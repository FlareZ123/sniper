import Std

namespace SpannerDilation41

abbrev Vec (n : Nat) := Fin n → Int

def zeroV {n : Nat} : Vec n := fun _ => 0
def addV {n : Nat} (x y : Vec n) : Vec n := fun i => x i + y i
def negV {n : Nat} (x : Vec n) : Vec n := fun i => -x i
def smul {n : Nat} (a : Int) (x : Vec n) : Vec n := fun i => a * x i
def subV {n : Nat} (x y : Vec n) : Vec n := fun i => x i - y i

structure Bilinear (d c : Nat) where
  C : Vec d → Vec d → Vec c
  addL : ∀ x y z, C (addV x y) z = addV (C x z) (C y z)
  addR : ∀ x y z, C x (addV y z) = addV (C x y) (C x z)
  scaleL : ∀ a x y, C (smul a x) y = smul a (C x y)
  scaleR : ∀ a x y, C x (smul a y) = smul a (C x y)

structure Coord (d c : Nat) where
  x : Vec d
  z : Vec c

variable {d c : Nat} (F : Bilinear d c)

def B (x y : Vec d) : Vec c := subV (F.C x y) (F.C y x)
def one : Coord d c := ⟨zeroV, zeroV⟩
def mul (u v : Coord d c) : Coord d c :=
  ⟨addV u.x v.x, addV (addV u.z v.z) (F.C u.x v.x)⟩
def inv (u : Coord d c) : Coord d c :=
  ⟨negV u.x, addV (negV u.z) (F.C u.x u.x)⟩
def dilation (m : Int) (u : Coord d c) : Coord d c :=
  ⟨smul m u.x, smul (m*m) u.z⟩
def pow (u : Coord d c) : Nat → Coord d c
  | 0 => one
  | n+1 => mul F (pow u n) u

private theorem coord_ext {u v : Coord d c} (hx : u.x = v.x) (hz : u.z = v.z) : u = v := by
  cases u; cases v; simp_all

private theorem smul_zero {n : Nat} (v : Vec n) : smul 0 v = zeroV := by
  funext i; simp [smul,zeroV]

private theorem smul_neg_one {n : Nat} (v : Vec n) : smul (-1) v = negV v := by
  funext i; simp [smul,negV]

private theorem C_zeroL (y : Vec d) : F.C zeroV y = zeroV := by
  have h := F.scaleL 0 zeroV y
  simpa only [smul_zero] using h

private theorem C_zeroR (x : Vec d) : F.C x zeroV = zeroV := by
  have h := F.scaleR 0 x zeroV
  simpa only [smul_zero] using h

private theorem C_negL (x y : Vec d) : F.C (negV x) y = negV (F.C x y) := by
  simpa only [smul_neg_one] using F.scaleL (-1) x y

private theorem C_negR (x y : Vec d) : F.C x (negV y) = negV (F.C x y) := by
  simpa only [smul_neg_one] using F.scaleR (-1) x y

theorem mul_assoc (u v w : Coord d c) : mul F (mul F u v) w = mul F u (mul F v w) := by
  apply coord_ext
  · funext i; simp [mul,addV]; omega
  · change addV (addV (addV (addV u.z v.z) (F.C u.x v.x)) w.z) (F.C (addV u.x v.x) w.x) =
      addV (addV u.z (addV (addV v.z w.z) (F.C v.x w.x))) (F.C u.x (addV v.x w.x))
    rw [F.addL, F.addR]
    funext i; simp [addV]; omega

theorem one_mul (u : Coord d c) : mul F one u = u := by
  apply coord_ext
  · funext i; simp [mul,one,addV,zeroV]
  · change addV (addV zeroV u.z) (F.C zeroV u.x) = u.z
    rw [C_zeroL]; funext i; simp [addV,zeroV]

theorem mul_one (u : Coord d c) : mul F u one = u := by
  apply coord_ext
  · funext i; simp [mul,one,addV,zeroV]
  · change addV (addV u.z zeroV) (F.C u.x zeroV) = u.z
    rw [C_zeroR]; funext i; simp [addV,zeroV]

theorem mul_inv (u : Coord d c) : mul F u (inv F u) = one := by
  apply coord_ext
  · funext i; simp [mul,inv,one,addV,negV,zeroV]; omega
  · change addV (addV u.z (addV (negV u.z) (F.C u.x u.x))) (F.C u.x (negV u.x)) = zeroV
    rw [C_negR]; funext i; simp [addV,negV,zeroV]; omega

theorem inv_mul (u : Coord d c) : mul F (inv F u) u = one := by
  apply coord_ext
  · funext i; simp [mul,inv,one,addV,negV,zeroV]; omega
  · change addV (addV (addV (negV u.z) (F.C u.x u.x)) u.z) (F.C (negV u.x) u.x) = zeroV
    rw [C_negL]; funext i; simp [addV,negV,zeroV]; omega

theorem dilation_mul (m : Int) (u v : Coord d c) :
    dilation m (mul F u v) = mul F (dilation m u) (dilation m v) := by
  apply coord_ext
  · funext i; simp [dilation,mul,smul,addV,Int.mul_add]
  · change smul (m*m) (addV (addV u.z v.z) (F.C u.x v.x)) =
      addV (addV (smul (m*m) u.z) (smul (m*m) v.z)) (F.C (smul m u.x) (smul m v.x))
    rw [F.scaleL, F.scaleR]
    funext i; simp [smul,addV,Int.mul_add,Int.mul_assoc]

theorem pow_x (u : Coord d c) (n : Nat) : (pow F u n).x = smul (n : Int) u.x := by
  induction n with
  | zero => funext i; simp [pow,one,zeroV,smul]
  | succ n ih =>
    change addV (pow F u n).x u.x = smul (n.succ : Int) u.x
    rw [ih]; funext i; simp [smul,addV,Int.natCast_succ,Int.add_mul]

-- The doubled central-coordinate power formula avoids division and parity assumptions.
theorem pow_z_twice (u : Coord d c) (n : Nat) (i : Fin c) :
    2 * (pow F u n).z i = 2 * (n : Int) * u.z i + (n : Int) * ((n : Int)-1) * F.C u.x u.x i := by
  induction n with
  | zero => simp [pow,one,zeroV]
  | succ n ih =>
    change 2 * ((pow F u n).z i + u.z i + F.C (pow F u n).x u.x i) = _
    rw [pow_x, F.scaleL]
    simp [smul,Int.natCast_succ,Int.mul_add,Int.add_mul,Int.mul_sub,Int.sub_mul,Int.mul_assoc] at *
    omega

-- Conjugation by a group element has the stated actual coordinate action.
theorem conjugate (h u : Coord d c) :
    mul F (mul F h u) (inv F h) = ⟨u.x, addV u.z (B F h.x u.x)⟩ := by
  apply coord_ext
  · funext i; simp [mul,inv,addV,negV]; omega
  · change addV (addV (addV (addV h.z u.z) (F.C h.x u.x)) (addV (negV h.z) (F.C h.x h.x)))
      (F.C (addV h.x u.x) (negV h.x)) = addV u.z (B F h.x u.x)
    rw [F.addL, C_negR, C_negR]
    funext i; simp [addV,negV,B,subV]; omega

theorem B_scaleL (m : Int) (x y : Vec d) : B F (smul m x) y = smul m (B F x y) := by
  unfold B; rw [F.scaleL,F.scaleR]
  funext i; simp [smul,subV,Int.mul_sub]

theorem B_scaleR (m : Int) (x y : Vec d) : B F x (smul m y) = smul m (B F x y) := by
  unfold B; rw [F.scaleL,F.scaleR]
  funext i; simp [smul,subV,Int.mul_sub]

theorem B_addL (x y z : Vec d) : B F (addV x y) z = addV (B F x z) (B F y z) := by
  unfold B; rw [F.addL,F.addR]
  funext i; simp [subV,addV]; omega

theorem B_self (x : Vec d) : B F x x = zeroV := by
  funext i; simp [B,subV,zeroV]

-- Compatibility: D*(2*z-C(x,x)) lies in the integral commutator image.
-- For m=1+2*D*t the conjugator has projection t*h0; the equality is exact,
-- not merely a congruence in a quotient. This gives a period-m orbit line.
theorem compatible_power_is_dilation
    (s : Coord d c) (D t : Nat) (h0 : Vec d)
    (compat : B F h0 s.x = smul (D : Int) (subV (smul 2 s.z) (F.C s.x s.x)))
    (m : Nat) (hm : m = 1 + 2*D*t) :
    mul F (mul F (⟨smul (t : Int) h0, zeroV⟩ : Coord d c) (pow F s m))
      (inv F (⟨smul (t : Int) h0, zeroV⟩ : Coord d c)) = dilation (m : Int) s := by
  rw [conjugate]
  apply coord_ext
  · exact pow_x F s m
  · change addV (pow F s m).z (B F (smul (t : Int) h0) (pow F s m).x) = smul ((m : Int)*(m : Int)) s.z
    rw [pow_x, B_scaleL, B_scaleR, compat]
    funext i
    simp only [addV, smul, subV]
    have hp := pow_z_twice F s m i
    have hmi : (m : Int) = 1 + 2*(D : Int)*(t : Int) := by exact_mod_cast hm
    -- distribute products; a ring identity follows from the power equation and hmi.
    grind

theorem dilation_injective (m : Int) (hm : m ≠ 0) (u v : Coord d c)
    (h : dilation m u = dilation m v) : u = v := by
  apply coord_ext
  · funext i
    exact Int.eq_of_mul_eq_mul_left hm (congrArg (fun q : Coord d c => q.x i) h)
  · funext i
    exact Int.eq_of_mul_eq_mul_left (Int.mul_ne_zero hm hm) (congrArg (fun q : Coord d c => q.z i) h)

def Box (m : Int) (r : Coord d c) : Prop :=
  (∀ i, 0 ≤ r.x i ∧ r.x i < m) ∧ (∀ i, 0 ≤ r.z i ∧ r.z i < m*m)

-- Every element is uniquely a product of an element of the dilation subgroup
-- and a coordinate-box representative. This identifies the coset space with
-- the box of size m^d*(m^2)^c (no normality assumption).
theorem box_factor_exists (m : Int) (hm : 0 < m) (g : Coord d c) :
    ∃ q r : Coord d c, Box m r ∧ mul F (dilation m q) r = g := by
  let qx : Vec d := fun i => g.x i / m
  let rx : Vec d := fun i => g.x i % m
  let w : Vec c := subV g.z (F.C (smul m qx) rx)
  let qz : Vec c := fun i => w i / (m*m)
  let rz : Vec c := fun i => w i % (m*m)
  have hm2 := Int.mul_pos hm hm
  refine ⟨⟨qx,qz⟩,⟨rx,rz⟩,⟨?_,?_⟩,?_⟩
  · intro i; exact ⟨Int.emod_nonneg _ (Int.ne_of_gt hm),Int.emod_lt_of_pos _ hm⟩
  · intro i; exact ⟨Int.emod_nonneg _ (Int.ne_of_gt hm2),Int.emod_lt_of_pos _ hm2⟩
  · apply coord_ext
    · funext i; exact Int.mul_ediv_add_emod (g.x i) m
    · funext i
      have hd := Int.mul_ediv_add_emod (w i) (m*m)
      change m*m*(w i/(m*m)) + w i%(m*m) + F.C (smul m qx) rx i = g.z i
      rw [hd]; simp [w,subV]

theorem box_factor_unique (m : Int) (hm : 0 < m) (q r q' r' : Coord d c)
    (hr : Box m r) (hr' : Box m r')
    (he : mul F (dilation m q) r = mul F (dilation m q') r') : q = q' ∧ r = r' := by
  have hx : ∀ i, q.x i = q'.x i ∧ r.x i = r'.x i := by
    intro i
    have e := congrArg (fun g : Coord d c => g.x i) he
    change m*q.x i+r.x i = m*q'.x i+r'.x i at e
    have h1 := (Int.ediv_emod_unique (a := m*q.x i+r.x i) (q := q.x i) (r := r.x i) hm).2
      ⟨by omega, hr.1 i⟩
    have h2 := (Int.ediv_emod_unique (a := m*q.x i+r.x i) (q := q'.x i) (r := r'.x i) hm).2
      ⟨by omega, hr'.1 i⟩
    exact ⟨h1.1.symm.trans h2.1,h1.2.symm.trans h2.2⟩
  have hqx : q.x = q'.x := funext (fun i => (hx i).1)
  have hrx : r.x = r'.x := funext (fun i => (hx i).2)
  have hz : ∀ i, q.z i = q'.z i ∧ r.z i = r'.z i := by
    intro i
    have e := congrArg (fun g : Coord d c => g.z i) he
    change m*m*q.z i+r.z i+F.C (smul m q.x) r.x i = m*m*q'.z i+r'.z i+F.C (smul m q'.x) r'.x i at e
    rw [hqx,hrx] at e
    have hh : 0 < m*m := Int.mul_pos hm hm
    have h1 := (Int.ediv_emod_unique (a := m*m*q.z i+r.z i) (q := q.z i) (r := r.z i) hh).2
      ⟨by omega, hr.2 i⟩
    have h2 := (Int.ediv_emod_unique (a := m*m*q.z i+r.z i) (q := q'.z i) (r := r'.z i) hh).2
      ⟨by omega, hr'.2 i⟩
    exact ⟨h1.1.symm.trans h2.1,h1.2.symm.trans h2.2⟩
  exact ⟨coord_ext hqx (funext (fun i => (hz i).1)),coord_ext hrx (funext (fun i => (hz i).2))⟩

#print axioms dilation_injective
#print axioms box_factor_exists
#print axioms box_factor_unique
#print axioms mul_assoc
#print axioms one_mul
#print axioms mul_one
#print axioms mul_inv
#print axioms inv_mul
#print axioms dilation_mul
#print axioms pow_x
#print axioms pow_z_twice
#print axioms conjugate
#print axioms compatible_power_is_dilation

end SpannerDilation41
