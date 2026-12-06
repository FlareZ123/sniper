import Std

/-! Local integral degree-six support certificates for the bipartite A4 cone
    theorem. The variables b_ij denote ordered cubic monomials (one token),
    p_ijk denote all-ones cubic monomials. Each theorem assumes exactly the
    cubic move and F3 edge relations of the displayed four-vertex graph.
    The witnesses f_ij are actual corrections for h=0 two-token states. -/
namespace ConeFourIntegral78
open Lean.Grind
set_option linter.unusedVariables false
variable {R : Type} [CommRing R]


-- Edges [(0, 1)].
theorem supportFour_oneEdge
    (b01 b02 b03 b10 b12 b13 b20 b21 b23 b30 b31 b32 p012 p013 p023 p123 : R)
    (h01 : b01+b10=0)
    (h012 : p012+b02+b12=0)
    (h013 : p013+b03+b13=0) :
    ∃ f01 f02 f03 f12 f13 f23 : R,
      f01=p023+p123 ∧
      f02+f12=b23 ∧
      f03+f13=b32 := by
  refine ⟨p023+p123, 0, 0, b23-(0), b32-(0), 0, ?_⟩
  grind

-- Edges [(0, 1), (2, 3)].
theorem supportFour_twoDisjoint
    (b01 b02 b03 b10 b12 b13 b20 b21 b23 b30 b31 b32 p012 p013 p023 p123 : R)
    (h01 : b01+b10=0)
    (h012 : p012+b02+b12=0)
    (h013 : p013+b03+b13=0)
    (h23 : b23+b32=0)
    (h230 : p023+b20+b30=0)
    (h231 : p123+b21+b31=0) :
    ∃ f01 f02 f03 f12 f13 f23 : R,
      f01=p023+p123 ∧
      f02+f12=b23 ∧
      f03+f13=b32 ∧
      f23=p012+p013 ∧
      f02+f03=b01 ∧
      f12+f13=b10 := by
  refine ⟨p023+p123, 0, b01-(0), b23-(0), b10-(b23-(0)), p012+p013, ?_⟩
  grind

-- Edges [(0, 1), (1, 2)].
theorem supportFour_path3
    (b01 b02 b03 b10 b12 b13 b20 b21 b23 b30 b31 b32 p012 p013 p023 p123 : R)
    (h01 : b01+b10=0)
    (h012 : p012+b02+b12=0)
    (h013 : p013+b03+b13=0)
    (h12 : b12+b21=0)
    (h120 : p012+b10+b20=0)
    (h123 : p123+b13+b23=0) :
    ∃ f01 f02 f03 f12 f13 f23 : R,
      f01=p023+p123 ∧
      f02+f12=b23 ∧
      f03+f13=b32 ∧
      f12=p013+p023 ∧
      f01+f02=b03 ∧
      f13+f23=b30 := by
  refine ⟨p023+p123, b03-(p023+p123), 0, p013+p023, b32-(0), b30-(b32-(0)), ?_⟩
  grind

-- Edges [(0, 1), (0, 2), (0, 3)].
theorem supportFour_star
    (b01 b02 b03 b10 b12 b13 b20 b21 b23 b30 b31 b32 p012 p013 p023 p123 : R)
    (h01 : b01+b10=0)
    (h012 : p012+b02+b12=0)
    (h013 : p013+b03+b13=0)
    (h02 : b02+b20=0)
    (h021 : p012+b01+b21=0)
    (h023 : p023+b03+b23=0)
    (h03 : b03+b30=0)
    (h031 : p013+b01+b31=0)
    (h032 : p023+b02+b32=0) :
    ∃ f01 f02 f03 f12 f13 f23 : R,
      f01=p023+p123 ∧
      f02+f12=b23 ∧
      f03+f13=b32 ∧
      f02=p013+p123 ∧
      f01+f12=b13 ∧
      f03+f23=b31 ∧
      f03=p012+p123 ∧
      f01+f13=b12 ∧
      f02+f23=b21 := by
  refine ⟨p023+p123, p013+p123, p012+p123, b13-(p023+p123), b12-(p023+p123), b21-(p013+p123), ?_⟩
  grind

-- Edges [(0, 1), (1, 2), (2, 3)].
theorem supportFour_path4
    (b01 b02 b03 b10 b12 b13 b20 b21 b23 b30 b31 b32 p012 p013 p023 p123 : R)
    (h01 : b01+b10=0)
    (h012 : p012+b02+b12=0)
    (h013 : p013+b03+b13=0)
    (h12 : b12+b21=0)
    (h120 : p012+b10+b20=0)
    (h123 : p123+b13+b23=0)
    (h23 : b23+b32=0)
    (h230 : p023+b20+b30=0)
    (h231 : p123+b21+b31=0) :
    ∃ f01 f02 f03 f12 f13 f23 : R,
      f01=p023+p123 ∧
      f02+f12=b23 ∧
      f03+f13=b32 ∧
      f12=p013+p023 ∧
      f01+f02=b03 ∧
      f13+f23=b30 ∧
      f23=p012+p013 ∧
      f02+f03=b01 ∧
      f12+f13=b10 := by
  refine ⟨p023+p123, b03-(p023+p123), b01-(b03-(p023+p123)), p013+p023, b10-(p013+p023), p012+p013, ?_⟩
  grind

