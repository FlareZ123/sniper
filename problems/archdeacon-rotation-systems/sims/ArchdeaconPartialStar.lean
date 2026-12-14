import Std
namespace ArchdeaconPartialStar

def s (b : Bool) : Int := if b then 1 else -1
def L1 (a b c d : Int) := a+b-c-d
def L2 (a b c d : Int) := a-b+c-d
def L3 (a b c d : Int) := a-b-c+d
abbrev mag2 (z : Int) : Prop := z = 2 ∨ z = -2

-- The one common even quartet becomes three values of magnitude two
-- under the split repair, regardless of the first modal choice.
theorem split_overlap : ∀ a c h : Bool,
    mag2 (L1 (s a) (-s a) (s c) (-s c) + 2*s h) ∧
    mag2 (L2 (s a) (-s a) (s c) (-s c) - 2*s a) ∧
    mag2 (L3 (s a) (-s a) (s c) (-s c) - 2*s a) := by decide

-- The same is true under the equal-pair toggle and opposite modal shifts.
theorem toggle_overlap : ∀ a c h : Bool,
    mag2 (L1 (s a) (s a) (s c) (s c) - 2*s a) ∧
    mag2 (L2 (s a) (s a) (s c) (s c) + 2*s h) ∧
    mag2 (L3 (s a) (s a) (s c) (s c) - 2*s h) := by decide

-- A second modal repair includes the overlap as an extra observation.
theorem split_budget (m : Nat) : m/2 + 3*((m+1)/2) ≤ 2*m+1 := by omega

theorem even_surplus (m : Nat) (he : m%2=0) :
    m/2 + 3*((m+1)/2) = 2*m := by omega

-- Integer average of the three toggle costs is at most -ceil(gh/3).
theorem average_toggle (g h d1 d2 d3 : Int)
    (hs : d1+d2+d3 ≤ -(g*h)) :
    min d1 (min d2 d3) ≤ (-(g*h))/3 := by omega

-- Scalar budget for a planar overlap and a star with all-equal core signs.
-- The m≥7 cutoff is convenient; smaller n are covered by known exact orders.
theorem toggle_budget (k l : Int) (hk : 0 ≤ k) (hkl : k ≤ l)
    (hm : 7 ≤ k+l) :
    2*k + (-(k*l))/3 + 3*((k+l+1)/2) ≤ 2*(k+l) := by
  have hl : 4 ≤ l := by omega
  have h1 : 0 ≤ k*(l-3) := Int.mul_nonneg hk (by omega)
  rw [Int.mul_sub] at h1
  have h2 : k*l ≥ 3*k := by omega
  by_cases hp : (k+l)%2=0
  · omega
  · by_cases hb : l ≥ k+3
    · omega
    · have hbal : l=k+1 := by omega
      have hk3 : 3 ≤ k := by omega
      have h3 : 0 ≤ (k-3)*(l-4) := Int.mul_nonneg (by omega) (by omega)
      rw [Int.sub_mul, Int.mul_sub] at h3
      omega

end ArchdeaconPartialStar
#print axioms ArchdeaconPartialStar.split_overlap
#print axioms ArchdeaconPartialStar.toggle_overlap
#print axioms ArchdeaconPartialStar.split_budget
#print axioms ArchdeaconPartialStar.even_surplus
#print axioms ArchdeaconPartialStar.average_toggle
#print axioms ArchdeaconPartialStar.toggle_budget
