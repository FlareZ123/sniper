import Std

/-! Logical kernels for the coprime zero-fiber gate theorem.
    Finite-group construction, coprime orbit counting, the graded
    tensor/representation argument and profile realization are analytic. -/
namespace CoprimeZeroGate64

/-- An orbit partition into singletons and non-singleton multiples
    of the counting prime gives the fixed-point congruence. -/
def total : List Nat → Nat
  | [] => 0
  | a::as => a + total as

def singletons : List Nat → Nat
  | [] => 0
  | a::as => (if a = 1 then 1 else 0) + singletons as

theorem orbit_congruence (ell : Nat) (sizes : List Nat)
    (hell : 1 < ell) (h : ∀ a ∈ sizes, a = 1 ∨ ell ∣ a) :
    total sizes % ell = singletons sizes % ell := by
  induction sizes with
  | nil => rfl
  | cons a as ih =>
    have ht : ∀ b ∈ as, b = 1 ∨ ell ∣ b := by
      intro b hb
      exact h b (List.mem_cons_of_mem _ hb)
    have ha := h a (by simp)
    have hh := ih ht
    simp only [total, singletons]
    rw [Nat.add_mod a, Nat.add_mod (if a = 1 then 1 else 0), hh]
    rcases ha with ha | ha
    · simp [ha]
    · have hne : a ≠ 1 := by
        intro he
        rw [he] at ha
        have heq := Nat.dvd_one.mp ha
        omega
      rw [Nat.mod_eq_zero_of_dvd ha]
      simp [hne]

/-- In a p-primary module the norm of an automorphism of prime-to-p
    order kills a fixed vector only if the vector is zero.  The
    hypotheses explicitly encode the additive group and scalar
    invertibility needed for this implication. -/
def norm {A : Type} (add : A → A → A) (zero : A) (f : A → A)
    (v : A) : Nat → A
  | 0 => zero
  | n+1 => add v (norm add zero f (f v) n)

def nsmul {A : Type} (add : A → A → A) (zero : A) (v : A) : Nat → A
  | 0 => zero
  | n+1 => add v (nsmul add zero v n)

theorem norm_fixed {A : Type} (add : A → A → A) (zero : A)
    (f : A → A) (v : A) (hf : f v = v) (n : Nat) :
    norm add zero f v n = nsmul add zero v n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [norm, nsmul, hf, ih]

theorem norm_zero_fixed {A : Type} (add : A → A → A) (zero : A)
    (f : A → A) (v : A) (hf : f v = v) (ell : Nat)
    (normZero : norm add zero f v ell = zero)
    (scalarInjective : ∀ w, nsmul add zero w ell = zero → w = zero) :
    v = zero := by
  apply scalarInjective
  rw [← norm_fixed add zero f v hf ell]
  exact normZero

/-- An invariant word with both letters needs at least d occurrences
    of EACH moving module.  Here shortX/shortY are the explicit
    eigenvalue zero-sum exclusions in the corresponding modules. -/
theorem invariant_word_degree (d x y : Nat)
    (_hx : 0 < x) (_hy : 0 < y)
    (shortX : x < d → False) (shortY : y < d → False) :
    2*d ≤ x+y := by
  have hxd : d ≤ x := Nat.le_of_not_gt shortX
  have hyd : d ≤ y := Nat.le_of_not_gt shortY
  omega

theorem invariant_word_boundary (d x y : Nat)
    (shortX : x < d → False) (shortY : y < d → False)
    (degree : x+y = 2*d) : x = d ∧ y = d := by
  have hxd : d ≤ x := Nat.le_of_not_gt shortX
  have hyd : d ≤ y := Nat.le_of_not_gt shortY
  omega

/-- If all fixed elements start in grade 2d, their brackets are in
    grade 4d.  The cutoff is a pure grading implication. -/
theorem fixed_kernel_cutoff (d c i j : Nat)
    (hi : 2*d ≤ i) (hj : 2*d ≤ j) (hc : c < 4*d) : c < i+j := by
  omega

/-- The Jacobi derivation identity and alternation identify the two
    weight-(2,2) left-normed words, over ANY characteristic. -/
theorem balanced_jacobi {A : Type} (br add : A → A → A) (zero : A)
    (addZero : ∀ a, add a zero = a)
    (alternating : ∀ a, br a a = zero)
    (jacobi : ∀ a b c, br (br a b) c = add (br (br a c) b) (br a (br b c)))
    (x y : A) :
    br (br (br x y) x) y = br (br (br x y) y) x := by
  rw [jacobi (br x y) x y, alternating, addZero]

