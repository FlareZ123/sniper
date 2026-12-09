import Lean

/-- Relative g2 lower bound for a normal 3-pseudomanifold with an RP2 link,
    combined with maximum graph degree seven. -/
theorem relativeBudget (n m deficit : Nat)
    (lower : 4*n ≤ m+7) (degree : 2*m+deficit=7*n) :
    n+deficit ≤ 14 := by omega

theorem oneBoundary (b budget : Nat)
    (bound : budget ≤ 14) (cost : 8*b ≤ budget) : b ≤ 1 := by omega

theorem tetraBoundaryImpossible (s q : Nat)
    (hs : 2 ≤ s) (budget : 12+2*s+q ≤ 14) : False := by omega

theorem bipyramidBudget (s q : Nat)
    (hs : 2 ≤ s) (budget : 10+2*s+q ≤ 14) : s=2 ∧ q=0 := by omega

theorem octahedralBudget (s q : Nat)
    (hs : 2 ≤ s) (even : s % 2 = 0) (budget : 8+2*s+q ≤ 14) :
    s=2 ∧ q ≤ 2 := by omega

theorem neighborContradiction (k q br bs ir isr : Nat)
    (hk : k ≤ 6) (hq : q ≤ 2)
    (hr : br+ir=6) (hs : bs+isr=6)
    (hir : ir ≤ 1+q) (his : isr ≤ 1+q)
    (disjoint : br+bs ≤ k)
    (localr : 0 < br → 5 ≤ br) (locals : 0 < bs → 5 ≤ bs) : False := by
  have rpos : 0 < br := by omega
  have spos : 0 < bs := by omega
  have r5 := localr rpos
  have s5 := locals spos
  omega

theorem singularParity (s n e t : Nat)
    (hs : s ≤ n) (eulerSum : 2*n-s = 2*e-2*t)
    (het : t ≤ e) : s % 2 = 0 := by omega

theorem rankBounds (r n t a i : Nat)
    (vertices : 7*r+a ≤ n) (tetrahedra : 15*r+3*a ≤ t)
    (identifications : i ≤ a) : 7*r ≤ n-i ∧ 15*r ≤ t := by omega

theorem connectedShoreBound (r t a i w : Nat)
    (tetrahedra : 15*r+3*a ≤ t) (identifications : i ≤ a)
    (ht : t ≤ w) (connected : r ≤ 1+i+3*(w-t)) :
    r ≤ 1+3*(w-15*r) := by omega

theorem connectedOrder (r u w : Nat)
    (hr : 0 < r) (hu : 7*r ≤ u) (hw : 15*r ≤ w)
    (conn : r ≤ 1+3*(w-15*r)) :
    22*r+(r+1)/3 ≤ u+w := by omega

theorem twoSectorBudget (a b c : Nat)
    (hc : 1 ≤ c) (total : a+b+c ≤ 10) (even : (a+b)%2=0) :
    a+b ≤ 8 := by omega

#print axioms relativeBudget
#print axioms oneBoundary
#print axioms tetraBoundaryImpossible
#print axioms bipyramidBudget
#print axioms octahedralBudget
#print axioms neighborContradiction
#print axioms singularParity
#print axioms rankBounds
#print axioms connectedShoreBound
#print axioms connectedOrder
#print axioms twoSectorBudget
