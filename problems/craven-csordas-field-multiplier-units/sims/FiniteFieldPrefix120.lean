import Std

/-! Agent 120: degree-local finite-field multiplier certificate.
The proofs below check local support geometry, finite geometric weights,
coefficient extraction from the literal products, and the finite-field
quadratic obstruction identities. The accompanying manuscript supplies the
bridge from split polynomials to the hypotheses and elementary finite-field
facts about trace, Frobenius, and cyclic multiplicative groups. -/
namespace FiniteFieldPrefix120
open Lean.Grind
universe u

-- The product of a three-point support mask with its reversal has exactly
-- the endpoints when its two positive gaps differ. This is the degree-local
-- unequal-gap obstruction (the two resulting exponents differ by s+t).
def triple (s t i : Nat) : Prop := i = 0 ∨ i = s ∨ i = s+t

theorem reversed_intersection (s t i : Nat) (hs : 0 < s) (ht : 0 < t)
    (hne : s ≠ t) (hi : i ≤ s+t) :
    triple s t i ∧ triple s t (s+t-i) ↔ i=0 ∨ i=s+t := by
  unfold triple
  constructor
  · rintro ⟨h,h'⟩
    rcases h with h | h | h <;> rcases h' with h' | h' | h' <;> omega
  · rintro (h|h) <;> subst i <;> omega

-- A common consecutive gap determines the whole support.
theorem common_gap (s : Nat → Nat) (k d : Nat) (h : ∀ i, i+1<k → s (i+1)=s i+d) :
    ∀ i, i<k → s i=s 0+i*d := by
  intro i
  induction i with
  | zero => simp
  | succ i ih =>
    intro hi
    rw [h i hi, ih (by omega), Nat.succ_mul]
    omega

theorem equal_neighbor_gaps (s : Nat → Nat) (k : Nat) (hk : 2≤k)
    (inc : ∀ i, i+1<k → s i < s (i+1))
    (equal : ∀ i, i+2<k → s (i+2)-s (i+1)=s (i+1)-s i) :
    ∃ d : Nat, 0<d ∧ ∀ i, i<k → s i=s 0+i*d := by
  let d := s 1-s 0
  have hd : 0<d := by
    have h := inc 0 (by omega)
    change s 0 < s 1 at h
    dsimp [d]
    omega
  have hg : ∀ i, i+1<k → s (i+1)-s i=d := by
    intro i
    induction i with
    | zero => intro _; rfl
    | succ i ih =>
      intro hi
      have he := equal i (by omega)
      rw [he,ih (by omega)]
  refine ⟨d,hd,common_gap s k d ?_⟩
  intro i hi
  have h1 := hg i hi
  have h2 := inc i hi
  omega

-- Excluding a missing lattice point on either side makes the finite support
-- exactly a full residue class in [0,n]. No unobserved coefficients are used.
theorem full_residue (s : Nat → Nat) (n k a d : Nat) (hk : 0<k) (_hd : 0<d)
    (ha : a<d) (grid : ∀ i, i<k → s i=a+i*d)
    (last : n < s (k-1)+d) :
    ∀ j, j≤n → (j%d=a ↔ ∃ i, i<k ∧ s i=j) := by
  intro j hj
  constructor
  · intro hm
    have hjform : j = a+(j/d)*d := by
      have he := Nat.mod_add_div j d
      rw [hm, Nat.mul_comm d (j/d)] at he
      exact he.symm
    have hl := grid (k-1) (by omega)
    have hb : n<a+k*d := by
      have he : k-1+1=k := by omega
      have he' : (k-1)*d+d=k*d := by
        calc
          (k-1)*d+d = (k-1+1)*d := by rw [Nat.add_mul,Nat.one_mul]
          _ = k*d := by rw [he]
      rw [hl] at last
      omega
    have hlt : j/d<k := by
      by_cases hn : j/d<k
      · exact hn
      · have hh := Nat.mul_le_mul_right d (show k≤j/d by omega)
        omega
    exact ⟨j/d,hlt,(grid _ hlt).trans hjform.symm⟩
  · rintro ⟨i,hi,rfl⟩
    rw [grid i hi, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt ha]

