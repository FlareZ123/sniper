import Std

universe u
variable {G : Type u} [Group G] [Fintype G] [DecidableEq G]

def parityEvenSum (chi : G -> Bool) : G -> Int :=
  fun g => if chi g then 0 else 1

def parityOddSum (chi : G -> Bool) : G -> Int :=
  fun g => if chi g then 1 else 0

def groupAlgebraDelta (t : G) : G -> Int :=
  fun g => if g = t then 1 else 0

def groupAlgebraMul (a b : G -> Int) : G -> Int :=
  fun x => Finset.univ.sum (fun g => a g * b (g⁻¹ * x))

/-- Right multiplication by an odd group element swaps the even and odd
coefficient sums. This is the abstract identity behind the two-dimensional
even/odd annihilator in the local transposition-block calculation. -/
theorem even_mul_odd
    (chi : G -> Bool)
    (hmul : forall a b, chi (a * b) = Bool.xor (chi a) (chi b))
    (hinv : forall a, chi a⁻¹ = chi a)
    (t : G) (ht : chi t = true) :
    groupAlgebraMul (parityEvenSum chi) (groupAlgebraDelta t) =
      parityOddSum chi := by
  funext x
  have hEq : forall g : G, g⁻¹ * x = t <-> g = x * t⁻¹ := by
    intro g
    constructor
    · intro h
      have h' : x = g * t := by
        calc
          x = 1 * x := by simp
          _ = (g * g⁻¹) * x := by simp
          _ = g * (g⁻¹ * x) := by simp [mul_assoc]
          _ = g * t := by rw [h]
      calc
        g = (g * t) * t⁻¹ := by simp [mul_assoc]
        _ = x * t⁻¹ := by rw [← h']
    · intro h
      rw [h]
      simp [mul_assoc]
  have hchi : chi (x * t⁻¹) = !chi x := by
    rw [hmul, hinv, ht]
    cases chi x <;> rfl
  simp [groupAlgebraMul, groupAlgebraDelta, parityEvenSum,
    parityOddSum, hEq, hchi]
