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

end TrackEdgeWeight1
