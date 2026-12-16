import Std

namespace Agent15SharpProjection
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast

-- Sparse monomial lists: duplicate exponents are allowed (their evaluations add).
abbrev Term (F : Type) := Nat × F

def project {F : Type} (p : Nat) (ts : List (Term F)) : List (Term F) :=
  ts.filter (fun t => t.1 % p == 0)

def mulMono {F : Type} [Mul F] (a : Term F) (bs : List (Term F)) : List (Term F) :=
  bs.map (fun b => (a.1+b.1,a.2*b.2))

def mulTerms {F : Type} [Mul F] (as bs : List (Term F)) : List (Term F) :=
  as.flatMap (fun a => mulMono a bs)

def liftExponents {F : Type} (p : Nat) (as : List (Term F)) : List (Term F) :=
  as.map (fun a => (p*a.1,a.2))

-- Projection commutes with multiplication by p-divisible monomials, and
-- therefore with every polynomial supported at such exponents.
theorem project_mulMono {F : Type} [Mul F] (p k : Nat) (a : F) (bs : List (Term F)) :
    project p (mulMono (p*k,a) bs) = mulMono (p*k,a) (project p bs) := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    rcases b with ⟨j,b⟩
    simp only [project, mulMono, List.map_cons, List.filter_cons, Nat.mul_add_mod] at *
    split <;> simp_all

theorem project_mul_lift {F : Type} [Mul F] (p : Nat) (as bs : List (Term F)) :
    project p (mulTerms (liftExponents p as) bs) =
      mulTerms (liftExponents p as) (project p bs) := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    rcases a with ⟨k,c⟩
    simp only [liftExponents, mulTerms, List.map_cons, List.flatMap_cons, project, List.filter_append] at *
    have h := project_mulMono p k c bs
    unfold project at h
    rw [h, ih]

theorem project_below_modulus {F : Type} (p : Nat) (ts : List (Term F))
    (h : ∀ t ∈ ts, t.1 < p) : project p ts = ts.filter (fun t => t.1 == 0) := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    have ht := h t (by simp)
    have hs : ∀ u ∈ ts, u.1 < p := by
      intro u hu; exact h u (by simp [hu])
    simp only [project, List.filter_cons, Nat.mod_eq_of_lt ht]
    have he := ih hs
    unfold project at he
    rw [he]

-- Minimal-degree lower bound, including shifted residue classes.
theorem compressed_degree_lt (n a m d : Nat) (hm : 0 < m)
    (ha : a ≤ n) (hn : n < a+m*d) : (n-a)/m < d := by
  apply (Nat.div_lt_iff_lt_mul hm).2
  rw [Nat.mul_comm]
  omega

section Field
variable {F : Type} [Field F]

theorem pow_nonzero (a : F) (h : a ≠ 0) (n : Nat) : a^n ≠ 0 := by
  induction n with
  | zero => rw [Semiring.pow_zero]; grind
  | succ n ih =>
    rw [Semiring.pow_succ]
    grind

theorem div_pow (a b : F) (hb : b ≠ 0) (n : Nat) :
    (a/b)^n = a^n/b^n := by
  induction n with
  | zero => simp only [Semiring.pow_zero]; grind
  | succ n ih =>
    rw [Semiring.pow_succ, Semiring.pow_succ, Semiring.pow_succ, ih]
    have h := pow_nonzero b hb n
    grind

-- Value of the compressed Lagrange term at its own node. The pth-power
-- differences of the nodes give deriv^p; all other terms vanish there.
theorem interpolation_value (n : Nat) (g u deriv : F) (hd : deriv ≠ 0) :
    (g/deriv)*u^n*deriv^(n+1) = g*(u*deriv)^n := by
  rw [Semiring.pow_succ, CommSemiring.mul_pow]
  grind

