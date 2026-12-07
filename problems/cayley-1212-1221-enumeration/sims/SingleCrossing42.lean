import Std

namespace SingleCrossing42

def ind (p : Prop) [Decidable p] : Int := if p then 1 else 0

-- Exact local boundary cancellation, for an arbitrary existing prefix count.
theorem two_position_indicator (k a p q : Nat) (hp : p ≤ 1) (hq : q ≤ 1) :
    ind (a ≤ k) - ind (a+1 ≤ k+p+q) =
      ind (k=a ∧ p=0 ∧ q=0) - ind (k+1=a ∧ p=1 ∧ q=1) := by
  unfold ind
  split <;> split <;> split <;> split <;> omega

-- The local identity sums over any finite list, without independence assumptions.
theorem sum_boundary {α : Type} (l : List α) (a : Nat)
    (k p q : α → Nat) (hp : ∀ x, p x ≤ 1) (hq : ∀ x, q x ≤ 1) :
    (l.map (fun x => ind (a ≤ k x))).sum -
      (l.map (fun x => ind (a+1 ≤ k x+p x+q x))).sum =
    (l.map (fun x => ind (k x=a ∧ p x=0 ∧ q x=0))).sum -
      (l.map (fun x => ind (k x+1=a ∧ p x=1 ∧ q x=1))).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have hx := two_position_indicator (k x) a (p x) (q x) (hp x) (hq x)
    omega

-- The two factorial-product differences, after clearing denominators.
theorem left_coefficient (a b h d : Int) (hd : d=b-a-1) :
    (a-h+1)*(b+h-1)-a*b = -(h-1)*(h+d) := by
  subst d
  grind

theorem right_coefficient (a b h d : Int) (hd : d=b-a-1) :
    (b-1)*(a+1)-(b-h)*(a+h) = (h-1)*(h-d) := by
  subst d
  grind

-- Factored adjacent boundary identity.
theorem boundary_factor (h d L M : Int) :
    (h-1)*((h-d)*M-(h+d)*L) =
    (h-1)*(h*(M-L)-d*(M+L)) := by grind

-- Clearing denominators in W_q(y)-W_q(x).
theorem ratio_correction (x y q : Int) :
    x*(x+q+1)-y*(y+q+1) = -(y-x)*(x+y+q+1) := by grind

-- Exact cancellation of the first-order asymmetry between orientations.
theorem symmetric_difference (A B ux uy vx vy : Int) :
    2*(A*(vy-ux)+B*(uy-vx)) =
    (A+B)*((vy-vx)+(uy-ux))+(A-B)*((vy+vx)-(uy+ux)) := by grind

-- If all earlier heights are negative, all later heights are positive,
-- and the intervening interval is strictly increasing, there is at most
-- one zero. This statement does not assert these analytic hypotheses.
theorem single_zero (f : Nat → Int) (lo hi : Nat)
    (hlo : ∀ n, n < lo → f n < 0)
    (hhi : ∀ n, hi < n → 0 < f n)
    (hmid : ∀ x y, lo ≤ x → x < y → y ≤ hi → f x < f y)
    (x y : Nat) (hx : f x = 0) (hy : f y = 0) : x = y := by
  have hxl : lo ≤ x := by
    by_cases h : lo ≤ x
    · exact h
    · have := hlo x (by omega)
      omega
  have hyl : lo ≤ y := by
    by_cases h : lo ≤ y
    · exact h
    · have := hlo y (by omega)
      omega
  have hxh : x ≤ hi := by
    by_cases h : x ≤ hi
    · exact h
    · have := hhi x (by omega)
      omega
  have hyh : y ≤ hi := by
    by_cases h : y ≤ hi
    · exact h
    · have := hhi y (by omega)
      omega
  rcases Nat.lt_trichotomy x y with h | h | h
  · have := hmid x y hxl h hyh
    omega
  · exact h
  · have := hmid y x hyl h hxh
    omega

#print axioms two_position_indicator
#print axioms sum_boundary
#print axioms left_coefficient
#print axioms right_coefficient
#print axioms boundary_factor
#print axioms ratio_correction
#print axioms symmetric_difference
#print axioms single_zero

end SingleCrossing42
