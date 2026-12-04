import Std.Tactic

/-- Arithmetic kernel with nonnegative excess and singleton small fibers. -/
theorem weak_pair_no_singleton_ok
    (h m delta n r q l p A v x : Int)
    (hh : 0 <= h) (hn : 1 <= n)
    (hm : m = 0 \/ m = 1) (hd : delta = 0 \/ delta = 1)
    (hr : 0 <= r) (hq : 0 <= q) (hrq : r + q = n)
    (hl : l <= h + 1) (hp : p = A + r)
    (hb : m + 1 <= x)
    (hbase : h + m + 1 - delta <= 2*p + l)
    (hv : h + m + delta <= 2*v) (hvn : v <= n)
    (hx : 1 <= r -> x <= v + A)
    (h3 : 2 <= r -> 2*r <= x-m+2 \/ h+m+1-delta <= 2*A)
    (h4 : 1 <= r -> 1 <= q ->
       r+n+m-1 <= x \/ v-A+m+1-delta <= x \/ v-delta-A < r)
    (hw : (m = 0 /\ A <= -1) \/
          (m = 1 /\ delta = 0 /\ A <= 0) \/
          (m = 1 /\ delta = 1 /\ A <= -1)) : False := by
  have hv0 : 0 <= v := by omega
  have ha : A < m := by omega
  have ha2 : 2*A < m-delta := by omega
  have ha3 : 3*A+2*delta-m <= -1 := by omega
  have hvas : A + delta < v := by omega
  by_cases hr0 : r = 0
  · omega
  have hx' := hx (by omega)
  by_cases hq0 : q = 0
  · by_cases hr1 : r = 1
    · omega
    rcases h3 (by omega) with hc | hc <;> omega
  rcases h4 (by omega) (by omega) with hc | hc | hc
  · omega
  · omega
  by_cases hr1 : r = 1
  · omega
  rcases h3 (by omega) with hj | hj <;> omega

/-- Normalizing the maximum of an even and an odd integer forces a weak side. -/
theorem weak_side_exists
    (m a b AF AO : Int)
    (hnorm : (m = 0 /\ b = 0 /\ a <= -1) \/
             (m = 1 /\ a = 0 /\ b <= 0))
    (hs : AF + AO <= a + b) :
    ((m = 0 /\ AF <= -1) \/ (m = 1 /\ AF <= 0)) \/
    ((m = 0 /\ AO <= -1) \/ (m = 1 /\ AO <= -1)) := by
  omega

#print axioms weak_pair_no_singleton_ok
#print axioms weak_side_exists