/-- All six balanced four-letter left-normed brackets lie in the
    signed cyclic span of the one Jacobi word. -/
def letter {A : Type} (x y : A) (b : Bool) : A := if b then y else x

def word4 {A : Type} (br : A → A → A) (x y : A) (a b c d : Bool) : A :=
  br (br (br (letter x y a) (letter x y b)) (letter x y c)) (letter x y d)

def bit (b : Bool) : Nat := if b then 1 else 0

theorem balanced_four_words {A : Type} (br add : A → A → A) (neg : A → A) (zero : A)
    (addZero : ∀ a, add a zero = a)
    (alternating : ∀ a, br a a = zero)
    (zeroLeft : ∀ a, br zero a = zero)
    (anti : ∀ a b, br b a = neg (br a b))
    (negLeft : ∀ a b, br (neg a) b = neg (br a b))
    (jacobi : ∀ a b c, br (br a b) c = add (br (br a c) b) (br a (br b c)))
    (x y : A) (a b c d : Bool) (balanced : bit a + bit b + bit c + bit d = 2) :
    let z := br (br (br x y) x) y
    word4 br x y a b c d = zero ∨ word4 br x y a b c d = z ∨ word4 br x y a b c d = neg z := by
  have hj := balanced_jacobi br add zero addZero alternating jacobi x y
  cases a <;> cases b <;> cases c <;> cases d <;> simp [bit] at balanced
  all_goals simp only [word4, letter, Bool.false_eq_true, ite_false, ite_true]
  · exact Or.inl (by rw [alternating, zeroLeft, zeroLeft])
  · exact Or.inr (Or.inl True.intro)
  · exact Or.inr (Or.inl hj.symm)
  · exact Or.inr (Or.inr (by rw [anti x y, negLeft, negLeft]))
  · exact Or.inr (Or.inr (by rw [anti x y, negLeft, negLeft, ← hj]))
  · exact Or.inl (by rw [alternating, zeroLeft, zeroLeft])

/-- A group represented by commuting cyclic powers times central
    remainders is abelian. This is the class-eight boundary step. -/
theorem cyclic_mod_central_commute {A : Type} (mul : A → A → A)
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (P : Nat → A) (Z : A → Prop)
    (powComm : ∀ i j, mul (P i) (P j) = mul (P j) (P i))
    (central : ∀ z, Z z → ∀ a, mul z a = mul a z)
    (a b : A) (ra : ∃ n z, Z z ∧ a = mul (P n) z)
    (rb : ∃ n z, Z z ∧ b = mul (P n) z) : mul a b = mul b a := by
  rcases ra with ⟨i,u,hu,rfl⟩
  rcases rb with ⟨j,v,hv,rfl⟩
  calc
    mul (mul (P i) u) (mul (P j) v) = mul (P i) (mul u (mul (P j) v)) := assoc _ _ _
    _ = mul (P i) (mul (mul u (P j)) v) := by rw [assoc u]
    _ = mul (P i) (mul (mul (P j) u) v) := by rw [central u hu (P j)]
    _ = mul (mul (P i) (P j)) (mul u v) := by rw [assoc (P j), ← assoc (P i)]
    _ = mul (mul (P j) (P i)) (mul v u) := by rw [powComm, central u hu v]
    _ = mul (P j) (mul (P i) (mul v u)) := assoc _ _ _
    _ = mul (P j) (mul (mul (P i) v) u) := by rw [assoc (P i)]
    _ = mul (P j) (mul (mul v (P i)) u) := by rw [central v hv (P i)]
    _ = mul (P j) (mul v (mul (P i) u)) := by rw [assoc v]
    _ = mul (mul (P j) v) (mul (P i) u) := (assoc _ _ _).symm

end CoprimeZeroGate64

#print axioms CoprimeZeroGate64.orbit_congruence
#print axioms CoprimeZeroGate64.norm_fixed
#print axioms CoprimeZeroGate64.norm_zero_fixed
#print axioms CoprimeZeroGate64.invariant_word_degree
#print axioms CoprimeZeroGate64.invariant_word_boundary
#print axioms CoprimeZeroGate64.fixed_kernel_cutoff
#print axioms CoprimeZeroGate64.balanced_jacobi
#print axioms CoprimeZeroGate64.balanced_four_words
#print axioms CoprimeZeroGate64.cyclic_mod_central_commute
