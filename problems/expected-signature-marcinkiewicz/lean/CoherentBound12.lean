import Std

/-! Exact algebra behind the two-sided coherent-state defect estimate.
The projection/commutator identities hold in arbitrary (noncommutative)
semirings. The scalar Dirichlet variance identities are checked over Rat.
No claim that Lean here formalizes complex sphere integrals or operator norms. -/
namespace CoherentBound12
open Lean.Grind

section Projection
variable {R : Type} [Semiring R]

/-- Insert complementary projections between two multiplication operators. -/
theorem compression_defect (P Q a b : R) (h : P+Q=1) :
    P*a*b*P = P*a*P*b*P + P*a*Q*b*P := by
  calc
    P*a*b*P = (P*a)*(P+Q)*b*P := by rw [h, Semiring.mul_one]
    _ = P*a*P*b*P + P*a*Q*b*P := by
      rw [Semiring.left_distrib, Semiring.right_distrib, Semiring.right_distrib]

/-- The noncommutative Leibniz law, expressed without subtraction. -/
theorem commutator_product (a b P da db : R)
    (ha : a*P=P*a+da) (hb : b*P=P*b+db) :
    (a*b)*P = P*(a*b)+(da*b+a*db) := by
  rw [Semiring.mul_assoc, hb, Semiring.left_distrib]
  rw [← Semiring.mul_assoc a P b, ha, Semiring.right_distrib,
      Semiring.mul_assoc P a b, Semiring.add_assoc]

/-- The squared off-diagonal compression has the literal variance form.
Idempotence of each projection is explicitly required. -/
theorem variance_decomposition (P Q a : R) (h : P+Q=1)
    (hp : P*P=P) (hq : Q*Q=Q) :
    P*a*a*P = (P*a*P)*(P*a*P) + (P*a*Q)*(Q*a*P) := by
  rw [compression_defect P Q a a h]
  simp only [Semiring.mul_assoc]
  rw [← Semiring.mul_assoc P P (a*P), hp,
      ← Semiring.mul_assoc Q Q (a*P), hq]

end Projection

section Scalar
abbrev W := List (Rat × Rat)

def mass : W → Rat
  | [] => 0
  | (p,_)::xs => p+mass xs

def mean : W → Rat
  | [] => 0
  | (p,x)::xs => p*x+mean xs

def second : W → Rat
  | [] => 0
  | (p,x)::xs => p*x*x+second xs

def centered (c : Rat) : W → Rat
  | [] => 0
  | (p,x)::xs => p*(x-c)*(x-c)+centered c xs

def good (xs : W) : Prop := ∀ p x, (p,x) ∈ xs → 0 ≤ p

theorem centered_formula (xs : W) (c : Rat) :
    centered c xs = second xs - 2*c*mean xs + c*c*mass xs := by
  induction xs with
  | nil => simp [centered,second,mean,mass]; grind
  | cons a xs ih =>
    rcases a with ⟨p,x⟩
    simp only [centered,second,mean,mass,ih]
    grind

theorem centered_nonneg (xs : W) (c : Rat) (h : good xs) :
    0 ≤ centered c xs := by
  induction xs with
  | nil => simp [centered]
  | cons a xs ih =>
    rcases a with ⟨p,x⟩
    have hp := h p x (by simp)
    have ht : good xs := fun p x hx => h p x (by simp [hx])
    have hh := ih ht
    have hs : 0 ≤ (x-c)*(x-c) := by
      by_cases h : 0 ≤ x-c
      · exact Rat.mul_nonneg h h
      · have hn : 0 ≤ -(x-c) := by grind
        have hprod := Rat.mul_nonneg hn hn
        grind
    have hm : 0 ≤ p*((x-c)*(x-c)) := Rat.mul_nonneg hp hs
    simp only [centered]
    grind

theorem variance_nonneg (xs : W) (h : good xs) (hm : mass xs=1) :
    0 ≤ second xs - mean xs*mean xs := by
  have hc := centered_nonneg xs (mean xs) h
  rw [centered_formula,hm] at hc
  grind

theorem second_bound (xs : W) (B : Rat) (h : good xs)
    (hb : ∀ p x, (p,x) ∈ xs → x*x≤B) : second xs ≤ B*mass xs := by
  induction xs with
  | nil => simp [second,mass]
  | cons a xs ih =>
    rcases a with ⟨p,x⟩
    have hp := h p x (by simp)
    have hx := hb p x (by simp)
    have ht : good xs := fun p x hx => h p x (by simp [hx])
    have hu := ih ht (fun p x hx => hb p x (by simp [hx]))
    have hp' : p*(x*x) ≤ p*B := Rat.mul_le_mul_of_nonneg_left hx hp
    simp only [second,mass]
    grind

/-- The full numerator for the Dirichlet second moment: diagonal terms
(D*p_i^2+p_i)*lambda_i^2 and cross terms 2D*p_i*p_j*lambda_i*lambda_j. -/
def dirichletNumerator (D : Rat) : W → Rat
  | [] => 0
  | (p,x)::xs => (D*p*p+p)*x*x+2*D*p*x*mean xs+dirichletNumerator D xs

theorem dirichlet_second (xs : W) (D : Rat) :
    dirichletNumerator D xs = D*mean xs*mean xs+second xs := by
  induction xs with
  | nil => simp [dirichletNumerator,mean,second]; grind
  | cons a xs ih =>
    rcases a with ⟨p,x⟩
    simp only [dirichletNumerator,mean,second,ih]
    grind

theorem scaled_dirichlet_variance (xs : W) (D B : Rat)
    (h : good xs) (hm : mass xs=1) (hb : ∀ p x, (p,x) ∈ xs → x*x≤B) :
    0 ≤ dirichletNumerator D xs-(D+1)*mean xs*mean xs ∧
    dirichletNumerator D xs-(D+1)*mean xs*mean xs ≤ B := by
  have hv := variance_nonneg xs h hm
  have hs := second_bound xs B h hb
  rw [hm] at hs
  rw [dirichlet_second]
  have hs' : 0 ≤ mean xs*mean xs := by
    by_cases h : 0 ≤ mean xs
    · exact Rat.mul_nonneg h h
    · have hn : 0 ≤ -(mean xs) := by grind
      have hprod := Rat.mul_nonneg hn hn
      grind
  constructor <;> grind

/-- Recursion for the number of ordered-product defect pairs. -/
def pairCount : Nat → Nat
  | 0 => 0
  | n+1 => pairCount n+n

theorem pairCount_closed (n : Nat) : 2*pairCount n=n*(n-1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    cases n with
    | zero => rfl
    | succ n =>
      simp only [pairCount] at *
      have e1 : n+1-1=n := by omega
      have e2 : n+1+1-1=n+1 := by omega
      rw [e1] at ih
      rw [e2]
      grind

end Scalar

#print axioms compression_defect
#print axioms commutator_product
#print axioms variance_decomposition
#print axioms centered_formula
#print axioms centered_nonneg
#print axioms variance_nonneg
#print axioms second_bound
#print axioms dirichlet_second
#print axioms scaled_dirichlet_variance
#print axioms pairCount_closed
end CoherentBound12
