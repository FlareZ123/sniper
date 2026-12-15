import Lean

/- Arithmetic cores of minimax conductor descent and the weighted forest.
   Fourier, exact-cover selection, and graph rooting remain analytic. -/
namespace MinimaxConductor130

theorem factor_gap (d e a : Nat) (ha : 0 < a)
    (had : a ≤ d) (hmin : d ≤ max (d-a) (e+a)) : d ≤ e+a := by
  omega

theorem high_cancellation (d e a t u : Nat)
    (hgap : d ≤ e+a) (hmissing : t+a ≤ d+u) : t ≤ e+u := by
  omega

theorem deficit_assignment (d s x y h1 h2 : Nat)
    (hx : x ≤ s) (hy : y ≤ s) (hdef : s+h1+h2=d)
    (hmin : d ≤ max (x+h1) (y+h2)) :
    (x=s ∧ s+h1=d ∧ h2=0) ∨ (y=s ∧ s+h2=d ∧ h1=0) := by
  omega

theorem no_full_removal (d e a s h : Nat)
    (he : e < s) (hgap : d ≤ e+a) (hdef : s+h=d) : h < a := by
  omega

theorem only_one_full_removal (g : Nat) (xs : List Nat)
    (hg : 0 < g) (h : ∀ a ∈ xs, g ≤ a) (hs : xs.sum = g) :
    xs.length = 1 := by
  cases xs with
  | nil => simp at hs; omega
  | cons a xs =>
    have ha := h a (by simp)
    cases xs with
    | nil => simp
    | cons b ys =>
      have hb := h b (by simp)
      simp only [List.sum_cons] at hs
      omega

theorem child_weight_bound (parent child root target : Nat)
    (hp : parent ≤ root) (hr : 0 < root)
    (hprod : parent*child=root*target) : target ≤ child := by
  have hle : parent*child ≤ root*child := Nat.mul_le_mul_right child hp
  rw [hprod] at hle
  exact Nat.le_of_mul_le_mul_left hle hr

def baseSum (xs : List (Nat × Nat)) : Nat := (xs.map Prod.fst).sum
def paidSum (xs : List (Nat × Nat)) : Nat := (xs.map Prod.snd).sum

theorem total_paid (xs : List (Nat × Nat))
    (h : ∀ z ∈ xs, z.1 ≤ z.2) : baseSum xs ≤ paidSum xs := by
  induction xs with
  | nil => simp [baseSum, paidSum]
  | cons z zs ih =>
    have hz := h z (by simp)
    have hzs : ∀ w ∈ zs, w.1 ≤ w.2 := by
      intro w hw; exact h w (by simp [hw])
    have hi := ih hzs
    simp only [baseSum, paidSum, List.map_cons, List.sum_cons] at hi ⊢
    omega

theorem one_extra_paid (xs : List (Nat × Nat)) (extra : Nat)
    (h : ∀ z ∈ xs, z.1 ≤ z.2)
    (hex : ∃ z ∈ xs, z.1+extra ≤ z.2) :
    baseSum xs+extra ≤ paidSum xs := by
  induction xs with
  | nil => simp at hex
  | cons z zs ih =>
    have hz := h z (by simp)
    have hzs : ∀ w ∈ zs, w.1 ≤ w.2 := by
      intro w hw; exact h w (by simp [hw])
    rcases hex with ⟨w, hw, hwextra⟩
    simp only [List.mem_cons] at hw
    rcases hw with rfl | hw
    · have htail := total_paid zs hzs
      simp only [baseSum, paidSum, List.map_cons, List.sum_cons] at htail ⊢
      omega
    · have htail := ih hzs ⟨w, hw, hwextra⟩
      simp only [baseSum, paidSum, List.map_cons, List.sum_cons] at htail ⊢
      omega

theorem close_forest_margin (h d l u rest : Nat)
    (hh : h ≤ d) (hlu : l ≤ u)
    (hbudget : d*(u-l)+rest < l) : h*u+rest < (h+1)*l := by
  have hle := Nat.mul_le_mul_right (u-l) hh
  have hu : u = l+(u-l) := by omega
  have heq : h*u = h*l + h*(u-l) := by
    conv => lhs; rw [hu]
    rw [Nat.mul_add]
  rw [heq, Nat.add_mul]
  simp only [Nat.one_mul]
  omega

theorem threshold_all_repeated_example :
    (10006 : Nat)^5 ≥ 128 * 20011^4 := by decide

theorem separation_all_repeated_top :
    (20011*20010-15013*15012)*10006^4 >
      (15013*15012)*(32*20011^3+10004) := by decide

theorem separation_all_repeated_next :
    (20011*20010-15013*15012)*10006^3 >
      (15013*15012)*(32*20011^2+10004) := by decide

#print axioms factor_gap
#print axioms high_cancellation
#print axioms deficit_assignment
#print axioms no_full_removal
#print axioms only_one_full_removal
#print axioms child_weight_bound
#print axioms total_paid
#print axioms one_extra_paid
#print axioms close_forest_margin
#print axioms threshold_all_repeated_example
#print axioms separation_all_repeated_top
#print axioms separation_all_repeated_next
end MinimaxConductor130
