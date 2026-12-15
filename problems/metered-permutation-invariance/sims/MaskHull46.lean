import Std
set_option autoImplicit false
set_option warningAsError true
namespace MaskHull46

theorem affineLower (A B r h C : Int) (hr : 0 ≤ r) (rh : r ≤ h)
    (h0 : C ≤ A) (hh : C ≤ A+h*B) : C ≤ A+r*B := by
  by_cases hb : 0 ≤ B
  · have hm := Int.mul_nonneg hr hb
    omega
  · have hb' : B ≤ 0 := by omega
    have hm := Int.mul_le_mul_of_nonpos_right rh hb'
    omega

theorem affineUpper (A B r h C : Int) (hr : 0 ≤ r) (rh : r ≤ h)
    (h0 : A ≤ C) (hh : A+h*B ≤ C) : A+r*B ≤ C := by
  by_cases hb : 0 ≤ B
  · have hm := Int.mul_le_mul_of_nonneg_right rh hb
    omega
  · have hb' : B ≤ 0 := by omega
    have hm := Int.mul_le_mul_of_nonpos_right hr hb'
    simp at hm
    omega

theorem weightedRoundLower (A B d D a b u v : Nat)
    (ha : a*d ≤ A*D) (hb : b*d ≤ B*D) :
    (a*u+b*v)*d ≤ (A*u+B*v)*D := by
  calc
    (a*u+b*v)*d = (a*d)*u+(b*d)*v := by rw [Nat.add_mul]; ac_rfl
    _ ≤ (A*D)*u+(B*D)*v := Nat.add_le_add (Nat.mul_le_mul_right u ha) (Nat.mul_le_mul_right v hb)
    _ = (A*u+B*v)*D := by rw [Nat.add_mul]; ac_rfl

theorem weightedRoundUpper (A B d D a b u v : Nat)
    (ha : A*D ≤ a*d) (hb : B*D ≤ b*d) :
    (A*u+B*v)*D ≤ (a*u+b*v)*d := by
  exact weightedRoundLower a b D d A B u v ha hb

theorem roundedRateLower (A B d D a b u v w p q : Nat)
    (hD : 0 < D) (ha : a*d ≤ A*D) (hb : b*d ≤ B*D)
    (hr : p*D*w ≤ q*(a*u+b*v)) : p*d*w ≤ q*(A*u+B*v) := by
  apply Nat.le_of_mul_le_mul_right (c := D) _ hD
  calc
    (p*d*w)*D = (p*D*w)*d := by ac_rfl
    _ ≤ (q*(a*u+b*v))*d := Nat.mul_le_mul_right d hr
    _ = q*((a*u+b*v)*d) := by ac_rfl
    _ ≤ q*((A*u+B*v)*D) := Nat.mul_le_mul_left q (weightedRoundLower A B d D a b u v ha hb)
    _ = (q*(A*u+B*v))*D := by ac_rfl

theorem roundedRateUpper (A B d D a b u v w p q : Nat)
    (hD : 0 < D) (ha : A*D ≤ a*d) (hb : B*D ≤ b*d)
    (hr : q*(a*u+b*v) ≤ p*D*w) : q*(A*u+B*v) ≤ p*d*w := by
  apply Nat.le_of_mul_le_mul_right (c := D) _ hD
  calc
    (q*(A*u+B*v))*D = q*((A*u+B*v)*D) := by ac_rfl
    _ ≤ q*((a*u+b*v)*d) := Nat.mul_le_mul_left q (weightedRoundUpper A B d D a b u v ha hb)
    _ = (q*(a*u+b*v))*d := by ac_rfl
    _ ≤ (p*D*w)*d := Nat.mul_le_mul_right d hr
    _ = (p*d*w)*D := by ac_rfl

theorem dominated (a b c d u v : Nat) (ha : a ≤ c) (hb : b ≤ d) :
    a*u+b*v ≤ c*u+d*v :=
  Nat.add_le_add (Nat.mul_le_mul_right u ha) (Nat.mul_le_mul_right v hb)

