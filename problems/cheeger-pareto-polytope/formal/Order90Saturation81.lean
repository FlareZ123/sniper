import Std

namespace Order90Saturation81

/-- The singleton star cut yields the size-two component cap. -/
theorem singleton_cap (g p : Int) (h : 3 ≤ 2*(g+2-2*p)) : 2*p ≤ g := by omega

/-- With a saturated column, the local upper bound becomes equality after summation.
    Here b,p are one vertex's budget and used ports, and rest the other vertices' deficit. -/
theorem saturated_coordinate (b p rest : Int) (hp : p ≤ b) (hr : 0 ≤ rest)
    (hs : b-p+rest=0) : p=b := by omega

/-- The matching degree formula, and the 45-cut using the complement of a vertex,
    force a second saturated column to dominate the matching column. -/
theorem saturated_column (d e a b w rj rk rl : Int)
    (he : 0 ≤ e ∧ e ≤ 1) (hm : rj=3*a)
    (hj : rj=d-2-e-b-w) (hk : rk=d-2-e-a-w) (hl : rl=d-2-e-a-b)
    (cut : 33 ≤ 2*(d+27-rj-rk-rl-2*(6-a-b))) :
    b ≥ a ∧ d=2+e+3*a+b+w ∧ rk=2*a+b ∧ rl=2*a+w := by omega

/-- Dominance and equal total budget imply pointwise equality. -/
theorem same_column (a b rest : Int) (h : a ≤ b) (hr : 0 ≤ rest)
    (hs : b-a+rest=0) : a=b := by omega

/-- In a saturated matching, budget two at a vertex would create a degree
    at least ten while its third column has value at most two. The latter
    implies degree at most the positive support (at most eight). -/
theorem unit_budget (d e t w p : Int)
    (he : 0 ≤ e ∧ e ≤ 1) (ht : 0 ≤ t ∧ t ≤ 2) (hw : 0 ≤ w)
    (hd : d=2+e+4*t+w) (hs : d≤11) (hp : p≤8)
    (low : e+2*w≤2 → d≤p) : t≤1 := by
  by_cases h : t ≤ 1
  · exact h
  · have t2 : t=2 := by omega
    have hlow : e+2*w≤2 := by omega
    have := low hlow
    omega

/-- A root and l of its non-root neighbors, together with Q components
    of total size 14-l, give this necessary lower bound on their third-column sum.
    All graph arithmetic is represented by dsum, internal edge count at least l,
    total ports 8+w, and captured ports (14-l)/2. -/
theorem neighborhood_cut (l eps w c dsum r captured : Int)
    (he : l % 2 = 0) (hd : dsum=2*(l+1)+eps+4+w)
    (hc : c≤dsum-2*l) (hr : r=8+w) (hu : 2*captured=14-l)
    (hb : 3*(l+1) ≤ 2*(c+r-2*captured)) : l/2+2≤eps+2*w := by omega

/-- For odd support three, at least two of the three active roots are odd. -/
theorem odd_three (a : Int) (ha : 0≤a ∧ a≤3)
    (hcap : 2*(6+a) ≤ a*(6+a)+6-2*a) : 2≤a := by
  by_cases h : 2 ≤ a
  · exact h
  · have hh : a=0 ∨ a=1 := by omega
    rcases hh with h0|h1 <;> subst a <;> omega

/-- At odd support five, one positive even budget and two high vertices
    require exactly one zero active root, all zero-to-high capacities saturated. -/
theorem one_even (zA h cap : Int) (hz : 0≤zA) (hh : 0≤h ∧ h≤2)
    (active : 3≤h+zA) (hc : cap=h*6+(6-h)) (hcut : 12+4*zA≤cap) :
    h=2 ∧ zA=1 ∧ cap=16 := by omega

/-- The zero-capacity inequality with two or three positive even budgets. -/
theorem two_even (zA : Int) (hz : 0≤zA) (h : 10+4*zA≤11) : zA=0 := by omega

theorem three_even (zA : Int) (hz : 0≤zA) (h : 8+4*zA≤8) : zA=0 := by omega

/-- Common budget, all roots even: positive degree accounting needs four
    edges among three roots, contradicting simplicity. -/
theorem all_even_impossible (e : Int) (hs : e≤3) (hd : 18=10+2*e) : False := by omega

/-- Common budget, exactly one odd root: five zero neighbors and one odd
    non-root neighbor of the high root are forced. -/
theorem one_odd_neighbors (x y : Int) (hd : x+y=6)
    (hz : 10=2+(4-x)+y) : x=1 ∧ y=5 := by omega

/-- Common budget, three odd roots with two odd nonroots: at most one
    non-root internal edge and some root has at least five zero neighbors. -/
theorem three_odd_neighbors (ea eo za zb zc : Int)
    (hd : 24-20=2*(ea-eo)) (hs : ea≤3)
    (hz : 14-eo≤za+zb+zc) : eo≤1 ∧ (5≤za ∨ 5≤zb ∨ 5≤zc) := by omega

#print axioms singleton_cap
#print axioms saturated_coordinate
#print axioms saturated_column
#print axioms same_column
#print axioms unit_budget
#print axioms neighborhood_cut
#print axioms odd_three
#print axioms one_even
#print axioms two_even
#print axioms three_even
#print axioms all_even_impossible
#print axioms one_odd_neighbors
#print axioms three_odd_neighbors

end Order90Saturation81
