import Std

/-! The finite-list arithmetic core of the viable-flat potential argument.
    Geometry, affine certificate coverage, and the 32-point game are checked
    separately; this theorem proves the post-Maker to post-Maker inequality. -/
namespace GreedyPotential29

structure Step where
  w : Nat
  killed : Bool
  touched : Bool
  losesViability : Bool

def before (e : Step) : Nat := e.w
def bScore (e : Step) : Nat := if e.killed then e.w else 0
def mScore (e : Step) : Nat := if e.touched then e.w else 0
def after (e : Step) : Nat :=
  if e.killed || e.losesViability then 0 else if e.touched then 2 * e.w else e.w

theorem edge_gain (e : Step) : after e + bScore e ≤ before e + mScore e := by
  cases e with
  | mk w k t l =>
    cases k <;> cases t <;> cases l <;>
      simp [after, bScore, before, mScore] <;> omega

theorem sum_gain (es : List Step) :
    (es.map after).sum + (es.map bScore).sum ≤
      (es.map before).sum + (es.map mScore).sum := by
  induction es with
  | nil => simp
  | cons e es ih =>
    have he := edge_gain e
    simp only [List.map_cons, List.sum_cons]
    omega

theorem greedy_monotone (es : List Step)
    (hmax : (es.map mScore).sum ≤ (es.map bScore).sum) :
    (es.map after).sum ≤ (es.map before).sum := by
  have h := sum_gain es
  omega

theorem nonviability_persists (r R : Nat) (h : R < r) (hR : 0 < R)
    (touch : Bool) : R - 1 < (if touch then r - 1 else r) := by
  cases touch <;> simp <;> omega

theorem safe_next_round (es : List Step)
    (hmax : (es.map mScore).sum ≤ (es.map bScore).sum)
    (h : (es.map before).sum < 256) : (es.map after).sum < 256 := by
  have hm := greedy_monotone es hmax
  omega

theorem completed_forces_threshold (l : List Nat) (h : 256 ∈ l) :
    256 ≤ l.sum := by
  induction l with
  | nil => simp at h
  | cons w l ih =>
    simp only [List.mem_cons] at h
    simp only [List.sum_cons]
    rcases h with hw | hl
    · omega
    · have h' := ih hl
      omega

#print axioms edge_gain
#print axioms sum_gain
#print axioms greedy_monotone
#print axioms nonviability_persists
#print axioms safe_next_round
#print axioms completed_forces_threshold
end GreedyPotential29