variable {S : Type}
def rowsum (xs : List S) (f : S → Nat) : Nat := (xs.map f).sum

theorem rowsumMono (xs : List S) (f g : S → Nat) (h : ∀ x, f x ≤ g x) :
    rowsum xs f ≤ rowsum xs g := by
  induction xs with
  | nil => simp [rowsum]
  | cons x xs ih => exact Nat.add_le_add (h x) ih

theorem rowsumScale (xs : List S) (f : S → Nat) (c : Nat) :
    rowsum xs (fun x => c*f x) = c*rowsum xs f := by
  induction xs with
  | nil => simp [rowsum]
  | cons x xs ih => simp only [rowsum, List.map_cons, List.sum_cons] at ih ⊢; rw [ih, Nat.mul_add]

def T (R : S → List S) (f : S → Nat) (x : S) : Nat := rowsum (R x) f

def iter (R : S → List S) (f : S → Nat) : Nat → S → Nat
  | 0 => f
  | k+1 => T R (iter R f k)

theorem rateIterLower (R : S → List S) (f : S → Nat) (a b : Nat)
    (h : ∀ x, a*f x ≤ b*T R f x) : ∀ k x, a^k*f x ≤ b^k*iter R f k x := by
  intro k
  induction k with
  | zero => intro x; simp [iter]
  | succ k ih =>
    intro x
    calc
      a^(k+1)*f x = a^k*(a*f x) := by rw [Nat.pow_succ]; ac_rfl
      _ ≤ a^k*(b*T R f x) := Nat.mul_le_mul_left _ (h x)
      _ = b*rowsum (R x) (fun y => a^k*f y) := by rw [rowsumScale]; unfold T; ac_rfl
      _ ≤ b*rowsum (R x) (fun y => b^k*iter R f k y) := Nat.mul_le_mul_left _ (rowsumMono _ _ _ ih)
      _ = b^(k+1)*iter R f (k+1) x := by rw [rowsumScale, Nat.pow_succ]; change _ = _; simp only [iter, T]; ac_rfl

theorem rateIterUpper (R : S → List S) (f : S → Nat) (a b : Nat)
    (h : ∀ x, b*T R f x ≤ a*f x) : ∀ k x, b^k*iter R f k x ≤ a^k*f x := by
  intro k
  induction k with
  | zero => intro x; simp [iter]
  | succ k ih =>
    intro x
    calc
      b^(k+1)*iter R f (k+1) x = b*rowsum (R x) (fun y => b^k*iter R f k y) := by rw [rowsumScale, Nat.pow_succ]; change _ = _; simp only [iter, T]; ac_rfl
      _ ≤ b*rowsum (R x) (fun y => a^k*f y) := Nat.mul_le_mul_left _ (rowsumMono _ _ _ ih)
      _ = a^k*(b*T R f x) := by rw [rowsumScale]; unfold T; ac_rfl
      _ ≤ a^k*(a*f x) := Nat.mul_le_mul_left _ (h x)
      _ = a^(k+1)*f x := by rw [Nat.pow_succ]; ac_rfl

theorem prefixWeightBounds (xs : List S) (f w : S → Nat) (lo hi : Nat)
    (hlo : ∀ x, lo ≤ w x) (hhi : ∀ x, w x ≤ hi) :
    lo*rowsum xs f ≤ rowsum xs (fun x => w x*f x) ∧
    rowsum xs (fun x => w x*f x) ≤ hi*rowsum xs f := by
  constructor
  · rw [← rowsumScale]; exact rowsumMono _ _ _ (fun x => Nat.mul_le_mul_right _ (hlo x))
  · rw [← rowsumScale]; exact rowsumMono _ _ _ (fun x => Nat.mul_le_mul_right _ (hhi x))

#print axioms affineLower
#print axioms affineUpper
#print axioms weightedRoundLower
#print axioms weightedRoundUpper
#print axioms roundedRateLower
#print axioms roundedRateUpper
#print axioms dominated
#print axioms rowsumMono
#print axioms rowsumScale
#print axioms rateIterLower
#print axioms rateIterUpper
#print axioms prefixWeightBounds
end MaskHull46
