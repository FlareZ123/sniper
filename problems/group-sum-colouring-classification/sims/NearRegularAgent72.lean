import Std.Tactic

namespace NearRegularAgent72

def overlap (k t : Int) : Int := min k (max 0 (2*k-t-2))

theorem loss_bound (k t : Int) (hk : 0 ≤ k) (ht : 0 ≤ t) :
    2*(k-overlap k t) ≤ t+2 := by
  unfold overlap
  omega

theorem loss_eq (k t : Int) (hk : 0 ≤ k) (ht : 0 ≤ t)
    (h : 2*(k-overlap k t)=t+2) : 2*k=t+2 := by
  unfold overlap at h
  omega

theorem two_bundle_connectivity (s t k l c r : Int)
    (hs : s%2=1) (ht : 0 ≤ t) (hts : t ≤ s-2)
    (hk : 1 ≤ k) (hl : 1 ≤ l) (hkl : s ≤ k+l)
    (hr : 1 ≤ r) (hdeg : k+l+c=s+r) :
    s-t ≤ overlap k t + overlap l t + c := by
  have h1 := loss_bound k t (by omega) ht
  have h2 := loss_bound l t (by omega) ht
  apply Classical.byContradiction
  intro h
  have h3 : 2*(k-overlap k t)=t+2 := by omega
  have h4 : 2*(l-overlap l t)=t+2 := by omega
  have h5 := loss_eq k t (by omega) ht h3
  have h6 := loss_eq l t (by omega) ht h4
  omega

theorem pure_connectivity (s r t : Int) (hs : 3 ≤ s) (hr : 1 ≤ r)
    (ht : 0 ≤ t) (hts : t ≤ s-2) : s-t ≤ overlap (s-1) t + r := by
  unfold overlap
  omega

theorem bundle_intersection (s u v k t : Int)
    (hu : 1 ≤ u) (hv : 1 ≤ v) (hk : 1 ≤ k) (hks : k ≤ s)
    (ht : u+v=s-t) :
    overlap k t ≤ max 0 (min s (u+k-1) + min s (v+k-1) - s) := by
  unfold overlap
  omega

theorem ramp_capacity (s r a b : Int) (hr : 1 ≤ r) (ha : 1 ≤ a)
    (hb : a ≤ b) (hstep : b-a ≤ r) :
    s ≤ (s-a)+b ∧ (s-a)+b ≤ s+r := by omega

theorem terminal_capacity (s r a : Int) (ha : 1 ≤ a) (hb : a ≤ s-1)
    (hc : s-r-1 ≤ a) : s ≤ (s-a)+(s-1) ∧ (s-a)+(s-1) ≤ s+r := by omega

theorem pure_shift_connectivity (s t r h : Int) (ht : 1 ≤ t)
    (hst : 3*t ≤ s) (hr : t ≤ r) (hh : 0 ≤ h) (hhs : h ≤ s-2) :
    s-h ≤ overlap (s-t) h + r := by
  unfold overlap
  omega

theorem ramp_general (s r t a : Int) (ht : 1 ≤ t) (hst : 3*t ≤ s)
    (hr : t ≤ r) (ha : a=max t (s-r-1)) :
    t ≤ a ∧ a ≤ s-t ∧ s-r-1 ≤ a := by omega

-- Increasing the fixed count by s and reducing the free count by one
-- changes the total ring-block count modulo p by -1 when p divides s.
theorem ring_step (p s L N P : Int) (hp : 0 < p) (hps : s%p=0) :
    (N+s+ (P-1-s*L))%p = (N+P-1)%p := by
  have hsm : (s*L)%p=0 := by rw [Int.mul_emod, hps]; simp
  have he : N+s+(P-1-s*L)= (N+P-1)+s-s*L := by omega
  rw [he, Int.sub_emod, Int.add_emod, hps, hsm]
  simp [Int.emod_emod]

#print axioms loss_bound
#print axioms loss_eq
#print axioms two_bundle_connectivity
#print axioms pure_connectivity
#print axioms bundle_intersection
#print axioms ramp_capacity
#print axioms terminal_capacity
#print axioms pure_shift_connectivity
#print axioms ramp_general
#print axioms ring_step
end NearRegularAgent72
