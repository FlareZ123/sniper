import Std

namespace CompareReview105

-- A recursive exact signed summation over the fresh Boolean gate selectors.
def signedEnum (x : Int) : List Bool → Int
  | [] => 1
  | p :: ps => signedEnum x ps - (if p then x else 1) * signedEnum x ps

theorem signedCancellation (x : Int) (ps : List Bool) :
    signedEnum x ps = if ps.all id then (1-x)^ps.length else 0 := by
  induction ps with
  | nil => simp [signedEnum]
  | cons p ps ih =>
    cases p <;> simp [signedEnum, ih, Int.pow_succ]
    split <;> grind

-- Even and odd binary weight enumerators, with all auxiliary assignments.
def parityWeights (x : Int) : Nat → Int × Int
  | 0 => (1,0)
  | m+1 => let p := parityWeights x m; (p.1+x*p.2,p.2+x*p.1)

theorem paritySum (x : Int) (m : Nat) :
    (parityWeights x m).1+(parityWeights x m).2 = (1+x)^m := by
  induction m with
  | zero => simp [parityWeights]
  | succ m ih =>
    simp only [parityWeights, Int.pow_succ]
    grind

theorem parityDifference (x : Int) (m : Nat) :
    (parityWeights x m).1-(parityWeights x m).2 = (1-x)^m := by
  induction m with
  | zero => simp [parityWeights]
  | succ m ih =>
    simp only [parityWeights, Int.pow_succ]
    grind

-- Conditional coset enumerators multiply over arbitrary message lengths.
def bitWeight : List Bool → Nat
  | [] => 0
  | p :: ps => (if p then 1 else 0) + bitWeight ps

def cosetProduct (f0 f1 : Int) : List Bool → Int
  | [] => 1
  | p :: ps => (if p then f1 else f0) * cosetProduct f0 f1 ps

theorem bitWeightBound (ps : List Bool) : bitWeight ps ≤ ps.length := by
  induction ps with
  | nil => simp [bitWeight]
  | cons p ps ih => cases p <;> simp [bitWeight] <;> omega

theorem cosetFactor (f0 f1 : Int) (ps : List Bool) :
    cosetProduct f0 f1 ps = f0^(ps.length-bitWeight ps) * f1^(bitWeight ps) := by
  induction ps with
  | nil => simp [cosetProduct, bitWeight]
  | cons p ps ih =>
    have hb := bitWeightBound ps
    cases p
    · simp only [cosetProduct, bitWeight, List.length_cons, Bool.false_eq_true, ite_false, Nat.zero_add, ih]
      have hn : ps.length + 1 - bitWeight ps = ps.length - bitWeight ps + 1 := by omega
      rw [hn, Int.pow_succ]
      grind
    · simp only [cosetProduct, bitWeight, List.length_cons, ite_true, ih]
      have hn : ps.length + 1 - (1 + bitWeight ps) = ps.length - bitWeight ps := by omega
      rw [hn, Nat.add_comm 1 (bitWeight ps), Int.pow_succ]
      grind

-- A triple series block gives every parity-constrained assignment uniquely.
theorem tripleSeriesParity (b s t : Bool) :
    (((b != s) != (b != t)) != (b != (s != t))) = b := by
  cases b <;> cases s <;> cases t <;> decide

theorem tripleSeriesInverse (b s t : Bool) :
    (b != (b != s)) = s ∧ (b != (b != t)) = t := by
  cases b <;> cases s <;> cases t <;> decide

-- The connectedizing pair contributes two original bits or exactly one bit.
def bit (b : Bool) : Int := if b then 1 else 0

theorem connectedPair (b t : Bool) :
    bit b + bit (b != t) = if t then 1 else 2*bit b := by
  cases b <;> cases t <;> decide

-- Two counts of matching weight pairs determine all coefficients.
def squares (ps : List (Int × Int)) : Int :=
    (ps.map (fun p => (p.1-p.2)*(p.1-p.2))).sum

theorem squareNonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem squaresNonneg (ps : List (Int × Int)) : 0 ≤ squares ps := by
  induction ps with
  | nil => simp [squares]
  | cons p ps ih =>
    simp only [squares, List.map_cons, List.sum_cons] at *
    have h := squareNonneg (p.1-p.2)
    omega

theorem squaresZero (ps : List (Int × Int)) :
    squares ps = 0 ↔ ∀ p ∈ ps, p.1=p.2 := by
  induction ps with
  | nil => simp [squares]
  | cons p ps ih =>
    have hs := squaresNonneg ps
    have hp := squareNonneg (p.1-p.2)
    have hcons : squares (p::ps) = (p.1-p.2)*(p.1-p.2)+squares ps := by simp [squares]
    rw [hcons]
    constructor
    · intro h q hq
      have hz : (p.1-p.2)*(p.1-p.2)=0 := by omega
      have hps : squares ps=0 := by omega
      rcases List.mem_cons.mp hq with hq | hq
      · subst q
        have hz0 : p.1-p.2 = 0 := (Int.mul_eq_zero.mp hz).elim id id
        omega
      · exact ih.mp hps q hq
    · intro h
      have he := h p (by simp)
      have ht : squares ps=0 := ih.mpr (fun q hq => h q (by simp [hq]))
      grind

-- Exponent in the random inner-code disconnection bound.
theorem exponentIdentity (r i s : Int) :
    2*i*(r-i)-(r-i)*s-i*(2*r-s) = -2*i*i-(r-2*i)*s := by grind

#print axioms signedCancellation
#print axioms paritySum
#print axioms parityDifference
#print axioms cosetFactor
#print axioms tripleSeriesParity
#print axioms tripleSeriesInverse
#print axioms connectedPair
#print axioms squaresZero
#print axioms exponentIdentity
end CompareReview105
