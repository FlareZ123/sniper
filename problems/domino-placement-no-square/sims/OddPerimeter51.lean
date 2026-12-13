import Boundary74
open Boundary74
namespace OddPerimeter51

-- S0 is the completed 2x2 square at the upper-left corner.
-- P0 records that corner block as the previous move's newly completed block.
def S0 : Occupancy := fun p => p = (0,0) ∨ p = (0,1) ∨ p = (1,0) ∨ p = (1,1)
def P0 : Occupancy := fun p => p = (0,0)
def S1 : Occupancy := fun p => S0 p ∨ p = (2,1) ∨ p = (2,2)
def S2 : Occupancy := fun p => S1 p ∨ p = (1,2) ∨ p = (0,2)
def P1 : Occupancy := fun p => p = (0,1)
def Inside3 (p : Cell) : Prop := 0 ≤ p.1 ∧ p.1 ≤ 2 ∧ 0 ≤ p.2 ∧ p.2 ≤ 2

theorem no_new_2122 : ¬ HasNew S0 (2,1) (2,2) := by
  intro hn
  rcases hn with ⟨p,hp⟩
  rcases p with ⟨r,c⟩
  simp [New, Fill, Boundary74.Add, S0] at hp
  omega

theorem no_new_1213 : ¬ HasNew S0 (1,2) (1,3) := by
  intro hn
  rcases hn with ⟨p,hp⟩
  rcases p with ⟨r,c⟩
  simp [New, Fill, Boundary74.Add, S0] at hp
  omega

theorem no_new_2131 : ¬ HasNew S0 (2,1) (3,1) := by
  intro hn
  rcases hn with ⟨p,hp⟩
  rcases p with ⟨r,c⟩
  simp [New, Fill, Boundary74.Add, S0] at hp
  omega

theorem no_new_1222 : ¬ HasNew S0 (1,2) (2,2) := by
  intro hn
  rcases hn with ⟨p,hp⟩
  rcases p with ⟨r,c⟩
  simp [New, Fill, Boundary74.Add, S0] at hp
  omega

theorem new_210 : New S0 (2,1) (2,0) (1,0) := by
  simp [New, Fill, Boundary74.Add, S0]

theorem new_120 : New S0 (1,2) (0,2) (0,1) := by
  simp [New, Fill, Boundary74.Add, S0]

theorem no_center_aligned_completion :
    ¬ ∃ x y, Basic S0 (1,1) False P0 x y ∧ HasNew S0 x y := by
  rintro ⟨x,y,⟨hxa,hya,hxf,hyf,hal,hperp⟩,hnew⟩
  simp [Adj] at hxa
  rcases hxa with hx21 | hx01 | hx12 | hx10
  · subst x
    simp [Adj] at hya
    rcases hya with hy31 | hy11 | hy22 | hy20
    · subst y
      exact no_new_2131 hnew
    · subst y
      exact hyf (by simp [S0])
    · subst y
      exact no_new_2122 hnew
    · subst y
      have ha := hal (1,0) new_210
      simp [P0] at ha
  · subst x
    exact hxf (by simp [S0])
  · subst x
    simp [Adj] at hya
    rcases hya with hy22 | hy02 | hy13 | hy11
    · subst y
      exact no_new_1222 hnew
    · subst y
      have ha := hal (0,1) new_120
      simp [P0] at ha
    · subst y
      exact no_new_1213 hnew
    · subst y
      exact hyf (by simp [S0])
  · subst x
    exact hxf (by simp [S0])

