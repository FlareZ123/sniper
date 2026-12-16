import Std
open Lean.Grind Std
namespace EqualDiameter33
section Ordered
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Median from the vertex joining the two longest sides.  All lengths
-- are represented in an arbitrary ordered ring and squares eliminated.
theorem median_three_quarters (L b a M : R) (hL : 0 < L) (hb : L < 2*b)
    (ha : 0 ≤ a) (hab : a ≤ b) (hM : 0 ≤ M)
    (hmed : 4*M*M = 2*L*L+2*b*b-a*a) : 3*L < 4*M := by
  have hb0 : 0 ≤ b := by grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hab ha
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hab hb0
  have h3 := OrderedRing.mul_pos (show 0 < 2*b-L by grind) (show 0 < 2*b+L by grind)
  have hs : 9*L*L < 16*M*M := by grind
  by_cases hn : 3*L < 4*M
  · exact hn
  · have h4 : 0 ≤ 3*L-4*M := by grind
    have h5 : 0 ≤ 3*L+4*M := by grind
    have h6 := OrderedRing.mul_nonneg h4 h5
    grind

-- sqrt(3)/2 is strictly larger than 433/500.
theorem cosine_rational_lower (c : R) (hc : 0 ≤ c) (hs : 3 ≤ 4*c*c) : 433 ≤ 500*c := by
  by_cases hn : 433 ≤ 500*c
  · exact hn
  · have h := OrderedRing.mul_pos (show 0 < 433-500*c by grind) (show 0 < 433+500*c by grind)
    grind

-- h=63 L/128 gives a chord strictly shorter than 5L/8.
theorem prescribed_endpoint_five_eighths (c L h : R) (hL : 0 < L)
    (hc : 433 ≤ 500*c) (hh : 128*h=63*L) :
    64*(L*L+h*h-2*L*c*h) < 25*L*L := by
  have hLL := OrderedRing.mul_pos hL hL
  have h2 : 0 ≤ L*L := by grind
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right hc h2
  have he : 16384*(L*L+h*h-2*L*c*h)=(20353-16128*c)*L*L := by grind
  grind

-- Target D=5L/16; a two-by-two grid in either median child.
theorem two_grid_interval (L l D : R) (hL : 0<L) (hl1 : 3*L<4*l)
    (hl2 : l≤L) (hD : 16*D=5*L) : 5*l≤16*D ∧ 2*D<l := by grind

-- The child containing the original longest side permits a three-grid.
theorem three_grid_interval (L D : R) (hL : 0<L) (hD : 16*D=5*L) :
    5*L≤24*D ∧ 3*D<L := by grind
end Ordered

-- Either baseline is available. The first can be increased by any even
-- amount, the other starts an odd number of pieces later.
theorem cofinite_counts (base gap N : Nat) (hN : base+2*gap≤N) :
    (∃ k : Nat, N=base+2*k) ∨ (∃ k : Nat, N=base+2*gap+1+2*k) := by
  by_cases h : (N-base)%2=0
  · left
    refine ⟨(N-base)/2,?_⟩
    omega
  · right
    refine ⟨(N-base-2*gap-1)/2,?_⟩
    omega

theorem twenty_four_count (q N : Nat) (hN : 24*q+14≤N) :
    (∃ k : Nat, N=24*q+2*k) ∨ (∃ k : Nat, N=24*q+15+2*k) := by
  have h := cofinite_counts (24*q) 7 N (by omega)
  simpa using h

theorem two_parity_grid_difference : 3*(3*3-2*2)=15 := by decide

-- Angle count: N=(n-2)+b+t+2*i, with s=b+t+i extra vertices.
-- At most 2s+1 selected edges incident to original corners, at most
-- 3s-6 selected edges wholly among the extra vertices, two pieces/edge.
theorem generic_lower_bound (n N b t i E : Nat) (hn : 2≤n)
    (hs : 3≤b+t+i) (ha : N=n-2+b+t+2*i)
    (hE : E≤(2*(b+t+i)+1)+(3*(b+t+i)-6)) (hN : N≤2*E) :
    10*(n-1)≤9*N := by omega

theorem exclude_at_most_two_steiner (n N s : Nat) (hn : 13≤n)
    (ha : n-2+s≤N)
    (h0 : s=0 → N≤2) (h1 : s=1 → N≤6) (h2 : s=2 → N≤12) : 3≤s := by omega

#print axioms median_three_quarters
#print axioms cosine_rational_lower
#print axioms prescribed_endpoint_five_eighths
#print axioms two_grid_interval
#print axioms three_grid_interval
#print axioms cofinite_counts
#print axioms twenty_four_count
#print axioms two_parity_grid_difference
#print axioms generic_lower_bound
#print axioms exclude_at_most_two_steiner
end EqualDiameter33