-- Edges [(0, 1), (1, 2), (2, 3), (0, 3)].
theorem supportFour_square
    (b01 b02 b03 b10 b12 b13 b20 b21 b23 b30 b31 b32 p012 p013 p023 p123 : R)
    (h01 : b01+b10=0)
    (h012 : p012+b02+b12=0)
    (h013 : p013+b03+b13=0)
    (h12 : b12+b21=0)
    (h120 : p012+b10+b20=0)
    (h123 : p123+b13+b23=0)
    (h23 : b23+b32=0)
    (h230 : p023+b20+b30=0)
    (h231 : p123+b21+b31=0)
    (h03 : b03+b30=0)
    (h031 : p013+b01+b31=0)
    (h032 : p023+b02+b32=0) :
    ∃ f01 f02 f03 f12 f13 f23 : R,
      f01=p023+p123 ∧
      f02+f12=b23 ∧
      f03+f13=b32 ∧
      f12=p013+p023 ∧
      f01+f02=b03 ∧
      f13+f23=b30 ∧
      f23=p012+p013 ∧
      f02+f03=b01 ∧
      f12+f13=b10 ∧
      f03=p012+p123 ∧
      f01+f13=b12 ∧
      f02+f23=b21 := by
  refine ⟨p023+p123, b03-(p023+p123), p012+p123, p013+p023, b12-(p023+p123), p012+p013, ?_⟩
  grind

-- Support five: each even cycle is a square with one external vertex t.
-- The four edge equations below are the *actual* complementary triples.
theorem supportFive_square (puvt pvwt pwzt pzut bu bv bw bz : R)
    (huv : puvt+bu+bv=0) (hvw : pvwt+bv+bw=0)
    (hwz : pwzt+bw+bz=0) (hzu : pzut+bz+bu=0) :
    pwzt-pzut+puvt-pvwt=0 := by grind

-- Support three: two adjacent edges (no triangle) share their collision
-- correction in the h=0 all-token state.
theorem supportThree_path (buv bvu bvw bwv buw bwu p : R)
    (huv : buv+bvu=0) (hvw : bvw+bwv=0)
    (h1 : p+buw+bvw=0) (h2 : p+bvu+bwu=0) :
    bwu+bwv=buv+buw := by grind

-- The scaled integral map used at h=0 and h=2. No inverse of 2 occurs.
theorem scaled_move (c : R) : -2*(-8*c)=16*c := by grind

theorem scaled_collision (u v c0 c1 : R) :
    -2*(3*u*v*c1-2*(u+v)*c0) =
      2*(-3)*(u*v*c1+2*(u+v)*c0)+16*(u+v)*c0 := by grind

theorem scaled_sign (s t c : R) (h : s*t= -1) : -8*s*t*c=8*c := by grind

#print axioms supportFour_oneEdge
#print axioms supportFour_twoDisjoint
#print axioms supportFour_path3
#print axioms supportFour_star
#print axioms supportFour_path4
#print axioms supportFour_square
#print axioms supportFive_square
#print axioms supportThree_path
#print axioms scaled_move
#print axioms scaled_collision
#print axioms scaled_sign
-- Exhaustive relabeling coverage of the seven bipartite four-vertex
-- graphs. Bits are edges 01,02,03,12,13,23 in this order.
def pairs : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
def edge (mask u v : Nat) : Bool :=
  (pairs.zipIdx).any fun (p,k) =>
    mask.testBit k && ((p.1 == u && p.2 == v) || (p.1 == v && p.2 == u))
def bipartite (mask : Nat) : Bool := (List.range 16).any fun c =>
  pairs.all fun (u,v) => !edge mask u v || (c.testBit u != c.testBit v)
def permutesTo (g h : Nat) : Bool :=
  ([[0, 1, 2, 3], [0, 1, 3, 2], [0, 2, 1, 3], [0, 2, 3, 1], [0, 3, 1, 2], [0, 3, 2, 1], [1, 0, 2, 3], [1, 0, 3, 2], [1, 2, 0, 3], [1, 2, 3, 0], [1, 3, 0, 2], [1, 3, 2, 0], [2, 0, 1, 3], [2, 0, 3, 1], [2, 1, 0, 3], [2, 1, 3, 0], [2, 3, 0, 1], [2, 3, 1, 0], [3, 0, 1, 2], [3, 0, 2, 1], [3, 1, 0, 2], [3, 1, 2, 0], [3, 2, 0, 1], [3, 2, 1, 0]] : List (List Nat)).any fun p =>
    pairs.all fun (u,v) => edge g u v == edge h p[u]! p[v]!
-- The masks below are edgeless, one edge, disjoint edges, P3+isolated,
-- star, P4, C4, with exactly the edge labels in the displayed lemmas.
def canonicalMasks : List Nat := [0,1,33,9,7,41,45]
theorem bipartite_four_coverage :
    (List.range 64).all (fun g => !bipartite g ||
      canonicalMasks.any (permutesTo g)) = true := by decide

theorem bipartite_four_count : ((List.range 64).filter bipartite).length=41 := by decide
#print axioms bipartite_four_coverage
#print axioms bipartite_four_count
end ConeFourIntegral78
