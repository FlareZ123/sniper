import Lean

/-- Arithmetic core of the q8 one-path reduction.
The graph argument supplies 5*m - a <= 12, a <= 2, and
t = m + 2*r with t odd (inactive regular groups pair off). -/
theorem q8_odd_active_group_count_eq_one
    (m a r : Nat)
    (ha : a <= 2)
    (hbound : 5 * m - a <= 12)
    (hodd : (m + 2 * r) % 2 = 1) : m = 1 := by
  omega

/-- With at most two bad leaves in total, the one-path word has
at least eleven vertices. -/
theorem q8_onepath_length_lower_bound
    (a b : Nat) (h : a + b <= 2) : 11 <= 13 - a - b := by
  omega

/-- The number of outward endpoint anomalies cannot exceed the
two remaining sites after the a+b bad sites are accounted for. -/
theorem q8_anomaly_budget
    (a b l r : Nat)
    (hab : a + b <= 2)
    (hlr : l + r <= 2 - a - b) :
    a + b + l + r <= 2 := by
  omega

/-- The extra-label reverse-Q equality is justified by the exact site profile:
non-sites are regular at every neighbor; a deficient site with y in its
residual row is one of the already represented a+b bad labels. -/
theorem q8_extra_reverse_eq
    (d e q bad extra : Bool)
    (hqE : q = true -> e = true)
    (hregular : d = false -> e = true -> q = true)
    (hprofile : d = true -> e = true -> q = false -> bad = true)
    (hextra : extra = true -> bad = false) : q = e := by
  cases e <;> cases q <;> simp_all

/-- Combining p >= 1 with exclusion of p=1 at odd sites gives the
ledger filter p >= 1 + odd. -/
theorem q8_odd_path_lower_bound
    (p odd : Nat)
    (hodd : odd <= 1)
    (hp : 1 <= p)
    (hexclude : odd = 1 -> p != 1) :
    1 + odd <= p := by
  omega
