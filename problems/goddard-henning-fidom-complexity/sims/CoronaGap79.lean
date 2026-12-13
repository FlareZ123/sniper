import Std

namespace CoronaGap79

-- The K_{k+1} minus one edge equality gadget: the two nonadjacent
-- terminals are adjacent to a (k-1)-clique. Distinct terminal colors
-- would produce k+1 distinct values drawn from List.range k.
theorem equal_color_gadget (k a b : Nat) (cs : List Nat)
    (hk : 1 <= k) (ha : a < k) (hb : b < k)
    (hlen : cs.length = k-1) (hnodup : cs.Nodup)
    (hac : a ∉ cs) (hbc : b ∉ cs)
    (hcolors : ∀ x ∈ cs, x < k) : a = b := by
  by_cases hab : a = b
  · exact hab
  exfalso
  have hnd : (a :: b :: cs).Nodup := by
    simp [List.nodup_cons, hab, hac, hbc, hnodup]
  have hs : (a :: b :: cs) ⊆ List.range k := by
    intro x hx
    rw [List.mem_range]
    simp only [List.mem_cons] at hx
    rcases hx with rfl | rfl | hx
    · exact ha
    · exact hb
    · exact hcolors x hx
  have h := hnd.length_le_of_subset hs
  simp only [List.length_cons, List.length_range, hlen] at h
  omega

-- Eliminate a core marginal p from the capacity constraints of the corona.
theorem corona_upper (t d c p : Rat)
    (hc : 0 <= c) (ht : 0 <= t)
    (h1 : t*p <= 1) (h2 : t*(1-p) <= d) (h3 : c*p <= 1) :
    t <= d+1 ∧ t*(c-1) <= d*c := by
  have h4 := Rat.mul_le_mul_of_nonneg_left h2 hc
  have h5 := Rat.mul_le_mul_of_nonneg_left h3 ht
  constructor <;> grind

-- Cross-multiplied monotone identity establishing the color threshold.
theorem threshold_equiv (t d c k : Rat)
    (ht : 0 < t) (hk : 0 < k) (hd : d*k = t*(k-1)) :
    t*(c-1) <= d*c ↔ c <= k := by
  have hdiff : (t*(c-1))*k - (d*c)*k = t*c - t*k := by grind
  constructor
  · intro h
    have h' := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hk)
    have he : t*c <= t*k := by grind
    exact Rat.le_of_mul_le_mul_left he ht
  · intro h
    have h' := Rat.mul_le_mul_of_nonneg_left h (Rat.le_of_lt ht)
    have he : (t*(c-1))*k <= (d*c)*k := by grind
    exact Rat.le_of_mul_le_mul_right he hk

-- If the maximum independent transversal misses at least one of n fibers,
-- c*(n-1) >= k*n. Combine the exact corona inequality and the identity
-- d*k=t*(k-1) to obtain the quantitative soundness gap.
theorem quantitative_soundness (t d c k n x : Rat)
    (hk : 1 < k) (hn : 1 <= n) (hx : 0 <= x)
    (hd : d*k = t*(k-1)) (hcolor : k*n <= c*(n-1))
    (hcorona : x*(c-1) <= d*c) :
    x*((k-1)*n+1) <= t*(k-1)*n := by
  have hk0 : 0 < k := by grind
  have hkn : 0 <= k*n := Rat.mul_nonneg (Rat.le_of_lt hk0) (by grind)
  have h : x*((k-1)*n+1) <= d*k*n := by
    by_cases hxd : x <= d
    · have hle : (k-1)*n+1 <= k*n := by grind
      have h1 := Rat.mul_le_mul_of_nonneg_left hle hx
      have h2 := Rat.mul_le_mul_of_nonneg_right hxd hkn
      grind
    · have hpos : 0 <= x-d := by grind
      have h1 := Rat.mul_le_mul_of_nonneg_left hcolor hpos
      have h' : (x-d)*c <= x := by grind
      have h2 := Rat.mul_le_mul_of_nonneg_right h' (show 0 <= n-1 by grind)
      grind
  rw [hd] at h
  exact h

-- A constant fractional loss eta in the maximum k-colorable induced
-- subgraph transfers to a constant FIDOM gap at every fixed t>1.
theorem constant_gap (t d c k e x : Rat)
    (hk : 1 < k) (he : e <= 1) (hx : 0 <= x)
    (hd : d*k = t*(k-1)) (hcolor : k <= c*(1-e))
    (hcorona : x*(c-1) <= d*c) :
    x*(k-1+e) <= t*(k-1) := by
  have hk0 : 0 <= k := by grind
  have h : x*(k-1+e) <= d*k := by
    by_cases hxd : x <= d
    · have hle : k-1+e <= k := by grind
      have h1 := Rat.mul_le_mul_of_nonneg_left hle hx
      have h2 := Rat.mul_le_mul_of_nonneg_right hxd hk0
      grind
    · have hpos : 0 <= x-d := by grind
      have h1 := Rat.mul_le_mul_of_nonneg_left hcolor hpos
      have h' : (x-d)*c <= x := by grind
      have h2 := Rat.mul_le_mul_of_nonneg_right h' (show 0 <= 1-e by grind)
      grind
  rw [hd] at h
  exact h

#print axioms equal_color_gadget
#print axioms corona_upper
#print axioms threshold_equiv
#print axioms quantitative_soundness
#print axioms constant_gap
end CoronaGap79
