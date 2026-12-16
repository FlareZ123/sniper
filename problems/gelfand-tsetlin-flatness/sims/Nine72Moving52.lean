import Std

namespace Nine72Moving52

def Q (j A B : Int) : Int := 7*j*(7-j)*A + 6*j*(j-6)*B

-- The (7,2) principal-hook relation has steps one and six.
theorem mixedStep (j A B : Int) :
    Q j A B = Q (j-1) A B + Q (j-6) A B - Q (j-7) A B - 84*A + 72*B := by
  unfold Q
  grind

theorem initialConstant (A B : Int) :
    -49*Q 1 A B + 21*Q 2 A B + Q 7 A B = 7*(-84*A+72*B) := by
  unfold Q
  grind

theorem recurrence (p A B : Int) (f : Nat → Int)
    (hbase : ∀ j : Nat, j ≤ 7 → p ∣ f j-Q (j:Int) A B)
    (hstep : ∀ j : Nat, 8 ≤ j →
      p ∣ f j-f (j-1)-f (j-6)+f (j-7)+84*A-72*B) :
    ∀ j : Nat, p ∣ f j-Q (j:Int) A B := by
  intro j
  induction j using Nat.strongRecOn with
  | ind j ih =>
    by_cases hj : j ≤ 7
    · exact hbase j hj
    obtain ⟨a,ha⟩ := ih (j-1) (by omega)
    obtain ⟨b,hb⟩ := ih (j-6) (by omega)
    obtain ⟨c,hc⟩ := ih (j-7) (by omega)
    obtain ⟨d,hd⟩ := hstep j (by omega)
    have he := mixedStep (j:Int) A B
    have h1 : ((j-1 : Nat):Int) = (j:Int)-1 := by omega
    have h6 : ((j-6 : Nat):Int) = (j:Int)-6 := by omega
    have h7 : ((j-7 : Nat):Int) = (j:Int)-7 := by omega
    rw [h1] at ha
    rw [h6] at hb
    rw [h7] at hc
    refine ⟨d+a+b-c, ?_⟩
    grind

#print axioms mixedStep
#print axioms initialConstant
#print axioms recurrence
end Nine72Moving52