variable {K : Type u} [Field K]
local instance : NatCast K := Semiring.natCast

private theorem nzmul {a b : K} (ha : a≠0) (hb : b≠0) : a*b≠0 := by
  intro h; exact (Field.of_mul_eq_zero h).elim ha hb
private theorem nzpow {a : K} (ha : a≠0) (n : Nat) : a^n≠0 :=
  fun h => ha (Field.of_pow_eq_zero _ _ h)

-- The nonzero weights along a retained lattice obey the geometric law.
theorem geometric_weights (w : Nat → K) (k : Nat) (hk : 2≤k)
    (nz : ∀ i, i<k → w i≠0)
    (localRec : ∀ i, i+2<k → w (i+1)*w (i+1)=w i*w (i+2)) :
    ∃ c r : K, c≠0 ∧ r≠0 ∧ ∀ i, i<k → w i=c*r^i := by
  let r := w 1*(w 0)⁻¹
  have h0 := nz 0 (by omega)
  have h1 := nz 1 (by omega)
  have hi := Field.mul_inv_cancel h0
  have hr : r≠0 := by
    dsimp [r]; apply nzmul h1; intro he; grind
  have base : w 1=w 0*r := by dsimp [r]; grind
  have ratio : ∀ i, i+1<k → w (i+1)=w i*r := by
    intro i
    induction i with
    | zero => intro _; exact base
    | succ i ih =>
      intro h
      have hprev := ih (by omega)
      have hrec := localRec i (by omega)
      have hn := nz i (by omega)
      have hinv := Field.mul_inv_cancel hn
      grind
  refine ⟨w 0,r,h0,hr,?_⟩
  intro i
  induction i with
  | zero => intro _; simp [Semiring.pow_zero, Semiring.mul_one]
  | succ i ih =>
    intro h
    rw [ratio i h, ih (by omega), Semiring.pow_succ]
    grind

-- Coefficient lists of sparse monomial contributions; duplicate exponents
-- are summed rather than suppressed. Multiplication is literal convolution.
abbrev Terms (K : Type u) := List (Nat × K)

def coeff (f : Terms K) (n : Nat) : K := match f with
  | [] => 0
  | (i,a)::xs => (if i=n then a else 0)+coeff xs n

def mul (f g : Terms K) : Terms K :=
  f.flatMap fun a => g.map fun b => (a.1+b.1,a.2*b.2)

def lin (a : K) : Terms K := [(0,a),(1,1)]
def squareLin (a : K) : Terms K := mul (lin a) (lin a)

def quartic (A B : K) : Terms K := mul [(0,A),(1,1),(2,1)] [(0,B),(1,1),(2,1)]

-- Actual retained coefficients of (x^2+x+A)(x^2+x+B).
theorem quartic_coeff (A B : K) :
    coeff (quartic A B) 0=A*B ∧
    coeff (quartic A B) 2=A+B+1 ∧
    coeff (quartic A B) 4=1 := by
  simp [quartic,mul,coeff]
  grind

-- Actual retained coefficients of (x+u)^2(x+v)^2(x+b)(x+c).
def sextic (u v b c : K) : Terms K :=
  mul (mul (squareLin u) (squareLin v)) (mul (lin b) (lin c))

theorem sextic_coeff (u v b c : K) :
    coeff (sextic u v b c) 0=u*u*v*v*b*c ∧
    coeff (sextic u v b c) 3=(u+u+v+v)*b*c+(u*u+(u*v+u*v+u*v+u*v)+v*v)*(b+c)+(u+u+v+v)*u*v ∧
    coeff (sextic u v b c) 6=1 := by
  simp [sextic,squareLin,lin,mul,coeff]
  grind

-- The degree-2p polynomial (x^(p-1)-1)^2 (x+a)(x+b).
def primeOdd (p : Nat) (a b : K) : Terms K :=
  mul (mul [(0,-1),(p-1,1)] [(0,-1),(p-1,1)]) (mul (lin a) (lin b))

