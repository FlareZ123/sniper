import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 2000000

namespace RankNineTerminal90

private def bias (i : Fin 9) : Int := #[0,16,-16,32,-32,64,-64,128,-128][i.val]!

/-- The two weight-28 triples not immediately supported in a six-flat. -/
theorem weight28_bias_table : ∀ i j k : Fin 9,
    let a := bias i; let b := bias j; let c := bias k
    b ≤ a → a+b-c=144 → (a=128 ∨ b=128 ∨ c= -128) ∨
    (a=64 ∧ b=16 ∧ c= -64) ∨ (a=64 ∧ b=64 ∧ c= -16) := by decide

/-- In weights 32 and 36 there is always a restrictive rank-two or rank-four condition. -/
theorem weight32_36_bias_table : ∀ i j k : Fin 9,
    let a := bias i; let b := bias j; let c := bias k
    (a+b-c=128 ∨ a+b-c=112) → (a=128 ∨ b=128 ∨ c= -128) ∨
    (a=64 ∨ b=64 ∨ c= -64) := by decide

/-- Given total energy 36 and the column congruence, at least four and at
most six odd columns forces exactly six. -/
theorem six_columns (n : Nat) (hn : 4 ≤ n) (hmax : 6*n ≤ 36)
    (hmod : (6*n)%8 = 36%8) : n=6 := by omega

/-- An energy-six integral column containing a magnitude-two entry has
at most two units of remaining energy, inconsistent with four odd entries. -/
theorem norm_six_obstruction (nOdd nDouble : Nat)
    (hmin : nOdd=0 ∨ 4≤nOdd) (henergy : nOdd+4*nDouble=6) : nDouble=0 := by omega

/-- Exact arithmetic of the four possible off-spectrum multiplicity patterns. -/
theorem pair_obstruction (n3 n4 n6 : Nat)
    (hn6 : n6=6) (h : (n3=22 ∧ n4=2) ∨ (n3=26 ∧ n4=1) ∨ (n3=30 ∧ n4=0)) :
    96 < 3*n3+12*n4+5*n6 := by omega

#print axioms weight28_bias_table
#print axioms weight32_36_bias_table
#print axioms six_columns
#print axioms norm_six_obstruction
#print axioms pair_obstruction
end RankNineTerminal90
