import Std

namespace EvenTwo108

/-- When a nonnegative carry of at least two reaches zero in two steps,
    neither higher count can have contributed a car. -/
theorem distance_two_counts (q a b u : Nat)
    (hq : 2 ≤ q) (h1 : u + 1 = q + a) (h2 : u + b ≤ 1) :
    q = 2 ∧ a = 0 ∧ b = 0 ∧ u = 1 := by omega

/-- The immediate right neighbour of a label with a positive even event
    is nonroot if it is initially doubled: that neighbour opens before
    the even event and its preceding carry is positive.  The latter
    is either the carry of an untouched double or the frozen positive
    carry of a pending singleton. -/
theorem neighbour_nonroot (x y : Nat) (hx : x = 2 ∨ x = 1)
    (hdouble : x = 2 → 1 ≤ y) (hsingle : x = 1 → 1 ≤ y) :
    0 < y := by omega

/-- Local rightward propagation of positive-even status on a doubled run. -/
theorem suffix_closed (B : Nat → Prop) (n a j : Nat)
    (hstep : ∀ i, i+1<n → B i → B (i+1))
    (ha : B a) (haj : a ≤ j) (hj : j < n) : B j := by
  induction j using Nat.strongRecOn with
  | ind j ih =>
    by_cases h : a = j
    · simpa [h] using ha
    · have hp : a ≤ j-1 := by omega
      have hb : B (j-1) := ih (j-1) (by omega) hp (by omega)
      have hc := hstep (j-1) (by omega) hb
      have he : j-1+1=j := by omega
      simpa only [he] using hc

/-- Abstract height-one accounting for the shifted odd projection.
    R is the shifted total cover, Q its odd part, E its even part. -/
theorem odd_height_root (Q E R : Nat) (h : Q+E=R) (hr : R=1) (hp : 0<Q) : Q=1 := by omega

theorem odd_height_nonroot_gap (Q E R : Nat) (h : Q+E=R) (hr : R=2)
    (he : 1≤E) (hp : 0<Q) : Q=1 := by omega

theorem odd_height_nonroot_double (Q E R : Nat) (h : Q+E=R) (hr : R=3)
    (he : 2≤E) (hp : 0<Q) : Q=1 := by omega

/-- The upper neighbour of a root large odd opening must be doubled. -/
theorem root_three_prefix (a u v b : Nat)
    (ha : a=0 ∨ a=2) (hb : b=0 ∨ b=2)
    (hu : u=a) (hp : 0<u) (hv : v+1=u+b) :
    a=2 ∧ u=2 := by omega

/-- A root displacement-three event must have counts 2,0,0 to its right. -/
theorem root_three_tail (a b c u v : Nat)
    (ha : a=0 ∨ a=2) (hb : b=0 ∨ b=2) (hc : c=0 ∨ c=2)
    (hu : u=a) (hp : 0<u) (hv : v+1=u+b) (hz : v+c≤1) :
    a=2 ∧ b=0 ∧ c=0 := by omega

/-- With unique endpoints and positive even interval lengths, the last
    active start at a flat of opposite parity cannot be its owner. -/
theorem odd_length_forbidden (a s : Nat) (h : s+1=a) : ¬ ∃ k : Nat, a-s=2*k := by omega

/-- Earlier starts and later ends give strictly larger lengths. -/
theorem length_separation (i j b c : Nat) (hij : i<j) (hbc : c<b) (hjc : j<c) : c-j<b-i := by omega

/-- If every adjacent positive-even event of a suffix is strictly later
    than the next label's complete history, its chronological order is descending. -/
theorem suffix_time_order (T : Nat → Nat) (n a i j : Nat)
    (hstep : ∀ k, a≤k → k+1<n → T (k+1)<T k)
    (hai : a≤i) (hij : i<j) (hj : j<n) : T j<T i := by
  induction j using Nat.strongRecOn with
  | ind j ih =>
    have hp : i≤j-1 := by omega
    have hs := hstep (j-1) (by omega) (by omega)
    have he : j-1+1=j := by omega
    rw [he] at hs
    by_cases hh : i=j-1
    · simpa [hh] using hs
    · have hl := ih (j-1) (by omega) (by omega) (by omega)
      omega

#print axioms distance_two_counts
#print axioms neighbour_nonroot
#print axioms suffix_closed
#print axioms odd_height_root
#print axioms odd_height_nonroot_gap
#print axioms odd_height_nonroot_double
#print axioms root_three_prefix
#print axioms root_three_tail
#print axioms odd_length_forbidden
#print axioms length_separation
#print axioms suffix_time_order
end EvenTwo108