theorem primeOdd_coeff (p : Nat) (hp : 5≤p) (a b : K) :
    coeff (primeOdd p a b) 0=a*b ∧
    coeff (primeOdd p a b) p=-(a+a+b+b) ∧
    coeff (primeOdd p a b) (2*p)=1 := by
  have h01 : 0 ≠ p := by omega
  have h02 : 0 ≠ 2*p := by omega
  have h11 : 1 ≠ p := by omega
  have h12 : 1 ≠ 2*p := by omega
  have h21 : 2 ≠ p := by omega
  have h22 : 2 ≠ 2*p := by omega
  have h30 : p-1 ≠ 0 := by omega
  have h31 : p-1 ≠ p := by omega
  have h32 : p-1 ≠ 2*p := by omega
  have h41 : p-1+1 = p := by omega
  have h51 : p-1+2 ≠ p := by omega
  have h52 : p-1+2 ≠ 2*p := by omega
  simp [primeOdd,lin,mul,coeff]
  simp only [h01,h02,h11,h12,h21,h22,h30,h31,h32,h41,h51,h52,ite_true,ite_false]
  grind

-- A root of the projected quadratic forces its discriminant to be a square.
theorem root_square_discriminant (B C y : K) (h : y*y+B*y+C=0) :
    (y+y+B)*(y+y+B)=B*B-(C+C+C+C) := by grind

-- Characteristic three: setting c=(u-v)^2/(u+v) cancels the b term of the
-- retained middle coefficient. The discriminant then ranges over the field.
theorem char3_middle_constant (h3 : (1:K)+1+1=0) (u v b c : K)
    (hc : (u+v)*c=(u-v)*(u-v)) :
    coeff (sextic u v b c) 3=(u-v)*(u-v)*c-(u+v)*u*v := by
  have h := (sextic_coeff u v b c).2.1
  rw [h]
  grind

theorem char3_discriminant_surjects (h3 : (1:K)+1+1=0)
    (u v c : K) (hu : u≠0) (hv : v≠0) (hc0 : c≠0)
    (hc : (u+v)*c=(u-v)*(u-v)) (D : K) :
    ∃ b : K, let M := coeff (sextic u v b c) 3
             let C := coeff (sextic u v b c) 0
             M*M-(C+C+C+C)=D := by
  let M := (u-v)*(u-v)*c-(u+v)*u*v
  let e := u*u*v*v*c
  have he : e≠0 := nzmul (nzmul (nzmul (nzmul hu hu) hv) hv) hc0
  have hei := Field.mul_inv_cancel he
  refine ⟨(M*M-D)*e⁻¹,?_⟩
  dsimp only
  rw [char3_middle_constant h3 u v _ c hc, (sextic_coeff u v _ c).1]
  change M*M-(_+_+_+_)=D
  dsimp [e] at hei ⊢
  grind

-- Characteristic two: the normalized constant of the retained quadratic
-- differs from A/(C+1)^2 by an Artin-Schreier value. The manuscript's trace
-- pairing argument now supplies a nonsplit quartic over every q>=8.
def AS (x : K) : K := x*x+x

theorem char2_artin_schreier_identity (h2 : (1:K)+1=0) (A C t : K)
    (ht : (C+1)*t=1) :
    A*(A+C)*t*t=AS (A*t)+A*t*t := by
  unfold AS
  grind

theorem char2_root_as (h2 : (1:K)+1=0) (D C y t : K)
    (ht : D*t=1) (h : y*y+D*y+C=0) : AS (y*t)=C*t*t := by
  unfold AS
  grind

#print axioms reversed_intersection
#print axioms common_gap
#print axioms equal_neighbor_gaps
#print axioms full_residue
#print axioms geometric_weights
#print axioms quartic_coeff
#print axioms sextic_coeff
#print axioms primeOdd_coeff
#print axioms root_square_discriminant
#print axioms char3_middle_constant
#print axioms char3_discriminant_surjects
#print axioms char2_artin_schreier_identity
#print axioms char2_root_as
end FiniteFieldPrefix120
