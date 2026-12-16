import Std

set_option warningAsError true

namespace PQPaletteReset49

/-- The normalized grounded-L predicate, on ordered integer anchor indices. -/
def Edge (u v eu hu hv : Int) : Prop := u < v ∧ v ≤ eu ∧ hu < hv

/-- A common-cut stem between the ends of an edge meets an endpoint. -/
theorem crossing_domination (u x v eu ex hu hx hv : Int)
    (hux : u < x) (hxv : x < v) (reach : v ≤ ex)
    (E : Edge u v eu hu hv) :
    Edge u x eu hu hx ∨ Edge x v ex hx hv := by
  rcases E with ⟨_, hev, hhv⟩
  by_cases H : hu < hx
  · left; exact ⟨hux, by omega, H⟩
  · right; exact ⟨hxv, reach, by omega⟩

/-- With both endpoint colors equal to a middle stem's color, compatibility
    with that stem rules out the spanning edge. -/
theorem reset_sound (u x v eu ex hu hx hv : Int) (cu cx cv : Nat)
    (hux : u < x) (hxv : x < v) (reach : v ≤ ex)
    (same1 : cu = cx) (same2 : cv = cx)
    (proper1 : Edge u x eu hu hx → cu ≠ cx)
    (proper2 : Edge x v ex hx hv → cx ≠ cv) :
    ¬ Edge u v eu hu hv := by
  intro E
  rcases crossing_domination u x v eu ex hu hx hv hux hxv reach E with H | H
  · exact (proper1 H) same1
  · exact (proper2 H) same2.symm

/-- Two unscoped vertices cannot have an edge over any X stem. -/
theorem unscoped_gap (u x v eu ex hu hx hv : Int)
    (hux : u < x) (hxv : x < v) (reach : v ≤ ex)
    (none1 : ¬ Edge u x eu hu hx)
    (none2 : ¬ Edge x v ex hx hv) : ¬ Edge u v eu hu hv := by
  intro E
  rcases crossing_domination u x v eu ex hu hx hv hux hxv reach E with H | H
  · exact none1 H
  · exact none2 H

/-- A color-specific reset can occur on either bipartition side. -/
def chosen (p : Int × Int) (b : Bool) : Int := if b then p.2 else p.1

theorem reset_lower (p : Int × Int) (b : Bool) :
    min p.1 p.2 ≤ chosen p b := by
  cases b <;> simp [chosen] <;> omega

theorem reset_min_attained (p : Int × Int) :
    chosen p (p.2 < p.1) = min p.1 p.2 := by
  by_cases H : p.2 < p.1
  · simp [chosen, H]; omega
  · simp [chosen, H]; omega

/-- The maximum of componentwise minima is a simultaneous lower bound
    for every choice of the side carrying a fixed nonpivot color. -/
def alpha : List (Int × Int) → Int
  | [] => -1
  | p :: ps => max (min p.1 p.2) (alpha ps)

def latest : List (Int × Int × Bool) → Int
  | [] => -1
  | (a,b,t) :: ps => max (chosen (a,b) t) (latest ps)

def pairs : List (Int × Int × Bool) → List (Int × Int)
  | [] => []
  | (a,b,_) :: ps => (a,b) :: pairs ps

theorem alpha_le_latest (ps : List (Int × Int × Bool)) :
    alpha (pairs ps) ≤ latest ps := by
  induction ps with
  | nil => simp [alpha, pairs, latest]
  | cons p ps ih =>
    rcases p with ⟨a,b,t⟩
    simp only [alpha,pairs,latest]
    have hp := reset_lower (a,b) t
    omega

/-- The lower bound is attained by choosing each component independently. -/
def leastSides : List (Int × Int) → List (Int × Int × Bool)
  | [] => []
  | (a,b) :: ps => (a,b,b<a) :: leastSides ps

theorem leastSides_pairs (ps : List (Int × Int)) : pairs (leastSides ps) = ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih => rcases p with ⟨a,b⟩; simp [leastSides,pairs,ih]

theorem alpha_attained (ps : List (Int × Int)) : latest (leastSides ps) = alpha ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    simp only [leastSides, latest, alpha, ih]
    rw [reset_min_attained (a,b)]

/-- A live endpoint after the true last reset must lie after the lower
    bound, so the deterministic universe of tracked vertices is sound. -/
theorem active_bound (v a r : Int) (h : a ≤ r) (active : r < v) : a < v := by omega

/-- A pair of scoped vertices has the same nonpivot alternative exactly
    when their two unique X-neighbor colors agree. -/
theorem same_alternative (a b : Nat) (ha : a < 2) (hb : b < 2) :
    2-a = 2-b ↔ a=b := by omega

/-- Local score contribution for a scoped-scoped edge with equal alternatives. -/
def edgeScore (a b : Bool) : Int := (if a then 1 else 0) + (if b then 1 else 0) - 1

theorem edgeScore_nonpos (a b : Bool) (ind : ¬ (a=true ∧ b=true)) :
    edgeScore a b ≤ 0 := by
  cases a <;> cases b <;> simp_all [edgeScore]

theorem edgeScore_zero (a b : Bool) (ind : ¬ (a=true ∧ b=true)) :
    edgeScore a b = 0 ↔ a=true ∨ b=true := by
  cases a <;> cases b <;> simp_all [edgeScore]

/-- For nonpositive local contributions there is no cancellation of a defect. -/
theorem nonpositive_sum_zero (xs : List Int) (h : ∀ x ∈ xs, x ≤ 0) :
    xs.sum = 0 ↔ ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ xs, x ≤ 0 := by intro x hx; exact h x (by simp [hx])
    have hn : xs.sum ≤ 0 := by
      clear ih ha h a
      induction xs with
      | nil => simp
      | cons b ys ih2 =>
        have hb := ht b (by simp)
        have hy : ∀ x ∈ ys, x ≤ 0 := by intro x hx; exact ht x (by simp [hx])
        have hh := ih2 hy
        simp only [List.sum_cons]; omega
    have H := ih ht
    simp only [List.sum_cons, List.mem_cons]
    constructor
    · intro hz x hx
      have az : a = 0 := by omega
      have sz : xs.sum = 0 := by omega
      rcases hx with rfl | hx
      · exact az
      · exact (H.mp sz) x hx
    · intro hz
      have az := hz a (Or.inl rfl)
      have sz := H.mpr (fun x hx => hz x (Or.inr hx))
      omega

#print axioms crossing_domination
#print axioms reset_sound
#print axioms unscoped_gap
#print axioms reset_lower
#print axioms reset_min_attained
#print axioms alpha_le_latest
#print axioms leastSides_pairs
#print axioms alpha_attained
#print axioms active_bound
#print axioms same_alternative
#print axioms edgeScore_nonpos
#print axioms edgeScore_zero
#print axioms nonpositive_sum_zero

end PQPaletteReset49
