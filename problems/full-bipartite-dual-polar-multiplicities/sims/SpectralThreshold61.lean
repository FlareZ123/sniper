import Std
namespace SpectralThreshold61

/- Abstract derivative increment induction and exact tail constants. -/
theorem derivativeBudget (n a Q B : Rat) (hn : 0 ≤ n) (ha : 0 ≤ a)
    (ha2 : a ≤ 1/2) (haQ : a ≤ Q) (hQ : 0 < Q) (hB : 0 ≤ B) :
    4*B+16*a*n*B+4*B ≤ 8*(n+1)*B := by
  have h1 := Rat.mul_le_mul_of_nonneg_right ha2 hn
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 hB
  grind

theorem derivativeInduction (Q : Rat) (p v : Nat → Rat) (hQ : 0 ≤ Q)
    (hp : ∀ n, p (n+1)=Q*p n) (h0 : v 0 ≤ 8*p 0)
    (hrec : ∀ n, v (n+1) ≤ 8*((n:Rat)+2)*p (n+1)+Q*v n) :
    ∀ n, v n ≤ 4*((n:Rat)+1)*((n:Rat)+2)*p n := by
  intro n
  induction n with
  | zero =>
    have he : 4*((0:Rat)+1)*((0:Rat)+2)*p 0=8*p 0 := by grind
    change v 0 ≤ 4*((0:Rat)+1)*((0:Rat)+2)*p 0
    rw [he]; exact h0
  | succ n ih =>
    have h := Rat.mul_le_mul_of_nonneg_left ih hQ
    have hh := hrec n
    have hn := hp n
    have hc : ((n+1 : Nat):Rat)=(n:Rat)+1 := by grind
    change v (n+1) ≤ 4*(((n+1:Nat):Rat)+1)*(((n+1:Nat):Rat)+2)*p (n+1)
    have he : Q*(4*((n:Rat)+1)*((n:Rat)+2)*p n)=4*((n:Rat)+1)*((n:Rat)+2)*(Q*p n) := by grind
    rw [he, ← hn] at h
    have hm := Rat.le_trans hh (Rat.add_le_add_left.mpr h)
    rw [hc]
    have he2 : 8*((n:Rat)+2)*p (n+1)+4*((n:Rat)+1)*((n:Rat)+2)*p (n+1)=4*((n:Rat)+1+1)*((n:Rat)+1+2)*p (n+1) := by grind
    rw [he2] at hm
    exact hm

theorem tailTelescoping (n : Rat) :
    2*(n*n+3*n+4)-(n*n+5*n+8)=n*(n+1) := by grind

theorem tailConstant : (16:Rat)*(14*14+5*14+8)/16384=137/512 := by grind

theorem strictMargin (Q e g : Rat) (hQ : 0 < Q)
    (he : e ≤ (137/512)*Q) (hg : Q/2 < g) : (119/512)*Q < g-e := by grind

#print axioms derivativeBudget
#print axioms derivativeInduction
#print axioms tailTelescoping
#print axioms tailConstant
#print axioms strictMargin
end SpectralThreshold61
