import Lean

/-! Numerical steps in the cyclic-height profile theorem. Group-theoretic
orbit counts, assignment bijections and module constructions are analytic. -/
namespace CyclicHeight27

theorem surplus_paid (e0 z j w h a : Int)
    (he : z <= e0) (hj : w+h <= j) (ha : j <= a) :
    z+w+h <= e0+a := by omega

theorem faithful_with_surplus (r h w δ B v e0 z L : Int)
    (he : z <= e0) (hc : h+w+δ <= L+v+1) :
    r-L+B-1 <= r-h-w-δ+B+v+e0-z := by omega

theorem leading_orbit_cost (r h w δ B v e0 z L b : Int)
    (he : z <= e0) (hc : h+w+δ <= L+v+1) (hb : b <= B)
    (hl : r-h-w-δ+B+v+e0-z < r-L+b) :
    B=b ∧ e0=z ∧ h+w+δ=L+v+1 := by omega

theorem regular_leading_unique (b B R : Nat) (hB : b <= B)
    (hother : b < B ∨ 0 < R) : b < B+R := by omega

theorem moved_competitor (b B R T : Nat) (hB : b <= B)
    (hT : 1 <= T) : b+2 <= B+R+T+1 := by omega

theorem empty_pair_term (b c d : Nat) (hb : b <= c) (hd : 3 <= d) :
    b+1 < c+d := by omega

theorem common_fiber (r L b : Int) : (r-L-2)+(b+1)=r-L+b-1 := by omega

theorem pair_smaller_size (a j : Int) :
    a+j-4 < a+(j-1)-2 := by omega

example : (15:Nat)-6+4+1=14 := by decide
example : (15:Nat)*64-(2^(6-4+2)+4-4)=944 := by decide

#print axioms surplus_paid
#print axioms faithful_with_surplus
#print axioms leading_orbit_cost
#print axioms regular_leading_unique
#print axioms moved_competitor
#print axioms empty_pair_term
#print axioms common_fiber
#print axioms pair_smaller_size
end CyclicHeight27
