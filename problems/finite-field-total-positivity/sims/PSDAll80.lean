import Std

/-! Elementary kernel-checked portions of the PSD5 all-odd-field theorem.
    Integer polynomial identities transfer to arbitrary fields of odd characteristic
    by polynomial evaluation. The torus, quadratic character, cohomology and
    orthogonal-group bridges are proved analytically in the manuscript. -/
namespace PSDAll80

-- Determinant and Laurent numerator identity (cleared denominators).
theorem det_factor (x y z : Int) :
    (1-x*x)*(1-y*y) - (z-x*y)^2 = 1-x*x-y*y-z*z+2*x*y*z := by grind

theorem torus_factor (u v w : Int) :
    4*u^2*v^2*w^2 - v^2*w^2*(u^2+1)^2 - u^2*w^2*(v^2+1)^2
      - u^2*v^2*(w^2+1)^2 + u*v*w*(u^2+1)*(v^2+1)*(w^2+1)
    = -(w-u*v)*(v*w-u)*(u*w-v)*(u*v*w-1) := by grind

theorem torus_Q (u a : Int) :
    (1-a)*(1-u^2*a) = (u*a)^2 + 1 - (u^2+1)*a := by grind

-- Complete two-coset squaring identity for arbitrary finite signed lists.
def pairSum (l r : List Int) : Int :=
    (l.flatMap fun a => r.map fun b => a*b).sum

theorem sum_mul_left (a : Int) (l : List Int) :
    (l.map fun b => a*b).sum = a*l.sum := by
  induction l with
  | nil => simp
  | cons b l ih => simp [ih, Int.mul_add]

theorem pairSum_eq (l r : List Int) : pairSum l r = l.sum*r.sum := by
  induction l with
  | nil => simp [pairSum]
  | cons a l ih =>
    unfold pairSum at ih ⊢
    simp [List.sum_append, sum_mul_left, ih, Int.add_mul]

theorem coset_square (l r : List Int) :
    4*(pairSum l l + pairSum r r) =
      2*((l.sum+r.sum)^2+(l.sum-r.sum)^2) := by
  simp only [pairSum_eq]
  grind

theorem zeros_torus (n : Int) :
    4+8*(n-2)+4*(n-2)^2-4*(n-2) = 4*(n^2-3*n+3) := by grind

-- Split and nonsplit moments. L is full Legendre moment, R square moment,
-- T is twice the square moment with the q term subtracted.
theorem split_moment (q R T : Int) (h : 2*R=T+q*(q-3)) :
    2*((q-2)^2+1+2*(q-3)+R) = 3*q^2-7*q-2+T := by grind

theorem nonsplit_moment (q R L T : Int)
    (h : 2*R=T+q*(q-3)) (hL : L=q^2-2*q-3) :
    -2*(q^2+1+L-R) = T-3*q^2+q+4 := by grind

-- Count numerator after boundary corrections and four pure boundary traces.
theorem split_count (q t : Int) :
    2*((q+1)^3-(q-1)^3) + (q-1)^3 + (3*q^2-7*q-2-4-t)
      +4*(q^2-5*q+7) = q^3+16*q^2-24*q+25-t := by grind

theorem nonsplit_count (q t : Int) :
    8*(3*(q+1)+1) + (q+1)^3 + (-4-t-3*q^2+q+4)
      +4*(q^2-q+1) = q^3+4*q^2+24*q+37-t := by grind

theorem zero_count (n : Int) :
    4*(n^2-3*n+3) + 4*(3*n+1) = 4*(n^2+4) := by grind

-- Rank-one quotient and arbitrary-rank-two formula: specialize n=3,
-- clearing denominator 2(q-e) and powers of two in M,L.
theorem rank_one_three (s : Int) :
    2*(3*s+6*s^2+4*s^3) = (2*s+1)^3-1 := by grind

theorem rank_two_split (q : Int) :
    (q^2+2*q-1)^3 - 8 - 4*(q+3)*(q^3-1) =
      (q-1)^2*(q+1)*(q+3)*(q^2+4*q+1) := by grind

theorem rank_two_nonsplit (q : Int) :
    (q^2+1)^3 - 8 - 4*(q+1)*(q^3-1) =
      (q+1)*(q-1)^3*(q^2+2*q+3) := by grind

