import Std

set_option warningAsError true
namespace TrackEdgeWeight1

/-- Along an edge, track and bad-track counts on the two non-edge
    directions are transported.  The total F2-Q incidence and its
    missing-edge profile are transported as ordinary cycle incidences. -/
theorem type10_transport
    (q q' b b' a a' bi bi' T T' C C' Ci Ci' k : Int)
    (hq : q - a = q' - a')
    (hb : b - bi = b' - bi')
    (hC : C - Ci = C' - Ci')
    (hCt : C = 3*q + 2*b + 2*k)
    (hCt' : C' = 3*q' + 2*b' + 2*k)
    (hCi : Ci = q + 2*bi + T)
    (hCi' : Ci' = q' + 2*bi' + T') :
    T' - T = 2 * (q' - q) := by
  omega

/-- The resulting edge weight is independent of which endpoint is used. -/
theorem edge_weight_transport
    (q q' b b' a a' bi bi' T T' C C' Ci Ci' k : Int)
    (hq : q - a = q' - a')
    (hb : b - bi = b' - bi')
    (hC : C - Ci = C' - Ci')
    (hCt : C = 3*q + 2*b + 2*k)
    (hCt' : C' = 3*q' + 2*b' + 2*k)
    (hCi : Ci = q + 2*bi + T)
    (hCi' : Ci' = q' + 2*bi' + T') :
    q - 3*a + T = q' - 3*a' + T' := by
  have ht := type10_transport q q' b b' a a' bi bi' T T' C C' Ci Ci' k
    hq hb hC hCt hCt' hCi hCi'
  omega

/-- The three edge weights incident to a vertex sum to twice the
    number of type-10 paths rooted there. -/
theorem vertex_weight_sum
    (q k a₁ a₂ a₃ T₁ T₂ T₃ : Int)
    (ha : a₁ + a₂ + a₃ = q)
    (hT : T₁ + T₂ + T₃ = 2*k) :
    (q - 3*a₁ + T₁) + (q - 3*a₂ + T₂) + (q - 3*a₃ + T₃) = 2*k := by
  omega

/-- If the depth-(r-5) trie capacity is at most (r-5) times its mass,
    the pair-incidence lower bound forces this edge weight to dominate
    the corresponding angle count. -/
theorem edge_weight_ge_angle
    (r a q cap T : Nat)
    (hr : 8 ≤ r)
    (hcap : cap ≤ (r - 5) * a)
    (hneed : (r - 1) * a ≤ q + cap + T) :
    a ≤ q + T - 3*a := by
  have hsplit : r - 1 = (r - 5) + 4 := by omega
  rw [hsplit, Nat.add_mul] at hneed
  omega

/-- In the r=9 branch every track is bad, so v=c-q.  Class-4 and
    F3-cycle incidences also transport across an edge.  This gives a
    second endpoint-independent edge weight. -/
theorem r9_class4_f3_weight_transport
    (q q' c c' a a' ci ci' v v' vi vi' d : Int)
    (hq : q - a = q' - a')
    (hd : q + c = q' + c')
    (hc : c - ci = c' - ci')
    (hv : v = c - q)
    (hv' : v' = c' - q')
    (hvi : v - vi = v' - vi') :
    ci + vi + 3*a = ci' + vi' + 3*a' := by
  omega

/-- The three r=9 class-4/F3 edge weights incident to a vertex sum to
    twice the constant d=q+c. -/
theorem r9_class4_f3_vertex_sum
    (q c v d a₁ a₂ a₃ c₁ c₂ c₃ v₁ v₂ v₃ : Int)
    (ha : a₁ + a₂ + a₃ = q)
    (hc : c₁ + c₂ + c₃ = c)
    (hvsum : v₁ + v₂ + v₃ = v)
    (hv : v = c - q)
    (hd : d = q + c) :
    (c₁ + v₁ + 3*a₁) + (c₂ + v₂ + 3*a₂) +
      (c₃ + v₃ + 3*a₃) = 2*d := by
  omega

/-- Each r=9 class-4/F3 edge weight is at least three, since every
    missing-edge angle is occupied. -/
theorem r9_class4_f3_weight_positive
    (a ci vi u : Int)
    (ha : 1 ≤ a)
    (hci : 0 ≤ ci)
    (hvi : 0 ≤ vi)
    (hu : u = ci + vi + 3*a) :
    3 ≤ u := by
  omega

/-- The three local types in the r=9, k=24 reduction have forced
    global multiplicities once the A-B and B-C incidence degrees are
    counted. -/
theorem r9k24_type_counts
    (n nA nB nC : Nat)
    (hn : n = 2926)
    (hAB : 2*nA = nB)
    (hBC : nB = 3*nC)
    (hTotal : nA + nB + nC = n) :
    nA = 798 ∧ nB = 1596 ∧ nC = 532 := by
  omega

/-- With the local r=9,k=24 bounds, the sorted even angle triple has
    only the three stated possibilities. -/
theorem r9k24_sorted_profile_types
    (a b c : Nat)
    (hlo : 4 ≤ a ∧ 4 ≤ b ∧ 4 ≤ c)
    (hhi : a ≤ 10 ∧ b ≤ 10 ∧ c ≤ 10)
    (heven : a % 2 = 0 ∧ b % 2 = 0 ∧ c % 2 = 0)
    (hsort : a ≤ b ∧ b ≤ c)
    (hsum : a + b + c = 24) :
    (a = 4 ∧ b = 10 ∧ c = 10) ∨
    (a = 6 ∧ b = 8 ∧ c = 10) ∨
    (a = 8 ∧ b = 8 ∧ c = 8) := by
  omega

/-- The typed endpoint counts force exactly four B-C central edges,
    with the remaining central-edge counts in a one-parameter family. -/
theorem r9k24_central_edge_counts
    (x4 x10 x6 x8 : Nat)
    (hA : 2*x4 + x10 = 62)
    (hB : x10 + 2*x6 + x8 = 78)
    (hC : x8 = 4)
    (hTotal : x4 + x10 + x6 + x8 = 72) :
    x8 = 4 ∧ x6 = x4 + 6 ∧ x4 ≤ 31 := by
  omega

end TrackEdgeWeight1
