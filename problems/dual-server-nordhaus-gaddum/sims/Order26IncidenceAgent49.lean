import Init.Omega

namespace Order26IncidenceAgent49

/-- Weighted pair-codegree inequality used in the order-26 Farkas system.
w counts common neighbors in W minus C; e counts common neighbors in E.
If e=0 all r required U-common neighbors lie in W minus C. If e>0,
there are at least r+1 U-common neighbors, and at most ten lie in E because
the pair endpoints are two of the twelve E vertices. -/
theorem weighted_pair_incidence
    (w e r : Nat)
    (he : e <= 10)
    (hzero : e = 0 -> r <= w)
    (hpos : 0 < e -> r + 1 <= w + e) :
    10 * r <= 10 * w + 9 * e := by
  by_cases hz : e = 0
  · subst e
    have hr := hzero rfl
    omega
  · have hp : 0 < e := Nat.pos_of_ne_zero hz
    have hreq := hpos hp
    omega

/-- Number of unordered pairs in an intersection of size at most three. -/
def pairCount : Nat -> Nat
  | 1 => 0
  | 2 => 1
  | 3 => 3
  | _ => 0

/-- For an intersection size 1, 2, or 3, its repeated-pair contribution
is bounded by three halves of its excess over a forced single intersection. -/
theorem row_intersection_pair_bound (k : Nat)
    (hlo : 1 <= k) (hhi : k <= 3) :
    2 * pairCount k <= 3 * (k - 1) := by
  cases k with
  | zero => omega
  | succ k =>
    cases k with
    | zero => simp [pairCount]
    | succ k =>
      cases k with
      | zero => simp [pairCount]
      | succ k =>
        cases k with
        | zero => simp [pairCount]
        | succ k => omega

/-- The 19-triple case: pairwise intersections total at most six repeated
pairs, whereas 57 incidences on 28 target pairs force at least 29. -/
theorem nineteen_triples_contradiction
    (repeated : Nat)
    (hlo : 29 <= repeated)
    (hhi : repeated <= 6) : False := by omega

/-- The 18-triple/one-pair case: 54 triple incidences over 28 target pairs
force at least 26 repeated pairs, while the intersection excess bounds them
by 9/2, hence by 4. -/
theorem eighteen_triples_contradiction
    (repeated : Nat)
    (hlo : 26 <= repeated)
    (hhi : 2 * repeated <= 9) : False := by omega

end Order26IncidenceAgent49