-- Literal prime-field principal-minor condition. No imported count or trace.
def square (p : Nat) (a : Int) : Bool :=
  (List.range p).any fun r => ((r : Int)^2-a) % (p:Int) == 0

def diag (d i : Nat) : Int := if i<d then 1 else 0

def determinant (d : Nat) (x y z : Int) : Int :=
  let a := diag d 0; let b := diag d 1; let c := diag d 2
  a*b*c+2*x*y*z-a*z^2-b*y^2-c*x^2

def psd (p d : Nat) (x y z : Nat) : Bool :=
  let a := diag d 0; let b := diag d 1; let c := diag d 2
  square p (a*b-(x:Int)^2) && square p (a*c-(y:Int)^2) &&
  square p (b*c-(z:Int)^2) && square p (determinant d x y z)

def count (p d : Nat) (sing : Bool) : Nat :=
  let xs := List.range p
  ((xs.flatMap fun x => xs.flatMap fun y => xs.map fun z => (x,y,z)).filter
    fun (x,y,z) => psd p d x y z && (!sing || determinant d x y z % (p:Int) == 0)).length

def counts (p : Nat) (sing : Bool) : List Nat :=
  (List.range 4).map fun d => count p d sing

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_p3 : counts 3 false = [1,1,3,11] ∧ counts 3 true = [1,1,3,10] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_p5 : counts 5 false = [93,93,67,27] ∧ counts 5 true = [61,41,19,10] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_p7 : counts 7 false = [1,1,5,45] ∧ counts 7 true = [1,1,5,34] := by decide

-- Pure integer obstruction to a rational polynomial on a progression.
theorem all_pow_dvd_zero (b : Nat) (hb : 1 < b) (x : Int)
    (h : ∀ j : Nat, (b:Int)^j ∣ x) : x=0 := by
  by_cases hn : x = 0
  · exact hn
  · have hx : 0 < x.natAbs := by omega
    have hd := Int.natAbs_dvd_natAbs.mpr (h x.natAbs)
    rw [Int.natAbs_pow] at hd
    simp at hd
    have hl := Nat.le_of_dvd hx hd
    have hs : x.natAbs < b^x.natAbs := Nat.lt_pow_self hb
    omega

theorem pow_dvd_next (b : Int) (j : Nat) : b^j ∣ b^(j+1) := by
  rw [Int.pow_succ]; exact Int.dvd_mul_right _ _

theorem mod_limit_eq (b : Nat) (hb : 1 < b) (v : Nat → Int) (A M D C : Int)
    (rec : ∀ j, v (j+2)=A*v (j+1)-M*v j)
    (h : ∀ j, (b:Int)^j ∣ D*v j-C) : (A-M-1)*C=0 := by
  apply all_pow_dvd_zero b hb
  intro j
  have d0 := h j
  have d1 := Int.dvd_trans (pow_dvd_next b j) (h (j+1))
  have d2 := Int.dvd_trans (pow_dvd_next b j) (Int.dvd_trans (pow_dvd_next b (j+1)) (h (j+2)))
  have hd1 := Int.dvd_mul_of_dvd_right (b:=A) d1
  have hd0 := Int.dvd_mul_of_dvd_right (b:=M) d0
  have eq : D*v (j+2)-C - A*(D*v (j+1)-C) + M*(D*v j-C) = (A-M-1)*C := by
    rw [rec j]; grind
  rw [← eq]
  exact Int.dvd_add (Int.dvd_sub d2 hd1) hd0

theorem mod_limit_nonzero (b : Nat) (hb : 1 < b) (v : Nat → Int) (A M D C : Int)
    (rec : ∀ j, v (j+2)=A*v (j+1)-M*v j)
    (h : ∀ j, (b:Int)^j ∣ D*v j-C) (hc : C ≠ 0) : A=1+M := by
  have h0 := mod_limit_eq b hb v A M D C rec h
  have h1 := Int.mul_eq_zero.mp h0
  cases h1 with
  | inl h => omega
  | inr h => exact False.elim (hc h)

theorem trace_bound_contradiction (A M : Int) (hm : 1<M)
    (h : A^2 ≤ 4*M) : A≠1+M := by
  intro he
  have hpos : 0 < M-1 := by omega
  have hn : 0 < (M-1)^2 := by
    rw [Int.pow_succ, Int.pow_one]
    exact Int.mul_pos hpos hpos
  rw [he] at h
  grind

