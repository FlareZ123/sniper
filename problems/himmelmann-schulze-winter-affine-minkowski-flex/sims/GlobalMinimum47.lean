import Std

namespace GlobalMinimum47

-- Each 3D summand polygon has 2 endpoint fibers, a of them intervals,
-- and r interior-x vertices. Full dimension requires at least 3 vertices.
-- Corner fibers of their Minkowski sum contribute 8-(2-a)(2-b),
-- and interior vertices contribute at least 2r+2s, disjointly.
theorem small_two_polygon_counts (a b r s n : Nat)
    (ha : a ≤ 2) (hb : b ≤ 2) (hA : 1 ≤ a+r) (hB : 1 ≤ b+s)
    (hcount : 8-(2-a)*(2-b)+2*r+2*s ≤ n) (hn : n ≤ 7) :
    a=1 ∧ b=1 ∧ r=0 ∧ s=0 ∧ n=7 := by
  have ha' : a=0 ∨ a=1 ∨ a=2 := by omega
  have hb' : b=0 ∨ b=1 ∨ b=2 := by omega
  rcases ha' with rfl|rfl|rfl <;> rcases hb' with rfl|rfl|rfl <;> omega

-- Unique ordered nonzero differences of a nondegenerate triangle,
-- normalized to the affine basis (0,0),(1,0),(0,1).
def px (i : Fin 3) : Int := if i=1 then 1 else 0
def py (i : Fin 3) : Int := if i=2 then 1 else 0

theorem triangle_directions : ∀ i j k l : Fin 3, i≠j → k≠l →
  px i-px j=px k-px l → py i-py j=py k-py l → i=k ∧ j=l := by decide +kernel

-- Two distinct vertices of the same normalized triangle in the
-- intersection of its translates force those translates to be equal.
theorem translated_triangle_overlap (i j k l : Fin 3) (a b c d : Int)
    (hij : i≠j) (hkl : k≠l)
    (hx1 : px i+a=px k+c) (hy1 : py i+b=py k+d)
    (hx2 : px j+a=px l+c) (hy2 : py j+b=py l+d) : a=c ∧ b=d := by
  have hpx : px i-px j=px k-px l := by omega
  have hpy : py i-py j=py k-py l := by omega
  obtain ⟨rfl,rfl⟩ := triangle_directions i j k l hij hkl hpx hpy
  omega

-- Universal rational translations, not just integer shifts.
theorem translated_triangle_overlap_rat (i j k l : Fin 3) (a b c d : Rat)
    (hij : i≠j) (hkl : k≠l)
    (hx1 : (px i : Rat)+a=(px k : Rat)+c) (hy1 : (py i : Rat)+b=(py k : Rat)+d)
    (hx2 : (px j : Rat)+a=(px l : Rat)+c) (hy2 : (py j : Rat)+b=(py l : Rat)+d) : a=c ∧ b=d := by
  -- A finite case split leaves linear equations in arbitrary rational shifts.
  have ei : i=0 ∨ i=1 ∨ i=2 := by omega
  have ej : j=0 ∨ j=1 ∨ j=2 := by omega
  have ek : k=0 ∨ k=1 ∨ k=2 := by omega
  have el : l=0 ∨ l=1 ∨ l=2 := by omega
  rcases ei with rfl|rfl|rfl <;> rcases ej with rfl|rfl|rfl <;> rcases ek with rfl|rfl|rfl <;> rcases el with rfl|rfl|rfl <;>
    simp [px,py] at * <;> grind

-- Two 3-element subsets of a 4-element set necessarily overlap twice.
-- A bit-mask form keeps the exact finite content transparent.
def count (m : Nat) : Nat := (List.range 4).countP (fun i => (m / 2^i)%2 == 1)
def overlap (a b : Nat) : Nat := (List.range 4).countP (fun i => (a / 2^i)%2 == 1 && (b / 2^i)%2 == 1)
theorem triples_of_four : ∀ a b : Fin 16, count a.val=3 → count b.val=3 → 2 ≤ overlap a.val b.val := by decide +kernel

theorem facet_budget (n m : Nat) (hn : n≤10) (hm : 6≤m) (outside : m+3≤n) :
    9≤n ∧ m≤7 ∧ (m=7 → n=10) := by omega

#print axioms small_two_polygon_counts
#print axioms triangle_directions
#print axioms translated_triangle_overlap
#print axioms translated_triangle_overlap_rat
#print axioms triples_of_four
#print axioms facet_budget
end GlobalMinimum47
