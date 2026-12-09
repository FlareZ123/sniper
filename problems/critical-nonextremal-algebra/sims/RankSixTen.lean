import Std

/- Arithmetic and the two-disjoint-marker combinatorial step in the
   rank-five/rank-six tensor obstruction. Analytic rank-space hypotheses
   are stated explicitly; this does not formalize Atkinson-Lloyd. -/
namespace RankSixTen

 theorem noHyperplane (r d x y z : Int)
    (hd : 2*r-2 ≤ d) (hx : x ≤ r-1) (hy : y ≤ r-1)
    (hz : 1 ≤ z) (hs : d = x+y-z) : False := by omega

 theorem rankFiveZero (d l : Int) (hd : 8 ≤ d) (hl : l = d)
    (hL : l ≤ 4) : False := by omega
 theorem rankFiveLine (d e c : Int) (hd : 8 ≤ d) (he : d-2 ≤ e)
    (hc : c ≤ 5) (h : e ≤ c) : False := by omega
 theorem rankFivePlane (d e c t : Int) (hd : 8 ≤ d) (he : d-1 ≤ e)
    (hc : c ≤ 5) (hr : e ≤ 2*c) (ht : e ≤ 2*(c-t+1))
    (hQ : d-t ≤ 3*(5-c)) : False := by omega

 theorem rankSixZero (d l : Int) (hd : 10 ≤ d) (hl : l = d)
    (hL : l ≤ 7) : False := by omega
 theorem rankSixLine (d e c t : Int) (hd : 10 ≤ d) (he : d-4 ≤ e)
    (hc : c ≤ 6) (ht : 1 ≤ t) (ht6 : t ≤ 6)
    (hprod : c=e*t) (hQ : d-t ≤ 5*(6-c)) : False := by
  have ht' : t=1 ∨ t=2 ∨ t=3 ∨ t=4 ∨ t=5 ∨ t=6 := by omega
  rcases ht' with h|h|h|h|h|h <;> subst t <;> simp_all <;> omega
 theorem rankSixPlane (d e c t : Int) (hd : 10 ≤ d) (he : d-2 ≤ e)
    (hc : c ≤ 6) (hr : e ≤ 2*c) (ht : e ≤ 2*(c-t+1))
    (hQ : d-t ≤ 4*(6-c)) : False := by omega
 theorem rankSixTripleTwo (d e c : Int) (hd : 10 ≤ d) (he : d-1 ≤ e)
    (hc : c ≤ 6) (h : e-1 ≤ c) : False := by omega
 theorem rankSixTripleFull (d e c t : Int) (hd : 10 ≤ d)
    (he : d-1 ≤ e) (hc : c ≤ 6) (ht : 1 ≤ t)
    (hr : e ≤ 3*c) (htrim : e ≤ 3*(c-t+1))
    (hQ : d-t ≤ 3*(6-c)) : d=10 ∧ e=9 ∧ c=3 ∧ t=1 := by omega
 theorem rankSixEquality (w b : Int) (hw : w ≤ 3) (hb : b ≤ 3)
    (hq : 9 ≤ 3*w) (hev : 9 ≤ w*b) : w=3 ∧ b=3 := by
  have hw' : w=3 := by omega
  subst w
  simp_all
  omega

 theorem twoDisjointMarkers {α : Type} {n : Nat} (hn : 4 ≤ n)
    (word : Fin n → α) (marker : α)
    (h12 : word ⟨0, by omega⟩ = marker ∨ word ⟨1, by omega⟩ = marker)
    (h34 : word ⟨2, by omega⟩ = marker ∨ word ⟨3, by omega⟩ = marker) :
    ¬ Function.Injective word := by
  intro h
  rcases h12 with h1|h1 <;> rcases h34 with h2|h2
  all_goals
    have heq := h (h1.trans h2.symm)
    have hv := congrArg Fin.val heq
    simp at hv

 theorem tenthBudget (d w2 w3 w4 w5 w6 w7 w8 w9 w10 : Int)
    (hd : 10 ≤ d) (h2 : 7 ≤ w2) (h3 : 7 ≤ w3) (h4 : 7 ≤ w4)
    (h5 : 6 ≤ w5) (h6 : 5 ≤ w6) (h7 : 4 ≤ w7)
    (h8 : 3 ≤ w8) (h9 : 2 ≤ w9) (h10 : w10=1)
    (bad : d+w2+w3+w4+w5+w6+w7+w8+w9+w10 ≤ 54) : w9 ≤ 4 := by omega
 theorem tenthFinal (d w2 w3 w4 w5 w6 w7 w8 w9 w10 : Int)
    (hd : 10 ≤ d) (h2 : 7 ≤ w2) (h3 : 7 ≤ w3) (h4 : 7 ≤ w4)
    (h5 : 6 ≤ w5) (h6 : 5 ≤ w6) (h7 : 4 ≤ w7)
    (h8 : 4 ≤ w8) (h9 : 4 ≤ w9) (h10 : w10=1) :
    55 ≤ d+w2+w3+w4+w5+w6+w7+w8+w9+w10 := by omega
 theorem improvedSum (n d : Int) : d+7*(n-7)+21=d+7*n-28 := by omega

#print axioms noHyperplane
#print axioms rankFiveZero
#print axioms rankFiveLine
#print axioms rankFivePlane
#print axioms rankSixZero
#print axioms rankSixLine
#print axioms rankSixPlane
#print axioms rankSixTripleTwo
#print axioms rankSixTripleFull
#print axioms rankSixEquality
#print axioms twoDisjointMarkers
#print axioms tenthBudget
#print axioms tenthFinal
#print axioms improvedSum
end RankSixTen
