import Std

namespace RelativePort2

-- R1 at the opposite port ensures that an interior vertex uses its own
-- endpoint for each incident cluster coordinate, with a strict unit margin.
theorem exact_exit (t L bu bv F : Int)
    (_ht : 1 ≤ t) (hL : t < L)
    (hR : F - bv ≥ L + bu - bv - 1) :
    min (t + bu) (L-t+F) = t+bu := by
  apply Int.min_eq_left
  omega

-- The one-unit relative slack is smaller than the two-unit change along
-- a thread. Cross-thread collisions at a single nearest cluster are impossible.
theorem cross_thread (p q e s a b : Int)
    (hs : 1 ≤ s) (hq : q=e-2*s)
    (ha : a≥e-1) (hb : b>p) (he : min a b=q) : q>p := by
  rw [Int.min_def] at he
  split at he <;> omega

theorem cluster_not_interior (e t H : Int)
    (ht : 1 ≤ t) (hH : H≥e-1) : H≠e-2*t := by omega

-- Exact own coordinate for a point t of a matched path marked at a.
-- The relative cost of exiting toward either port is twice the common path.
def pathDistance (t a : Int) : Int := if t ≤ a then a-t else t-a

theorem exit_deficit (l a t : Int)
    (_ha : 0≤a) (_ht : 0≤t) (_hat : a≤l) (_htl : t≤l) :
    t+a-pathDistance t a=2*min t a ∧
    (l-t)+(l-a)-pathDistance t a=2*min (l-t) (l-a) := by
  simp only [pathDistance, Int.min_def]
  split <;> split <;> omega

-- Radius computation from the two adjacent edge bounds.
theorem radius_interval (J K r : Int)
    (hJ : J=2*r) (hK : J-1≤K ∧ K≤J) : (K+1)/2=r := by omega

theorem radius_unique (r s K : Int)
    (hr : 2*r-1≤K ∧ K≤2*r) (hs : 2*s-1≤K ∧ K≤2*s) : r=s := by omega

-- A long-port discriminator distinguishes the two equal-radius outer points.
theorem skew_outer (a l r Eu Ev : Int)
    (_hr : 0≤r) (hra : r<a) (hwide : 2*a≤l) (hgap : Ev<Eu) :
    min (2*r+Eu) (2*(l-a)+Ev) >
      min (2*a+Eu) (2*r+Ev) := by
  rw [Int.min_eq_right (by omega : 2*r+Ev≤2*a+Eu)]
  simp only [Int.min_def]
  split <;> omega

-- On the plateau [a,l-a], even step sizes imply that gap 2D-1 is enough
-- for strict injectivity, not just 2D. This includes a=0 (port marker).
theorem plateau_strict (a l t s Eu Ev : Int)
    (ha : a≤t) (ht : t<s) (_hs : s≤l-a)
    (hgap : Eu-Ev≥2*(l-2*a)-1) :
    min (2*a+Eu) (2*(l-t)+Ev) >
      min (2*a+Eu) (2*(l-s)+Ev) := by
  have hb : 2*(l-s)+Ev < 2*a+Eu := by omega
  rw [Int.min_eq_right (by omega : 2*(l-s)+Ev≤2*a+Eu)]
  simp only [Int.min_def]
  split <;> omega

-- For a centered path a chosen minimum-effective-cost edge has a strict
-- opposite-port penalty, separating its two symmetric noncentral positions.
theorem central_pair (a r Eu Ev : Int)
    (hra : r<a) (hgap : Eu<Ev) :
    min (2*r+Eu) (2*a+Ev) < min (2*a+Eu) (2*r+Ev) := by
  rw [Int.min_eq_left (by omega : 2*r+Eu≤2*a+Ev)]
  simp only [Int.min_def]
  split <;> omega

#print axioms exact_exit
#print axioms cross_thread
#print axioms cluster_not_interior
#print axioms exit_deficit
#print axioms radius_interval
#print axioms radius_unique
#print axioms skew_outer
#print axioms plateau_strict
#print axioms central_pair

end RelativePort2
