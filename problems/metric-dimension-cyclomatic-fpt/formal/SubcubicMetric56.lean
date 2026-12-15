import Std

/-! Arithmetic and monotone-height checks for the subcubic metric-dimension
reduction. This file does not formalize the graph construction or W[1] reduction. -/
namespace SubcubicMetric56

def K (W : Int) := 2*W+4
def U (W : Int) := W+3
def R (W D d : Int) := K W+D+d+1
def M (W D d : Int) := 10*R W D d
def A (W D d : Int) := M W D d-R W D d

theorem port_first_exit (W D d h : Int) (_hw : 1 ≤ W)
    (hD : 0 ≤ D) (hd : 0 ≤ d) (hh : 0 ≤ h) (hk : h ≤ K W) :
    h+2*D < 2*(M W D d-d)-h := by
  simp only [M, R, K] at *
  omega

theorem guard_first_exit (W D d h : Int) (_hw : 1 ≤ W)
    (_hD : 0 ≤ D) (_hd : 0 ≤ d) (_hh : 0 ≤ h) (hk : h ≤ K W) :
    h+2*D+A W D d < 2*(M W D d-d)-h-A W D d := by
  simp only [A, M, R, K] at *
  omega

theorem foreign_terminal_exit (W D d h L : Int) (hw : 1 ≤ W)
    (hD : 0 ≤ D) (hd : 0 ≤ d) (_hh : 0 ≤ h) (hk : h ≤ K W)
    (hL : L ≤ 2*W+2) :
    h+2*D+M W D d+L < 3*M W D d-2*d-2*U W-h := by
  simp only [M, R, K, U] at *
  omega

theorem terminal_port_exact (W D d e L : Int) (hw : 1 ≤ W)
    (hD : 0 ≤ D) (hd : 0 ≤ d) (_he : 0 ≤ e) (hed : e ≤ d)
    (hL : L ≤ 2*W+2) :
    e+L < 2*M W D d-e-2*U W := by
  simp only [M, R, K, U] at *
  omega

theorem high_own_route (W h m L : Int) (_hw : 1 ≤ W)
    (hh : K W < h) (hL : L ≤ 2*W+2) :
    m-h+L < h+m-2*U W := by
  simp only [K, U] at *
  omega

theorem no_high_shadow (W p q f w : Int) (hw : 1 ≤ W)
    (hp : p ≤ W+2) (hq : K W < q) (hf : f ≤ p)
    (_hpos : 0 < w) (hww : w ≤ W) : f < q ∧ f < q-w := by
  simp only [K] at *
  omega

theorem selector_guard_detour (W D d h L : Int) (hw : 1 ≤ W)
    (hD : 0 ≤ D) (hd : 0 ≤ d) (hh : M W D d ≤ h)
    (hL : L ≤ 2*W+2) :
    L+R W D d < h+A W D d-2*U W := by
  simp only [A, M, R, K, U] at *
  omega

theorem selector_guard_port (W D d h L : Int) (hw : 1 ≤ W)
    (hD : 0 ≤ D) (hd : 0 ≤ d) (hh : M W D d ≤ h)
    (hL : L ≤ 2*W+2) :
    L+R W D d < h+A W D d := by
  simp only [A, M, R, K] at *
  omega

theorem merger_guard_detour (W D d h : Int) (hw : 1 ≤ W)
    (hD : 0 ≤ D) (hd : 0 ≤ d) (hh : M W D d-d ≤ h) :
    M W D d-h+R W D d < h+A W D d-2*U W := by
  simp only [A, M, R, K, U] at *
  omega

theorem arm_and_guard_lengths (W D d e : Int) (hw : 1 ≤ W)
    (hD : 0 ≤ D) (hd : 0 ≤ d) (_he : 0 ≤ e) (hed : e ≤ d) :
    K W < M W D d-e ∧ U W < A W D d ∧
    0 < A W D d ∧ A W D d < M W D d-e := by
  simp only [A, M, R, K, U] at *
  omega

-- A path attaining the height difference has every increment equal to one.
theorem sum_le_length (xs : List Int) (H : ∀ x ∈ xs, x ≤ 1) :
    xs.sum ≤ (xs.length : Int) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := H a (by simp)
    have ht : ∀ x ∈ xs, x ≤ 1 := by
      intro x hx
      exact H x (by simp [hx])
    have hb := ih ht
    simp only [List.sum_cons, List.length_cons, Int.natCast_add, Int.natCast_one]
    omega

theorem all_increments_one (xs : List Int) (H : ∀ x ∈ xs, x ≤ 1)
    (heq : xs.sum = (xs.length : Int)) : ∀ x ∈ xs, x = 1 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := H a (by simp)
    have ht : ∀ x ∈ xs, x ≤ 1 := by
      intro x hx
      exact H x (by simp [hx])
    have hb := sum_le_length xs ht
    simp only [List.sum_cons, List.length_cons, Int.natCast_add, Int.natCast_one] at heq
    have ha1 : a = 1 := by omega
    have heq' : xs.sum = (xs.length : Int) := by omega
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx'
    · exact ha1
    · exact ih ht heq' x hx'

theorem port_code_iff (dist height D : Int) :
    dist-height = -D ↔ height = D+dist := by omega

theorem cycle_rank_reduction (k b : Int) (hb : 2*b = k*(k-1)) :
    2*(k+1)+2*k+4*(k+b) = 2*k*k+6*k+2 := by
  rw [Int.mul_sub, Int.mul_one] at hb
  rw [Int.mul_assoc]
  omega

#print axioms port_first_exit
#print axioms guard_first_exit
#print axioms foreign_terminal_exit
#print axioms terminal_port_exact
#print axioms high_own_route
#print axioms no_high_shadow
#print axioms selector_guard_detour
#print axioms selector_guard_port
#print axioms merger_guard_detour
#print axioms arm_and_guard_lengths
#print axioms all_increments_one
#print axioms port_code_iff
#print axioms cycle_rank_reduction
end SubcubicMetric56
