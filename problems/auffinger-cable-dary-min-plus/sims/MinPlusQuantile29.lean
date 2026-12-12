import Std
namespace MinPlusQuantile29

theorem powLeSelf (q : Rat) (h0 : 0 ≤ q) (h1 : q ≤ 1) (n : Nat) : q^(n+1) ≤ q := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ]
    have h := Rat.mul_le_mul_of_nonneg_right ih h0
    have hh := Rat.mul_le_mul_of_nonneg_left h1 h0
    grind

theorem zeroProbGePower (p q : Rat) (_hp0 : 0 ≤ p) (hp1 : p ≤ 1)
    (hq0 : 0 ≤ q) (hq1 : q ≤ 1) (d : Nat) :
    q^(d+1) ≤ p*q^(d+1)+(1-p)*(1-(1-q)^(d+1)) := by
  have h := powLeSelf q hq0 hq1 d
  have hc0 : 0 ≤ 1-q := by grind
  have hc1 : 1-q ≤ 1 := by grind
  have hc := powLeSelf (1-q) hc0 hc1 d
  have hdiff : 0 ≤ 1-(1-q)^(d+1)-q^(d+1) := by grind
  have hp : 0 ≤ 1-p := by grind
  have hprod := Rat.mul_nonneg hp hdiff
  grind

-- Conditional zero-positive recursion: SUM and full MIN retain the same
-- ratio p:(1-p); all other MIN operations are dominated by unary.
theorem mixtureDominates (w p s m u v R : Rat)
    (hw0 : 0 ≤ w) (hw1 : w ≤ 1)
    (hR : R ≤ (1-w)*u) (hU : u ≤ v)
    (hD : p*s+(1-p)*m ≤ v) :
    p*w*s+(1-p)*w*m+R ≤ v := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hD hw0
  have hw : 0 ≤ 1-w := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_left hU hw
  grind

-- Tail separation: the square-root part can be integrated near zero,
-- while the O(1/n) term is integrated against the first-moment bound.
theorem tailSplit (A B M T : Rat) (hA : 0 ≤ A) (hB : 0 ≤ B)
    (_hM : 0 ≤ M) (hT1 : T ≤ 1) (hT2 : T ≤ A+B) (hT3 : T ≤ M) :
    T ≤ min 1 A + min B M := by
  simp only [Rat.min_def]
  split <;> split <;> grind

theorem powerMono (a b : Rat) (ha : 0 ≤ a) (hab : a ≤ b) (n : Nat) :
    a^n ≤ b^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hb : 0 ≤ b := by grind
    have h := Rat.mul_le_mul_of_nonneg_right ih ha
    have hp : 0 ≤ b^n := Rat.pow_nonneg hb
    have hh := Rat.mul_le_mul_of_nonneg_left hab hp
    rw [Rat.pow_succ,Rat.pow_succ]
    exact Rat.le_trans h hh

theorem ratMulPow (a b : Rat) (n : Nat) : (a*b)^n=a^n*b^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ,Rat.pow_succ,Rat.pow_succ,ih]
    grind

theorem powerSum (a b : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) (n : Nat) :
    (a+b)^n ≤ (2 : Rat)^n*(a^n+b^n) := by
  rcases (Rat.le_total (a:=a) (b:=b)) with h | h
  · have h0 : 0 ≤ a+b := by grind
    have h1 : a+b ≤ 2*b := by grind
    have h2 := powerMono (a+b) (2*b) h0 h1 n
    rw [ratMulPow] at h2
    have h3 := Rat.mul_nonneg (Rat.pow_nonneg (show (0:Rat) ≤ 2 by decide) : 0 ≤ (2:Rat)^n) (Rat.pow_nonneg ha : 0 ≤ a^n)
    grind
  · have h0 : 0 ≤ a+b := by grind
    have h1 : a+b ≤ 2*a := by grind
    have h2 := powerMono (a+b) (2*a) h0 h1 n
    rw [ratMulPow] at h2
    have h3 := Rat.mul_nonneg (Rat.pow_nonneg (show (0:Rat) ≤ 2 by decide) : 0 ≤ (2:Rat)^n) (Rat.pow_nonneg hb : 0 ≤ b^n)
    grind

-- A selected frontier starts with one node; each SUM increases its size
-- by d-1. Thus a bounded-cardinality cut has only boundedly many SUMs.
def frontier (d : Nat) (counts : List Nat) : Nat :=
  1+(d-1)*counts.sum

theorem frontierAppend (d : Nat) (counts : List Nat) (s : Nat) :
    frontier d (counts++[s]) = frontier d counts+(d-1)*s := by
  simp [frontier,List.sum_append,Nat.mul_add,Nat.add_assoc]

theorem sumCountBound (d S K : Nat) (hd : 2 ≤ d) (h : 1+(d-1)*S ≤ K) : S < K := by
  have h1 := Nat.mul_le_mul_right S (show 1 ≤ d-1 by omega)
  simp only [Nat.one_mul] at h1
  omega

-- Normalization identity for the integrable singular forcing after the
-- substitution t=u^(1/(1-beta)); rational scalar version.
theorem singularForcing (c k q : Rat) (hk : k ≠ 0) :
    (c*k*q)/k=c*q := by grind

#print axioms powLeSelf
#print axioms zeroProbGePower
#print axioms mixtureDominates
#print axioms tailSplit
#print axioms powerMono
#print axioms powerSum
#print axioms frontierAppend
#print axioms sumCountBound
#print axioms singularForcing
end MinPlusQuantile29
