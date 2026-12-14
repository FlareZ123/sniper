import Std

namespace CheegerTripleMetric27

/- The allowed support is exactly the 34 nested membership-cell pairs
   established by the equality-face certificate. This module checks the
   explanatory cut-metric factorization, independently of row reduction. -/

def allowedEdges : Array (Nat × Nat) := #[
  (1,3), (1,5), (1,9), (2,3), (2,6), (2,10),
  (4,5), (4,6), (4,12), (8,9), (8,10), (8,12),
  (3,7), (3,11), (3,15), (5,7), (5,13), (5,15),
  (6,7), (6,14), (6,15), (9,11), (9,13), (9,15),
  (10,11), (10,14), (10,15), (12,13), (12,14), (12,15),
  (7,15), (11,15), (13,15), (14,15)]

/- Row i corresponds to the triple missing bit i. -/
def tripleCuts : Array (List (List Nat)) := #[
  [[2,4,6,10,12,14], [2,6,8,10,12,14], [1,2,3,5,9]],
  [[1,4,5,9,12,13], [1,5,8,9,12,13], [1,2,3,6,10]],
  [[1,2,3,9,10,11], [1,3,8,9,10,11], [1,4,5,6,12]],
  [[1,2,3,5,6,7], [1,3,4,5,6,7], [1,8,9,10,12]]]

def crosses (p : Nat → Bool) (a b : Nat) : Int :=
  if p a != p b then 1 else 0

def lhsCoefficient (i : Fin 4) (e : Fin 34) : Int :=
  let (a,b) := allowedEdges[e.val]!
  (tripleCuts[i.val]!).foldl
    (fun acc cut => acc + crosses (fun z => cut.contains z) a b) 0

def rhsCoefficient (i : Fin 4) (e : Fin 34) : Int :=
  let (a,b) := allowedEdges[e.val]!
  let tightSum := (List.range 4).foldl (fun acc j =>
    acc + (if j = i.val then (2 : Int) else 1) *
      crosses (fun z => z.testBit j) a b) 0
  tightSum
    - crosses (fun z => z == 2^i.val) a b
    - crosses (fun z => (z == 15 - 2^i.val) || (z == 15)) a b

theorem exact_edge_count : allowedEdges.size = 34 := by decide
theorem exact_cut_row_count : tripleCuts.size = 4 := by decide

theorem metric_columns :
    ∀ i : Fin 4, ∀ e : Fin 34,
      lhsCoefficient i e = rhsCoefficient i e := by
  decide

def weightedSum (coefficient weights : Fin 34 → Int) : Int :=
  (List.ofFn (fun e : Fin 34 => coefficient e * weights e)).foldl (· + ·) 0

theorem metric_weighted_sum (i : Fin 4) (weights : Fin 34 → Int) :
    weightedSum (lhsCoefficient i) weights =
      weightedSum (rhsCoefficient i) weights := by
  have h : lhsCoefficient i = rhsCoefficient i := by
    funext e
    exact metric_columns i e
  rw [h]

/- Tight-set masses give the weighted tight-cut sum 4M+m_H-m_T.
   The extra two structural rows are 5c(P_i)=N and
   c(T union H)=m_T+m_H. This algebra completes the global identity. -/
theorem triple_identity_from_structural_rows
    (n total tripleMass hubMass pCut pairCut weightedTight tripleCutsSum : Int)
    (hmass : 5 * total = 2 * n)
    (hp : 5 * pCut = n)
    (hpair : pairCut = tripleMass + hubMass)
    (htight : weightedTight = 4 * total + hubMass - tripleMass)
    (hmetric : tripleCutsSum = weightedTight - pCut - pairCut) :
    5 * tripleCutsSum + 10 * tripleMass = 7 * n := by
  omega

theorem weighted_tight_mass_identity
    (m0 m1 m2 m3 mh total s0 s1 s2 s3 : Int)
    (hm : total = m0 + m1 + m2 + m3 + mh)
    (h0 : s0 = total - m0) (h1 : s1 = total - m1)
    (h2 : s2 = total - m2) (h3 : s3 = total - m3) :
    s0 + s1 + s2 + 2 * s3 = 4 * total + mh - m3 := by
  omega

#print axioms metric_columns
#print axioms metric_weighted_sum
#print axioms triple_identity_from_structural_rows
#print axioms weighted_tight_mass_identity

end CheegerTripleMetric27
