import Std

/-! Auxiliary unbounded order/parity arithmetic for the whole-line front proofs.
    These do not formalize the analytic Cauchy, ODE, or approximation arguments. -/
namespace WholeLineFronts46

def clamp (a b u : Int) : Int := min (max u a) b

theorem opposite_crossing_impossible (pi qi pj qj s : Int)
    (hp : pi ≤ pj) (hq : qi ≤ qj) :
    ¬ ((pi < s ∧ s < qi) ∧ (qj < s ∧ s < pj)) ∧
    ¬ ((qi < s ∧ s < pi) ∧ (pj < s ∧ s < qj)) := by omega

theorem clamp_order (a b c d u : Int) (ha : a ≤ c) (hb : b ≤ d) :
    clamp a b u ≤ clamp c d u := by
  simp only [clamp]
  omega

theorem clamp_monotone (a b u v : Int) (h : u ≤ v) :
    clamp a b u ≤ clamp a b v := by
  simp only [clamp]
  omega

theorem residual_crossing (a b u v s : Int) (hab : a ≤ b) (hu : u < s) (hv : s < v) :
    (clamp a b u < s ∧ s < clamp a b v) ↔ (a < s ∧ s < b) := by
  simp only [clamp]
  omega

theorem residual_crossing_outside (a b u v s : Int) (hab : a ≤ b) (huv : u ≤ v)
    (h : s ≤ u ∨ v ≤ s) :
    ¬ (clamp a b u < s ∧ s < clamp a b v) := by
  simp only [clamp]
  omega

theorem changing_clamp_initial (a b u v : Int) (hab : a ≤ b) (huv : u < v)
    (h : clamp a b u < clamp a b v) :
    clamp a b u = u ∨ (u < a ∧ a < v ∧ clamp a b u = a) := by
  simp only [clamp] at *
  omega

theorem changing_clamp_final (a b u v : Int) (hab : a ≤ b) (huv : u < v)
    (h : clamp a b u < clamp a b v) :
    clamp a b v = v ∨ (u < b ∧ b < v ∧ clamp a b v = b) := by
  simp only [clamp] at *
  omega

theorem changing_slots_no_new_common (a b c d u v : Int)
    (hab : a ≤ b) (hcd : c ≤ d) (huv : u < v) (had : a ≠ d)
    (h1 : clamp a b u < clamp a b v) (h2 : clamp c d u < clamp c d v) :
    clamp a b u ≠ clamp c d v := by
  have h3 := changing_clamp_initial a b u v hab huv h1
  have h4 := changing_clamp_final c d u v hcd huv h2
  omega

def odd (a : Int) : Prop := a % 2 = 1

theorem odd_event_even_increase (a b m : Int) (ha : odd a) (hb : odd b)
    (h : b = a + m) : m % 2 = 0 := by
  simp only [odd] at *
  omega

theorem odd_event_even_decrease (a b m : Int) (ha : odd a) (hb : odd b)
    (h : a = b + m) : m % 2 = 0 := by
  simp only [odd] at *
  omega

theorem odd_boundary_even_rest (a e : Int) (ha : odd a) (he : e % 2 = 0) :
    odd (a + e) := by
  simp only [odd] at *
  omega

theorem count_difference_obstruction (a b : Int) (h : (a-b) % 2 = 0) :
    a % 2 = b % 2 := by omega

theorem one_step_odd_excursion (a b : Int)
    (ha : -1 ≤ a ∧ a ≤ 1) (hstep : b = a + 1 ∨ b = a - 1)
    (hb : b = 0 ∨ odd b) : -1 ≤ b ∧ b ≤ 1 := by
  simp only [odd] at *
  omega

def validStep (a b : Int) : Prop :=
  (b = a + 1 ∨ b = a - 1) ∧ (b = 0 ∨ odd b)

def validWalk : Int → List Int → Prop
  | _, [] => True
  | a, b :: bs => validStep a b ∧ validWalk b bs

theorem simple_walk_bound (a : Int) (bs : List Int)
    (ha : -1 ≤ a ∧ a ≤ 1) (h : validWalk a bs) :
    ∀ b ∈ bs, -1 ≤ b ∧ b ≤ 1 := by
  induction bs generalizing a with
  | nil => simp
  | cons c cs ih =>
    simp only [validWalk, validStep] at h
    have hc := one_step_odd_excursion a c ha h.1.1 h.1.2
    intro b hb
    simp only [List.mem_cons] at hb
    rcases hb with rfl | hb
    · exact hc
    · exact ih c hc h.2 b hb

theorem sum_odd_package_excess (ms : List Nat) (h : ∀ m ∈ ms, m % 2 = 1) :
    ms.sum ≥ ms.length ∧ (ms.sum - ms.length) % 2 = 0 := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    have hm := h m (by simp)
    have ht : ∀ a ∈ ms, a % 2 = 1 := by
      intro a ha
      exact h a (by simp [ha])
    have H := ih ht
    simp only [List.sum_cons, List.length_cons]
    omega

theorem degree_budget (n b d k ell : Nat)
    (hn : b ≤ n) (hd : d < n) (hk : k ≤ d)
    (hell : ell = n - d - 1) (hr : k + ell < b)
    (hp : (n-b) % 2 = 0) (hm : (d-k) % 2 = 0) :
    d-k ≥ n-b ∧ (b-1-k-ell) % 2 = 0 ∧
    k + 2 * ((b-1-k-ell)/2) = b-1-ell ∧
    (n-b) + (b-1-ell) = d := by omega

theorem no_real_difference_parity (b ell : Nat) (hb : 0 < b)
    (h : ell ≤ 1) (hr : (b-1-ell) % 2 = 0) (hle : ell < b) :
    (b % 2 = 1 ∧ ell = 0) ∨ (b % 2 = 0 ∧ ell = 1) := by omega

-- Degree arithmetic underlying the nonzero constant product obstruction.
theorem constant_product_degree (ds : List Nat) (h : ds.sum = 0) :
    ∀ d ∈ ds, d = 0 := by
  induction ds with
  | nil => simp
  | cons a as ih =>
    simp only [List.sum_cons] at h
    have ha : a = 0 := by omega
    have hs : as.sum = 0 := by omega
    intro d hd
    simp only [List.mem_cons] at hd
    rcases hd with rfl | hd
    · exact ha
    · exact ih hs d hd

#print axioms opposite_crossing_impossible
#print axioms clamp_order
#print axioms clamp_monotone
#print axioms residual_crossing
#print axioms residual_crossing_outside
#print axioms changing_slots_no_new_common
#print axioms odd_event_even_increase
#print axioms odd_event_even_decrease
#print axioms odd_boundary_even_rest
#print axioms count_difference_obstruction
#print axioms simple_walk_bound
#print axioms sum_odd_package_excess
#print axioms degree_budget
#print axioms no_real_difference_parity
#print axioms constant_product_degree

end WholeLineFronts46