-- Exact scalar summand in the root evaluation after scaling all nodes by t.
-- K is t^d A'(u), H is the pth-root polynomial evaluated at t*u;
-- the natural exponent n+1 is p. No characteristic is needed for this identity.
theorem scaling_summand (n : Nat) (K u x H w : F)
    (hK : K ≠ 0) (hu : u ≠ 0) (hx : x ≠ u)
    (hw : w^(n+1) = u/(x-u)) :
    (H^(n+1)/(K*u)^n)/(K*(x-u)) = (w*H/(K*u))^(n+1) := by
  have hku : K*u ≠ 0 := by grind
  have hkpow := pow_nonzero (K*u) hku n
  rw [div_pow (w*H) (K*u) hku, CommSemiring.mul_pow w H, hw, Semiring.pow_succ (K*u)]
  grind

-- In the perfect field, the pth-root interpolation weights cannot be
-- constant on distinct nodes: the rational function is injective off x.
theorem weight_injective (x u v : F) (hx : x ≠ 0) (hu : x ≠ u) (hv : x ≠ v)
    (he : u/(x-u) = v/(x-v)) : u = v := by grind

-- Finite Frobenius sum identity from the explicit additivity hypothesis.
-- In characteristic p the proof supplies this hypothesis via the binomial theorem.
theorem frobenius_sum (p : Nat) (hp : 0 < p)
    (ha : ∀ a b : F, (a+b)^p = a^p+b^p) (xs : List F) :
    xs.sum^p = (xs.map (·^p)).sum := by
  induction xs with
  | nil =>
    obtain ⟨n,hn⟩ : ∃ n, p=n+1 := ⟨p-1, by omega⟩
    simp only [List.sum_nil, List.map_nil, hn, Semiring.pow_succ]
    grind
  | cons x xs ih => simp [ha, ih]

-- If the leading coefficient cancels (C_d = -1), a root of the remaining
-- lower-degree polynomial is exactly a root of the scaled preimage.
theorem root_condition (p : Nat) (hp : 0 < p)
    (ha : ∀ a b : F, (a+b)^p = a^p+b^p)
    (t : F) (ht : t ≠ 0) (d : Nat) (L : F) :
    1+((-t^d+L)/t^d)^p = 0 ↔ L = 0 := by
  have htd := pow_nonzero t ht d
  have he : 1+(-t^d+L)/t^d = L/t^d := by grind
  have hf := ha 1 ((-t^d+L)/t^d)
  have hone : (1:F)^p = 1 := by
    exact Semiring.one_pow p
  rw [hone, he] at hf
  rw [←hf]
  constructor
  · intro h
    apply Classical.byContradiction
    intro hn
    have hz : L/t^d ≠ 0 := by grind
    exact (pow_nonzero _ hz p) h
  · intro h
    subst L
    obtain ⟨n,hn⟩ : ∃ n, p=n+1 := ⟨p-1, by omega⟩
    simp only [hn, Semiring.pow_succ]
    grind

-- The degree-two characteristic-2 case admits a shorter direct proof:
-- project the product of two split Artin-Schreier quadratics.
theorem char2_product (x A B : F) (h : (1:F)+1=0) :
    (x^2+x+A)*(x^2+x+B) =
      x^4+(A+B+1)*x^2+(A+B)*x+A*B := by grind

def AS (x : F) : F := x^2+x

theorem char2_AS_add (a b : F) (h : (1:F)+1=0) : AS (a+b)=AS a+AS b := by
  unfold AS; grind

-- Fixed C=A+B, D=C+1. Adding two AS values gives the needed scaling A/D^2.
theorem char2_AS_div_scaling (A C : F) (h : (1:F)+1=0) (hD : C+1 ≠ 0) :
    A*(A+C)/(C+1)^2 + AS (A/(C+1)) = A/(C+1)^2 := by
  unfold AS
  grind

theorem char2_inverse_scaling (C : F) (hD : C+1 ≠ 0) (h : (1:F)+1=0) :
    1+C/(C+1) = 1/(C+1) := by grind

theorem char2_AS_inverse1 (s : F) (hs : s ≠ 0) : s^2*AS (1/s)=1+s := by
  unfold AS; grind

