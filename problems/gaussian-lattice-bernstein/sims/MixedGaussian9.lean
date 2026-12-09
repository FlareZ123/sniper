import Std

/-! Denominator-free polynomial/exponential annihilator core.
A polynomial is represented by its coefficient function. `Below n p` means
that its degree is < n (with n = 0 meaning the zero polynomial).
For the Gaussian Fourier term exp(-v*x^2+b*x), the operator D+2*w*x-c
induces P' + 2*(w-v)*x*P + (b-c)*P on its polynomial factor.
The analytic derivation, complex coefficients and compactness arguments are
in the accompanying manuscript, not asserted as kernel-formalized here. -/
namespace MixedGaussian9

abbrev Poly := Nat → Int
abbrev Param := Int × Int

def Below (n : Nat) (p : Poly) : Prop := ∀ j, n ≤ j → p j = 0

def deriv (p : Poly) (j : Nat) : Int := (Int.ofNat (j+1)) * p (j+1)
def shift (p : Poly) : Poly
  | 0 => 0
  | j+1 => p j

def step (op term : Param) (p : Poly) (j : Nat) : Int :=
  deriv p j + 2*(op.1-term.1)*shift p j + (term.2-op.2)*p j

def repeatStep (op term : Param) : Nat → Poly → Poly
  | 0, p => p
  | k+1, p => repeatStep op term k (step op term p)

def schedule : List Param → Nat → List Param
  | [], _ => []
  | a::as, k => List.replicate k a ++ schedule as (2*k)

def applySchedule (term : Param) : List Param → Poly → Poly
  | [], p => p
  | a::as, p => applySchedule term as (step a term p)

theorem step_grows (a b : Param) (p : Poly) (k : Nat) (h : Below k p) :
    Below (k+1) (step a b p) := by
  intro j hj
  cases j with
  | zero => omega
  | succ j =>
    have h0 := h j (by omega)
    have h1 := h (j+1) (by omega)
    have h2 := h (j+1+1) (by omega)
    simp [step, deriv, shift, h0, h1, h2]

theorem step_same_shrinks (a : Param) (p : Poly) (k : Nat) (h : Below (k+1) p) :
    Below k (step a a p) := by
  intro j hj
  have h1 := h (j+1) (by omega)
  simp [step, deriv, h1]

theorem step_zero (a b : Param) (p : Poly) (h : Below 0 p) : Below 0 (step a b p) := by
  intro j _
  have hp : ∀ i, p i = 0 := fun i => h i (Nat.zero_le i)
  cases j <;> simp [step, deriv, shift, hp]

theorem repeat_grows (a b : Param) (r k : Nat) (p : Poly) (h : Below k p) :
    Below (k+r) (repeatStep a b r p) := by
  induction r generalizing k p with
  | zero => simpa [repeatStep] using h
  | succ r ih =>
    have hh := ih (k+1) (step a b p) (step_grows a b p k h)
    simpa [repeatStep, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using hh

theorem repeat_kills (a : Param) (k : Nat) (p : Poly) (h : Below k p) :
    Below 0 (repeatStep a a k p) := by
  induction k generalizing p with
  | zero => simpa [repeatStep] using h
  | succ k ih =>
    exact ih (step a a p) (step_same_shrinks a p k h)

theorem apply_append (term : Param) (xs ys : List Param) (p : Poly) :
    applySchedule term (xs++ys) p = applySchedule term ys (applySchedule term xs p) := by
  induction xs generalizing p with
  | nil => rfl
  | cons a xs ih => simp [applySchedule, ih]

theorem apply_replicate (a b : Param) (k : Nat) (p : Poly) :
    applySchedule b (List.replicate k a) p = repeatStep a b k p := by
  induction k generalizing p with
  | zero => rfl
  | succ k ih => simp [List.replicate_succ, applySchedule, repeatStep, ih]

theorem apply_zero (b : Param) (xs : List Param) (p : Poly) (h : Below 0 p) :
    Below 0 (applySchedule b xs p) := by
  induction xs generalizing p with
  | nil => exact h
  | cons a xs ih => exact ih (step a b p) (step_zero a b p h)

/-- Every term whose parameter occurs in the schedule is killed, even with repeated
parameters and arbitrary signed polynomial coefficients. -/
theorem schedule_kills (ps : List Param) (b : Param) (k : Nat) (p : Poly)
    (hb : b ∈ ps) (hp : Below k p) : Below 0 (applySchedule b (schedule ps k) p) := by
  induction ps generalizing k p with
  | nil => simp at hb
  | cons a ps ih =>
    simp only [schedule, apply_append, apply_replicate]
    rcases List.mem_cons.mp hb with he | ht
    · subst b
      exact apply_zero a (schedule ps (2*k)) _ (repeat_kills a k p hp)
    · apply ih (2*k) (repeatStep a b k p) ht
      have hh := repeat_grows a b k k p hp
      simpa [Nat.two_mul] using hh

/-- Exact number of first-order factors plus the incoming degree budget. -/
theorem schedule_length (ps : List Param) (k : Nat) :
    (schedule ps k).length + k = k * 2^ps.length := by
  induction ps generalizing k with
  | nil => simp [schedule]
  | cons a ps ih =>
    simp only [schedule, List.length_append, List.length_replicate, List.length_cons]
    calc
      k + (schedule ps (2*k)).length + k = (schedule ps (2*k)).length + 2*k := by omega
      _ = (2*k) * 2^ps.length := ih (2*k)
      _ = k * 2^(ps.length+1) := by simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm]

