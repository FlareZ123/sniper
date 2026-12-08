import Std

/-! Unbounded arithmetic and typed-graph bipartition core of the tight
odd-girth theorem. The analytic manuscript establishes the graph types
and the private-neighbor one-sidedness hypothesis. -/
namespace TightCycle43

set_option maxHeartbeats 0

-- false is B-type; true is U-type. Index 0 is the cut vertex.
def residual (g i : Nat) (u : Bool) : Prop :=
  i < g ∧ (if u then i ≠ 0 else i ≠ 1 ∧ i+1 ≠ g)

def cyc1 (g i j : Nat) : Prop :=
  i+1=j ∨ j+1=i ∨ i=0 ∧ j+1=g ∨ j=0 ∧ i+1=g

def cyc02 (g i j : Nat) : Prop :=
  i=j ∨ i+2=j ∨ j+2=i ∨ i+g=j+2 ∨ j+g=i+2

def allowed (g i j : Nat) (u v : Bool) : Prop :=
  if u == v then cyc1 g i j else cyc02 g i j

-- For B_0 only, side=true means the left (g-2) side.
def color (i : Nat) (u side : Bool) : Nat :=
  if u then (i+1)%2 else if i=0 then (if side then 1 else 0) else i%2

-- Every actual edge at B_0 must agree with the chosen side.
def sideOK (g i j : Nat) (u v side : Bool) : Prop :=
  if !u && i == 0 then v = true ∧ (if side then j+2=g else j=2) else True

theorem edge_bichromatic (g i j : Nat) (u v sa sb : Bool)
    (hg : 9 ≤ g) (ho : g%2=1)
    (hi : residual g i u) (hj : residual g j v)
    (he : allowed g i j u v)
    (ha : sideOK g i j u v sa) (hb : sideOK g j i v u sb) :
    color i u sa ≠ color j v sb := by
  cases u <;> cases v <;> cases sa <;> cases sb <;>
    by_cases hi0 : i = 0 <;> by_cases hj0 : j = 0 <;>
    simp [residual, allowed, cyc1, cyc02, sideOK, color, hi0, hj0] at hi hj he ha hb ⊢ <;> omega

theorem color_binary (i : Nat) (u s : Bool) : color i u s < 2 := by
  cases u <;> cases s <;> by_cases hi0 : i = 0 <;> simp [color, hi0] <;> omega

-- This theorem quantifies over arbitrary vertex type, not a bounded finite graph.
theorem typed_residual_bipartite {V : Type} (g : Nat) (E : V → V → Prop)
    (idx : V → Nat) (u side : V → Bool)
    (hg : 9 ≤ g) (ho : g%2=1)
    (hr : ∀ a, residual g (idx a) (u a))
    (he : ∀ a b, E a b → allowed g (idx a) (idx b) (u a) (u b))
    (hs : ∀ a b, E a b → sideOK g (idx a) (idx b) (u a) (u b) (side a))
    (sym : ∀ a b, E a b → E b a) :
    ∃ c : V → Nat, (∀ a, c a < 2) ∧ (∀ a b, E a b → c a ≠ c b) := by
  refine ⟨fun a => color (idx a) (u a) (side a), ?_, ?_⟩
  · intro a; exact color_binary _ _ _
  · intro a b hab
    exact edge_bichromatic g (idx a) (idx b) (u a) (u b) (side a) (side b)
      hg ho (hr a) (hr b) (he a b hab) (hs a b hab) (hs b a (sym a b hab))

-- Path induced matching number floor((length+1)/3) in the private-neighbor proof.
theorem private_budget (m : Nat) (hm : 3 ≤ m) :
    2 + (3*m-4+1)/3 = m+1 := by omega

theorem floating_budget (m : Nat) (hm : 3 ≤ m) :
    1 + (3*m-1+1)/3 = m+1 := by omega

theorem distance_three_budget (m : Nat) (hm : 3 ≤ m) :
    1 + (2+1)/3 + (3*m-4+1)/3 = m+1 := by omega

#print axioms edge_bichromatic
#print axioms color_binary
#print axioms typed_residual_bipartite
#print axioms private_budget
#print axioms floating_budget
#print axioms distance_three_budget
end TightCycle43