theorem char2_AS_inverse2 (s : F) (hs : s ≠ 0) : s*AS (1/s)=1/s+1 := by
  unfold AS; grind

theorem char2_AS_product (a x : F) (h : (1:F)+1=0) :
    AS (a*x) = a^2*AS x+AS a*x := by
  unfold AS; grind

-- A fully formalized Artin-Schreier closure argument for the degree-four case.
def InAS (x : F) : Prop := ∃ a : F, AS a = x

theorem inAS_value (x : F) : InAS (AS x) := ⟨x, rfl⟩

theorem inAS_add (h : (1:F)+1=0) {a b : F} (ha : InAS a) (hb : InAS b) :
    InAS (a+b) := by
  obtain ⟨u,hu⟩ := ha
  obtain ⟨v,hv⟩ := hb
  exact ⟨u+v, by rw [char2_AS_add u v h, hu, hv]⟩

theorem inAS_square (h : (1:F)+1=0) {a : F} (ha : InAS a) : InAS (a^2) := by
  obtain ⟨u,hu⟩ := ha
  refine ⟨u^2, ?_⟩
  unfold AS at *
  grind

theorem inAS_square_reflect (h : (1:F)+1=0)
    (hsq : ∀ x : F, ∃ y : F, y^2=x) {a : F} (ha : InAS (a^2)) : InAS a := by
  obtain ⟨u,hu⟩ := ha
  obtain ⟨v,hv⟩ := hsq u
  refine ⟨v, ?_⟩
  unfold AS at *
  have he : (v^2+v)^2 = a^2 := by grind
  have hz : (v^2+v-a)^2 = 0 := by grind
  apply Classical.byContradiction
  intro hn
  exact (pow_nonzero _ (by grind) 2) hz

theorem char2_AS_from_quadratic_root (A B y : F) (h : (1:F)+1=0)
    (hD : A+B+1 ≠ 0) (hy : y^2+(A+B+1)*y+A*B=0) :
    InAS (A*B/(A+B+1)^2) := by
  refine ⟨y/(A+B+1), ?_⟩
  unfold AS
  grind

-- The exact consequence of quartic projection preserving split polynomials.
def QuarticTest (F : Type) [Field F] : Prop :=
  ∀ A B : F, InAS A → InAS B → A+B+1 ≠ 0 → InAS (A*B/(A+B+1)^2)

theorem inAS_div_square (h : (1:F)+1=0) (hQ : QuarticTest F)
    {A C : F} (hA : InAS A) (hC : InAS C) (hD : C+1 ≠ 0) :
    InAS (A/(C+1)^2) := by
  have hB := inAS_add h hA hC
  have he : A+(A+C)+1=C+1 := by grind
  have ht := hQ A (A+C) hA hB (by rw [he]; exact hD)
  rw [he] at ht
  have hx := inAS_add h ht (inAS_value (A/(C+1)))
  rw [char2_AS_div_scaling A C h hD] at hx
  exact hx

theorem inAS_div (h : (1:F)+1=0) (hsq : ∀ x : F, ∃ y : F, y^2=x)
    (hQ : QuarticTest F) {A C : F} (hA : InAS A) (hC : InAS C) (hD : C+1 ≠ 0) :
    InAS (A/(C+1)) := by
  have hx := inAS_div_square h hQ (inAS_square h hA) hC hD
  rw [←div_pow A (C+1) hD 2] at hx
  exact inAS_square_reflect h hsq hx