-- Cancellation of the prime 5, using only elementary integer remainder.
theorem five_mul_cancel (a u : Int) (hu : ¬ (5:Int) ∣ u)
    (h : (5:Int) ∣ a*u) : (5:Int) ∣ a := by
  rw [Int.dvd_iff_emod_eq_zero] at hu h ⊢
  rw [Int.mul_emod] at h
  have hu0 : 0 ≤ u % 5 := Int.emod_nonneg _ (by decide)
  have hu5 : u % 5 < 5 := Int.emod_lt_of_pos _ (by decide)
  have ha0 : 0 ≤ a % 5 := Int.emod_nonneg _ (by decide)
  have ha5 : a % 5 < 5 := Int.emod_lt_of_pos _ (by decide)
  have hr : u%5=1 ∨ u%5=2 ∨ u%5=3 ∨ u%5=4 := by omega
  rcases hr with hr | hr | hr | hr <;> rw [hr] at h <;> omega

theorem five_pow_cancel (n : Nat) (a u : Int) (hu : ¬ (5:Int) ∣ u)
    (h : (5:Int)^n ∣ a*u) : (5:Int)^n ∣ a := by
  induction n generalizing a with
  | zero => simp
  | succ n ih =>
    rw [Int.pow_succ] at h ⊢
    have h5 : (5:Int) ∣ (5:Int)^n * 5 := Int.dvd_mul_left _ _
    obtain ⟨c,hc⟩ := five_mul_cancel a u hu (Int.dvd_trans h5 h)
    rw [hc] at h ⊢
    have hh : (5:Int)*(5:Int)^n ∣ (5:Int)*(c*u) := by
      simpa [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm] using h
    have h' := (Int.mul_dvd_mul_iff_left (by decide : (5:Int) ≠ 0)).mp hh
    obtain ⟨e,he⟩ := ih c h'
    exact ⟨e, by rw [he]; grind⟩

theorem no_unit_modular_approx (v : Nat → Int) (A M D C : Int)
    (rec : ∀ j, v (j+2)=A*v (j+1)-M*v j)
    (hu : ∀ j, ¬ (5:Int) ∣ v j) (hD : D ≠ 0) (hm : 1 < M)
    (hb : A^2 ≤ 4*M) : ¬ ∀ j, (5:Int)^j ∣ D*v j-C := by
  intro h
  by_cases hc : C=0
  · have hh : ∀ j, (5:Int)^j ∣ D := by
      intro j
      apply five_pow_cancel j D (v j) (hu j)
      simpa [hc] using h j
    exact hD (all_pow_dvd_zero 5 (by decide) D hh)
  · exact trace_bound_contradiction A M hm hb
      (mod_limit_nonzero 5 (by decide) v A M D C rec h hc)

-- Horner evaluation for an arbitrary finite polynomial (any degree).
def evalPoly : List Int → Int → Int
  | [], _ => 0
  | a::r, x => a + x*evalPoly r x

theorem poly_constant_mod (l : List Int) (x : Int) : x ∣ evalPoly l x-evalPoly l 0 := by
  cases l with
  | nil => simp [evalPoly]
  | cons a r => exact ⟨evalPoly r x, by simp [evalPoly]; grind⟩

theorem polynomial_mod_approx (x D v : Int) (l : List Int)
    (h : D*(x-1)^3*v=evalPoly l x) : x ∣ D*v+evalPoly l 0 := by
  have hp := poly_constant_mod l x
  have h2 : x ∣ D*v+evalPoly l x := by
    rw [← h]
    exact ⟨D*v*(x^2-3*x+3), by grind⟩
  have hh := Int.dvd_sub h2 hp
  have he : D*v+evalPoly l x-(evalPoly l x-evalPoly l 0)=D*v+evalPoly l 0 := by grind
  rwa [he] at hh

theorem no_weighted_polynomial (v q : Nat → Int) (A M D : Int) (l : List Int)
    (rec : ∀ j, v (j+2)=A*v (j+1)-M*v j)
    (hu : ∀ j, ¬ (5:Int) ∣ v j) (hD : D≠0) (hm : 1<M)
    (hb : A^2 ≤ 4*M) (hq : ∀ j, (5:Int)^j ∣ q j) :
    ¬ ∀ j, D*(q j-1)^3*v j=evalPoly l (q j) := by
  intro h
  apply no_unit_modular_approx v A M D (-evalPoly l 0) rec hu hD hm hb
  intro j
  have hh := Int.dvd_trans (hq j) (polynomial_mod_approx (q j) D (v j) l (h j))
  simpa using hh

