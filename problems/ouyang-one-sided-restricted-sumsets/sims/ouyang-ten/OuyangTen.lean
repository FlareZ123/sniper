import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace OuyangTen

def layers (p d t : Nat) : Nat := ((List.range t).map fun i => min p (1+(i/8)*(d-1))).sum

theorem diff_bound : ∀ d : Fin 34, 8+6*d.val ≤ 196 → d.val ≤ 31 := by decide
theorem saturation15 : layers 31 31 15 = 225 := by decide
theorem saturation16 : layers 31 31 16 = 256 := by decide
theorem obstruction17 : layers 37 31 17 > 289 := by decide
theorem large21 : layers 521 21 35 > 35*35 := by decide
theorem large23 : layers 521 23 26 > 26*26 := by decide
theorem large25 : layers 521 25 20 > 20*20 := by decide
theorem large27 : layers 521 27 18 > 18*18 := by decide
theorem large29 : layers 521 29 17 > 17*17 := by decide

theorem rank8_cutoffs : 28*(11-8)+16 = 100 ∧ 19*(13-8)+16 = 111 ∧
  13*(15-8)+16 = 107 ∧ 11*(18-8)+16 = 126 ∧ 10*(22-8)+16 = 156 := by decide

def nonedges (s r : Nat) := s*(s-1)/2-r*(s-8)
theorem graph_budgets : nonedges 16 13 = 16 ∧ nonedges 17 13 = 19 ∧ nonedges 16 14 = 8 := by decide
theorem anchor_budget : (2*nonedges 16 13)/16 = 2 ∧ (2*nonedges 17 13)/17 = 2 ∧
  (2*nonedges 16 14)/16 = 1 := by decide

theorem lattice_span_cutoffs : 11*(2*5*1*4)=440 ∧ 10*(2*4*1*5)=400 ∧
  10*(2*4*2*3)=480 := by decide

-- A hypothetical counterexample has total bad-pair budget n and at most m+n-4
-- good sums. Deleting a row with at most two good translates leaves a full
-- target (or contradicts the cardinality); all remaining rows then have n-2 good translates.
theorem short_row (m n g t : Nat) (hg : g ≤ 2) (hcd : m+n ≤ t+g+2)
    (ht : t+4 ≤ m+n) : g=2 ∧ t+4=m+n := by omega

theorem remaining_good (n g b : Nat) (hg : g ≤ 2) (hb : b ≤ g) : n-2 ≤ n-b := by omega

-- If row subsets S and T have no common good sum, then any separating
-- remainder U has size at least 2 plus its entire bad-pair count.
theorem cut_slack (m n s t u ds dt du ts tt : Nat)
    (hm : s+t+u=m) (hd : ds+dt+du≤n)
    (hs : s+n≤ts+ds+1) (ht : t+n≤tt+dt+1)
    (hx : ts+tt+4≤m+n) : du+2≤u := by omega

-- Zero-deficit rows form a connected intersection graph. These are the
-- scalar inequalities for a putative nontrivial separation.
theorem zero_connected (m n z h t1 t2 z1 z2 : Nat)
    (hm : z+h=m) (hz : z1+z2=z) (hh : h≤n)
    (h1 : z1+n≤t1+1) (h2 : z2+n≤t2+1)
    (hu : t1+t2+4≤m+n) : False := by omega

-- Any positive row meets the union of all zero rows. The other h-1
-- positive rows consume at least h-1 of the bad-pair budget.
theorem zero_dominates (m n z h d g t : Nat)
    (hm : z+h=m) (hd : d+g=n) (hb : d+h≤n+1)
    (hcd : z+n≤t+1) (hu : t+g+4≤m+n) : False := by omega

-- For m<=n+3 every pair of full rows necessarily overlaps.
theorem zero_clique (m n a b x : Nat) (hm : m≤n+3) (ha : a=n) (hb : b=n)
    (hu : a+b≤x) (hx : x+4≤m+n) : False := by omega

-- Each selected point outside the two good cells consumes one of the
-- two degree-one budgets; a point in both bad cells consumes both.
theorem two_anchor_cell_budget (a b c : Nat) (h1 : a+c≤1) (h2 : b+c≤1) :
  (a=0 ∧ b=0 ∧ c≤1) ∨ (c=0 ∧ a≤1 ∧ b≤1) := by omega

#print axioms diff_bound
#print axioms saturation15
#print axioms saturation16
#print axioms obstruction17
#print axioms large21
#print axioms large23
#print axioms large25
#print axioms large27
#print axioms large29
#print axioms rank8_cutoffs
#print axioms graph_budgets
#print axioms anchor_budget
#print axioms lattice_span_cutoffs
#print axioms short_row
#print axioms remaining_good
#print axioms cut_slack
#print axioms zero_connected
#print axioms zero_dominates
#print axioms zero_clique
#print axioms two_anchor_cell_budget
end OuyangTen
