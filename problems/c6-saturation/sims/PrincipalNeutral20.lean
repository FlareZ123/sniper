import Std

namespace PrincipalNeutral20

/-- The anchor-adjusted exact defect gives the integer badness budget. -/
theorem bad_budget (d B U Q K eps nf nl : Int)
    (hd : d - 4 = B + U + Q + K - eps - nf - nl - 4)
    (bad : d < 4) : B + K + (U + Q - nf) <= eps + nl + 3 := by
  omega

/-- Incidence rank plus charged resource weight pays the contact graph. -/
theorem contact_cost (U Q n w v delta : Int)
    (hu : U >= n + 2*w - 1 + delta)
    (hq : Q >= n + w - v + 1) :
    U + Q - n >= n + 3*w - v + delta := by omega

/-- The K2,2 of two negative links pays at least eight units net. -/
theorem two_links_cost (U Q n w v : Int)
    (hw : w >= 4) (hv : v <= 2*w - 4 + n)
    (hu : U >= n + 2*w - 1) (hq : Q >= n + w - v + 1) :
    U + Q - n >= 8 := by omega

theorem two_links_impossible (B U Q K eps nf : Int)
    (hb : B >= 0) (hk : K >= 0) (he : eps <= 2)
    (hc : U + Q - nf >= 8)
    (bad : B + K + (U + Q - nf) <= eps + 2 + 3) : False := by omega

/-- Small marked-edge cases, with independent anchor payment. -/
theorem marked_anchor_margin (w clique delta : Int)
    (hw : w >= 1) (hd : delta >= 0)
    (h1 : w = 1 -> clique <= 2 /\ delta >= 2)
    (h2 : w = 2 -> clique <= 2 /\ delta >= 1)
    (h3 : w = 3 -> (clique <= 2 \/ delta >= 1) /\ clique <= 3)
    (h4 : w >= 4 -> clique <= w - 1) :
    w - clique + delta >= 1 := by
  by_cases a : w = 1
  · have := h1 a; omega
  by_cases b : w = 2
  · have := h2 b; omega
  by_cases c : w = 3
  · have := h3 c; omega
  have h := h4 (by omega)
  omega

theorem singleton_cost (U Q n w v clique delta : Int)
    (hv : v <= 2*w + clique) (hm : w - clique + delta >= 1)
    (hu : U >= n + 2*w - 1 + delta)
    (hq : Q >= n + w - v + 1) :
    U + Q - n >= n + 1 := by omega

/-- Uniform principal budget: never relies on an order cutoff. -/
theorem uniform_budget (B U Q K eps nf nl anchor : Int)
    (hb : B >= 0) (hu : U >= 2) (hq : Q >= 0) (hk : K >= 0)
    (he : eps <= 2) (hf : nf >= 0) (hl : 0 <= nl ∧ nl <= 1)
    (ha : anchor <= U + 1)
    (contact : nf >= 2 -> U + Q - nf >= nf + 1)
    (bad : B + K + (U + Q - nf) <= eps + nl + 3) :
    nf + nl <= 6 ∧ B <= 5 ∧ B + (U - 2) + Q + K <= 9 ∧
      U <= 11 ∧ anchor <= 12 := by
  by_cases h : nf >= 2
  · have := contact h; omega
  · omega

/-- Each positive connector has at most twice its local budget plus two units. -/
theorem positive_local (r s t h B : Int)
    (hr : 0 <= r)
    (hp : s+t >= 2*h) (he : r+s+t = h+B+1) :
    r+s+t <= 2*B+2 := by omega

end PrincipalNeutral20

#print axioms PrincipalNeutral20.bad_budget
#print axioms PrincipalNeutral20.contact_cost
#print axioms PrincipalNeutral20.two_links_cost
#print axioms PrincipalNeutral20.two_links_impossible
#print axioms PrincipalNeutral20.marked_anchor_margin
#print axioms PrincipalNeutral20.singleton_cost
#print axioms PrincipalNeutral20.uniform_budget
#print axioms PrincipalNeutral20.positive_local
