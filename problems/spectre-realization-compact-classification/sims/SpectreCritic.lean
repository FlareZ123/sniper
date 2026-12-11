import Lean

namespace SpectreCritic
def gadget (u v C x : Int) : Prop :=
  (-C <= x ∧ x <= -v) ∨ (-u <= x ∧ x <= u) ∨ (v <= x ∧ x <= C)

-- Common endpoints, centrality, and the exact excluded interval at the anchor.
theorem gadget_endpoints (u v r : Int) (hu : 0 <= u) (huv : u < v)
    (hv : v <= r) :
    gadget u v (3*r) (-3*r) ∧ gadget u v (3*r) 0 ∧ gadget u v (3*r) (3*r) := by
  unfold gadget
  omega
theorem gadget_central (u v r s x : Int) (hu : 0 <= u) (huv : u < v)
    (hv : v <= r) (hs : 0 <= s) (hsr : s <= r)
    (ha : s <= u ∨ v <= s) (hx : gadget u v (3*r) x) :
    gadget u v (3*r) (x+s) ∨ gadget u v (3*r) (x-s) := by
  unfold gadget at *
  omega
theorem gadget_gap (u v r s : Int) (hu : 0 <= u) (hsu : u < s) (hsv : s < v)
    (hv : v <= r) :
    ¬ gadget u v (3*r) s ∧ ¬ gadget u v (3*r) (-s) := by
  unfold gadget
  omega

-- The three marker blocks and one gadget block are at 0,1,3,7.
def start (i : Fin 4) : Nat := if i.val = 0 then 0 else if i.val = 1 then 1 else if i.val = 2 then 3 else 7
def gap (i j : Fin 4) : Nat := start j - start i

-- Positive differences are unique on unordered pairs in increasing index order.
theorem unique_pair_gap : ∀ i j k l : Fin 4,
    i < j → k < l → gap i j = gap k l → i = k ∧ j = l := by
  decide
theorem marker_outside_pair : ∀ i j : Fin 4,
    ∃ k : Fin 4, k.val ≠ 0 ∧ k ≠ i ∧ k ≠ j := by
  decide

-- Separation of distance bands whenever the integer starting gaps differ.
theorem disjoint_bands (i j L R d : Int) (hij : i < j) (hR : 0 <= R)
    (hL : 4*R < L) (hi : d <= i*L + 2*R) (hj : j*L - 2*R <= d) : False := by
  have h : 0 <= j-i-1 := by omega
  have hLn : 0 <= L := by omega
  have hprod := Int.mul_nonneg h hLn
  grind

-- If a source is dense in a closed enlargement and translation is compatible
-- with closure, the binary-neighbor condition passes to the enlargement.
-- This is the purely logical cover step, not a formal topological model.
theorem closure_cover {α : Type} (C U V : α → Prop)
    (hcover : ∀ x, C x → U x ∨ V x)
    (closure : (α → Prop) → α → Prop)
    (mono : ∀ {P Q : α → Prop}, (∀ x, P x → Q x) → ∀ x, closure P x → closure Q x)
    (closedUnion : ∀ x, closure (fun y => U y ∨ V y) x → U x ∨ V x) :
    ∀ x, closure C x → U x ∨ V x := by
  intro x hx
  exact closedUnion x (mono hcover x hx)

#print axioms gadget_endpoints
#print axioms gadget_central
#print axioms gadget_gap
#print axioms unique_pair_gap
#print axioms marker_outside_pair
#print axioms disjoint_bands
#print axioms closure_cover

end SpectreCritic