-- Recurrence for the p=5 Legendre trace. Direct modular unit proof.
def lucas : Nat → Int
  | 0 => 2
  | 1 => -2
  | n+2 => -2*lucas (n+1)-125*lucas n

theorem lucas_unit : ∀ n : Nat, ¬ (5:Int) ∣ lucas n
  | 0 => by decide
  | 1 => by decide
  | n+2 => by
    intro h
    have h125 : (5:Int) ∣ 125*lucas n := ⟨25*lucas n, by grind⟩
    have hd := Int.dvd_add h h125
    have hmul : (5:Int) ∣ lucas (n+1)*(-2) := by
      simp only [lucas] at hd
      have he : -2*lucas (n+1)-125*lucas n+125*lucas n=lucas (n+1)*(-2) := by grind
      rwa [he] at hd
    exact lucas_unit (n+1) (five_mul_cancel _ _ (by decide) hmul)

-- A fully integral proof of all-progression recurrence and trace bound.
structure Mat2 where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def Mat2.one : Mat2 := ⟨1,0,0,1⟩
def Mat2.mul (X Y : Mat2) : Mat2 :=
  ⟨X.a*Y.a+X.b*Y.c,X.a*Y.b+X.b*Y.d,
   X.c*Y.a+X.d*Y.c,X.c*Y.b+X.d*Y.d⟩
def Mat2.tr (X : Mat2) : Int := X.a+X.d
def Mat2.det (X : Mat2) : Int := X.a*X.d-X.b*X.c

theorem Mat2.mul_assoc (X Y Z : Mat2) : (X.mul Y).mul Z = X.mul (Y.mul Z) := by
  cases X; cases Y; cases Z; simp [Mat2.mul]; grind

theorem Mat2.mul_one (X : Mat2) : X.mul Mat2.one = X := by
  cases X; simp [Mat2.mul, Mat2.one]

theorem Mat2.det_mul (X Y : Mat2) : (X.mul Y).det=X.det*Y.det := by
  cases X; cases Y; simp [Mat2.mul, Mat2.det]; grind

theorem Mat2.trace_CH (X Y : Mat2) : ((Y.mul X).mul X).tr = X.tr*(Y.mul X).tr-X.det*Y.tr := by
  cases X; cases Y; simp [Mat2.mul, Mat2.tr, Mat2.det]; grind

def Mat2.pow (X : Mat2) : Nat → Mat2
  | 0 => Mat2.one
  | n+1 => (X.pow n).mul X

theorem Mat2.pow_add (X : Mat2) (m n : Nat) : X.pow (m+n)=(X.pow m).mul (X.pow n) := by
  induction n with
  | zero => simp [Mat2.pow, Mat2.mul_one]
  | succ n ih =>
    change (X.pow (m+n)).mul X = (X.pow m).mul ((X.pow n).mul X)
    rw [ih, Mat2.mul_assoc]

theorem Mat2.pow_mul (X : Mat2) (m n : Nat) : X.pow (m*n)=(X.pow m).pow n := by
  induction n with
  | zero => simp [Mat2.pow]
  | succ n ih => simp [Nat.mul_succ, Mat2.pow_add, ih, Mat2.pow]

theorem Mat2.det_pow (X : Mat2) (n : Nat) : (X.pow n).det=X.det^n := by
  induction n with
  | zero => simp [Mat2.pow,Mat2.det,Mat2.one]
  | succ n ih => simp [Mat2.pow,Mat2.det_mul,ih,Int.pow_succ]

theorem Mat2.trace_rec (X : Mat2) (n : Nat) : (X.pow (n+2)).tr=X.tr*(X.pow (n+1)).tr-X.det*(X.pow n).tr := by
  exact Mat2.trace_CH X (X.pow n)

def base : Mat2 := ⟨0,-125,1,-2⟩

theorem trace_base : ∀ n, (base.pow n).tr=lucas n
  | 0 => by decide
  | 1 => by decide
  | n+2 => by
    rw [Mat2.trace_rec, trace_base (n+1), trace_base n]
    rfl

