import Std

/-! Rational kernels for the planar star-shaped obstruction. The real
slice topology, monotone-family argument and compactness are proved in
prose. No axiom is added. -/
namespace PlanarStarObstruction54

/-- A witness whose two open holes have two whole intervening retained
components must have distance strictly greater than twice c. -/
theorem nonadjacent_large (x s c l1 r1 l2 r2 : Rat)
    (hl : x-s < l1) (h1 : 2*c <= r1-l1) (hord : r1 <= l2)
    (h2 : 2*c <= r2-l2) (hr : r2 < x+s) : 2*c < s := by grind

/-- Exact projected witness interval for a component of length d=r-l
flanked by two bounded open holes of widths alpha and beta. -/
theorem adjacent_projection (l r u z s : Rat)
    (hlr : l < r) (hu : u < l) (hz : r < z) :
    (exists x : Rat, l <= x /\ x <= r /\ u < x-s /\ x-s < l /\
      r < x+s /\ x+s < z) <->
    (r-l)/2 < s /\ s < z-l /\ s < r-u /\ s < (z-u)/2 := by
  constructor
  · rintro ⟨x, hl, hr, h1, h2, h3, h4⟩
    grind
  · rintro ⟨h1,h2,h3,h4⟩
    let L := max (u+s) (r-s)
    let U := min (l+s) (z-s)
    have hL1 : u+s <= L := by simp [L,Rat.max_def]; split <;> grind
    have hL2 : r-s <= L := by simp [L,Rat.max_def]; split <;> grind
    have hU1 : U <= l+s := by simp [U,Rat.min_def]; split <;> grind
    have hU2 : U <= z-s := by simp [U,Rat.min_def]; split <;> grind
    have hLU : L < U := by
      simp only [L,U,Rat.max_def,Rat.min_def]
      split <;> split <;> grind
    have hlU : l < U := by simp only [U,Rat.min_def]; split <;> grind
    have hLr : L < r := by simp only [L,Rat.max_def]; split <;> grind
    by_cases h : L < l
    · exact ⟨l, by grind⟩
    · by_cases h' : r < U
      · exact ⟨r, by grind⟩
      · exact ⟨(L+U)/2, by grind⟩

/-- Exact bounded hole plus left exterior witness interval. -/
theorem left_exterior_projection (l r z s : Rat)
    (hlr : l < r) (hz : r < z) :
    (exists x : Rat, l <= x /\ x <= r /\ x-s < l /\
      r < x+s /\ x+s < z) <-> (r-l)/2 < s /\ s < z-l := by
  constructor
  · rintro ⟨x, hl, hr, h1,h2,h3⟩
    grind
  · rintro ⟨h1,h2⟩
    let L := r-s
    let U := min (l+s) (z-s)
    have hU1 : U <= l+s := by simp [U,Rat.min_def]; split <;> grind
    have hU2 : U <= z-s := by simp [U,Rat.min_def]; split <;> grind
    have hLU : L < U := by simp only [L,U,Rat.min_def]; split <;> grind
    have hlU : l < U := by simp only [U,Rat.min_def]; split <;> grind
    have hLr : L < r := by simp only [L]; grind
    by_cases h : L < l
    · exact ⟨l, by grind⟩
    · by_cases h' : r < U
      · exact ⟨r, by grind⟩
      · exact ⟨(L+U)/2, by grind⟩

/-- Uniform width of each bounded adjacent witness interval. -/
theorem width_lower (d alpha beta m : Rat)
    (hd : 0 < d) (ha : 0 < alpha) (hb : 0 < beta)
    (hm1 : m <= d/2) (hm2 : m <= (alpha+beta)/2) :
    d/2+m <= d+alpha /\ d/2+m <= d+beta /\
    d/2+m <= (d+alpha+beta)/2 := by grind

/-- In a nested component family the sum of flank-hole widths is at
least the contraction of the component from its initial limiting width. -/
theorem contraction_paid (l0 r0 l r oldLeft oldRight : Rat)
    (hL : oldLeft <= l0) (hR : r0 <= oldRight) :
    (r0-l0)-(r-l) <= (l-oldLeft)+(oldRight-r) := by grind

/-- At the zero-hole-width initial limit, until the component shrinks
by half, its normalized forbidden interval closes over d0/2. -/
theorem early_common_half (d0 d alpha beta : Rat)
    (hd : d <= d0) (hh : d0/2 <= d)
    (ha : 0 <= alpha) (hb : 0 <= beta)
    (hpay : d0-d <= alpha+beta) :
    d/2 <= d0/2 /\ d0/2 <= d+alpha /\ d0/2 <= d+beta /\
    d0/2 <= (d+alpha+beta)/2 := by grind

/-- A positive left radius and a small enough tail make a disconnected
retained interval impossible when every component is at least 2c. -/
theorem small_tail_impossible (l r q eps c : Rat)
    (hl : q-eps <= l) (hr : r <= q+eps) (hsmall : eps < c)
    (hwidth : 2*c <= r-l) : False := by grind

/-- Same argument for two distinct holes trapped in the central band. -/
theorem two_small_holes_impossible (l r eps c : Rat)
    (hl : -eps <= l) (hr : r <= eps) (hsmall : eps < c)
    (hwidth : 2*c <= r-l) : False := by grind

#print axioms nonadjacent_large
#print axioms adjacent_projection
#print axioms left_exterior_projection
#print axioms width_lower
#print axioms contraction_paid
#print axioms early_common_half
#print axioms small_tail_impossible
#print axioms two_small_holes_impossible
end PlanarStarObstruction54