theorem center_legal_inside (x y : Cell) (hx : Inside3 x) (hy : Inside3 y)
    (hl : Legal S0 (1,1) False P0 x y) : x = (2,1) ∧ y = (2,2) := by
  obtain ⟨⟨hxa,hya,hxf,hyf,hal,hperp⟩,hforce⟩ := hl
  simp [Adj] at hxa
  rcases hxa with hx21 | hx01 | hx12 | hx10
  · subst x
    have hycases : y = (2,2) ∨ y = (2,0) := by
      simp [Adj] at hya
      rcases hya with h | h | h | h
      · subst y; simp [Inside3] at hy
      · subst y; simp [S0] at hyf
      · exact Or.inl h
      · exact Or.inr h
    rcases hycases with hy22 | hy20
    · subst y
      have hno := no_new_2122
      have hq := hperp hno
      exact ⟨rfl,rfl⟩
    · subst y
      have ha := hal (1,0) new_210
      simp [P0] at ha
  · subst x
    simp [S0] at hxf
  · subst x
    have hycases : y = (2,2) ∨ y = (0,2) := by
      simp [Adj] at hya
      rcases hya with h | h | h | h
      · exact Or.inl h
      · exact Or.inr h
      · subst y; simp [Inside3] at hy
      · subst y; simp [S0] at hyf
    rcases hycases with hy22 | hy02
    · subst y
      have hno := no_new_1222
      have hq := hperp hno
      simp at hq
    · subst y
      have ha := hal (0,1) new_120
      simp [P0] at ha
  · subst x
    simp [S0] at hxf

theorem center_quiet_move_legal :
    Legal S0 (1,1) False P0 (2,1) (2,2) := by
  have hb : Basic S0 (1,1) False P0 (2,1) (2,2) := by
    refine ⟨by simp [Adj], by simp [Adj], ?_, ?_, ?_, ?_⟩
    · simp [S0]
    · simp [S0]
    · intro p hp
      exact False.elim (no_new_2122 ⟨p,hp⟩)
    · intro _
      simp
  refine ⟨hb, ?_⟩
  intro h
  exact False.elim (no_center_aligned_completion h)

theorem next_legal_inside (x y : Cell) (hx : Inside3 x) (hy : Inside3 y)
    (hl : Legal S1 (2,2) True (fun _ => False) x y) : x = (1,2) ∧ y = (0,2) := by
  obtain ⟨⟨hxa,hya,hxf,hyf,hal,hperp⟩,hforce⟩ := hl
  simp [Adj] at hxa
  rcases hxa with h | h | h | h
  · subst x; simp [Inside3] at hx
  · subst x
    simp [Adj] at hya
    rcases hya with h | h | h | h
    · subst y; simp [S1, S0] at hyf
    · exact ⟨rfl, h⟩
    · subst y; simp [Inside3] at hy
    · subst y; simp [S1, S0] at hyf
  · subst x; simp [Inside3] at hx
  · subst x; simp [S1, S0] at hxf

theorem top_right_move_legal :
    Legal S1 (2,2) True (fun _ => False) (1,2) (0,2) := by
  have hn : New S1 (1,2) (0,2) (0,1) := by
    simp [New, Fill, Boundary74.Add, S1, S0]
  have hb : Basic S1 (2,2) True (fun _ => False) (1,2) (0,2) := by
    refine ⟨by simp [Adj], by simp [Adj], ?_, ?_, ?_, ?_⟩
    · simp [S1, S0]
    · simp [S1, S0]
    · simp [Align]
    · intro hnone
      exact False.elim (hnone ⟨(0,1), hn⟩)
  exact ⟨hb, fun _ => ⟨(0,1), hn⟩⟩

theorem no_next_inside (x y : Cell) (hx : Inside3 x) :
    ¬ Basic S2 (0,2) False P1 x y := by
  intro h
  have hxa := h.1
  simp [Adj] at hxa
  rcases hxa with h | h | h | h
  · subst x; have hxf := h.2.2.1; simp [S2, S1, S0] at hxf
  · subst x; simp [Inside3] at hx
  · subst x; simp [Inside3] at hx
  · subst x; have hxf := h.2.2.1; simp [S2, S1, S0] at hxf

#print axioms center_quiet_move_legal
#print axioms top_right_move_legal
#print axioms no_next_inside

end OddPerimeter51
