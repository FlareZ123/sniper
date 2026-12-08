import Std
namespace NecklaceRoots41

/-- Integer polynomial evaluation with coefficients in ascending order. -/
def eval (x : Int) : List Int → Int
  | [] => 0
  | a::as => a + x * eval x as

/-- A positive integer root of a polynomial with nonzero constant term
must divide that constant term. This is the finite-exception criterion. -/
theorem root_divides_constant (x a : Int) (as : List Int)
    (h : eval x (a::as) = 0) : x ∣ a := by
  refine ⟨-eval x as, ?_⟩
  simp only [eval] at h
  rw [Int.mul_neg]
  omega

theorem remove_zero_constant (x : Int) (as : List Int) (hx : x ≠ 0)
    (h : eval x (0::as) = 0) : eval x as = 0 := by
  simp only [eval, Int.zero_add] at h
  exact (Int.mul_eq_zero.mp h).resolve_left hx

/-- If p is the smallest active divisor and k-q = p*h, every d>p
with d*(degree-1) <= k-q has strictly smaller degree. -/
theorem unique_leading_degree (p d h j : Nat)
    (hpd : p < d) (hh : 0 < h) (hle : d*j ≤ p*h) : j < h := by
  by_cases hn : j < h
  · exact hn
  ·
    have hj : h ≤ j := by omega
    have h1 : p*h < d*h := Nat.mul_lt_mul_of_pos_right hpd hh
    have h2 : d*h ≤ d*j := Nat.mul_le_mul_left d hj
    omega

/-- Numerator term j has degree j + (l-t*j); for t>=2 the j=1
term is the unique maximal one among nonzero numerator terms. -/
theorem first_term_degree (l t j : Nat) (ht : 2 ≤ t)
    (hj : 2 ≤ j) (hle : t*j ≤ l) :
    j + (l-t*j) < 1+(l-t) := by
  have h1 : t ≤ t*j := by
    have := Nat.mul_le_mul_left t (show 1 ≤ j by omega)
    simpa using this
  have h2 : t+j < t*j+1 := by
    obtain ⟨a, ha⟩ : ∃ a : Nat, t=a+2 := ⟨t-2, by omega⟩
    obtain ⟨b, hb⟩ : ∃ b : Nat, j=b+2 := ⟨j-2, by omega⟩
    rw [ha,hb]
    grind
  omega

/-- Strictly larger numerator spacing gives strictly lower degree
for any nonzero term when the small-spacing j=1 term exists. -/
theorem large_spacing_degree (l t q j : Nat) (_ht : 1 ≤ t)
    (hq : t < q) (hj : 1 ≤ j) (hle : q*j ≤ l) :
    j + (l-q*j) < 1+(l-t) := by
  have h1 : q ≤ q*j := by
    have := Nat.mul_le_mul_left q hj
    simpa using this
  have h2 : t+j < q*j+1 := by
    obtain ⟨a, ha⟩ : ∃ a : Nat, q=t+a+1 := ⟨q-t-1, by omega⟩
    obtain ⟨b, hb⟩ : ∃ b : Nat, j=b+1 := ⟨j-1, by omega⟩
    rw [ha,hb]
    grind
  omega

/-- Prime alphabet leading coefficient cannot vanish: b>=2,
positive exponent, so b^l>1. -/
theorem prime_leading_nonzero (b l : Nat) (hb : 2 ≤ b) (hl : 1 ≤ l) :
    1 < b^l := by
  obtain ⟨j, rfl⟩ : ∃ j : Nat, l=j+1 := ⟨l-1, by omega⟩
  rw [Nat.pow_succ]
  have hp : 0 < b^j := Nat.pow_pos (by omega)
  have h := Nat.mul_le_mul_right b (show 1 ≤ b^j by omega)
  simp only [Nat.one_mul] at h
  omega

/-- Removing any initial zero coefficients preserves positive roots. -/
theorem eval_zero_prefix (x : Int) (z : Nat) (as : List Int) (hx : x ≠ 0) :
    eval x (List.replicate z 0 ++ as) = 0 ↔ eval x as = 0 := by
  induction z with
  | zero => simp
  | succ z ih =>
    simp only [List.replicate_succ, List.cons_append, eval, Int.zero_add]
    rw [Int.mul_eq_zero, or_iff_right hx, ih]

/-- The arithmetic compensation for pure occupancy patterns: a mixed
repair with two partial blocks has weight b^2 and at most two preimages. -/
theorem occupancy_lower (b B P R C : Int) (hb : 2 ≤ b) (hR : 0 ≤ R)
    (hrepair : P ≤ 2*R)
    (hc : P + b*(B-P) + (b*b-b)*R ≤ C) : b*B ≤ C := by
  have h1 : 0 ≤ b-1 := by omega
  have h2a := Int.mul_le_mul_of_nonneg_left hb h1
  have h2 : (b-1)*2 ≤ b*b-b := by
    simp only [Int.sub_mul, Int.one_mul] at h2a
    rw [Int.sub_mul, Int.one_mul]
    exact h2a
  have h3 := Int.mul_le_mul_of_nonneg_right h2 hR
  rw [Int.mul_assoc] at h3
  have h4 := Int.mul_le_mul_of_nonneg_left hrepair h1
  have h5 : (b-1)*P ≤ (b*b-b)*R := Int.le_trans h4 h3
  rw [Int.mul_sub] at hc
  rw [Int.sub_mul, Int.one_mul] at h5
  omega

/-- A>=4 makes the three-tail Vandermonde estimate strict at r=2
and at least factor four thereafter. -/
theorem strong_base (A : Nat) (hA : 4 ≤ A) : 6 < 2*A-1 := by omega

theorem strong_step (A r : Nat) (hA : 4 ≤ A) (hr : 3 ≤ r) :
    4*r ≤ (2*A-1)*(r-1) := by
  have h1 : 7 ≤ 2*A-1 := by omega
  have h2 := Nat.mul_le_mul_right (r-1) h1
  omega

#print axioms root_divides_constant
#print axioms remove_zero_constant
#print axioms unique_leading_degree
#print axioms first_term_degree
#print axioms large_spacing_degree
#print axioms prime_leading_nonzero
#print axioms eval_zero_prefix
#print axioms occupancy_lower
#print axioms strong_base
#print axioms strong_step
end NecklaceRoots41