/-- With constant polynomial factors, exactly 2^m - 1 first-order factors suffice. -/
theorem constant_schedule_order (ps : List Param) :
    (schedule ps 1).length = 2^ps.length - 1 := by
  have h := schedule_length ps 1
  simp at h
  omega

-- Unnormalized jets of an analytic function at zero. D+a*x+b induces this map.
abbrev Jet := Nat → Int

def jetStep (a b : Int) (J : Jet) (j : Nat) : Int :=
  J (j+1) + a*(Int.ofNat j)*J (j-1) + b*J j

def runJets : List (Int × Int) → Jet → Jet
  | [], J => J
  | (a,b)::ops, J => runJets ops (jetStep a b J)

theorem jet_step_leading (a b : Int) (J : Jet) (j : Nat)
    (h : ∀ i, i < j+1 → J i = 0) : jetStep a b J j = J (j+1) := by
  have hj := h j (by omega)
  have hj' := h (j-1) (by omega)
  simp [jetStep, hj, hj']

/-- A monic product of first-order operators has leading coefficient one at
jet order j+length, whenever all earlier jets vanish. -/
theorem jet_product_leading (ops : List (Int × Int)) (J : Jet) (j : Nat)
    (h : ∀ i, i < j+ops.length → J i = 0) :
    runJets ops J j = J (j+ops.length) := by
  induction ops generalizing J j with
  | nil => simp [runJets]
  | cons ab ops ih =>
    rcases ab with ⟨a,b⟩
    simp only [runJets, List.length_cons]
    have hlow : ∀ i, i < j+ops.length → jetStep a b J i = 0 := by
      intro i hi
      have h0 : ∀ k, k < i+1 → J k = 0 := fun k hk => h k (by simp only [List.length_cons]; omega)
      rw [jet_step_leading a b J i h0]
      exact h (i+1) (by simp only [List.length_cons]; omega)
    rw [ih (jetStep a b J) j hlow]
    have h1 : ∀ i, i < j+ops.length+1 → J i = 0 := fun i hi => h i (by simp only [List.length_cons]; omega)
    rw [jet_step_leading a b J (j+ops.length) h1]
    congr 1 <;> omega

/-- Vanishing of the first L jets of a solution of a monic product of L
first-order operators forces every jet to vanish. -/
theorem all_jets_zero (ops : List (Int × Int)) (J : Jet)
    (h0 : ∀ i, i < ops.length → J i = 0)
    (hode : ∀ j, runJets ops J j = 0) : ∀ i, J i = 0 := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    by_cases h : i < ops.length
    · exact h0 i h
    · have heq : i-ops.length+ops.length = i := by omega
      have hh : ∀ k, k < i-ops.length+ops.length → J k = 0 := by
        intro k hk
        apply ih k
        omega
      have hlead := jet_product_leading ops J (i-ops.length) hh
      rw [heq, hode] at hlead
      exact hlead.symm

#print axioms step_grows
#print axioms step_same_shrinks
#print axioms schedule_kills
#print axioms schedule_length
#print axioms constant_schedule_order
#print axioms jet_product_leading
#print axioms all_jets_zero
end MixedGaussian9
