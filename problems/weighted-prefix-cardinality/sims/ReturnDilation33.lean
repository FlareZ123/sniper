import Std
set_option warningAsError true
set_option maxHeartbeats 0
namespace ReturnDilation33

-- fs lists the masses of the first-return events at times 1,...,m,
-- after clearing a common denominator; tail is the remaining mass.
def truncatedMoment : List Nat → Nat
  | [] => 0
  | x :: xs => x + xs.sum + truncatedMoment xs

def survivalSum : List Nat → Nat → Nat
  | [], _ => 0
  | x :: xs, tail => x + xs.sum + tail + survivalSum xs tail

theorem survival_moment_identity (fs : List Nat) (tail : Nat) :
    survivalSum fs tail = truncatedMoment fs + fs.length*tail := by
  induction fs with
  | nil => simp [survivalSum,truncatedMoment]
  | cons x xs ih =>
    simp only [survivalSum,truncatedMoment,List.length_cons,ih,Nat.add_mul]
    omega

-- A second expression for the first-return moment, with increasing times.
def momentFrom (j : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => j*x + momentFrom (j+1) xs

theorem moment_shift (fs : List Nat) (j : Nat) :
    momentFrom (j+1) fs = momentFrom j fs + fs.sum := by
  induction fs generalizing j with
  | nil => simp [momentFrom]
  | cons x xs ih =>
    simp only [momentFrom,List.sum_cons, Nat.add_mul, Nat.one_mul]
    rw [ih (j+1)]
    omega

theorem moment_exact (fs : List Nat) : truncatedMoment fs = momentFrom 1 fs := by
  induction fs with
  | nil => rfl
  | cons x xs ih =>
    simp only [truncatedMoment,momentFrom, Nat.one_mul, ih]
    rw [moment_shift xs 1]
    omega

-- Noncritical rational slopes differ from 2/3 by at least 1/(3d).
theorem noncritical_lattice (r s : Nat) (h : r ≠ 2*s) :
    1 ≤ Int.natAbs ((3: Int)*r - 2*((r: Int)+s)) := by
  have he : (3: Int)*r - 2*((r: Int)+s) = (r:Int)-2*(s:Int) := by omega
  rw [he]
  omega

-- Clearing the denominator in 2/(9d+2) >= 1/(5d), d>=2.
theorem rational_gap (d : Nat) (hd : 2 ≤ d) : 9*d+2 ≤ 2*(5*d) := by omega

-- If 1/3<=r/d<=5/6 then rs/d >= d/9.  Work with the
-- two factors of the endpoint product on each side of d/2.
theorem middle_slope_variance (r s : Nat) (h1 : r+s ≤ 3*r)
    (h2 : 6*r ≤ 5*(r+s)) : (r+s)*(r+s) ≤ 9*(r*s) := by
  have hr : s ≤ 2*r := by omega
  have hs : r ≤ 5*s := by omega
  by_cases h : r ≤ s
  · have hrr : r*r ≤ r*s := Nat.mul_le_mul_left _ h
    have hss : s*s ≤ s*(2*r) := Nat.mul_le_mul_left _ hr
    rw [Nat.mul_comm s (2*r), Nat.mul_assoc] at hss
    rw [Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.mul_comm s r]
    omega
  · have hrr : r*r ≤ r*(5*s) := Nat.mul_le_mul_left _ hs
    rw [Nat.mul_comm r (5*s), Nat.mul_assoc, Nat.mul_comm s r] at hrr
    have hss : s*s ≤ s*r := Nat.mul_le_mul_left _ (by omega)
    rw [Nat.mul_comm s r] at hss
    rw [Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.mul_comm s r]
    omega

-- Exact cutoff scaling for the integer return-time unit d.
theorem cutoff_units (H d : Nat) : (H/d)*d ≤ H := by
  have h := Nat.mod_add_div H d
  rw [Nat.mul_comm d (H/d)] at h
  omega

#print axioms survival_moment_identity
#print axioms moment_shift
#print axioms moment_exact
#print axioms noncritical_lattice
#print axioms rational_gap
#print axioms middle_slope_variance
#print axioms cutoff_units
end ReturnDilation33
