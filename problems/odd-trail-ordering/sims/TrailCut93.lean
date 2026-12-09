import Std

namespace TrailCut93

-- The six variables are inter-region edge counts for two crossing cuts.
-- The four regions are nonempty; each region and each original cut has
-- at least k crossing edges. The original two cuts are tight.
theorem crossing_min_cut_even (k a b c d e f : Nat)
    (hA : b + c + d + e = k)
    (hB : a + c + d + f = k)
    (hW : k ≤ a + b + c)
    (hX : k ≤ a + d + e)
    (hY : k ≤ b + d + f)
    (hZ : k ≤ c + e + f) : k % 2 = 0 := by
  have hd : d = 0 := by omega
  have hc : c = 0 := by omega
  omega

-- Edge crossing indicator, from presence of a hyperedge in the four regions.
def ind (b : Bool) : Nat := if b then 1 else 0

def cross (a b : Bool) : Nat := ind (a && b)

theorem hyperedge_cut_submodular (w x y z : Bool) :
    cross (w || x) (y || z) + cross (w || y) (x || z) ≥
      cross w (x || y || z) + cross (w || x || y) z := by
  cases w <;> cases x <;> cases y <;> cases z <;> decide

theorem hyperedge_cut_posimodular (w x y z : Bool) :
    cross (w || x) (y || z) + cross (w || y) (x || z) ≥
      cross x (w || y || z) + cross y (w || x || z) := by
  cases w <;> cases x <;> cases y <;> cases z <;> decide

-- Lower bound for every non-singleton cut in a simple graph with
-- minimum degree k and smaller shore size s between 2 and k-1.
theorem dense_cut_bound (k s : Int) (hs : 2 ≤ s) (hk : s ≤ k - 1) :
    2 * (k - 1) ≤ s * (k + 1 - s) := by
  have h : 0 ≤ (s - 2) * (k - 1 - s) := Int.mul_nonneg (by omega) (by omega)
  grind

-- An edge-copy type with multiplicity > k cannot be deletion-minimal.
-- For a cut crossing that type, its other contributions are nonnegative.
theorem cap_redundant (k m other : Nat) (hm : k < m) :
    k ≤ other + (m - 1) := by omega

end TrailCut93
#print axioms TrailCut93.crossing_min_cut_even
#print axioms TrailCut93.hyperedge_cut_submodular
#print axioms TrailCut93.hyperedge_cut_posimodular
#print axioms TrailCut93.dense_cut_bound
#print axioms TrailCut93.cap_redundant
