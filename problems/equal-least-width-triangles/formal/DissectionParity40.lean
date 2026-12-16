import Std

namespace DissectionParity40

inductive Color where
  | redA | blueB | greenC
  deriving DecidableEq, BEq, Repr

def AB (p q : Color) : Bool :=
  (p == Color.redA && q == Color.blueB) || (p == Color.blueB && q == Color.redA)

def edgeAB (e : Color × Color) : Bool := AB e.1 e.2

def tri (p q r : Color) : List (Color × Color) := [(p,q),(q,r),(r,p)]

def tricolored (p q r : Color) : Prop := p ≠ q ∧ q ≠ r ∧ r ≠ p

theorem edge_symm (p q : Color) : AB p q = AB q p := by
  cases p <;> cases q <;> decide

theorem triangle_count (p q r : Color) :
    (tri p q r).countP edgeAB % 2 = 1 ↔ tricolored p q r := by
  unfold tricolored
  cases p <;> cases q <;> cases r <;> decide

-- A path along a segment of a line, with all vertices among two colors.
def path (p : Color) : List Color → List (Color × Color)
  | [] => []
  | q :: qs => (p,q) :: path q qs

def last (p : Color) : List Color → Color
  | [] => p
  | q :: qs => last q qs

def among (a b p : Color) : Prop := p = a ∨ p = b

theorem last_among (a b p : Color) (ps : List Color)
    (hp : among a b p) (hps : ∀ q ∈ ps, among a b q) : among a b (last p ps) := by
  induction ps generalizing p with
  | nil => exact hp
  | cons q qs ih =>
    exact ih q (hps q (by simp)) (by intro r hr; exact hps r (by simp [hr]))

theorem two_color_add (a b p q r : Color)
    (hp : among a b p) (hq : among a b q) (hr : among a b r) :
    (((if AB p q then 1 else 0) : Nat) + (if AB q r then 1 else 0)) % 2 =
      (if AB p r then 1 else 0) := by
  unfold among at hp hq hr
  revert hp hq hr
  cases a <;> cases b <;> cases p <;> cases q <;> cases r <;> decide

theorem subdivision_parity (a b p : Color) (ps : List Color)
    (hp : among a b p) (hps : ∀ q ∈ ps, among a b q) :
    (path p ps).countP edgeAB % 2 = (if AB p (last p ps) then 1 else 0) := by
  induction ps generalizing p with
  | nil => cases p <;> decide
  | cons q qs ih =>
    have hq := hps q (by simp)
    have hqs : ∀ r ∈ qs, among a b r := by
      intro r hr; exact hps r (by simp [hr])
    have ht := ih q hq hqs
    have hl := last_among a b q qs hq hqs
    have h := two_color_add a b p q (last q qs) hp hq hl
    simp only [path, List.countP_cons, last]
    change ((path q qs).countP edgeAB + (if AB p q then 1 else 0)) % 2 =
      (if AB p (last q qs) then 1 else 0)
    rw [Nat.add_mod]
    have hmod : ((if AB p q then 1 else 0) : Nat) % 2 = (if AB p q then 1 else 0) := by
      cases AB p q <;> decide
    rw [hmod, ht]
    omega

-- Each tile stores the original three colors and the list of all refined
-- elementary edges around it, represented using canonical unoriented IDs.
structure Tile (E : Type) where
  p : Color
  q : Color
  r : Color
  edges : List E

def good {E : Type} (isAB : E → Bool) (t : Tile E) : Prop :=
  t.edges.countP isAB % 2 = (tri t.p t.q t.r).countP edgeAB % 2

def allEdges {E : Type} (ts : List (Tile E)) : List E :=
  (ts.map Tile.edges).flatten

-- No tricolored original tile implies that the refined incidence list has
-- even AB count. This induction allows arbitrary numbers of subdivisions.
theorem no_tricolor_even {E : Type} (isAB : E → Bool) (ts : List (Tile E))
    (hg : ∀ t ∈ ts, good isAB t)
    (hn : ∀ t ∈ ts, ¬tricolored t.p t.q t.r) :
    (allEdges ts).countP isAB % 2 = 0 := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    have ht := hg t (by simp)
    have hnt := hn t (by simp)
    have hm : (tri t.p t.q t.r).countP edgeAB % 2 ≠ 1 :=
      fun h => hnt ((triangle_count t.p t.q t.r).mp h)
    have h0 : t.edges.countP isAB % 2 = 0 := by
      unfold good at ht
      omega
    have hrest := ih (by intro s hs; exact hg s (by simp [hs]))
      (by intro s hs; exact hn s (by simp [hs]))
    simp only [allEdges, List.map_cons, List.flatten_cons, List.countP_append]
    rw [Nat.add_mod, h0, Nat.zero_add]
    change ((ts.map Tile.edges).flatten.countP isAB % 2) % 2 = 0
    change ((allEdges ts).countP isAB % 2) % 2 = 0
    rw [hrest]

-- The precise cancellation condition: each canonical interior edge occurs
-- twice, each canonical boundary edge occurs once (up to permutation).
-- This is the finite combinatorial bridge after planar edge refinement.
theorem odd_boundary_tricolor {E : Type} (isAB : E → Bool)
    (ts : List (Tile E)) (boundary interior : List E)
    (hinc : (allEdges ts).Perm (boundary ++ interior ++ interior))
    (hg : ∀ t ∈ ts, good isAB t)
    (hodd : boundary.countP isAB % 2 = 1) :
    ∃ t ∈ ts, tricolored t.p t.q t.r := by
  apply Classical.byContradiction
  intro h
  have hnone : ∀ t ∈ ts, ¬tricolored t.p t.q t.r := by
    intro t ht hc
    exact h ⟨t, ht, hc⟩
  have he := no_tricolor_even isAB ts hg hnone
  have hc := hinc.countP_eq isAB
  simp only [List.countP_append] at hc
  omega

-- This version uses multiplicities rather than requiring an explicit
-- permutation witness. A repeated edge ID represents the same unoriented edge.
theorem odd_boundary_counts_tricolor {E : Type} [BEq E] [LawfulBEq E]
    (isAB : E → Bool) (ts : List (Tile E)) (boundary interior : List E)
    (hinc : ∀ e : E, (allEdges ts).count e = boundary.count e + 2 * interior.count e)
    (hg : ∀ t ∈ ts, good isAB t)
    (hodd : boundary.countP isAB % 2 = 1) :
    ∃ t ∈ ts, tricolored t.p t.q t.r := by
  apply odd_boundary_tricolor isAB ts boundary interior _ hg hodd
  apply List.perm_iff_count.mpr
  intro e
  simp only [List.count_append]
  rw [hinc e]
  omega

#print axioms edge_symm
#print axioms triangle_count
#print axioms subdivision_parity
#print axioms no_tricolor_even
#print axioms odd_boundary_tricolor
#print axioms odd_boundary_counts_tricolor

end DissectionParity40
