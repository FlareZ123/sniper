import Std

/- Arithmetic cores for the exchange-component uniqueness reduction.
The graph, tournament and signed-run arguments are given in the manuscript. -/
namespace ExchangeComponents28

def Outer (d : Int) : Prop := 5 ≤ d ∨ d ≤ -5

theorem margin_step (a b : Int) (ha : Outer a) (hodd : b % 2 = 1)
    (hplus : b ≠ 3) (hminus : b ≠ -3) (hlo : -2 ≤ b-a) (hhi : b-a ≤ 2) :
    Outer b := by
  unfold Outer at *
  omega

def StepChain (a : Int) : List Int → Prop
  | [] => True
  | b :: bs => (-2 ≤ b-a ∧ b-a ≤ 2) ∧ StepChain b bs

theorem margin_path (a : Int) (xs : List Int) (ha : Outer a)
    (h : ∀ b ∈ xs, b % 2 = 1 ∧ b ≠ 3 ∧ b ≠ -3)
    (hs : StepChain a xs) :
    ∀ b ∈ xs, Outer b := by
  induction xs generalizing a with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hstep := hs.1
    have hxout := margin_step a x ha hx.1 hx.2.1 hx.2.2 hstep.1 hstep.2
    intro b hb
    rcases List.mem_cons.mp hb with rfl | hb
    · exact hxout
    · exact ih x hxout (fun c hc => h c (List.mem_cons_of_mem _ hc))
        hs.2 b hb

theorem same_side_step (a b : Int) (ha : 3 ≤ a) (hb : 3 ≤ b ∨ b ≤ -3)
    (hlo : -2 ≤ b-a) : 3 ≤ b := by omega

theorem trim_two_sign (a u v : Int) (ha : 3 ≤ a)
    (hu : u = 1 ∨ u = -1) (hv : v = 1 ∨ v = -1) : 0 < a-u-v := by omega

theorem shadow_margin (a b c : Int)
    (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1) (hc : c = 1 ∨ c = -1) :
    -3 ≤ a+b-c ∧ a+b-c ≤ 3 := by omega

theorem range_defects (e s d : Int) (he : e ≤ 1) (_hs : 0 ≤ s)
    (hlo : -e ≤ d-s) (hhi : d+s ≤ e) : s ≤ 1 := by omega

theorem two_runs_defect (r s : Int) (hr : 1 ≤ r) (hs : 1 ≤ s)
    (h : (r-1)+(s-1) ≤ 1) : r ≤ 2 ∧ s ≤ 2 ∧ (r = 1 ∨ s = 1) := by omega

def ratioNum (m h : Int) : Int := h*h - if h%2 = 0 then (m-1)*(m-1) else (m-2)*(m-2)

theorem ratio_step (m h : Int) (hm : 5 ≤ m) (hh : m ≤ h) :
    ratioNum m h < ratioNum m (h+1) := by
  unfold ratioNum
  by_cases he : h%2 = 0
  · have hn : (h+1)%2 ≠ 0 := by omega
    simp [he, hn]
    have eq : (h+1)*(h+1) - (m-2)*(m-2) - (h*h - (m-1)*(m-1)) = 2*(h+m-1) := by grind
    omega
  · have hn : (h+1)%2 = 0 := by omega
    simp [he, hn]
    have eq : (h+1)*(h+1) - (m-1)*(m-1) - (h*h - (m-2)*(m-2)) = 2*(h-m+2) := by grind
    omega

def weighted (xs : List (Int × Int)) : Int := (xs.map (fun p => p.1*p.2)).sum

def weights (xs : List (Int × Int)) : Int := (xs.map Prod.snd).sum

theorem weighted_le (r : Int) (xs : List (Int × Int))
    (h : ∀ p ∈ xs, p.1 ≤ r ∧ 0 ≤ p.2) : weighted xs ≤ r * weights xs := by
  induction xs with
  | nil => simp [weighted, weights]
  | cons p xs ih =>
    have hp := h p (by simp)
    have hrest := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    have hm := Int.mul_le_mul_of_nonneg_right hp.1 hp.2
    simp only [weighted, weights, List.map_cons, List.sum_cons]
    unfold weighted weights at hrest
    rw [Int.mul_add]
    omega

theorem weighted_lt (r : Int) (xs : List (Int × Int)) (hne : xs ≠ [])
    (h : ∀ p ∈ xs, p.1 < r ∧ 0 < p.2) : weighted xs < r * weights xs := by
  cases xs with
  | nil => exact False.elim (hne rfl)
  | cons p xs =>
    have hp := h p (by simp)
    have hm := Int.mul_lt_mul_of_pos_right hp.1 hp.2
    have hr := weighted_le r xs (fun q hq =>
      let hq' := h q (List.mem_cons_of_mem _ hq)
      ⟨Int.le_of_lt hq'.1, Int.le_of_lt hq'.2⟩)
    simp only [weighted, weights, List.map_cons, List.sum_cons]
    unfold weighted weights at hr
    rw [Int.mul_add]
    omega

#print axioms margin_step
#print axioms margin_path
#print axioms same_side_step
#print axioms trim_two_sign
#print axioms shadow_margin
#print axioms range_defects
#print axioms two_runs_defect
#print axioms ratio_step
#print axioms weighted_le
#print axioms weighted_lt
end ExchangeComponents28
