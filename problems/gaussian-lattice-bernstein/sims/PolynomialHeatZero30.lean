import Std

namespace PolynomialHeatZero

/-- The extra zero budget charged when a narrow polynomial Gaussian is
    replaced by a linear combination of derivatives of a point mass. -/
def charge (d : Nat) : Nat := 2 * (d / 2 + 1)

/-- Smallest odd integer at least `d+1`, when the point mass is already
    at a sign-changing zero of the residual analytic density. -/
def oddReq (d : Nat) : Nat := 2 * ((d + 1) / 2) + 1

theorem charge_even (d : Nat) : charge d % 2 = 0 := by
  unfold charge
  omega

theorem charge_ge (d : Nat) : d + 1 <= charge d := by
  unfold charge
  omega

theorem charge_le (d : Nat) : charge d <= d + 2 := by
  unfold charge
  omega

theorem charge_mono {d e : Nat} (h : d <= e) : charge d <= charge e := by
  unfold charge
  omega

theorem charge_even_degree (k : Nat) : charge (2 * k) = 2 * k + 2 := by
  unfold charge
  omega

theorem charge_odd_degree (k : Nat) : charge (2 * k + 1) = 2 * k + 2 := by
  unfold charge
  omega

theorem oddReq_odd (d : Nat) : oddReq d % 2 = 1 := by
  unfold oddReq
  omega

theorem oddReq_ge (d : Nat) : d + 1 <= oddReq d := by
  unfold oddReq
  omega

theorem oddReq_extra (d : Nat) : oddReq d <= 1 + charge d := by
  unfold oddReq charge
  omega

theorem even_minimal {d r : Nat} (h : d + 1 <= r) (he : r % 2 = 0) :
    charge d <= r := by
  unfold charge
  omega

theorem odd_minimal {d r : Nat} (h : d + 1 <= r) (ho : r % 2 = 1) :
    oddReq d <= r := by
  unfold oddReq
  omega

def wideDimension (ds : List Nat) : Nat := (ds.map (· + 1)).sum

def narrowCharge (ds : List Nat) : Nat := (ds.map charge).sum

theorem dimension_le_charge (ds : List Nat) : wideDimension ds <= narrowCharge ds := by
  induction ds with
  | nil => simp [wideDimension, narrowCharge]
  | cons d ds ih =>
    simp [wideDimension, narrowCharge] at *
    have h := charge_ge d
    omega

theorem narrow_append (ds es : List Nat) : narrowCharge (ds ++ es) = narrowCharge ds + narrowCharge es := by
  simp [narrowCharge, List.sum_append]

theorem widest_removal (wide newWide narrow : List Nat) :
    wideDimension newWide + narrowCharge narrow <=
    wideDimension wide + narrowCharge (newWide ++ narrow) := by
  rw [narrow_append]
  have h := dimension_le_charge newWide
  omega

theorem pure_charge (n : Nat) : narrowCharge (List.replicate n 0) = 2*n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [List.replicate_succ, narrowCharge, charge] at *
    omega

theorem pure_wide (w : Nat) : wideDimension (List.replicate w 0) = w := by
  induction w with
  | zero => rfl
  | succ w ih =>
    simp [List.replicate_succ, wideDimension] at *
    omega

theorem pure_bound (n w : Nat) (hw : w <= n) :
    wideDimension (List.replicate w 0) + narrowCharge (List.replicate (n-w) 0) - 1 = 2*n-w-1 := by
  rw [pure_charge, pure_wide]
  omega

theorem wronskian_pair_cost (w n cross : Nat) (hw : 1 <= w) (hwn : w <= n)
    (hc : w * (n-w) <= cross) : 2*n-w-1 <= n-1+cross := by
  have h := Nat.mul_le_mul_right (n-w) hw
  simp at h
  omega

#print axioms charge_even
#print axioms charge_ge
#print axioms charge_le
#print axioms charge_mono
#print axioms charge_even_degree
#print axioms charge_odd_degree
#print axioms oddReq_odd
#print axioms oddReq_ge
#print axioms oddReq_extra
#print axioms even_minimal
#print axioms odd_minimal
#print axioms dimension_le_charge
#print axioms narrow_append
#print axioms widest_removal
#print axioms pure_charge
#print axioms pure_wide
#print axioms pure_bound
#print axioms wronskian_pair_cost

end PolynomialHeatZero
