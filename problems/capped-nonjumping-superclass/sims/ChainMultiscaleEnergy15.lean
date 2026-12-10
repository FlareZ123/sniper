import Std

namespace ChainMultiscaleEnergy15

-- A long averaging window contains every shift from the preceding tier.
theorem window_contains (start S H g s : Nat)
    (hg : start+S <= g) (hu : g < start+S+H) (hs : s <= S) :
    start <= g-s ∧ g-s < start+S+H := by omega

-- Earlier tiers have negligible total mass contribution after averaging.
theorem min_sum_cap (xs : List Nat) (M : Nat) :
    (xs.map (fun x => min x M)).sum <= xs.length*M := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have h := Nat.min_le_right x M
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

theorem lower_mass_sum (xs : List Nat) (M E : Nat)
    (h : ∀ x ∈ xs, M <= x+E) :
    xs.length*M <= xs.sum+xs.length*E := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hi := ih (fun y hy => h y (by simp [hy]))
    simp only [List.length_cons,List.sum_cons,Nat.add_mul,Nat.one_mul]
    omega

theorem first_tier_excess (x : Nat) (xs : List Nat) (M E O : Nat)
    (h : ∀ y ∈ xs, M <= y+E)
    (ht : x+xs.sum <= (xs.length+1)*M+O) :
    x <= M+O+xs.length*E := by
  have hl := lower_mass_sum xs M E h
  rw [Nat.add_mul,Nat.one_mul] at ht
  omega

-- Near-block tail sum equals the first discrete moment.
def tailMassSum : List Nat -> Nat
  | [] => 0
  | x::xs => x+xs.sum+tailMassSum xs

def shiftedMoment : List Nat -> Nat -> Nat
  | [], _ => 0
  | x::xs, k => k*x+shiftedMoment xs (k+1)

theorem shift_moment (xs : List Nat) (k : Nat) :
    shiftedMoment xs (k+1)=shiftedMoment xs k+xs.sum := by
  induction xs generalizing k with
  | nil => simp [shiftedMoment]
  | cons x xs ih =>
    simp only [shiftedMoment,List.sum_cons]
    rw [ih (k+1),Nat.add_mul,Nat.one_mul]
    omega

theorem tail_moment (xs : List Nat) : tailMassSum xs=shiftedMoment xs 1 := by
  induction xs with
  | nil => simp [tailMassSum,shiftedMoment]
  | cons x xs ih =>
    simp only [tailMassSum,shiftedMoment,Nat.one_mul]
    rw [shift_moment xs 1,ih]
    omega

-- Uniform power increment bounds used in the block capacity integral.
theorem power_upper (a b d p : Nat) (h : a=b+d) :
    a^(p+1) <= b^(p+1)+(p+1)*a^p*d := by
  induction p with
  | zero => simp; omega
  | succ p ih =>
    have hb : b <= a := by omega
    have h1 := Nat.mul_le_mul_right b ih
    have h2 := Nat.mul_le_mul_right (a^p) hb
    have h3 := Nat.mul_le_mul_left ((p+1)*d) h2
    have ha : a*a^p = a^(p+1) := by rw [Nat.pow_succ,Nat.mul_comm]
    calc
      a^(p+1+1) = a^(p+1)*b+a^(p+1)*d := by
        rw [Nat.pow_succ,← Nat.mul_add,← h]
      _ <= (b^(p+1)+(p+1)*a^p*d)*b+a^(p+1)*d := Nat.add_le_add_right h1 _
      _ = b^(p+1+1)+((p+1)*d)*(b*a^p)+a^(p+1)*d := by
        rw [Nat.add_mul,← Nat.pow_succ]
        ac_rfl
      _ <= b^(p+1+1)+((p+1)*d)*(a*a^p)+a^(p+1)*d :=
        Nat.add_le_add_right (Nat.add_le_add_left h3 _) _
      _ = b^(p+1+1)+(p+1+1)*a^(p+1)*d := by
        rw [ha]
        generalize a^(p+1)=A
        generalize b^(p+1+1)=B
        grind

theorem power_lower (a b d p : Nat) (h : a=b+d) :
    b^(p+1)+(p+1)*b^p*d <= a^(p+1) := by
  induction p with
  | zero => simp; omega
  | succ p ih =>
    have hb : b <= a := by omega
    have h1 := Nat.mul_le_mul_right a ih
    have h2 := Nat.mul_le_mul_right (b^p) hb
    have h3 := Nat.mul_le_mul_left ((p+1)*d) h2
    have hbpow : b*b^p=b^(p+1) := by rw [Nat.pow_succ,Nat.mul_comm]
    calc
      b^(p+1+1)+(p+1+1)*b^(p+1)*d
          = b^(p+1)*b+b^(p+1)*d+((p+1)*d)*b^(p+1) := by
            rw [Nat.pow_succ b (p+1)]
            generalize b^(p+1)=B
            grind
      _ = b^(p+1)*a+((p+1)*d)*(b*b^p) := by
        rw [hbpow,← Nat.mul_add,← h]
      _ <= b^(p+1)*a+((p+1)*d)*(a*b^p) := Nat.add_le_add_left h3 _
      _ = (b^(p+1)+(p+1)*b^p*d)*a := by
        generalize b^(p+1)=B
        generalize b^p=P
        grind
      _ <= a^(p+1)*a := h1
      _ = a^(p+1+1) := by rw [Nat.pow_succ a (p+1)]

#print axioms window_contains
#print axioms min_sum_cap
#print axioms lower_mass_sum
#print axioms first_tier_excess
#print axioms shift_moment
#print axioms tail_moment
#print axioms power_upper
#print axioms power_lower

end ChainMultiscaleEnergy15
