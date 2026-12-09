import Std

namespace PureSharp59

/-- The survivor set from a row with one excluded and one guessed color. -/
def survives (missing guess x : Fin 3) : Bool := x != missing && x != guess

def unionSurvives (a b c ga gb gc x : Fin 3) : Bool :=
  survives a ga x || survives b gb x || survives c gc x

/- Three distinct missing colors cannot be compressed to one survivor by
    choosing one guess in each row. This is the propagation core for the
    complement-permutation relation in a fixed mid-partner star. -/
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem two_survivors :
  ∀ a b c ga gb gc : Fin 3,
    a ≠ b → b ≠ c → c ≠ a →
    ∃ x y : Fin 3, x ≠ y ∧ unionSurvives a b c ga gb gc x = true ∧
      unionSurvives a b c ga gb gc y = true := by decide

/-- Two distinct two-subsets of a ternary set have a full union. -/
theorem different_complements_cover : ∀ a b : Fin 3,
    a ≠ b → ∀ x : Fin 3, x ≠ a ∨ x ≠ b := by decide

/-- A complement and its excluded singleton give a full row. -/
theorem complement_plus_missing : ∀ a x : Fin 3, x ≠ a ∨ x = a := by decide

/-- A pair of two-subsets in a ternary palette must intersect. -/
theorem two_complements_intersect : ∀ a b : Fin 3,
    ∃ x : Fin 3, x ≠ a ∧ x ≠ b := by decide

/-- If every column contributes at least two incidences and each of three
    rows contributes at most two, a palette of size at least 3 is ternary
    and the total incidence count is exactly six. -/
theorem ternary_incidence_count (H E : Nat)
    (hH : 3 ≤ H) (hL : 2*H ≤ E) (hU : E ≤ 6) : H = 3 ∧ E = 6 := by omega

/-- Deficit form of the exact profile identity, avoiding truncated subtraction. -/
theorem deficit_cell (t h s L R N P delta eps : Int)
    (h0 : h = 2*t-s) (h1 : delta=t-L) (h2 : eps=t-R)
    (h3 : N-P=L+R-h) : N-P=s-delta-eps := by omega

theorem pure_opposite_cap (s delta eps N P : Int)
    (h0 : N-P=s-delta-eps) (hN : 0 ≤ N)
    (hP : P=0) (hd : delta=0) : eps ≤ s := by omega

theorem forced_mid (s delta eps N P : Int)
    (h0 : N-P=s-delta-eps) (hN : 0 ≤ N)
    (hh : s < delta+eps) : 0 < P := by omega

theorem pure_terminal_strict (L R h N : Int)
    (h0 : N=L+R-h) (h1 : R<h) : N<L := by omega

/-- Integer deficits at the half-size boundary: opposite pure labels give
    cap one; every positive-deficit pair is then a compulsory mid pair. -/
theorem half_boundary_complete (delta eps N P : Int)
    (hd : 0 < delta) (he : 0 < eps)
    (hd1 : delta ≤ 1) (he1 : eps ≤ 1)
    (hN : 0 ≤ N) (h0 : N-P=1-delta-eps) :
    delta=1 ∧ eps=1 ∧ P=N+1 ∧ 0<P := by omega

/-- At the next boundary a deficit two forces all positive opposite deficits
    to be its mid partners. -/
theorem double_boundary_star (delta eps N P : Int)
    (hd : 2 ≤ delta) (he : 0 < eps) (hN : 0 ≤ N)
    (h0 : N-P=2-delta-eps) : 0<P := by omega

/-- Vanishing off-block profile masses force equal individual low counts
    within each binary color class. -/
theorem zero_block_uniform (L1 L2 R h : Int)
    (h1 : L1+R=h) (h2 : L2+R=h) : L1=L2 := by omega

#print axioms two_survivors
#print axioms different_complements_cover
#print axioms complement_plus_missing
#print axioms two_complements_intersect
#print axioms ternary_incidence_count
#print axioms deficit_cell
#print axioms pure_opposite_cap
#print axioms forced_mid
#print axioms pure_terminal_strict
#print axioms half_boundary_complete
#print axioms double_boundary_star
#print axioms zero_block_uniform
end PureSharp59
