import Std.Tactic

namespace DominantExponent17

def rowBound (h L : Nat) := (2*h+3)^L
def gate (h L : Nat) : Bool :=
  16*rowBound h L ≤ 2^(h/2-1) &&
  9*(2*L*(h+1)-3)*(rowBound h L)^2 ≤ 2^(h-2)

-- A finite geometric comparison that avoids real logarithms.
theorem pow_growth_aux (a d l : Nat) (h : d*l ≤ a) :
    (a+d)^l * (a-d*l) ≤ a^(l+1) := by
  induction l with
  | zero => simp
  | succ l ih =>
    have he : d*(l+1) = d*l+d := Nat.mul_succ ..
    have hl : d*l ≤ a := by omega
    have hb : a-d*(l+1)+d = a-d*l := by omega
    have hba : a-d*(l+1) ≤ a := Nat.sub_le ..
    have hm : (a+d)*(a-d*(l+1)) ≤ a*(a-d*l) := by
      have hmd : d*(a-d*(l+1)) ≤ a*d := by
        rw [Nat.mul_comm a d]
        exact Nat.mul_le_mul_left d hba
      calc
        (a+d)*(a-d*(l+1)) = a*(a-d*(l+1))+d*(a-d*(l+1)) := Nat.add_mul ..
        _ ≤ a*(a-d*(l+1))+a*d := Nat.add_le_add_left hmd _
        _ = a*((a-d*(l+1))+d) := (Nat.mul_add ..).symm
        _ = a*(a-d*l) := by rw [hb]
    calc
      (a+d)^(l+1)*(a-d*(l+1)) = (a+d)^l*((a+d)*(a-d*(l+1))) := by simp [Nat.pow_succ, Nat.mul_assoc]
      _ ≤ (a+d)^l*(a*(a-d*l)) := Nat.mul_le_mul_left _ hm
      _ = ((a+d)^l*(a-d*l))*a := by ac_rfl
      _ ≤ a^(l+1)*a := Nat.mul_le_mul_right _ (ih hl)
      _ = a^(l+1+1) := (Nat.pow_succ ..).symm

theorem ratio_four_thirds (a L : Nat) (ha : 0 < a) (h : 16*L ≤ a) :
    3*(a+4)^L ≤ 4*a^L := by
  have h0 : 4*L ≤ a := by omega
  have h1 : 3*a ≤ 4*(a-4*L) := by omega
  have hx := pow_growth_aux a 4 L h0
  apply Nat.le_of_mul_le_mul_right (c := a) _ ha
  calc
    3*(a+4)^L*a = (a+4)^L*(3*a) := by ac_rfl
    _ ≤ (a+4)^L*(4*(a-4*L)) := Nat.mul_le_mul_left _ h1
    _ = 4*((a+4)^L*(a-4*L)) := by ac_rfl
    _ ≤ 4*a^(L+1) := Nat.mul_le_mul_left _ hx
    _ = 4*a^L*a := by rw [Nat.pow_succ, Nat.mul_assoc]

theorem row_ratio (h L : Nat) (hh : 8*L ≤ h) :
    3*rowBound (h+2) L ≤ 4*rowBound h L := by
  unfold rowBound
  have he : 2*(h+2)+3 = (2*h+3)+4 := by omega
  rw [he]
  exact ratio_four_thirds (2*h+3) L (by omega) (by omega)

theorem ratio_eight_sevenths (a L : Nat) (ha : 0 < a) (h : 16*L ≤ a) :
    7*(a+2)^L ≤ 8*a^L := by
  have h0 : 2*L ≤ a := by omega
  have h1 : 7*a ≤ 8*(a-2*L) := by omega
  have hx := pow_growth_aux a 2 L h0
  apply Nat.le_of_mul_le_mul_right (c := a) _ ha
  calc
    7*(a+2)^L*a = (a+2)^L*(7*a) := by ac_rfl
    _ ≤ (a+2)^L*(8*(a-2*L)) := Nat.mul_le_mul_left _ h1
    _ = 8*((a+2)^L*(a-2*L)) := by ac_rfl
    _ ≤ 8*a^(L+1) := Nat.mul_le_mul_left _ hx
    _ = 8*a^L*a := by rw [Nat.pow_succ, Nat.mul_assoc]

