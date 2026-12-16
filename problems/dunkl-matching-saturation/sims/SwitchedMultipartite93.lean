import Std

/-! Core counting, complementary-neighbor, and triangle identities for the
all-degree integral completion theorem. The matching partition and induction
are proved in the manuscript. -/
namespace SwitchedMultipartite93

-- A block is a matched pair or an unmatched singleton.
def hits {V : Type} (p : V → Bool) (B : List V) : Nat :=
  (B.filter p).length

def countHits {V : Type} (p : V → Bool) (blocks : List (List V)) : Nat :=
  (blocks.map (hits p)).sum

theorem clean_block {V : Type} (p : V → Bool) (blocks : List (List V))
    (h : countHits p blocks < blocks.length) :
    ∃ B ∈ blocks, hits p B = 0 := by
  induction blocks with
  | nil => simp [countHits] at h
  | cons B blocks ih =>
    by_cases hz : hits p B = 0
    · exact ⟨B, by simp, hz⟩
    · have h' : countHits p blocks < blocks.length := by
        simp [countHits] at h ⊢
        omega
      obtain ⟨C, hC, h0⟩ := ih h'
      exact ⟨C, by simp [hC], h0⟩

theorem clean_after_bad {V : Type} (p : V → Bool) (a b : V)
    (blocks : List (List V)) (ha : p a = true) (hb : p b = true)
    (h : countHits p ([a,b] :: blocks) ≤ ([a,b] :: blocks).length) :
    ∃ B ∈ blocks, hits p B = 0 := by
  apply clean_block p blocks
  simp [countHits, hits, ha, hb] at h ⊢
  omega

theorem opposite_surplus (a ai bi r ra rb : Nat)
    (hsize : ai ≤ a) (hdegree : r ≤ a - ai + bi)
    (hbad : a - ra < ai) (hsum : ra + rb = r) : rb < bi := by
  omega

-- Adjacency in a switched complete multipartite graph, for distinct vertices.
def adj (sameSide sameColor : Bool) : Bool := sameSide != sameColor

theorem complementary_vertical (side color : Bool) :
    (adj side color != adj (!side) color) = true := by
  cases side <;> cases color <;> decide

theorem loss_one (d r : Nat) (h : r ≤ d) : r-1 ≤ d-1 := by omega

section Ring
variable {R : Type} [Lean.Grind.CommRing R]

theorem triangle (a b c : R) : a-b = (a-c)-(b-c) := by grind

theorem triangle_mul (a b c q : R) :
    (a-b)*q = (a-c)*q-(b-c)*q := by grind

theorem garnir_mul (a b c d q : R) :
    (a-b)*(c-d)*q = (a-c)*(b-d)*q-(a-d)*(b-c)*q := by grind
end Ring

#print axioms clean_block
#print axioms clean_after_bad
#print axioms opposite_surplus
#print axioms complementary_vertical
#print axioms loss_one
#print axioms triangle
#print axioms triangle_mul
#print axioms garnir_mul
end SwitchedMultipartite93
