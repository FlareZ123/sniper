import Std

/-! Finite algebraic kernels for the Racah/q-Racah dual interpolation proof.
No imported theorem about special functions, parameter limits, or analytic jets.
The recurrence, basis representation and distinct-node hypotheses are explicit. -/
namespace RacahInterpolation145
open Lean.Grind

section Ring
variable {K : Type} [CommRing K]

def weighted (nodes : List (K × K)) (f : K → K) : K :=
  nodes.foldr (fun p s => p.2 * f p.1 + s) 0

theorem weighted_add (nodes : List (K × K)) (f g : K → K) :
    weighted nodes (fun x => f x + g x) = weighted nodes f + weighted nodes g := by
  induction nodes with
  | nil => simp [weighted]; grind
  | cons p l ih => simp only [weighted, List.foldr_cons] at *; rw [ih]; grind

theorem weighted_scale (nodes : List (K × K)) (a : K) (f : K → K) :
    weighted nodes (fun x => a * f x) = a * weighted nodes f := by
  induction nodes with
  | nil => simp [weighted]; grind
  | cons p l ih => simp only [weighted, List.foldr_cons] at *; rw [ih]; grind

def basisEval (c : List (K × Nat)) (f : Nat → K → K) (x : K) : K :=
  c.foldr (fun p s => p.1 * f p.2 x + s) 0

def dualEval (c : List (K × Nat)) (f : Nat → K → K) (X : Nat → K) (z : K) : K :=
  c.foldr (fun p s => p.1 * X p.2 * f p.2 z + s) 0

/-- Transfer a finite linear combination from recurrence equations to a single
weighted dual-basis evaluation. This is the general moment identity. -/
theorem dual_moment_transfer (nodes : List (K × K)) (f : Nat → K → K)
    (X : Nat → K) (z : K) (c : List (K × Nat))
    (h : ∀ j, weighted nodes (f j) = X j * f j z) :
    weighted nodes (basisEval c f) = dualEval c f X z := by
  induction c with
  | nil =>
    clear h
    unfold basisEval dualEval
    induction nodes with
    | nil => rfl
    | cons p t ih => simp only [weighted, List.foldr_cons, List.foldr_nil] at *; rw [ih]; grind
  | cons p t ih =>
    change weighted nodes (fun x => p.1 * f p.2 x + basisEval t f x) = _
    rw [weighted_add, weighted_scale, h, ih]
    unfold dualEval
    simp only [List.foldr_cons]
    grind

/-- Same identity for a represented polynomial. The representation need not be
monomial, and is the only algebraic basis assumption needed here. -/
theorem represented_moment (nodes : List (K × K)) (f : Nat → K → K)
    (X : Nat → K) (z : K) (c : List (K × Nat)) (P : K → K)
    (h : ∀ j, weighted nodes (f j) = X j * f j z)
    (hp : ∀ w, P w = basisEval c f w) :
    weighted nodes P = dualEval c f X z := by
  have he : P = basisEval c f := funext hp
  rw [he]
  exact dual_moment_transfer nodes f X z c h

def rootProduct (roots : List K) (x : K) : K :=
  roots.foldr (fun r s => (x-r)*s) 1

theorem rootProduct_zero (roots : List K) (x : K) (h : x ∈ roots) :
    rootProduct roots x = 0 := by
  induction roots with
  | nil => simp at h
  | cons r rs ih =>
    simp only [List.mem_cons] at h
    change (x-r)*rootProduct rs x = 0
    rcases h with h | h
    · rw [h]; grind
    · rw [ih h]; grind

theorem weighted_zero (nodes : List (K × K)) (f : K → K)
    (h : ∀ p ∈ nodes, f p.1 = 0) : weighted nodes f = 0 := by
  induction nodes with
  | nil => rfl
  | cons p t ih =>
    change p.2*f p.1 + weighted t f = 0
    have h1 := h p (by simp)
    have ht : ∀ v ∈ t, f v.1 = 0 := by
      intro v hv; exact h v (by simp [hv])
    rw [h1, ih ht]; grind

