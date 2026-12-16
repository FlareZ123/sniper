import Std

namespace CriticalPhase73

set_option linter.unusedSimpArgs false

/-- Congruence as divisibility of a difference. Works also for negative targets. -/
def Cong (n x y : Int) : Prop := n ∣ x-y

theorem cong_refl (n x : Int) : Cong n x x := by
  exact ⟨0, by simp [Cong]⟩

theorem cong_symm {n x y : Int} : Cong n x y → Cong n y x := by
  intro h
  obtain ⟨a,ha⟩ := h
  exact ⟨-a, by rw [Int.mul_neg]; omega⟩

theorem cong_trans {n x y z : Int} : Cong n x y → Cong n y z → Cong n x z := by
  rintro ⟨a,ha⟩ ⟨b,hb⟩
  exact ⟨a+b, by rw [Int.mul_add]; omega⟩

theorem cong_mul_left {n x y : Int} (a : Int) : Cong n x y → Cong n (a*x) (a*y) := by
  rintro ⟨b,hb⟩
  exact ⟨a*b, by rw [← Int.mul_sub,hb]; simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]⟩

theorem cong_mul_right {n x y : Int} (a : Int) : Cong n x y → Cong n (x*a) (y*a) := by
  intro h
  simpa [Int.mul_comm] using cong_mul_left a h

theorem cong_add {n x y u v : Int} : Cong n x y → Cong n u v → Cong n (x+u) (y+v) := by
  rintro ⟨a,ha⟩ ⟨b,hb⟩
  exact ⟨a+b, by rw [Int.mul_add]; omega⟩

theorem cong_sub {n x y u v : Int} : Cong n x y → Cong n u v → Cong n (x-u) (y-v) := by
  rintro ⟨a,ha⟩ ⟨b,hb⟩
  exact ⟨a-b, by rw [Int.mul_sub]; omega⟩

/-- Changing a primitive congruence row by a unit preserves its kernel and
    multiplies the target by the inverse unit. -/
theorem unit_phase_iff (n a b x p : Int) (hu : Cong n (a*b) 1) :
    Cong n (a*x) p ↔ Cong n x (b*p) := by
  constructor
  · intro h
    have H := cong_mul_left b h
    have H' := cong_mul_right x hu
    have HH : Cong n (b*(a*x)) x := by
      simpa only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm, Int.one_mul, Int.mul_one] using H'
    exact cong_trans (cong_symm HH) H
  · intro h
    have H := cong_mul_left a h
    have H' := cong_mul_right p hu
    have HH : Cong n (a*(b*p)) p := by simpa [Int.mul_assoc] using H'
    exact cong_trans H HH

theorem unit_kernel_iff (n a b x : Int) (hu : Cong n (a*b) 1) :
    Cong n (a*x) 0 ↔ Cong n x 0 := by
  simpa using unit_phase_iff n a b x 0 hu

/-- Explicit two-coordinate row, used to identify a unit orbit from its
    kernel. No finiteness assumption about the integer vectors. -/
def dot (c u : Int × Int) : Int := c.1*u.1+c.2*u.2

def submul (u : Int × Int) (a : Int) (v : Int × Int) : Int × Int :=
  (u.1-a*v.1,u.2-a*v.2)

theorem dot_submul (c u v : Int × Int) (a : Int) :
    dot c (submul u a v) = dot c u - a*dot c v := by
  simp [dot, submul, Int.mul_sub, Int.mul_add, Int.mul_left_comm, Int.mul_assoc]
  omega

/-- If two rows have equal kernels and a vector evaluating to 1 in the first
    row is given, the second is a scalar multiple modulo n on EVERY vector. -/
theorem equal_kernel_scalar (n : Int) (c d u0 : Int × Int)
    (h0 : Cong n (dot c u0) 1)
    (hk : ∀ u, Cong n (dot c u) 0 ↔ Cong n (dot d u) 0) :
    ∀ u, Cong n (dot d u) (dot d u0 * dot c u) := by
  intro u
  have h := cong_mul_left (dot c u) h0
  have h' := cong_sub (cong_refl n (dot c u)) h
  have h'' : Cong n (dot c (submul u (dot c u) u0)) 0 := by
    rw [dot_submul]
    simpa using h'
  have hd := (hk (submul u (dot c u) u0)).mp h''
  rw [dot_submul] at hd
  change n ∣ (dot d u - dot c u * dot d u0) - 0 at hd
  simpa [Cong, Int.mul_comm] using hd

/-- Surjectivity of both rows implies the scalar has an inverse modulo n. -/
theorem equal_kernel_unit (n : Int) (c d u0 v0 : Int × Int)
    (hc : Cong n (dot c u0) 1) (hd : Cong n (dot d v0) 1)
    (hk : ∀ u, Cong n (dot c u) 0 ↔ Cong n (dot d u) 0) :
    Cong n (dot d u0 * dot c v0) 1 :=
  cong_trans (cong_symm (equal_kernel_scalar n c d u0 hc hk v0)) hd

/-- The same orbit classification in any finite dimension, with the actual
    row-vector dot product defined recursively, not an abstract axiom. -/
