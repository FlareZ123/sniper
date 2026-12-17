import Std

namespace FourSiteQ12ZeroCap90

/-- The singleton-deletion Hall estimate extends to any independent
    collection of zero memberships. Its mutual neighbours cannot include
    a bad zero in that collection. -/
theorem mixed_zero_hall (a b m r : Nat)
    (hall : 14*a <= 6+12*r) (disjoint : r+b <= m) :
    a+b <= m := by omega

/-- A bad zero v must hit at least g-m+2 good zeros: its nonneighbours
    among the g independent good zeros join v in an independent set. -/
theorem bad_good_degree (g m d : Nat) (dg : d <= g)
    (hall : 1+(g-d)+1 <= m) : g+2 <= m+d := by omega

/-- If all m good zero slots are occupied, each bad zero spends both
    outgoing slots on good zeros. The m-b nonzero mutual sources each
    must witness a good zero by Hall, so can hit at most one bad zero. -/
theorem full_good_capacity (m b incoming : Nat)
    (bm : b <= m) (positive : b <= incoming)
    (remaining : incoming <= m-b) : 2*b <= m := by omega

/-- Three mutually residual zero sources, two good zeros: after the
    capacities force one good and one bad target per source, the bad
    targets form a permutation. A unique good target would contradict
    mixed-zero Hall applied with the corresponding bad successor.
    Here x,y,z are the two-valued good targets. -/
theorem exceptional_three_bad (x y z : Bool)
    (both : x ≠ y ∨ y ≠ z)
    (hx : ¬ (x ≠ y ∧ x ≠ z))
    (hy : ¬ (y ≠ x ∧ y ≠ z))
    (hz : ¬ (z ≠ x ∧ z ≠ y)) : False := by
  cases x <;> cases y <;> cases z <;> simp_all

/-- Exact cap improvement over separately counting good and bad zeros. -/
theorem q12_zero_cap (m g b : Nat)
    (hg : g <= m) (hb : b <= m)
    (full : g=m -> 2*b <= m)
    (exc : m=3 -> g=2 -> b<=2)
    (single : m=1 -> b=0) :
    (m=0 -> g+b=0) ∧ (m=1 -> g+b<=1) ∧
    (m=2 -> g+b<=3) ∧ (m=3 -> g+b<=4) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro h; omega
  · intro h; have := single h; omega
  · intro h; by_cases eq : g=m
    · have := full eq; omega
    · omega
  · intro h; by_cases eq : g=m
    · have := full eq; omega
    · by_cases eq2 : g=2
      · have := exc h eq2; omega
      · omega

/-- Improved global charge after replacing the q12 row cap by m+e. -/
theorem sharper_charge (n p I o e B S Du H Zs Zt : Nat)
    (du : Du <= 3) (parity : 8 <= S+Du+o)
    (zero : Zs+Zt <= 2*B+I+e)
    (site : 3+Du+p <= H+Zt)
    (sat : n+2*S+H+2*B <= 24+Zs) :
    n+p <= 8+I+e+2*o := by omega

/-- Seven remaining support families, with B=0 already closed. -/
theorem seven_families (B n p I o e m : Nat)
    (bpos : 1 <= B) (nmin : 9 <= n) (weak : n+2*B <= 18)
    (icap : I <= 1) (ocap : o <= 1) (ecap : e <= 1)
    (mle : m <= B) (mcap : m <= 3)
    (nouniv : B<=2 -> I=0) (star : B=3 -> I=1 -> m=1)
    (small : m<=1 -> e=0)
    (pathless : p=0 -> B>=3 ∧ m=2)
    (pathless_charge : p=0 -> n+m <= 8+I+e+2*o)
    (charge : n+p <= 8+I+e+2*o) :
    (B=1 ∧ n=9) ∨ (B=2 ∧ 9<=n ∧ n<=10) ∨
    (B=3 ∧ 9<=n ∧ n<=10) ∨ (B=4 ∧ 9<=n ∧ n<=10) := by
  have bc : B<=4 := by omega
  by_cases b1 : B=1
  · have i0 := nouniv (by omega)
    have e0 := small (by omega)
    by_cases p0 : p=0
    · have := pathless p0; omega
    · omega
  by_cases b2 : B=2
  · have i0 := nouniv (by omega)
    by_cases p0 : p=0
    · have := pathless p0; omega
    · omega
  by_cases b3 : B=3
  · by_cases i0 : I=0
    · by_cases p0 : p=0
      · have := pathless p0; have := pathless_charge p0; omega
      · omega
    · have m1 := star b3 (by omega)
      have e0 := small (by omega)
      by_cases p0 : p=0
      · have := pathless p0; omega
      · omega
  · omega

/-- The triple star B=3,m=3 uses at least one actual tag from each
    mutual unit row, hence p>=2 by evenness. -/
theorem triple_star (n p I o e : Nat)
    (nmin : 9<=n) (pmin : 2<=p) (i0 : I=0)
    (ocap : o<=1) (ecap : e<=1)
    (charge : n+p<=8+I+e+2*o) : n=9 ∧ p=2 ∧ o=1 ∧ e=1 := by omega

/-- A mixed path with residual endpoints and five regular vertices has
    a four-edge regular strand. Every regular vertex would need one
    outgoing step-two edge, whereas each edge has only one orientation. -/
theorem no_mixed_regular_strand (a b c d : Bool)
    (out0 : a=true) (out1 : a=false ∨ b=true)
    (out2 : b=false ∨ c=true) (out3 : c=false ∨ d=true)
    (out4 : d=false) : False := by
  simp_all

end FourSiteQ12ZeroCap90
#print axioms FourSiteQ12ZeroCap90.mixed_zero_hall
#print axioms FourSiteQ12ZeroCap90.bad_good_degree
#print axioms FourSiteQ12ZeroCap90.full_good_capacity
#print axioms FourSiteQ12ZeroCap90.exceptional_three_bad
#print axioms FourSiteQ12ZeroCap90.q12_zero_cap
#print axioms FourSiteQ12ZeroCap90.sharper_charge
#print axioms FourSiteQ12ZeroCap90.seven_families
#print axioms FourSiteQ12ZeroCap90.triple_star
#print axioms FourSiteQ12ZeroCap90.no_mixed_regular_strand
