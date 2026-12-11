import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace PalisCut42

-- Finite choice lemma: independently choosing the lower or higher member
-- of m aligned pairs produces all m+1 exact progression points.
def pairSums (delta : Nat) : List Nat → List Nat
  | [] => [0]
  | a :: xs => (pairSums delta xs).map (a + ·) ++
               (pairSums delta xs).map (a + delta + ·)

theorem pair_progression (xs : List Nat) (delta j : Nat) (h : j ≤ xs.length) :
    xs.sum + j * delta ∈ pairSums delta xs := by
  induction xs generalizing j with
  | nil =>
    have hj : j = 0 := by simpa using h
    subst j
    simp [pairSums]
  | cons a xs ih =>
    cases j with
    | zero =>
      have hm := ih 0 (Nat.zero_le _)
      simp only [pairSums, List.mem_append, List.mem_map]
      left
      refine ⟨xs.sum + 0 * delta, hm, ?_⟩
      simp
    | succ j =>
      have hj : j ≤ xs.length := by simpa using h
      have hm := ih j hj
      simp only [pairSums, List.mem_append, List.mem_map]
      right
      refine ⟨xs.sum + j * delta, hm, ?_⟩
      simp only [List.sum_cons, Nat.succ_mul]
      omega

-- Endpoint restriction: if every removed term is at least w, any
-- nonnegative finite selection below w uses no removed term.
def subsums : List Nat → List Nat
  | [] => [0]
  | a :: xs => subsums xs ++ (subsums xs).map (a + ·)

theorem cut_subsum (pre tail : List Nat) (w z : Nat)
    (hp : ∀ a ∈ pre, w ≤ a) (hz : z < w)
    (hm : z ∈ subsums (pre ++ tail)) : z ∈ subsums tail := by
  induction pre with
  | nil => simpa using hm
  | cons a pre ih =>
    have ha := hp a (by simp)
    have hpre : ∀ b ∈ pre, w ≤ b := by
      intro b hb
      exact hp b (by simp [hb])
    simp only [List.cons_append, subsums, List.mem_append, List.mem_map] at hm
    rcases hm with hm | ⟨x, _, hx⟩
    · exact ih hpre hm
    · omega

-- Integer-denominator-cleared interval lower bound for p(beta). The
-- manuscript supplies the real monotonicity and Schur/Rouche bridges.
def polyLower (cs : List Int) (lo hi den : Int) : Int :=
  ((List.range cs.length).map fun j =>
    let c := cs[j]!
    c * (if 0 ≤ c then lo else hi)^j * den^(cs.length-1-j)).sum

def polyUpper (cs : List Int) (lo hi den : Int) : Int :=
  -polyLower (cs.map (-·)) lo hi den

def rootBracket (f : List Int) (lo hi den : Int) : Bool :=
  decide (0 < den ∧ den < lo ∧ lo < hi ∧
    polyLower f lo lo den < 0 ∧ 0 < polyLower f hi hi den)

def margins (ss : List (List Int)) (lo hi den : Int) : Bool :=
  ss.all (fun c => decide (0 < polyLower c lo hi den))

theorem plastic_schur :
    rootBracket [-1,2,-3,1] 2324717957244746 2324717957244747 1000000000000000 = true ∧
    margins [[0,5,-2],[9,1,-2]] 2324717957244746 2324717957244747 1000000000000000 = true := by decide

theorem frontier_schur :
    rootBracket [-1,-2,-2,-1,1] 231651242917313 231651242917314 100000000000000 = true ∧
    margins [[-1,-3,-3,2],[-24,-33,-9,12],[45,290,295,-185]]
      231651242917313 231651242917314 100000000000000 = true := by decide

theorem third_schur :
    rootBracket [-1,-2,-1,1] 214789903570478 214789903570480 100000000000000 = true ∧
    margins [[-2,-3,2],[-21,-3,6]] 214789903570478 214789903570480 100000000000000 = true := by decide

theorem golden_schur :
    rootBracket [-1,-1,1] 161803398874989 161803398874990 100000000000000 = true ∧
    margins [[-1,1]] 161803398874989 161803398874990 100000000000000 = true := by decide

theorem quartic_schur :
    rootBracket [1,0,-1,-2,1] 234859397699434 234859397699436 100000000000000 = true ∧
    margins [[0,-2,1,0],[-12,-4,4,0],[0,48,36,-24]]
      234859397699434 234859397699436 100000000000000 = true := by decide

theorem nonunit_schur :
    rootBracket [-2,0,-2,1] 235930408597177 235930408597179 100000000000000 = true ∧
    margins [[5,-2,0],[17,-52,19]] 235930408597177 235930408597179 100000000000000 = true := by decide

#print axioms pair_progression
#print axioms cut_subsum
#print axioms plastic_schur
#print axioms frontier_schur
#print axioms third_schur
#print axioms golden_schur
#print axioms quartic_schur
#print axioms nonunit_schur

end PalisCut42