theorem row_ratio_one (h L : Nat) (hh : 8*L ≤ h) :
    7*rowBound (h+1) L ≤ 8*rowBound h L := by
  unfold rowBound
  have he : 2*(h+1)+3 = (2*h+3)+2 := by omega
  rw [he]
  exact ratio_eight_sevenths (2*h+3) L (by omega) (by omega)

-- Linear prefactor in the early cutoff grows by at most 5/4 per two steps.
theorem linear_ratio (h L : Nat) (hL : 1 ≤ L) (hh : 10 ≤ h) :
    4*(2*L*(h+3)-3) ≤ 5*(2*L*(h+1)-3) := by
  have h1 : 20*L ≤ (2*L)*h := by
    calc
      20*L = (2*L)*10 := by omega
      _ ≤ (2*L)*h := Nat.mul_le_mul_left (2*L) hh
  have h2 : (2*L)*(h+3) = (2*L)*h+6*L := by
    rw [Nat.mul_add]
    omega
  have h3 : (2*L)*(h+1) = (2*L)*h+2*L := by rw [Nat.mul_add, Nat.mul_one]
  rw [h2,h3]
  have h4 : 16*L ≤ (2*L)*h+2*L-3 := by omega
  have h5 : (2*L)*h+6*L-3 = ((2*L)*h+2*L-3)+4*L := by omega
  rw [h5]
  omega

theorem linear_ratio_one (h L : Nat) (hL : 1 ≤ L) (hh : 10 ≤ h) :
    8*(2*L*(h+2)-3) ≤ 9*(2*L*(h+1)-3) := by
  have h1 : 20*L ≤ (2*L)*h := by
    calc
      20*L = (2*L)*10 := by omega
      _ ≤ (2*L)*h := Nat.mul_le_mul_left (2*L) hh
  have h2 : (2*L)*(h+2) = (2*L)*h+4*L := by rw [Nat.mul_add]; omega
  have h3 : (2*L)*(h+1) = (2*L)*h+2*L := by rw [Nat.mul_add, Nat.mul_one]
  rw [h2,h3]
  have h4 : 16*L ≤ (2*L)*h+2*L-3 := by omega
  have h5 : (2*L)*h+4*L-3 = ((2*L)*h+2*L-3)+2*L := by omega
  rw [h5]
  omega

theorem ratio_early_one_margin : 9*8*8 < 2*8*7*7 := by decide

theorem ratio_early_margin : 5*4*4 < 4*3*3*4 := by decide

theorem mass_margin (R B D : Nat) (_hD : 0 < D) (hB : 4*B ≤ D) (k : Nat) (hk : 3*R ≤ k) :
    21*(R*D+2*(k+1)*B) ≤ 20*(k+1)*D ∧
    4*(R*D+(k+1)*B) ≤ 3*(k+1)*D := by
  have h2 : 4*((k+1)*B) ≤ (k+1)*D := by
    rw [← Nat.mul_assoc, Nat.mul_comm 4 (k+1), Nat.mul_assoc]
    exact Nat.mul_le_mul_left (k+1) hB
  have h3 : 3*(R*D) ≤ (k+1)*D := by
    rw [← Nat.mul_assoc]
    exact Nat.mul_le_mul_right D (show 3*R ≤ k+1 by omega)
  rw [Nat.mul_assoc 2 (k+1) B, Nat.mul_assoc 20 (k+1) D, Nat.mul_assoc 3 (k+1) D]
  omega

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
set_option exponentiation.threshold 5000 in
theorem cutoff_table : ([(1,22),(2,38),(3,56),(4,72),(6,110),(8,148),(9,170),(12,232),(16,318),(24,500),(32,690),(48,1088),(64,1502),(100,2480),(128,3270)] : List (Nat × Nat)).all (fun (L,h) => h%2==0 && 8*L≤h && gate h L) = true := by decide

#print axioms pow_growth_aux
#print axioms ratio_four_thirds
#print axioms row_ratio
#print axioms ratio_eight_sevenths
#print axioms row_ratio_one
#print axioms linear_ratio
#print axioms linear_ratio_one
#print axioms ratio_early_one_margin
#print axioms ratio_early_margin
#print axioms mass_margin
#print axioms cutoff_table
end DominantExponent17
