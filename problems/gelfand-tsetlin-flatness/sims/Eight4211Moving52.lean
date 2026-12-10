import Std

namespace Eight4211Moving52

-- The two survivor coordinates are A = p6*p_(N-6), B = p7*p_(N-7).
-- Q is 42 times the quadratic interpolant, so all arithmetic is integral.
def Q (j A B : Int) : Int := 7*j*(7-j)*A + 6*j*(j-6)*B

theorem quadraticStep (j A B : Int) :
    Q j A B = 2*Q (j-3) A B - Q (j-6) A B - 126*A + 108*B := by
  unfold Q
  grind

theorem initialConstant (A B : Int) :
    3*Q 4 A B - 12*Q 1 A B = 2*(-126*A+108*B) := by
  unfold Q
  grind

theorem swap (a b A B : Int) :
    Q a A B - Q b A B =
      (a-b)*(7*(7-a-b)*A+6*(a+b-6)*B) := by
  unfold Q
  grind

theorem complementaryCoefficients (N : Int) :
    6*(7*(7-N)) + 7*(6*(N-6)) = 42 := by omega

theorem atLeastOnePivot (p N : Int) (hp : ¬ p ∣ 42) :
    ¬ ((p ∣ 7*(7-N)) ∧ (p ∣ 6*(N-6))) := by
  intro h
  obtain ⟨x,hx⟩ := h.1
  obtain ⟨y,hy⟩ := h.2
  apply hp
  refine ⟨6*x+7*y, ?_⟩
  have he := complementaryCoefficients N
  grind

-- Independent arithmetic verification of the full unbounded recurrence modulo p.
theorem recurrence (p A B : Int) (f : Nat → Int)
    (hbase : ∀ j : Nat, j ≤ 7 → p ∣ f j-Q (j:Int) A B)
    (hstep : ∀ j : Nat, 8 ≤ j →
      p ∣ f j-2*f (j-3)+f (j-6)+126*A-108*B) :
    ∀ j : Nat, p ∣ f j-Q (j:Int) A B := by
  intro j
  induction j using Nat.strongRecOn with
  | ind j ih =>
    by_cases hj : j ≤ 7
    · exact hbase j hj
    obtain ⟨a,ha⟩ := ih (j-3) (by omega)
    obtain ⟨b,hb⟩ := ih (j-6) (by omega)
    obtain ⟨c,hc⟩ := hstep j (by omega)
    have he := quadraticStep (j:Int) A B
    have h3 : ((j-3 : Nat):Int) = (j:Int)-3 := by omega
    have h6 : ((j-6 : Nat):Int) = (j:Int)-6 := by omega
    rw [h3] at ha
    rw [h6] at hb
    refine ⟨c+2*a-b, ?_⟩
    grind

#print axioms quadraticStep
#print axioms initialConstant
#print axioms swap
#print axioms complementaryCoefficients
#print axioms atLeastOnePivot
#print axioms recurrence
end Eight4211Moving52
