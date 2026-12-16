import Std
import Std.Tactic

namespace PeriodicPathAgent46

def CenterSpec (x : Int → Int) (p r i : Int) : Prop :=
  x (i+1) ≤ x (p+1)+r ∧ x (p+1)+r < x (i+2)

def RightSpec (x : Int → Int) (i r j : Int) : Prop :=
  x j ≤ x i+r ∧ x i+r < x (j+1)

-- A full period added to the radius shifts the center by one period.
theorem centerLift {x : Int → Int} {m P p r i : Int}
    (hp : ∀ v, x (v+m)=x v+P) (h : CenterSpec x p r i) :
    CenterSpec x p (r+P) (i+m) := by
  unfold CenterSpec at *
  rw [show i+m+1=(i+1)+m by omega, hp,
      show i+m+2=(i+2)+m by omega, hp]
  omega

-- The right endpoint then shifts by two periods.
theorem rightLift {x : Int → Int} {m P i r j : Int}
    (hp : ∀ v, x (v+m)=x v+P) (h : RightSpec x i r j) :
    RightSpec x (i+m) (r+P) (j+2*m) := by
  unfold RightSpec at *
  rw [show j+2*m=(j+m)+m by omega, hp, hp,
      hp, show j+m+m+1=((j+1)+m)+m by omega, hp, hp]
  omega

def QSpec (x : Int → Int) (r i q : Int) : Prop :=
  x (q-1) ≤ x i+r ∧ x i+r < x q

theorem weakMono {x : Int → Int} (hs : ∀ a b, a < b → x a < x b)
    {a b : Int} (h : a ≤ b) : x a ≤ x b := by
  by_cases he : a=b
  · simp [he]
  · exact Int.le_of_lt (hs a b (by omega))

-- Q is the first cut strictly above x_i+r.
theorem qThreshold {x : Int → Int} (hs : ∀ a b, a < b → x a < x b)
    {r i q j : Int} (h : QSpec x r i q) :
    j ≤ q ↔ x (j-1) ≤ x i+r := by
  constructor
  · intro hj
    have := weakMono hs (show j-1 ≤ q-1 by omega)
    exact Int.le_trans this h.1
  · intro hj
    by_cases hgood : j ≤ q
    · exact hgood
    · have := weakMono hs (show q ≤ j-1 by omega)
      have := h.2
      omega

-- Complementary integer radii turn Q into its threshold adjoint.
theorem qAdjoint {x : Int → Int} (hs : ∀ a b, a < b → x a < x b)
    {r s P m i j qr qs : Int}
    (hp : ∀ v, x (v+m)=x v+P) (hc : r+s=P-1)
    (hr : QSpec x r i qr) (ht : QSpec x s (j-1) qs) :
    j ≤ qr ↔ qs-m ≤ i := by
  rw [qThreshold hs hr]
  have he : x qs = x (qs-m)+P := by
    have h := hp (qs-m)
    rw [show qs-m+m=qs by omega] at h
    exact h
  have he' : x (qs-1) = x (qs-m-1)+P := by
    have h := hp (qs-m-1)
    rw [show qs-m-1+m=qs-1 by omega] at h
    exact h
  have hlow : x (qs-m-1) < x (j-1)-r := by
    have := ht.1
    omega
  have hhigh : x (j-1)-r ≤ x (qs-m) := by
    have := ht.2
    omega
  constructor
  · intro h
    by_cases hgood : qs-m ≤ i
    · exact hgood
    · have := weakMono hs (show i ≤ qs-m-1 by omega)
      omega
  · intro h
    have := weakMono hs h
    omega

-- Applying the threshold adjunction twice gives the exact inverse formula
-- for F_r(p)=Q_r(Q_r(p+1)-2).
theorem complementThreshold {Q R : Int → Int} {m p y : Int}
    (ha : ∀ i j, j ≤ Q i ↔ R (j-1)-m ≤ i)
    (hp : ∀ v, R (v-m)=R v-m) :
    y ≤ Q (Q (p+1)-2) ↔ R (R (y-1)+1)-2*m-1 ≤ p := by
  rw [ha]
  have h₁ : R (y-1)-m ≤ Q (p+1)-2 ↔
      R (y-1)-m+2 ≤ Q (p+1) := by omega
  rw [h₁, ha]
  rw [show R (y-1)-m+2-1=(R (y-1)+1)-m by omega, hp]
  omega

-- If rho_a is represented with denominator den, one of the two
-- complementary gains beats its rotation mean by at least 1/2.
theorem exceptionalGap (num den : Int) :
    den ≤ 2*(3*den-num) ∨ den ≤ 2*(num-2*den) := by omega

-- The exceptional returns and all connectors fit the q radius-zero slots.
theorem zeroBudget {q m P E : Nat} (hE : E*m ≤ q/2)
    (hC : P*m ≤ q/2) : E*(m-1)+P*(m-1) ≤ q := by
  have hm : m-1 ≤ m := Nat.sub_le m 1
  have h₁ := Nat.mul_le_mul_left E hm
  have h₂ := Nat.mul_le_mul_left P hm
  omega

-- In doubled units, the exceptional edge improvement pays every rounding
-- loss and leaves the stated m^2 P surplus.
theorem surplus {base E loss X : Nat}
    (hE : 6*X ≤ E) (hL : loss ≤ 2*X) :
    2*(base+X) ≤ 2*base+E-2*loss := by omega

-- Exact quotient count and leading coefficient arithmetic, in ring form.
theorem liftArithmetic (m P q t L : Nat)
    (hL : 2*L+P*q = P*q*q+2*q*t) :
    2*m*L+m*P*q = m*(P*q*q+2*q*t) := by
  calc
    2*m*L+m*P*q = m*(2*L+P*q) := by
      simp [Nat.mul_add, Nat.mul_left_comm, Nat.mul_comm]
    _ = _ := by rw [hL]

-- The period rounding error in mass is at most one period.
theorem massRounding {m P n a b : Nat}
    (hn : n=m*a+b) (hb : b<m) : P*n ≤ m*(P*a+P) := by
  rw [hn, Nat.mul_add, Nat.mul_add]
  have h := Nat.mul_le_mul_left P (Nat.le_of_lt hb)
  have he : P*(m*a)=m*(P*a) := by ac_rfl
  have he' : P*m=m*P := Nat.mul_comm _ _
  rw [he, ← he']
  omega

#print axioms centerLift
#print axioms rightLift
#print axioms qThreshold
#print axioms qAdjoint
#print axioms complementThreshold
#print axioms exceptionalGap
#print axioms zeroBudget
#print axioms surplus
#print axioms liftArithmetic
#print axioms massRounding
end PeriodicPathAgent46
