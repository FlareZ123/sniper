import Std

namespace RootAllocation62

/-- A proper allocation fraction cannot assign the same fractional
    share of every exponent when a Bezout combination of them is 1. -/
theorem bezout_fraction (g k : Int) (es cs : List Int)
    (hbez : (es.zipWith (· * ·) cs).sum = 1)
    (hdiv : ∀ x ∈ es, g ∣ k*x) : g ∣ k := by
  have h : ∀ xs ys : List Int, (∀ x ∈ xs, g ∣ k*x) →
      g ∣ k*(xs.zipWith (· * ·) ys).sum := by
    intro xs
    induction xs with
    | nil => intro ys _; simp
    | cons x xs ih =>
      intro ys hx
      cases ys with
      | nil => simp
      | cons y ys =>
        have h1 := hx x (by simp)
        have h2 := ih ys (by intro a ha; exact hx a (by simp [ha]))
        have h3 : g ∣ (k*x)*y := Int.dvd_mul_of_dvd_left h1
        have he : k*((x*y)+(xs.zipWith (· * ·) ys).sum) =
            (k*x)*y+k*(xs.zipWith (· * ·) ys).sum := by grind
        simp only [List.zipWith_cons_cons,List.sum_cons]
        rw [he]
        exact Int.dvd_add h3 h2
  simpa [hbez] using h es cs hdiv

/-- The factor containing all roots of the dominant block leaves too
    small a degree for another factor when every degree is at least E/s. -/
theorem dominant_degree (s E E0 k : Int) (hs : 0<s)
    (hbig : s*E0<E) (hk : k≤E0) (hnecessary : E≤s*k) : False := by
  have h1 := Int.mul_le_mul_of_nonneg_left hk (show 0≤s by omega)
  omega

/-- Multiplicity allocation: one factor degree is a sum of multiplicities.
    Exact obstruction for the example P=(1+Z)(1+Z^2)^4, E=9, g=3. -/
theorem example_absolute (a b : Nat) (ha : a≤1) (hb : b≤2) :
    a+4*b≠3 ∧ a+4*b≠6 := by omega

/-- P=(1+Z)^4(1+Z^5), E=9, g=3. The q=10 roots occur
    in conjugate pairs, excluding degree 3 or 6 over the reals. -/
theorem example_rational (a b : Nat) (ha : a≤1) (hb : b≤2) :
    5*a+2*b≠3 ∧ 5*a+2*b≠6 := by omega

#print axioms bezout_fraction
#print axioms dominant_degree
#print axioms example_absolute
#print axioms example_rational
end RootAllocation62
