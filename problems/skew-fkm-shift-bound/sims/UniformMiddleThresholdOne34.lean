import Std
set_option warningAsError true
namespace UniformMiddleThresholdOne34

-- All natural-number thresholds are at the actual S and K, not at a
-- finite upper cutoff. The later exact rational check uses only c < 32
-- after monotonicity reduces S,K to their respective lower endpoints.
theorem thresholdK (c S K : Nat) (hc : 1 <= c)
    (hs : (c+2)^2 <= S) (hk : S <= K+1) : c*c + 1 <= K := by
  grind

theorem largeRatio (c S : Nat) (hc : 32 <= c)
    (hs : (c+2)^2 <= S) : 32*c <= S := by
  have h : 32*c <= c*c := Nat.mul_le_mul_right c hc
  grind

theorem largeKRatio (c S K : Nat) (hc : 32 <= c)
    (hs : (c+2)^2 <= S) (hk : S <= K+1) : 32*c <= K := by
  have h : 32*c <= c*c := Nat.mul_le_mul_right c hc
  have hc' : 1 <= c := by omega
  exact Nat.le_trans h (Nat.le_trans (Nat.le_add_right _ _) (thresholdK c S K hc' hs hk))

theorem halfCarry (c S K : Nat) (hc : 1 <= c)
    (hs : (c+2)^2 <= S) (hk : S <= K+1) : c*(c-1) < K := by
  have h := Nat.mul_le_mul_left c (Nat.sub_le c 1)
  have hK := thresholdK c S K hc hs hk
  omega

theorem upperEta (c S : Nat) (hs : (c+2)^2 <= S) : 8*c <= S := by
  by_cases h : c <= 2
  · have hc : c=0 ∨ c=1 ∨ c=2 := by omega
    rcases hc with h0 | h1 | h2
    · subst c; omega
    · subst c; omega
    · subst c; omega
  · have h' : 2 <= c := by omega
    let d := c-2
    have he : c = d+2 := by omega
    have hh : d*d + 8*(d+2) = (d+2+2)^2 := by grind
    rw [he] at hs ⊢
    omega

-- Fractions are represented by exact natural numerator/denominator pairs.
-- All denominators in the theorem are strictly positive. Cross-multiplication
-- avoids using executable (opaque) Rat arithmetic or native_decide.
structure Q where
  num : Nat
  den : Nat

def q (n d : Nat) : Q := ⟨n,d⟩
def add (a b : Q) : Q := q (a.num*b.den+b.num*a.den) (a.den*b.den)
def mul (a b : Q) : Q := q (a.num*b.num) (a.den*b.den)
def lt (a b : Q) : Prop := a.num*b.den < b.num*a.den
instance (a b : Q) : Decidable (lt a b) := inferInstanceAs (Decidable (a.num*b.den < b.num*a.den))

-- Universal scalar tail budgets for c>=32 (cross-multiplied).
theorem largeMargins :
    lt (add (add (add (q (32^2) (31^2)) (q 1 (32^2))) (q 2 32)) (q 1 128)) (q 8 7) := by decide

theorem largeCarry :
    lt (add (add (mul (q 5 8) (q 1 64)) (mul (q 8 7) (q 2 3))) (q 1 128)) (q 111 128) := by decide

theorem largeFirstCarry : lt (add (q 5 8) (q 1 128)) (q 111 128) := by decide

def margins (c : Nat) : Bool :=
  let s := (c+2)^2
  let k := s-1
  let a := c*(c-1)
  let f0 := q (s+4) (2*s)
  let hi := add (add (add (q (s^2) ((s-c)^2)) (q (c^2) (s^2))) (q (2*c) s)) (q 1 128)
  let reserve := add (q (4*c) s) (q 2 128)
  let first := mul f0 (q (c^2) k)
  let later := add (mul first (q c (2*k))) (mul hi (q (2*a) (4*k-a)))
  decide (lt (add first reserve) (q 1 1) ∧ lt (add later reserve) (q 1 1))

-- Exact c=1..31 scalar range after monotonicity reduction in S,K.
-- This is not a finite check of the order-polynomial theorem.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem smallMargins : ∀ i : Fin 31, margins (i.val+1) = true := by decide

-- Exact c=1 endpoint of the central-binomial constant-term inequality.
theorem constantEndpoint : 4^9 > 16 * 9^2 * (2*9+1) * (9+1) := by decide

theorem roundingEndpoint : 128 * 8 * 3 * 2 * 19 < 4^9 := by decide

#print axioms thresholdK
#print axioms largeRatio
#print axioms largeKRatio
#print axioms halfCarry
#print axioms upperEta
#print axioms largeMargins
#print axioms largeCarry
#print axioms largeFirstCarry
#print axioms smallMargins
#print axioms constantEndpoint
#print axioms roundingEndpoint
end UniformMiddleThresholdOne34
