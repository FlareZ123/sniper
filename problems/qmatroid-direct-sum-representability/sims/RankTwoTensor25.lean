import Std
namespace RankTwoTensor25

-- The kernel matrix is (−b,1)^T(−a,1), and its transpose kills the other map.
theorem transpose_kernel {K : Type} [Lean.Grind.CommRing K] (a b : K) :
    let x11 := a*b
    let x12 := -b
    let x21 := -a
    let x22 : K := 1
    x11+a*x12=0 ∧ x21+a*x22=0 ∧ x11+b*x21=0 ∧ x12+b*x22=0 := by
  dsimp
  grind

-- Determinant of the third graph plane forces a=b.
theorem graph_plane {K : Type} [Lean.Grind.CommRing K] (a b : K)
    (h : 1*b-a*1=0) : a=b := by grind

-- Product norm identity, in formal conjugate coordinates.
theorem norm_shift {K : Type} [Lean.Grind.CommRing K] (u v d e : K) :
    (u+d)*(v+e) = u*v - d*e + (u+d)*e + (v+e)*d := by grind

#print axioms transpose_kernel
#print axioms graph_plane
#print axioms norm_shift
end RankTwoTensor25
