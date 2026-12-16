import Lean

/-! Scalar obligations for the two-hole progression theorem.  These checks
    do not formalize the cyclic-set and weighted-incidence arguments. -/
namespace OuyangTwoHoles73

-- The density reduction gives (n-4)e <= 4n.
theorem density_e_le_six (n e : Nat) (hn : 10 <= n)
    (he : (n - 4) * e <= 4 * n) : e <= 6 := by
  by_cases h : e <= 6
  · exact h
  have h7 : 7 <= e := by omega
  have hh := Nat.mul_le_mul_left (n - 4) h7
  have h7n : (n - 4) * 7 = 7 * n - 28 := by omega
  omega

-- For n >= 10 the global correction bound rules out >=2 active components.
theorem exclude_multiple (n e delta : Nat) (hn : 10 <= n)
    (hglobal : (n - 1) * delta <= 8 * (2*n+e)) : delta < n+e+8 := by
  by_cases h : delta < n+e+8
  · exact h
  have hle : n+e+8 <= delta := by omega
  have hh := Nat.mul_le_mul_left (n-1) hle
  let k := n-10
  have hk : n = k+10 := by dsimp [k]; omega
  have hs : (n-1)*(n+e+8) = 8*(2*n+e) + k*k + 11*k + 2 + (k+1)*e := by
    rw [hk]
    have hsub : k+10-1 = k+9 := by omega
    rw [hsub]
    simp only [Nat.add_mul, Nat.mul_add]
    omega
  omega

-- With a single active component the loss ell is <=9.
theorem loss_le_nine (n e delta ell : Nat) (hn : 10 <= n)
    (hglobal : (n - 1) * delta <= 8 * (2*n+e))
    (hneed : e+ell+8 <= delta) : ell <= 9 := by
  by_cases h : ell <= 9
  · exact h
  have hle : e+18 <= delta := by omega
  have hh := Nat.mul_le_mul_left (n-1) hle
  let k := n-10
  have hk : n = k+10 := by dsimp [k]; omega
  have hs : (n-1)*(e+18) = 8*(2*n+e) + 2*k+2+(k+1)*e := by
    rw [hk]
    have hsub : k+10-1 = k+9 := by omega
    rw [hsub]
    simp only [Nat.add_mul, Nat.mul_add]
    omega
  omega

-- Geometric obstruction in the weighted zero-incidence bound:
-- second right anchor cannot have both first right and neither last right
-- nor nearest left, while all three right anchors lie within L of the zero.
theorem four_weight_obstruction (h L v b2 b3 : Int)
    (hv : -h <= v) (hleft : v < b2-L)
    (hfar : b2+h < b3) (hcap : b3 <= L) : False := by omega

-- The maximum sum of doubled weights on a side is five.  On the short
-- side it is at most four, and the 4+5 combination is impossible.
theorem doubled_capacity (l r : Nat) (hl : l <= 4) (hr : r <= 5)
    (hbad : l = 4 -> r = 5 -> False) : l+r <= 8 := by
  by_cases h : l+r <= 8
  · exact h
  exact False.elim (hbad (by omega) (by omega))

-- Active paths: three pairwise disjoint active edges cost >=3(n+1).
theorem no_three_disjoint_edges (n e : Nat) (hn : 11 <= n) (he : e <= 6) :
    2*n+e < 3*(n+1) := by omega

-- Loss from an active chain with four edges forces e+ell >= n.
theorem four_edge_loss (n e ell g1 g2 g3 : Nat)
    (h1 : g1 <= n) (h2 : g2 <= n) (h3 : g3 <= n)
    (hL : (n-g1)+(n-g2)+(n-g3) <= ell)
    (hG : g1+g2+g3 <= 2*n+e) : n <= e+ell := by omega

-- In a four-edge chain, the central gap is short and the outside
-- zero mass after isolating its two middle points is at most eight.
theorem four_edge_dense_mass (n e g0 g1 g2 g3 g4 W : Nat)
    (he : e <= 6) (hG : g0+g1+g2+g3+g4+W = 2*n+e)
    (h01 : n+1 <= g0+g1) (h12 : n+1 <= g1+g2)
    (h23 : n+1 <= g2+g3) (h34 : n+1 <= g3+g4) :
    g0+g4+W <= 8 := by omega

-- Coarse dense-end estimates bootstrap to the disjoint-end regime.
theorem coarse_dense_bootstrap (r e ell W delta : Nat)
    (hneed : e+ell+8 <= delta) (_hW : W <= ell)
    (hcoarse : delta <= 2*r+10) : e+ell <= 2*r+2 := by omega

-- In the two-sparse-point case, the refined bound forces total loss <=1.
theorem two_sparse_bootstrap (e ell delta : Nat)
    (hneed : e+ell+8 <= delta) (hdelta : delta <= 9) : e+ell <= 1 := by omega

-- If the wrong sparse point has a low window, the adjacent outer gap
-- is long.  Isolating that point leaves at most five outside zeros.
theorem switch_dense_mass (n e W loss g0 g1 : Nat)
    (hbudget : e+W+loss <= 1) (hg1 : g1+loss = n)
    (hg0 : n <= g0+2*W+3) (hG : g0+g1 <= 2*n+e) :
    2*n+e-g0-g1 <= 5 := by omega

-- A three-edge chain has two long internal gaps.  Its new dense mass
-- is e plus the two internal deficits.
theorem three_edge_dense_mass (n e ell g1 g2 : Nat)
    (h1 : g1 <= n) (h2 : g2 <= n)
    (hL : (n-g1)+(n-g2) <= ell) :
    2*n+e-g1-g2 <= e+ell := by omega

-- Weighted end correction <=5/2, plus at most one sparse anchor per hole,
-- cannot meet the necessary correction of at least eight.
theorem final_contradiction (e ell twiceDelta : Nat)
    (hneed : 2*(e+ell+8) <= twiceDelta)
    (hbound : twiceDelta <= 14) : False := by omega

#print axioms density_e_le_six
#print axioms exclude_multiple
#print axioms loss_le_nine
#print axioms four_weight_obstruction
#print axioms doubled_capacity
#print axioms no_three_disjoint_edges
#print axioms four_edge_loss
#print axioms four_edge_dense_mass
#print axioms coarse_dense_bootstrap
#print axioms two_sparse_bootstrap
#print axioms switch_dense_mass
#print axioms three_edge_dense_mass
#print axioms final_contradiction
end OuyangTwoHoles73