def dotN : (r : Nat) → (Fin r → Int) → (Fin r → Int) → Int
  | 0, _, _ => 0
  | r+1, c, u => c 0 * u 0 + dotN r (fun i => c i.succ) (fun i => u i.succ)

theorem dotN_submul (r : Nat) (c u v : Fin r → Int) (a : Int) :
    dotN r c (fun i => u i - a*v i) = dotN r c u - a*dotN r c v := by
  induction r with
  | zero => simp [dotN]
  | succ r ih =>
    simp only [dotN, ih, Int.mul_sub, Int.mul_add, Int.mul_left_comm, Int.mul_assoc]
    omega

theorem equal_kernel_scalarN (r : Nat) (n : Int) (c d u0 : Fin r → Int)
    (h0 : Cong n (dotN r c u0) 1)
    (hk : ∀ u, Cong n (dotN r c u) 0 ↔ Cong n (dotN r d u) 0) :
    ∀ u, Cong n (dotN r d u) (dotN r d u0 * dotN r c u) := by
  intro u
  have h := cong_mul_left (dotN r c u) h0
  have h' := cong_sub (cong_refl n (dotN r c u)) h
  have h'' : Cong n (dotN r c (fun i => u i - dotN r c u * u0 i)) 0 := by
    rw [dotN_submul]
    simpa using h'
  have hd := (hk (fun i => u i - dotN r c u * u0 i)).mp h''
  rw [dotN_submul] at hd
  change n ∣ (dotN r d u - dotN r c u * dotN r d u0) - 0 at hd
  simpa [Cong, Int.mul_comm] using hd

theorem equal_kernel_unitN (r : Nat) (n : Int) (c d u0 v0 : Fin r → Int)
    (hc : Cong n (dotN r c u0) 1) (hd : Cong n (dotN r d v0) 1)
    (hk : ∀ u, Cong n (dotN r c u) 0 ↔ Cong n (dotN r d u) 0) :
    Cong n (dotN r d u0 * dotN r c v0) 1 :=
  cong_trans (cong_symm (equal_kernel_scalarN r n c d u0 hc hk v0)) hd

/-- GCD multiplier bound used to control exceptional moduli for a varying
    nonzero target: gcd(p B,n) divides gcd(p,n) gcd(B,n). -/
theorem frequency_gcd_bound (n p B : Int) :
    (p*B).gcd n ∣ p.gcd n * B.gcd n :=
  Int.gcd_mul_left_dvd_mul_gcd n p B

/-- A residue-order constraint: if a primitive row is evaluated on w0 to
    ell*z with ell dividing n, and y completes the row with gcd(y,ell)=1,
    then the value of the second coefficient gamma has the same gcd with ell
    as the target p. Here the exact congruence is written with a witness. -/
theorem sparse_lift_iff (a ell beta gamma z y0 j p r : Int)
    (he : ell ≠ 0) (hr : p-gamma*y0 = ell*r) :
    Cong (a*ell) (beta*(ell*z)+gamma*(y0+ell*j)) p ↔
      Cong a (beta*z+gamma*j) r := by
  have H : beta*(ell*z)+gamma*(y0+ell*j)-p = ell*(beta*z+gamma*j-r) := by
    simp only [Int.mul_add, Int.mul_sub, Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have Hr : p-gamma*y0 = r*ell := by simpa [Int.mul_comm] using hr
    omega
  change (a*ell ∣ beta*(ell*z)+gamma*(y0+ell*j)-p) ↔ a ∣ beta*z+gamma*j-r
  rw [H, Int.mul_comm a ell, Int.mul_dvd_mul_iff_left he]

/-- Parallel incidence requires the large factor ell to divide the target. -/
theorem parallel_requires_divisor (a ell beta z p : Int)
    (h : Cong (a*ell) (beta*(ell*z)) p) : ell ∣ p := by
  obtain ⟨j,hj⟩ := h
  refine ⟨beta*z-a*j, ?_⟩
  simp only [Int.mul_sub, Int.mul_assoc, Int.mul_left_comm, Int.mul_comm] at *
  omega

/-- Determinant in a unimodular basis: det(w,u)=gamma*det(w,v).
    It explains the bounded nonzero transverse coordinate in the sparse count. -/
def det (u v : Int × Int) : Int := u.1*v.2-u.2*v.1

def lin (w v : Int × Int) (beta gamma : Int) : Int × Int :=
  (beta*w.1+gamma*v.1,beta*w.2+gamma*v.2)

theorem det_lin (w v : Int × Int) (beta gamma : Int) :
    det w (lin w v beta gamma) = gamma*det w v := by
  simp only [det, lin, Int.mul_add, Int.mul_sub, Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  omega

#print axioms cong_refl
#print axioms cong_symm
#print axioms cong_trans
#print axioms cong_mul_left
#print axioms cong_mul_right
#print axioms cong_add
#print axioms cong_sub
#print axioms unit_phase_iff
#print axioms unit_kernel_iff
#print axioms dot_submul
#print axioms equal_kernel_scalar
#print axioms equal_kernel_unit
#print axioms dotN_submul
#print axioms equal_kernel_scalarN
#print axioms equal_kernel_unitN
#print axioms frequency_gcd_bound
#print axioms sparse_lift_iff
#print axioms parallel_requires_divisor
#print axioms det_lin

end CriticalPhase73
