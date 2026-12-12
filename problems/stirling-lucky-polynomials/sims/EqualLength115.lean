import Std

namespace EqualLength115

-- The start multiplicities are uniquely determined by the common-length cover.
theorem starts_unique (D : Nat) (hD : 0 < D) (a b : Nat → Nat)
    (h : ∀ k, a k + (if D ≤ k then b (k-D) else 0) =
      b k + (if D ≤ k then a (k-D) else 0)) : a = b := by
  funext k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    have he := h k
    by_cases hk : D ≤ k
    · have hlt : k-D < k := by omega
      simp [hk,ih (k-D) hlt] at he
      exact he
    · simpa [hk] using he

theorem forced_order (s v D : Nat) (hsv : s < v) (hv : v ≤ s+D) :
    v ≤ s+D ∧ s+D < v+D := by omega

-- A component with r paired tiles and u non-minimum single-even tiles has
-- span at least 2r+uD and hence enough small labels in either parity.
theorem small_supply (t d span r u delta : Nat) (hd : 1 ≤ d)
    (hdelta : delta ≤ 1) (hspan : 2*r+u*(2*d) ≤ span)
    (hlen : 2*t=2*d+span+2) :
    d+(1-delta) ≤ t-(r+u+delta) := by
  have hu : u ≤ u*d := by exact Nat.le_mul_of_pos_right u (by omega)
  have he : u*(2*d)=2*(u*d) := by ac_rfl
  rw [he] at hspan
  omega

def rise (a : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => rise a k * (a+k+1)

def fac (k : Nat) := rise 0 k

theorem rise_pos (a k : Nat) : 0 < rise a k := by
  induction k with
  | zero => simp [rise]
  | succ k ih => exact Nat.mul_pos ih (by omega)

theorem rise_mono (a b k : Nat) (hab : a ≤ b) : rise a k ≤ rise b k := by
  induction k with
  | zero => simp [rise]
  | succ k ih => exact Nat.mul_le_mul ih (by omega)

theorem point_product (f c y i : Nat) (hy : y ≤ c) (hi : 1 ≤ i) :
    (y+i)*(f+i) ≤ i*(f*(c+1)+y+i) := by
  have h : y ≤ i*c := Nat.le_trans hy (Nat.le_mul_of_pos_left c (by omega))
  have h' := Nat.mul_le_mul_left f h
  calc
    (y+i)*(f+i) = f*y+f*i+i*y+i*i := by
      simp only [Nat.add_mul,Nat.mul_add]; ac_rfl
    _ ≤ f*(i*c)+f*i+i*y+i*i := by omega
    _ = i*(f*(c+1)+y+i) := by
      simp only [Nat.add_mul,Nat.mul_add,Nat.mul_one]; ac_rfl

theorem product_prefix (f c y j : Nat) (hy : y ≤ c) :
    rise y j * rise f j ≤ fac j * rise (f*(c+1)+y) j := by
  induction j with
  | zero => simp [rise,fac]
  | succ j ih =>
    simp only [fac,rise] at ih ⊢
    calc
      (rise y j * (y+j+1)) * (rise f j * (f+j+1)) =
          (rise y j * rise f j) * ((y+j+1)*(f+j+1)) := by ac_rfl
      _ ≤ (rise 0 j * rise (f*(c+1)+y) j) * ((j+1)*(f*(c+1)+y+(j+1))) := by
        apply Nat.mul_le_mul ih
        simpa [Nat.add_assoc] using point_product f c y (j+1) hy (by omega)
      _ = (rise 0 j * (0+j+1)) * (rise (f*(c+1)+y) j * (f*(c+1)+y+j+1)) := by
        simp only [Nat.zero_add,Nat.add_assoc]; ac_rfl

theorem product_extended (f c y j m s : Nat) (hy : y ≤ c) (hjm : j ≤ m)
    (hs : f*(c+1)+y ≤ s) : rise y j * rise f m ≤ fac j * rise s m := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hjm
  induction k with
  | zero =>
    simp only [Nat.add_zero]
    exact Nat.le_trans (product_prefix f c y j hy)
      (Nat.mul_le_mul_left (fac j) (rise_mono _ _ _ hs))
  | succ k ih =>
    simp only [Nat.add_succ,rise]
    have hfs : f ≤ s := by
      have := Nat.le_mul_of_pos_right f (show 0<c+1 by omega)
      omega
    calc
      rise y j * (rise f (j+k) * (f+(j+k)+1)) =
          (rise y j * rise f (j+k)) * (f+(j+k)+1) := by ac_rfl
      _ ≤ (fac j * rise s (j+k)) * (s+(j+k)+1) :=
        Nat.mul_le_mul (ih (by omega)) (by omega)
      _ = fac j * (rise s (j+k) * (s+(j+k)+1)) := by ac_rfl

-- q is binomial(c,j), using q*j! = rise(c-j,j).  This is the entire
-- product inequality after the standard binomial identity is substituted.
theorem binomial_ratio (f c y j m s q : Nat) (hy : y ≤ c) (hjm : j ≤ m)
    (hs : f*(c+1)+y ≤ s) (hq : q*fac j = rise y j) :
    q*rise f m ≤ rise s m := by
  have H := product_extended f c y j m s hy hjm hs
  rw [← hq] at H
  have H' : fac j * (q*rise f m) ≤ fac j * rise s m := by
    simpa [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using H
  exact Nat.le_of_mul_le_mul_left H' (rise_pos 0 j)

theorem factorial_rise (a k : Nat) : fac a * rise a k = fac (a+k) := by
  induction k with
  | zero => simp [rise,fac]
  | succ k ih =>
    change fac a * (rise a k * (a+k+1)) = fac (a+k) * (0+(a+k)+1)
    rw [← ih]
    simp only [Nat.zero_add]; ac_rfl

theorem mixed_pow (x y : Nat) (hx : 1 ≤ x) (hy : 1 ≤ y) :
    2^x+2^y ≤ 2^(x+y) := by
  have ha : 2 ≤ 2^x := Nat.pow_le_pow_right (show 2 > 0 by decide) hx
  have hb : 2 ≤ 2^y := Nat.pow_le_pow_right (show 2 > 0 by decide) hy
  obtain ⟨a,ha'⟩ := Nat.exists_eq_add_of_le ha
  obtain ⟨b,hb'⟩ := Nat.exists_eq_add_of_le hb
  rw [Nat.pow_add,ha',hb']
  simp only [Nat.add_mul,Nat.mul_add]
  omega

#print axioms starts_unique
#print axioms forced_order
#print axioms small_supply
#print axioms point_product
#print axioms product_prefix
#print axioms product_extended
#print axioms binomial_ratio
#print axioms factorial_rise
#print axioms mixed_pow
end EqualLength115