/-- The diagonal residual identity is valid even when some roots collide.
No denominator, inverse or nonresonance assumption occurs in this theorem. -/
theorem filter_diagonal (others : List (K × K)) (roots : List K) (z a : K)
    (h : ∀ p ∈ others, p.1 ∈ roots) :
    weighted ((z,a)::others) (rootProduct roots) = a * rootProduct roots z := by
  change a * rootProduct roots z + weighted others (rootProduct roots) = _
  have hz : weighted others (rootProduct roots) = 0 := by
    apply weighted_zero
    intro p hp
    exact rootProduct_zero roots p.1 (h p hp)
  rw [hz]; grind

/-- Exact residual from the dual-basis formula, without any centralizer. -/
theorem interpolation_residual (others : List (K × K)) (roots : List K) (z a : K)
    (f : Nat → K → K) (X : Nat → K) (c : List (K × Nat))
    (hr : ∀ p ∈ others, p.1 ∈ roots)
    (hm : ∀ j, weighted ((z,a)::others) (f j) = X j * f j z)
    (hb : ∀ w, rootProduct roots w = basisEval c f w) :
    dualEval c f X z = a * rootProduct roots z := by
  rw [← represented_moment ((z,a)::others) f X z c (rootProduct roots) hm hb]
  exact filter_diagonal others roots z a hr

/-- A homogeneous filter evaluated on a geometric mode is its scalar product
of roots times the mode amplitude; encoded as an arbitrary list of factors. -/
theorem mode_factor (roots : List K) (x a : K) :
    roots.foldr (fun r s => (x-r)*s) a = rootProduct roots x * a := by
  induction roots with
  | nil => simp [rootProduct]; grind
  | cons r t ih => simp only [List.foldr_cons, rootProduct] at *; rw [ih]; grind

/-- Only the singled-out Laurent mode survives if all other frequencies are
among the roots. This is the q-Racah cofinal coefficient extraction. -/
theorem geometric_mode_extraction (others : List (K × K)) (roots : List K) (x a : K)
    (h : ∀ p ∈ others, p.1 ∈ roots) :
    weighted ((x,a)::others) (rootProduct roots) = a * rootProduct roots x :=
  filter_diagonal others roots x a h

/-- The monic three-term recurrence is obtained by removing the products
of nonzero leading off-diagonal coefficients; all divisions cancel. -/
theorem monic_step (z B Aprev C A pre Fprev F Fnext : K)
    (h : A*Fnext = (z-B)*F-C*Fprev) :
    (pre*Aprev*A)*Fnext = (z-B)*(pre*Aprev*F) - (Aprev*C)*(pre*Fprev) := by
  grind

end Ring

section Field
variable {K : Type} [Field K]

theorem rootProduct_ne_zero (roots : List K) (x : K)
    (h : ∀ r ∈ roots, x ≠ r) : rootProduct roots x ≠ 0 := by
  induction roots with
  | nil => simp [rootProduct]; grind
  | cons r t ih =>
    have h1 : x ≠ r := h r (by simp)
    have h2 : ∀ v ∈ t, x ≠ v := by intro v hv; exact h v (by simp [hv])
    have ht := ih h2
    change (x-r)*rootProduct t x ≠ 0
    grind

/-- If the singled-out node is distinct from the excluded roots, the same
identity determines its recurrence coefficient uniquely. -/
theorem cardinal_coefficient (others : List (K × K)) (roots : List K) (z a : K)
    (h : ∀ p ∈ others, p.1 ∈ roots) (hd : ∀ r ∈ roots, z ≠ r) :
    weighted ((z,a)::others) (rootProduct roots) / rootProduct roots z = a := by
  rw [filter_diagonal others roots z a h]
  have hn := rootProduct_ne_zero roots z hd
  grind

end Field

section Degree

/-- A total-degree monomial w^j z^i becomes a polynomial in z of degree
at most i+j when the j-th moment has degree at most j. -/
theorem transfer_degree (j i d e : Nat) (h : j+i ≤ d) (he : e ≤ j) : e+i ≤ d := by omega

theorem lower_term_bound (j i d e : Nat) (h : j+i ≤ d) (he : e < j) : e+i < d := by omega

theorem next_degree_bound (j i d e : Nat) (h : j+i < d) (he : e ≤ j) : e+i < d := by omega

theorem leading_only (j i d e : Nat) (h : j+i ≤ d) (he : e ≤ j)
    (ht : e+i = d) : e=j ∧ j+i=d := by omega

end Degree

section Limit
variable {K : Type} [CommRing K]