theorem base_invariant (n : Nat) : (base.pow n).b=-125*(base.pow n).c ∧ (base.pow n).d=(base.pow n).a-2*(base.pow n).c := by
  induction n with
  | zero => decide
  | succ n ih =>
    rcases ih with ⟨h1,h2⟩
    simp only [Mat2.pow, Mat2.mul, base]
    simp only [base] at h1 h2
    constructor <;> grind

theorem base_bound (n : Nat) : (base.pow n).tr^2 ≤ 4*(base.pow n).det := by
  rcases base_invariant n with ⟨h1,h2⟩
  have he : (base.pow n).tr^2-4*(base.pow n).det = -496*(base.pow n).c^2 := by
    simp only [Mat2.tr,Mat2.det,h1,h2]; grind
  have hn : 0 ≤ (base.pow n).c^2 := by
    rw [Int.pow_succ,Int.pow_one]
    by_cases h : 0 ≤ (base.pow n).c
    · exact Int.mul_nonneg h h
    · have h2 : (base.pow n).c ≤ 0 := by omega
      exact Int.mul_nonneg_of_nonpos_of_nonpos h2 h2
  omega

theorem base_det (n : Nat) : (base.pow n).det=(125:Int)^n := by
  rw [Mat2.det_pow]; rfl

theorem base_det_gt_one (n : Nat) (h : 0<n) : 1<(base.pow n).det := by
  rw [base_det]
  cases n with
  | zero => omega
  | succ n =>
    rw [Int.pow_succ]
    have hp : 0 < (125:Int)^n := Int.pow_pos (by decide : (0:Int)<125)
    omega

-- The actual p=5 trace sequence admits no weighted polynomial in q on
-- ANY shifted multiples progression. This eliminates the analytic limiting
-- argument, conditional only on the arithmetic count/trace identity.
theorem no_lucas_progression (t shift : Nat) (ht : 0<t) (D : Int) (hD : D≠0) (l : List Int) :
    ¬ ∀ j : Nat, D*((5:Int)^(t*(j+shift))-1)^3*lucas (t*(j+shift)) =
        evalPoly l ((5:Int)^(t*(j+shift))) := by
  let X := base.pow t
  let v : Nat → Int := fun j => lucas (t*(j+shift))
  let q : Nat → Int := fun j => (5:Int)^(t*(j+shift))
  have hv : ∀ j, v j=(X.pow (j+shift)).tr := by
    intro j
    simp only [v,X,← trace_base,Mat2.pow_mul]
  have hrec : ∀ j, v (j+2)=X.tr*v (j+1)-X.det*v j := by
    intro j
    simp only [hv]
    have h := X.trace_rec (j+shift)
    simpa [Nat.add_assoc,Nat.add_left_comm,Nat.add_comm] using h
  have hu : ∀ j, ¬ (5:Int) ∣ v j := fun j => lucas_unit _
  have hq : ∀ j, (5:Int)^j ∣ q j := by
    intro j
    have hj : j ≤ t*(j+shift) := by
      have hh : j+shift ≤ t*(j+shift) := by
        have h1 : 1≤t := by omega
        simpa using Nat.mul_le_mul_right (j+shift) h1
      omega
    obtain ⟨r,hr⟩ := Nat.exists_eq_add_of_le hj
    exact ⟨(5:Int)^r, by simp only [q,hr,Int.pow_add]⟩
  exact no_weighted_polynomial v q X.tr X.det D l hrec hu hD
    (base_det_gt_one t ht) (base_bound t) hq

#print axioms Mat2.trace_CH
#print axioms Mat2.pow_mul
#print axioms base_invariant
#print axioms base_bound
#print axioms trace_base
#print axioms no_lucas_progression

#print axioms five_pow_cancel
#print axioms no_unit_modular_approx
#print axioms no_weighted_polynomial
#print axioms lucas_unit

#print axioms det_factor
#print axioms torus_factor
#print axioms torus_Q
#print axioms coset_square
#print axioms zeros_torus
#print axioms split_moment
#print axioms nonsplit_moment
#print axioms split_count
#print axioms nonsplit_count
#print axioms zero_count
#print axioms rank_one_three
#print axioms rank_two_split
#print axioms rank_two_nonsplit
#print axioms exact_p3
#print axioms exact_p5
#print axioms exact_p7
#print axioms mod_limit_eq
#print axioms mod_limit_nonzero
#print axioms trace_bound_contradiction
end PSDAll80
