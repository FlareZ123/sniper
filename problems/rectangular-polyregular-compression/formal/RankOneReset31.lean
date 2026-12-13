import Std

namespace RankOneReset31

-- A rank-one matrix entry is r_i * l_j. Finite scalar contraction
-- between rank-one factors distributes over the intermediate coordinates.
def dot (xs : List (Int × Int)) : Int := (xs.map fun p => p.1*p.2).sum

theorem scaleDot (a b : Int) (xs : List (Int × Int)) :
    (xs.map fun p => (a*p.1)*(p.2*b)).sum = a*dot xs*b := by
  induction xs with
  | nil => simp [dot]
  | cons p xs ih =>
    simp [dot] at *
    rw [ih]
    simp [Int.mul_add, Int.add_mul, Int.mul_assoc]

-- If two different positive edges have the same fixed return factor,
-- neutrality of both cycles forces equality of the edge values.
theorem neutralEdgeInt (a b c : Int) (hc : c ≠ 0)
    (ha : a*c=1) (hb : b*c=1) : a=b := by
  exact Int.eq_of_mul_eq_mul_right hc (ha.trans hb.symm)

theorem neutralEdgeRat (a b c : Rat) (hc : c ≠ 0)
    (ha : a*c=1) (hb : b*c=1) : a=b := by
  have h : a*c=b*c := ha.trans hb.symm
  have h' := congrArg (fun x : Rat => x*c⁻¹) h
  simpa only [Rat.mul_assoc, Rat.mul_inv_cancel c hc, Rat.mul_one] using h'

-- Concatenated positive potential ratios telescope.
theorem telescopeStep (a b c : Rat) (hb : b ≠ 0) :
    (b/a)*(c/b)=c/a := by
  simp only [Rat.div_def]
  calc
    (b*a⁻¹)*(c*b⁻¹) = (a⁻¹*b)*(c*b⁻¹) := by rw [Rat.mul_comm b a⁻¹]
    _ = a⁻¹*(b*(c*b⁻¹)) := Rat.mul_assoc _ _ _
    _ = a⁻¹*(c*(b*b⁻¹)) := by rw [← Rat.mul_assoc b c b⁻¹, Rat.mul_comm b c, Rat.mul_assoc c b b⁻¹]
    _ = a⁻¹*c := by rw [Rat.mul_inv_cancel b hb, Rat.mul_one]
    _ = c*a⁻¹ := Rat.mul_comm _ _

-- Two-dimensional unipotent upper triangular matrices are encoded by
-- their single off-diagonal entry. Multiplication is addition of it.
def twoUnipotentMul (b c : Int) : Int := b+c

theorem twoUnipotentComm (b c : Int) :
    twoUnipotentMul b c = twoUnipotentMul c b := by
  simp [twoUnipotentMul, Int.add_comm]

-- A positive product of integer factors below one cannot be an integer:
-- the integer part of the proof of cycle neutrality.
theorem noPositiveIntBelowOne (n : Int) (h : 0 < n) : ¬ n < 1 := by omega

#print axioms scaleDot
#print axioms neutralEdgeInt
#print axioms neutralEdgeRat
#print axioms telescopeStep
#print axioms twoUnipotentComm
#print axioms noPositiveIntBelowOne
end RankOneReset31
