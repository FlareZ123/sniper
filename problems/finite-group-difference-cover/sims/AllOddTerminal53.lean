import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 8192

namespace AllOddTerminal53

-- Actual integer occupancies on a quotient of order eight.
def mass (xs : List Int) : Int := xs.sum
def energy (xs : List Int) : Int := (xs.map (fun x => x*x)).sum

theorem sq_sub_self_nonneg (x : Int) (hx : 0 ≤ x) : 0 ≤ x*x-x := by
  by_cases h : x=0
  · simp [h]
  · have h1 : 0 ≤ x-1 := by omega
    have h2 := Int.mul_nonneg hx h1
    rwa [Int.mul_sub, Int.mul_one] at h2

theorem excess_nonneg (xs : List Int) (hx : ∀ x ∈ xs, 0 ≤ x) :
    0 ≤ energy xs - mass xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have h1 := sq_sub_self_nonneg x (hx x (by simp))
    have h2 := ih (fun y hy => hx y (by simp [hy]))
    simp only [energy, mass, List.map_cons, List.sum_cons] at *
    omega

-- A nonnegative quotient with mass six and energy eight has exactly five
-- positive entries.  Prove the number of positive entries via induction.
theorem support_mass_energy (xs : List Int) (hn : ∀ x ∈ xs, 0 ≤ x)
    (he : energy xs - mass xs ≤ 2) :
    2 * (mass xs - ((xs.filter (· > 0)).length : Int)) = energy xs - mass xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx := hn x (by simp)
    have hxs : ∀ y ∈ xs, 0 ≤ y := fun y hy => hn y (by simp [hy])
    have ht := excess_nonneg xs hxs
    have hs := sq_sub_self_nonneg x hx
    have heb : energy xs - mass xs ≤ 2 := by
      simp only [energy, mass, List.map_cons, List.sum_cons] at he ⊢ ht
      omega
    have ih' := ih hxs heb
    have hb : x*x-x ≤ 2 := by
      simp only [energy, mass, List.map_cons, List.sum_cons] at he ht
      omega
    have hx2 : x ≤ 2 := by
      by_cases h : x ≤ 2
      · exact h
      have hx3 : 3 ≤ x := by omega
      have hh := Int.mul_nonneg (show 0 ≤ x by omega) (show 0 ≤ x-3 by omega)
      rw [Int.mul_sub] at hh
      omega
    have hx012 : x=0 ∨ x=1 ∨ x=2 := by omega
    rcases hx012 with h|h|h <;> subst x <;>
      simp [mass, energy] at * <;> omega

theorem positive_count_five (ks : List Int) (hn : ∀ k ∈ ks, 0 ≤ k)
    (hm : mass ks = 6) (he : energy ks = 8) :
    (ks.filter (· > 0)).length = 5 := by
  have h := support_mass_energy ks hn (by omega)
  omega

-- On the quotient, 8*g = 68 + a multiple of 3; parity equality gives g even.
theorem quotient_residue (g m : Int) (hg : 0 ≤ g)
    (hmod : 8*g = 68+3*m) (hev : g % 2 = 0) :
    ∃ k : Int, 0 ≤ k ∧ g=4+6*k := by
  refine ⟨(g-4)/6, ?_, ?_⟩ <;> omega

-- Explicit Walsh inversion bounds for z=(y-x)/2 on eight points.
theorem difference_range (z s : Int) (h : 8*z=10+s)
    (hl : -14 ≤ s) (hu : s ≤ 14) : 0 ≤ z ∧ z ≤ 3 := by omega

theorem low_pairs (x y z : Int) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hg : x+y=4) (hz : y-x=2*z) (hzn : 0 ≤ z) :
    (x=0 ∧ y=4) ∨ (x=1 ∧ y=3) ∨ (x=2 ∧ y=2 ∧ z=0) := by omega

-- Every coefficient of R*R in the (1,3) fiber must equal 8n-2.
theorem low_fiber_residue (a n : Int) (ha : 0 ≤ a) (h : a=8*n-2) : 6 ≤ a := by omega

theorem sum_lower (xs : List Int) (b : Int) (h : ∀ x ∈ xs, b ≤ x) :
    b * (xs.length : Int) ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.length_cons, Int.natCast_succ, List.sum_cons, Int.mul_add, Int.mul_one]
    omega

theorem low_fiber_impossible (rs : List Int) (hl : rs.length=64)
    (hm : rs.sum=256) (hr : ∀ r ∈ rs, 6 ≤ r) : False := by
  have h := sum_lower rs 6 hr
  rw [hl, hm] at h
  omega

-- A five-entry list with sum ten must have squared mass at least twenty.
theorem shifted_square_sum (zs : List Int) :
    0 ≤ energy zs - 4*mass zs + 4*(zs.length : Int) := by
  induction zs with
  | nil => decide
  | cons z zs ih =>
    have h := Int.sq_nonneg (z-2)
    rw [Int.pow_succ, Int.pow_one, Int.sub_mul, Int.mul_sub, Int.mul_sub] at h
    simp only [mass, energy, List.map_cons, List.sum_cons, List.length_cons,
      Int.natCast_succ, Int.mul_add, Int.mul_one] at *
    omega

theorem five_entry_impossible (zs : List Int) (hl : zs.length=5)
    (hm : mass zs=10) (he : energy zs=16) : False := by
  have h := shifted_square_sum zs
  rw [hl, hm, he] at h
  omega

theorem inverse_mod3_order64 (v u : Int) (hinv : 64*v=u)
    (hmod : u % 3=0) (hv : v=1 ∨ v=-1) : False := by omega

#print axioms support_mass_energy
#print axioms positive_count_five
#print axioms quotient_residue
#print axioms difference_range
#print axioms low_pairs
#print axioms low_fiber_residue
#print axioms low_fiber_impossible
#print axioms shifted_square_sum
#print axioms five_entry_impossible
#print axioms inverse_mod3_order64
end AllOddTerminal53
