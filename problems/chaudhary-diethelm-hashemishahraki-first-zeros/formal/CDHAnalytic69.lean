import Std

/-! Elementary rational endgame for the analytic CDH C2 counterexample.
The manuscript proves the sine/cosine integral identity and alternating
series bounds; these lemmas certify every rational comparison in that
short proof. No special-function axioms are declared. -/
namespace CDHAnalytic69
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def sum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => sum f n + f n

def lo : Rat := 157/50
def hi : Rat := 22/7
def u : Rat := (lo-1)/(lo+1)
def logLower : Rat := 2*sum (fun k => u^(2*k+1)/(2*k+1 : Nat)) 3
def expLower : Rat := sum (fun k => (2303/1000 : Rat)^k/(fact k : Nat)) 10
def gammaLower : Rat := sum (fun k => 1/(k+1 : Nat)) 10 - 2303/1000 - 1/20

def siLower : Rat := sum (fun k =>
  if k%2=0 then lo^(2*k+1)/((2*k+1 : Nat)*(fact (2*k+1)))
  else -(hi^(2*k+1)/((2*k+1 : Nat)*(fact (2*k+1))))) 6

def ciLower : Rat := 23/40+57/50+sum (fun j =>
  let k := j+1
  if k%2=0 then lo^(2*k)/((2*k : Nat)*(fact (2*k)))
  else -(hi^(2*k)/((2*k : Nat)*(fact (2*k))))) 5

theorem log_lower : 57/50 < logLower := by decide +kernel
theorem exp_upper_test : 10 < expLower := by decide +kernel
theorem gamma_lower : 23/40 < gammaLower := by decide +kernel
theorem ci_positive : 0 ≤ ciLower := by decide +kernel
theorem final_rational : 51/50 < (siLower+lo*ciLower)/2 := by decide +kernel

theorem endpoint_not_one (p si ci : Rat) (hp : lo ≤ p) (hsi : siLower ≤ si)
    (hci : ciLower ≤ ci) : (51/50 : Rat) < (si+p*ci)/2 := by
  have pnon : 0 ≤ p := Rat.le_trans (by decide +kernel : (0 : Rat) ≤ lo) hp
  have h1 := Rat.mul_le_mul_of_nonneg_right hp ci_positive
  have h2 := Rat.mul_le_mul_of_nonneg_left hci pnon
  have h3 := Rat.le_trans h1 h2
  have h4 : siLower+lo*ciLower ≤ si+p*ci := Rat.le_trans
    (Rat.add_le_add_right.mpr hsi) (Rat.add_le_add_left.mpr h3)
  have h5 := Rat.mul_le_mul_of_nonneg_right h4 (by decide +kernel : (0 : Rat) ≤ (2 : Rat)⁻¹)
  rw [← Rat.div_def, ← Rat.div_def] at h5
  have h := final_rational
  rw [Rat.lt_iff_le_and_not_ge] at h ⊢
  exact ⟨Rat.le_trans h.1 h5, fun hc => h.2 (Rat.le_trans h5 hc)⟩

#print axioms log_lower
#print axioms exp_upper_test
#print axioms gamma_lower
#print axioms final_rational
#print axioms endpoint_not_one
end CDHAnalytic69