theorem inAS_mul (h : (1:F)+1=0) (hsq : ∀ x : F, ∃ y : F, y^2=x)
    (hQ : QuarticTest F) {A C : F} (hA : InAS A) (hC : InAS C) : InAS (A*C) := by
  by_cases hD : C+1=0
  · have he : A*C=A := by grind
    rw [he]; exact hA
  · have hC' := inAS_div h hsq hQ hC hC hD
    have he : C/(C+1)+1 = 1/(C+1) := by grind
    have hn : C/(C+1)+1 ≠ 0 := by rw [he]; grind
    have hx := inAS_div h hsq hQ hA hC' hn
    rw [he] at hx
    have he' : A/(1/(C+1)) = A*(C+1) := by grind
    rw [he'] at hx
    have hfin := inAS_add h hx hA
    have hf : A*(C+1)+A=A*C := by grind
    rw [hf] at hfin
    exact hfin

theorem inAS_one (h : (1:F)+1=0) (hsq : ∀ x : F, ∃ y : F, y^2=x)
    (hQ : QuarticTest F) {s : F} (hs : InAS s) (h0 : s ≠ 0) : InAS (1:F) := by
  have ha := inAS_mul h hsq hQ (inAS_square h hs) (inAS_value (1/s))
  rw [char2_AS_inverse1 s h0] at ha
  have hb := inAS_add h ha hs
  have he : 1+s+s=1 := by grind
  rw [he] at hb
  exact hb

theorem inAS_inv (h : (1:F)+1=0) (hsq : ∀ x : F, ∃ y : F, y^2=x)
    (hQ : QuarticTest F) {s : F} (hs : InAS s) (h0 : s ≠ 0) : InAS (1/s) := by
  have ha := inAS_mul h hsq hQ hs (inAS_value (1/s))
  rw [char2_AS_inverse2 s h0] at ha
  have hb := inAS_add h ha (inAS_one h hsq hQ hs h0)
  have he : 1/s+1+1=1/s := by grind
  rw [he] at hb
  exact hb

/-- Sharp characteristic-two closure: in a perfect field with an AS value
    outside {0,1}, a degree-four preservation test forces every AS equation
    to be solvable. The extra-value premise holds in every field of size >4. -/
theorem char2_surjective_of_quartic_test (h : (1:F)+1=0)
    (hsq : ∀ x : F, ∃ y : F, y^2=x) (hQ : QuarticTest F)
    (hnontriv : ∃ a : F, AS a ≠ 0 ∧ AS a ≠ 1) : ∀ x : F, InAS x := by
  obtain ⟨a,ha0,ha1⟩ := hnontriv
  let s := AS a
  have hs : InAS s := inAS_value a
  have hs0 : s ≠ 0 := ha0
  have hs1 : s ≠ 1 := ha1
  have hn : AS s ≠ 0 := by
    unfold AS
    grind
  intro x
  have hb := inAS_mul h hsq hQ (inAS_square h hs) (inAS_value x)
  have hc := inAS_add h (inAS_value (s*x)) hb
  have he : AS (s*x)+s^2*AS x=AS s*x := by
    rw [char2_AS_product s x h]
    grind
  rw [he] at hc
  have hd := inAS_mul h hsq hQ (inAS_inv h hsq hQ (inAS_value s) hn) hc
  have hf : (1/AS s)*(AS s*x)=x := by grind
  rw [hf] at hd
  exact hd

end Field

#print axioms project_mulMono
#print axioms project_mul_lift
#print axioms project_below_modulus
#print axioms compressed_degree_lt
#print axioms pow_nonzero
#print axioms div_pow
#print axioms interpolation_value
#print axioms scaling_summand
#print axioms weight_injective
#print axioms frobenius_sum
#print axioms root_condition
#print axioms char2_product
#print axioms char2_AS_add
#print axioms char2_AS_div_scaling
#print axioms char2_inverse_scaling
#print axioms char2_AS_inverse1
#print axioms char2_AS_inverse2
#print axioms char2_AS_product
#print axioms inAS_value
#print axioms inAS_add
#print axioms inAS_square
#print axioms inAS_square_reflect
#print axioms char2_AS_from_quadratic_root
#print axioms inAS_div_square
#print axioms inAS_div
#print axioms inAS_mul
#print axioms inAS_one
#print axioms inAS_inv
#print axioms char2_surjective_of_quartic_test
end Agent15SharpProjection
