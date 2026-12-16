import Std

set_option warningAsError true

namespace PQUnscopedExposure49

def Edge (u v eu hu hv : Int) : Prop := u < v ∧ v ≤ eu ∧ hu < hv

theorem same_color_height (u v eu hu hv : Int) (ord : u < v)
    (reach : v ≤ eu) (nonedge : ¬ Edge u v eu hu hv) : hv ≤ hu := by
  by_cases h : hv ≤ hu
  · exact h
  · have hh : hu < hv := by omega
    exact False.elim (nonedge ⟨ord, reach, hh⟩)

theorem past_witness (y a v ey ea hy ha hv : Int) (_ya : y < a)
    (av : a < v) (reach : v ≤ ea) (heights : ha ≤ hy)
    (E : Edge y v ey hy hv) : Edge a v ea ha hv := by
  exact ⟨av, reach, by have := E.2.2; omega⟩

theorem future_witness (v a y ev hv ha hy : Int) (va : v < a)
    (ay : a < y) (heights : hy ≤ ha) (E : Edge v y ev hv hy) :
    Edge v a ev hv ha := by
  exact ⟨va, by have := E.2.1; omega, by have := E.2.2; omega⟩

theorem crossing_domination (u x v eu ex hu hx hv : Int)
    (ux : u < x) (xv : x < v) (reach : v ≤ ex)
    (E : Edge u v eu hu hv) : Edge u x eu hu hx ∨ Edge x v ex hx hv := by
  by_cases H : hu < hx
  · left; exact ⟨ux, by have := E.2.1; omega, H⟩
  · right; exact ⟨xv, reach, by have := E.2.2; omega⟩

theorem crossing_forces_right (u x v eu ex hu hx hv : Int)
    (ux : u < x) (xv : x < v) (reach : v ≤ ex)
    (E : Edge u v eu hu hv) (N : ¬ Edge u x eu hu hx) : Edge x v ex hx hv := by
  exact (crossing_domination u x v eu ex hu hx hv ux xv reach E).resolve_left N

theorem crossing_forces_left (u x v eu ex hu hx hv : Int)
    (ux : u < x) (xv : x < v) (reach : v ≤ ex)
    (E : Edge u v eu hu hv) (N : ¬ Edge x v ex hx hv) : Edge u x eu hu hx := by
  exact (crossing_domination u x v eu ex hu hx hv ux xv reach E).resolve_right N

theorem no_intervening_eligible_edge (u x v eu ex hu hx hv : Int)
    (ux : u < x) (xv : x < v) (reach : v ≤ ex)
    (N1 : ¬ Edge u x eu hu hx) (N2 : ¬ Edge x v ex hx hv) :
    ¬ Edge u v eu hu hv := by
  intro E
  exact N2 (crossing_forces_right u x v eu ex hu hx hv ux xv reach E N1)

def crosses (k z v : Int) : Prop := (v < k ∧ k ≤ z) ∨ (z < k ∧ k ≤ v)

def spanLo (z : Int) : List Int → Int
  | [] => z
  | v :: vs => min v (spanLo z vs)

def spanHi (z : Int) : List Int → Int
  | [] => z
  | v :: vs => max v (spanHi z vs)

theorem spanLo_le (z : Int) (vs : List Int) : spanLo z vs ≤ z := by
  induction vs with
  | nil => simp [spanLo]
  | cons v vs ih => simp only [spanLo]; omega

theorem spanHi_ge (z : Int) (vs : List Int) : z ≤ spanHi z vs := by
  induction vs with
  | nil => simp [spanHi]
  | cons v vs ih => simp only [spanHi]; omega

theorem active_interval (k z : Int) (vs : List Int) :
    (∃ v ∈ vs, crosses k z v) ↔ spanLo z vs < k ∧ k ≤ spanHi z vs := by
  induction vs with
  | nil => simp [spanLo, spanHi]
  | cons v vs ih =>
    have hlo := spanLo_le z vs
    have hhi := spanHi_ge z vs
    have hmem : (∃ u ∈ v :: vs, crosses k z u) ↔ crosses k z v ∨ ∃ u ∈ vs, crosses k z u := by
      constructor
      · rintro ⟨u, hu, hc⟩
        rcases List.mem_cons.mp hu with rfl | hu
        · exact Or.inl hc
        · exact Or.inr ⟨u, hu, hc⟩
      · intro H
        rcases H with H | ⟨u, hu, H⟩
        · exact ⟨v, by simp, H⟩
        · exact ⟨u, List.mem_cons_of_mem _ hu, H⟩
    rw [hmem, ih]
    simp only [crosses, spanLo, spanHi]
    omega

theorem lifetime_convex (i j k z : Int) (vs : List Int) (ij : i ≤ j)
    (jk : j ≤ k) (hi : ∃ v ∈ vs, crosses i z v)
    (hk : ∃ v ∈ vs, crosses k z v) : ∃ v ∈ vs, crosses j z v := by
  rw [active_interval] at hi hk ⊢
  omega

theorem same_gap_boundary_color (a l b r : Int) (left : l ≤ a)
    (right : b ≤ r) (ht : a = l ↔ b = r) :
    (a = l ∧ b = r) ∨ (l < a ∧ b < r) := by omega

theorem score_nonpos (a b : Int) (_ha : 0 ≤ a) (_hb : 0 ≤ b)
    (ind : a + b ≤ 1) : a + b - 1 ≤ 0 := by omega

theorem score_zero (a b : Int) (ha : a = 0 ∨ a = 1)
    (hb : b = 0 ∨ b = 1) (ind : a + b ≤ 1) :
    a + b - 1 = 0 ↔ a = 1 ∨ b = 1 := by omega

#print axioms same_color_height
#print axioms past_witness
#print axioms future_witness
#print axioms crossing_domination
#print axioms crossing_forces_right
#print axioms crossing_forces_left
#print axioms no_intervening_eligible_edge
#print axioms spanLo_le
#print axioms spanHi_ge
#print axioms active_interval
#print axioms lifetime_convex
#print axioms same_gap_boundary_color
#print axioms score_nonpos
#print axioms score_zero

end PQUnscopedExposure49
