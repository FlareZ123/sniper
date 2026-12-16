import Std

namespace TwoLucky19

/-- Integer step-two rising factorial, including a=-1 for telescoping. -/
def R (a : Int) : Nat → Int
  | 0 => 1
  | u+1 => a * R (a+2) u

theorem R_snoc (a : Int) (u : Nat) : R a (u+1) = R a u * (a+2*(u:Int)) := by
  induction u generalizing a with
  | zero => simp [R]
  | succ u ih =>
    change a * R (a+2) (u+1) = (a * R (a+2) u) * (a+2*((u+1 : Nat):Int))
    rw [ih (a+2), Int.natCast_succ]
    have he : a+2+2*(u:Int)=a+2*((u:Int)+1) := by omega
    rw [he, Int.mul_assoc]

theorem R_difference (a : Int) (u : Nat) :
    R a (u+1) - R (a-2) (u+1) = (2*((u:Int)+1))*R a u := by
  rw [R_snoc, R]
  have he : a-2+2=a := by omega
  rw [he]
  rw [Int.mul_comm (R a u), ← Int.sub_mul]
  congr 1 <;> omega

def sumR : Nat → Nat → Int
  | 0,_ => 0
  | m+1,u => sumR m u + R (m+1 : Nat) u

theorem sumR_telescopes (m u : Nat) :
    (2*((u:Int)+1))*sumR m u =
      R (m:Int) (u+1) + R ((m:Int)-1) (u+1) - R 0 (u+1) - R (-1) (u+1) := by
  induction m with
  | zero => simp only [sumR, Int.natCast_zero, Int.mul_zero, Int.zero_sub]; omega
  | succ m ih =>
    change (2*((u:Int)+1))*(sumR m u + R ((m+1 : Nat):Int) u) = _
    rw [Int.mul_add, Int.natCast_succ]
    rw [ih, ← R_difference ((m:Int)+1) u]
    have h1 : (m:Int)+1-2=(m:Int)-1 := by omega
    have h2 : (m:Int)+1-1=(m:Int) := by omega
    rw [h1,h2]
    omega

theorem R_nonneg (a : Int) (u : Nat) (ha : 0≤a) : 0≤R a u := by
  induction u generalizing a with
  | zero => simp [R]
  | succ u ih => exact Int.mul_nonneg ha (ih (a+2) (by omega))

theorem R_mono (a b : Int) (u : Nat) (ha : 0≤a) (hab : a≤b) : R a u≤R b u := by
  induction u generalizing a b with
  | zero => simp [R]
  | succ u ih =>
    simp only [R]
    have hc : R (a+2) u ≤ R (b+2) u := ih (a+2) (b+2) (by omega) (by omega)
    exact Int.mul_le_mul hab hc (R_nonneg _ _ (by omega)) (by omega)

theorem sumR_closed (m u : Nat) :
    (2*((u:Int)+1))*sumR m u =
      (m:Int)*R ((m:Int)+2) u + ((m:Int)-1)*R ((m:Int)+1) u + R 1 u := by
  rw [sumR_telescopes]
  simp only [R]
  have h : (m:Int)-1+2=(m:Int)+1 := by omega
  rw [h, show (-1:Int)+2=1 by decide]
  omega

theorem sumR_upper (m u : Nat) (hm : 1≤m) :
    ((u:Int)+1)*sumR m u ≤ (m:Int)*R ((m:Int)+2) u := by
  have h := sumR_closed m u
  have h1 : R ((m:Int)+1) u ≤ R ((m:Int)+2) u := R_mono _ _ _ (by omega) (by omega)
  have h2 : R 1 u ≤ R ((m:Int)+2) u := R_mono _ _ _ (by omega) (by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left h1 (show 0≤(m:Int)-1 by omega)
  have h4 : ((m:Int)-1)*R ((m:Int)+2) u + R ((m:Int)+2) u = (m:Int)*R ((m:Int)+2) u := by
    calc
      _ = ((m:Int)-1)*R ((m:Int)+2) u + 1*R ((m:Int)+2) u := by simp
      _ = (((m:Int)-1)+1)*R ((m:Int)+2) u := by rw [Int.add_mul]
      _ = _ := by congr 1 <;> omega
  rw [Int.mul_assoc] at h
  omega

/-- The factor (a+1+2j)/(a+j) decreases as the base a increases. -/
theorem ratio_decreases (a b j : Int) (hab : a≤b) (hj : 0≤j) :
    (b+1+2*j)*(a+j) ≤ (a+1+2*j)*(b+j) := by
  have h := Int.mul_nonneg (show 0≤b-a by omega) (show 0≤j+1 by omega)
  simp only [Int.sub_mul, Int.mul_add, Int.add_mul, Int.one_mul, Int.mul_one] at h ⊢
  rw [Int.mul_comm b a, Int.mul_assoc 2 j a, Int.mul_assoc 2 j b, Int.mul_comm j a, Int.mul_comm j b]
  omega

/-- Cross-multiplied monotone likelihood ratio: rho(b+1)/rho(b)=(2b+1)/(2b+2). -/
theorem likelihood_factor (b : Nat) : (2*b+1)*(2*b) ≤ 4*b*(b+1) := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one, Nat.mul_assoc]
  have h : 2*(b*(2*b))=4*(b*b) := by
    rw [Nat.mul_left_comm b 2 b, ← Nat.mul_assoc 2 2 (b*b)]
  rw [h]
  omega

/-- Excursion balance and the exact first-return length. -/
theorem excursion_balance (u d s h : Nat) (hs : s=u+d) (hh : h+d=1+u) :
    (h=0 → s=2*u+1) ∧ (0<h → d≤u ∧ 2*d≤s ∧ s≤2*u) := by omega

/-- The ratio of the two tail cases is a product of Wallis factors <=1. -/
def wallisNumer : Nat → Nat → Nat
  | _,0 => 1
  | a,k+1 => (2*a+1)*wallisNumer (a+1) k

def wallisDenom : Nat → Nat → Nat
  | _,0 => 1
  | a,k+1 => (2*a+2)*wallisDenom (a+1) k

theorem wallis_bound (a k : Nat) : wallisNumer a k ≤ wallisDenom a k := by
  induction k generalizing a with
  | zero => simp [wallisNumer,wallisDenom]
  | succ k ih =>
    simp only [wallisNumer,wallisDenom]
    exact Nat.mul_le_mul (by omega) (ih (a+1))

#print axioms R_snoc
#print axioms R_difference
#print axioms sumR_telescopes
#print axioms R_nonneg
#print axioms R_mono
#print axioms sumR_closed
#print axioms sumR_upper
#print axioms ratio_decreases
#print axioms likelihood_factor
#print axioms excursion_balance
#print axioms wallis_bound

end TwoLucky19