/-- Boundary upper-bidiagonal operator. It is the limit of the ordinary
q-Racah multiplication recurrence when the downward coefficient vanishes. -/
def upper (A B : Int → K) (f : Int → K) (n : Int) : K :=
  A n*f (n+1) + B n*f n

def iter {V : Type} (T : V → V) : Nat → V → V
  | 0, f => f
  | k+1, f => T (iter T k f)

def delta (n : Int) : Int → K := fun j => if j=n then 1 else 0

theorem upper_tail_zero (A B : Int → K) (k : Nat) (n j : Int) (h : n < j) :
    iter (upper A B) k (delta n) j = 0 := by
  induction k generalizing j with
  | zero =>
    change (if j=n then 1 else 0) = (0:K)
    have hn : j ≠ n := by omega
    simp [hn]
  | succ k ih =>
    change A j * iter (upper A B) k (delta n) (j+1) +
      B j * iter (upper A B) k (delta n) j = 0
    rw [ih (j+1) (by omega), ih j h]; grind

/-- Every diagonal power at the one-sided boundary is exactly B(n)^k,
not an approximation or an assumption of diagonalizability. -/
theorem upper_diagonal_power (A B : Int → K) (k : Nat) (n : Int) :
    iter (upper A B) k (delta n) n = (B n)^k := by
  induction k with
  | zero => simp [iter, delta]; grind
  | succ k ih =>
    change A n * iter (upper A B) k (delta n) (n+1) +
      B n * iter (upper A B) k (delta n) n = (B n)^(k+1)
    rw [upper_tail_zero A B k n (n+1) (by omega), ih, Semiring.pow_succ]
    grind

def eval (c : List K) (x : K) : K :=
  c.foldr (fun a s => a+x*s) 0

def diagPoly (A B : Int → K) (n : Int) (c : List (K × Nat)) : K :=
  c.foldr (fun p s => p.1*iter (upper A B) p.2 (delta n) n+s) 0

theorem upper_diagonal_polynomial (A B : Int → K) (n : Int) (c : List (K × Nat)) :
    diagPoly A B n c = c.foldr (fun p s => p.1*(B n)^p.2+s) 0 := by
  induction c with
  | nil => rfl
  | cons p t ih =>
    simp only [diagPoly, List.foldr_cons] at *
    rw [upper_diagonal_power, ih]

/-- At the degenerate boundary, first L coefficients in the shifted variable
zero and X(0)=0 imply the remaining degree-L coefficient is zero.
The degree condition is represented by a list of exactly L+1 coefficients. -/
theorem eval_zero_prefix (L : Nat) (a x : K) :
    eval (List.replicate L (0:K) ++ [a]) x = x^L*a := by
  induction L with
  | zero => simp [eval]; grind
  | succ L ih =>
    simp only [List.replicate_succ, List.cons_append]
    change 0+x*eval (List.replicate L 0 ++ [a]) x = _
    rw [ih, Semiring.pow_succ]; grind

theorem jet_boundary_injective (L : Nat) (a : K)
    (h : eval (List.replicate L (0:K) ++ [a]) 1 = 0) : a = 0 := by
  rw [eval_zero_prefix] at h
  have hone : (1:K)^L = 1 := by
    clear h
    induction L with
    | zero => grind
    | succ L ih => rw [Semiring.pow_succ, ih]; grind
  rw [hone] at h
  grind

end Limit

end RacahInterpolation145

#print axioms RacahInterpolation145.weighted_add
#print axioms RacahInterpolation145.weighted_scale
#print axioms RacahInterpolation145.dual_moment_transfer
#print axioms RacahInterpolation145.represented_moment
#print axioms RacahInterpolation145.rootProduct_zero
#print axioms RacahInterpolation145.filter_diagonal
#print axioms RacahInterpolation145.interpolation_residual
#print axioms RacahInterpolation145.mode_factor
#print axioms RacahInterpolation145.geometric_mode_extraction
#print axioms RacahInterpolation145.monic_step
#print axioms RacahInterpolation145.rootProduct_ne_zero
#print axioms RacahInterpolation145.cardinal_coefficient
#print axioms RacahInterpolation145.leading_only
#print axioms RacahInterpolation145.upper_tail_zero
#print axioms RacahInterpolation145.upper_diagonal_power
#print axioms RacahInterpolation145.upper_diagonal_polynomial
#print axioms RacahInterpolation145.eval_zero_prefix
#print axioms RacahInterpolation145.jet_boundary_injective
