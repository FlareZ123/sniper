import Std.Tactic

set_option maxRecDepth 8192
set_option maxHeartbeats 0
-- The discriminant of the scalar quadratic after multiplying by p-1.
def disc (p m a : Int) : Int :=
  (p-1)^2*((p+2*a)*m-4*a)^2-8*p*(p-1)*a*(a-1)*(m-1)*(m-2)

theorem seventeen_period81 : (17:Nat)^18 % 81 = 1 := by decide
theorem seventeen_period307 : (17:Nat)^3 % 307 = 1 := by decide

theorem seventeen_D3 : ∀ a : Fin 2, ∀ e : Fin 18, ∀ v : Fin 81,
    disc 17 (3*17^(e.val)) (8+a.val) % 81 ≠ (v.val : Int)^2 % 81 := by decide

theorem seventeen_D9 : ∀ a : Fin 2, ∀ e : Fin 3, ∀ v : Fin 307,
    disc 17 (9*17^(e.val)) (8+a.val) % 307 ≠ (v.val : Int)^2 % 307 := by decide

theorem mod3_exponent : ∀ v : Fin 3, (2*v.val*v.val+2)%3 ≠ 0 := by decide

theorem seventeen_squared_digit : ∀ a : Fin 16,
    (a.val+1)*(16-a.val)%9=0 → a.val+1=8 ∨ a.val+1=9 := by decide

theorem general_first_short (p m : Nat) (hp : 5 ≤ p) (hm : 200*p ≤ m) :
    38016*p^2 < m^2 := by
  have h := Nat.pow_le_pow_left hm 2
  have pp : 0 < p^2 := Nat.pow_pos (by omega)
  simp [Nat.mul_pow] at h
  omega

theorem nineteen_digit_margin (m : Nat) (hm : 553 ≤ m) :
    (36*361)^2 < m^3 ∧ (720*361)^2 < m^5 ∧ (1152*361)^2 < m^5 := by
  have h3 := Nat.pow_le_pow_left hm 3
  have h5 := Nat.pow_le_pow_left hm 5
  omega

-- For rank two, m=D*p and 2*s=a-1+w*p. The scalar equality
-- becomes A*a^2+B*a+C=0 after multiplying by 2/p.
def A (D p : Int) := (2*D^2-2*D+1)*p-4*D+3
def B (D p w : Int) := -2*D^2*p-2*D*p^2*w-D*p^2+2*D*p*w+3*D*p+4*D+2*p^2*w+2*p*w-2*p-4*w-2
def C (D p w : Int) := (p-1)*(p*w-1)*(-D*p+p*w-1)
def Q (D p w a : Int) := A D p*a^2+B D p w*a+C D p w

theorem rankTwoClearing (D p w a : Int) :
    p*Q D p w a = 2*a*(a-1)*(D*p-1)*(D*p-2)
      -(p-1)*(a-1+w*p)*(p*(D*p-(a-1+w*p))+2*a*(D*p-2)) := by
  unfold Q A B C
  grind

theorem rankTwoW0 (D p a : Int) :
    Q D p 0 a = (a-1)*(A D p*a-(p-1)*(D*p+1)) := by
  unfold Q A B C
  grind

theorem rankTwoLast (D p : Int) :
    Q D p (D-1) (p-1) = -(p-1)*D*(2*D*p-4) := by
  unfold Q A B C
  grind

theorem rankTwoD3disc (p : Int) :
    (B 3 p 1)^2-4*A 3 p*C 3 p 1 = p*(153*p^3-186*p^2+33*p+16) := by
  unfold A B C
  grind

theorem w0Lower (D p : Int) :
    (4*D-3)*(p-1)*(D*p+1)-(p+1)*A D p = p*(D-1)*(2*D*p-6*D+p+7) := by
  unfold A
  grind

theorem w0Middle (D p : Int) :
    (4*D-3)*(p-1)*(D*p+1)-(2*p+1)*A D p = p*(D-2)*(p-6*D+5) := by
  unfold A
  grind

theorem w0Upper (D p : Int) :
    (4*D-3)*(p-1)*(D*p+1)-(3*p+1)*A D p =
      -p*(2*D^2*p+6*D^2-3*D*p-21*D+3*p+13) := by
  unfold A
  grind

#print axioms seventeen_period81
#print axioms seventeen_period307
#print axioms seventeen_D3
#print axioms seventeen_D9
#print axioms mod3_exponent
#print axioms seventeen_squared_digit
#print axioms general_first_short
#print axioms nineteen_digit_margin
#print axioms rankTwoClearing
#print axioms rankTwoW0
#print axioms rankTwoLast
#print axioms rankTwoD3disc
#print axioms w0Lower
#print axioms w0Middle
#print axioms w0Upper
