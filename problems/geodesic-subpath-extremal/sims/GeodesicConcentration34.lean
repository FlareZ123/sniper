import Std
/-!
Geodesic concentration: exact arithmetic and metric-cut certificates.
The manuscript supplies the counting/graph bridges and summation.
No Mathlib, custom axioms, or native_decide.
-/
namespace GeodesicConcentration34

theorem cube_bound (a : Nat) : a^3 ≤ 3^a := by
  induction a with
  | zero => decide
  | succ a ih =>
    by_cases h : a < 3
    · have ha : a = 0 ∨ a = 1 ∨ a = 2 := by omega
      rcases ha with h | h | h <;> subst a <;> decide
    · have h₁ : 3 * (a+1) ≤ 4*a := by omega
      have h₂ := Nat.pow_le_pow_left h₁ 3
      simp only [Nat.mul_pow] at h₂
      change 27*(a+1)^3 ≤ 64*a^3 at h₂
      have h₃ : (a+1)^3 ≤ 3*a^3 := by omega
      calc
        (a+1)^3 ≤ 3*a^3 := h₃
        _ ≤ 3*3^a := Nat.mul_le_mul_left 3 ih
        _ = 3^(a+1) := by rw [Nat.pow_succ, Nat.mul_comm]

theorem fifth_bound (a : Nat) (ha : 5 ≤ a) : a^5 ≤ 5^a := by
  induction a with
  | zero => omega
  | succ a ih =>
    by_cases h : a < 5
    · have : a = 4 := by omega
      subst a
      decide
    · have h₁ : 5*(a+1) ≤ 6*a := by omega
      have h₂ := Nat.pow_le_pow_left h₁ 5
      simp only [Nat.mul_pow] at h₂
      change 3125*(a+1)^5 ≤ 7776*a^5 at h₂
      have h₃ : (a+1)^5 ≤ 5*a^5 := by omega
      calc
        (a+1)^5 ≤ 5*a^5 := h₃
        _ ≤ 5*5^a := Nat.mul_le_mul_left 5 (ih (by omega))
        _ = 5^(a+1) := by rw [Nat.pow_succ, Nat.mul_comm]

theorem big_penalty (a : Nat) (ha : 5 ≤ a) :
    2^(15*a)*a^240 ≤ 3^(80*a) := by
  have h := Nat.pow_le_pow_left (fifth_bound a ha) 48
  rw [← Nat.pow_mul, ← Nat.pow_mul] at h
  change a^240 ≤ 5^(a*48) at h
  calc
    2^(15*a)*a^240 ≤ 2^(15*a)*5^(a*48) := Nat.mul_le_mul_left _ h
    _ = (2^15*5^48)^a := by rw [Nat.mul_pow, ← Nat.pow_mul, ← Nat.pow_mul, Nat.mul_comm a 48]
    _ ≤ (3^80)^a := Nat.pow_le_pow_left (by decide) a
    _ = 3^(80*a) := by rw [Nat.pow_mul]

theorem small_penalty (a : Nat) : a^240 ≤ 3^(80*a) := by
  have h := Nat.pow_le_pow_left (cube_bound a) 80
  rw [← Nat.pow_mul, ← Nat.pow_mul, Nat.mul_comm a 80] at h
  exact h

def prod : List Nat → Nat
  | [] => 1
  | a::xs => a * prod xs
def mass : List Nat → Nat
  | [] => 0
  | a::xs => a + mass xs
def largeMass : List Nat → Nat
  | [] => 0
  | a::xs => (if 5 ≤ a then a else 0) + largeMass xs

theorem prod_cube_bound (xs : List Nat) : (prod xs)^3 ≤ 3^(mass xs) := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    simp only [prod, mass, Nat.mul_pow, Nat.pow_add]
    exact Nat.mul_le_mul (cube_bound a) ih

theorem prod_large_penalty (xs : List Nat) :
    2^(15*largeMass xs)*(prod xs)^240 ≤ 3^(80*mass xs) := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    simp only [prod, mass, largeMass, Nat.mul_pow, Nat.mul_add, Nat.pow_add]
    by_cases ha : 5 ≤ a
    · simp only [ha, ite_true]
      calc
        2^(15*a)*2^(15*largeMass xs)*(a^240*(prod xs)^240)
          = (2^(15*a)*a^240)*(2^(15*largeMass xs)*(prod xs)^240) := by ac_rfl
        _ ≤ 3^(80*a)*3^(80*mass xs) := Nat.mul_le_mul (big_penalty a ha) ih
    · simp only [ha, ite_false, Nat.mul_zero, Nat.pow_zero, Nat.one_mul]
      calc
        2^(15*largeMass xs)*(a^240*(prod xs)^240)
          = a^240*(2^(15*largeMass xs)*(prod xs)^240) := by ac_rfl
        _ ≤ 3^(80*a)*3^(80*mass xs) := Nat.mul_le_mul (small_penalty a) ih

theorem missing_mass (p n s k : Nat) (hk : 0 < k) (hs : s ≤ n)
    (ht : 3^n ≤ 2^(3*k)*p^3) (hp : p^3 ≤ 3^s) :
    n-s < 2*k := by
  have h : 3^s*3^(n-s) ≤ 3^s*2^(3*k) := by
    calc
      3^s*3^(n-s) = 3^n := by rw [← Nat.pow_add]; congr 1; omega
      _ ≤ 2^(3*k)*p^3 := ht
      _ ≤ 2^(3*k)*3^s := Nat.mul_le_mul_left _ hp
      _ = 3^s*2^(3*k) := Nat.mul_comm _ _
  have h' := Nat.le_of_mul_le_mul_left h (Nat.pow_pos (by decide))
  apply Classical.byContradiction
  intro hn
  have hm : 3^(2*k) ≤ 3^(n-s) := Nat.pow_le_pow_right (by decide) (by omega)
  have hc : 2^(3*k) < 3^(2*k) := by
    rw [Nat.pow_mul, Nat.pow_mul]
    exact Nat.pow_lt_pow_left (by decide) (by omega)
  omega

theorem large_mass_bound (p n s b k : Nat) (hp0 : 0 < p) (hs : s ≤ n)
    (ht : 3^n ≤ 2^(3*k)*p^3)
    (hp : 2^(15*b)*p^240 ≤ 3^(80*s)) :
    b ≤ 16*k := by
  have h := Nat.pow_le_pow_left ht 80
  simp only [Nat.mul_pow, ← Nat.pow_mul] at h
  have h₀ : 3^(80*n) ≤ 2^(240*k)*p^240 := by
    rw [Nat.mul_comm 80 n, show 240*k = (3*k)*80 by omega]
    exact h
  have h₁ : 2^(15*b)*p^240 ≤ 2^(240*k)*p^240 :=
    Nat.le_trans hp (Nat.le_trans (Nat.pow_le_pow_right (by decide) (by omega)) h₀)
  have h₂ := Nat.le_of_mul_le_mul_right h₁ (Nat.pow_pos hp0)
  have h₃ := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp h₂
  omega

theorem bad_matching_bound (p n m k : Nat) (hk : 0 < k)
    (ht : 3^n ≤ 2^(3*k)*p^3)
    (hp : 4^(3*m)*p^3 ≤ 3^(3*m)*3^n) :
    2*m < 5*k := by
  have h : 3^n*4^(3*m) ≤ 3^n*(2^(3*k)*3^(3*m)) := by
    calc
      3^n*4^(3*m) ≤ (2^(3*k)*p^3)*4^(3*m) := Nat.mul_le_mul_right _ ht
      _ = 2^(3*k)*(4^(3*m)*p^3) := by ac_rfl
      _ ≤ 2^(3*k)*(3^(3*m)*3^n) := Nat.mul_le_mul_left _ hp
      _ = 3^n*(2^(3*k)*3^(3*m)) := by ac_rfl
  have h₁ := Nat.le_of_mul_le_mul_left h (Nat.pow_pos (by decide))
  rw [Nat.pow_mul 4, Nat.pow_mul 2, Nat.pow_mul 3] at h₁
  -- Simplify by cubing powers in the reverse order.
  have h₂ : (4^m)^3 ≤ (2^k*3^m)^3 := by
    simpa only [← Nat.pow_mul, Nat.mul_comm 3 m, Nat.mul_comm 3 k, Nat.mul_pow] using h₁
  have h₃ : 4^m ≤ 2^k*3^m := by
    apply Classical.byContradiction
    intro hn
    have hh := Nat.pow_lt_pow_left (n := 3) (by omega : 2^k*3^m < 4^m) (by decide)
    omega
  have h₄ := Nat.pow_le_pow_left h₃ 2
  simp only [Nat.mul_pow, ← Nat.pow_mul] at h₄
  apply Classical.byContradiction
  intro hbad
  let d := 2*m-5*k
  have hd : 2*m = 5*k+d := by dsimp [d]; omega
  have h₅ : 4^(5*k) > 2^(2*k)*3^(5*k) := by
    rw [Nat.pow_mul 4, Nat.pow_mul 2, Nat.pow_mul 3, ← Nat.mul_pow]
    exact Nat.pow_lt_pow_left (by decide) (by omega)
  have h₆ : 2^(2*k)*3^(2*m) < 4^(2*m) := by
    rw [hd, Nat.pow_add 3, Nat.pow_add 4]
    rw [← Nat.mul_assoc]
    exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide : 3 ≤ 4) d))
      (Nat.mul_lt_mul_of_pos_right h₅ (Nat.pow_pos (by decide)))
  rw [Nat.mul_comm m 2, Nat.mul_comm k 2] at h₄
  omega

def Lipschitz (f : Nat → Nat) (n : Nat) : Prop :=
  ∀ i, i < n → f (i+1) ≤ f i+1 ∧ f i ≤ f (i+1)+1

theorem cross_down (f : Nat → Nat) (a b c : Nat) (hab : a ≤ b)
    (hf : Lipschitz f b) (hi : c ≤ f a) (lo : f b ≤ c) :
    ∃ t, a ≤ t ∧ t ≤ b ∧ f t = c := by
  induction b generalizing a with
  | zero =>
    have : a = 0 := by omega
    subst a
    exact ⟨0, by omega, by omega, by omega⟩
  | succ b ih =>
    by_cases ha : a = b+1
    · subst a
      exact ⟨b+1, by omega, by omega, by omega⟩
    · by_cases hb : f b ≤ c
      · obtain ⟨t, hta, htb, htc⟩ := ih a (by omega)
          (fun i h => hf i (by omega)) hi hb
        exact ⟨t, hta, by omega, htc⟩
      · have hstep := (hf b (by omega)).2
        exact ⟨b+1, by omega, by omega, by omega⟩

theorem cross_up (f : Nat → Nat) (a b c : Nat) (hab : a ≤ b)
    (hf : Lipschitz f b) (lo : f a ≤ c) (hi : c ≤ f b) :
    ∃ t, a ≤ t ∧ t ≤ b ∧ f t = c := by
  induction b generalizing a with
  | zero =>
    have : a = 0 := by omega
    subst a
    exact ⟨0, by omega, by omega, by omega⟩
  | succ b ih =>
    by_cases ha : a = b+1
    · subst a
      exact ⟨b+1, by omega, by omega, by omega⟩
    · by_cases hb : c ≤ f b
      · obtain ⟨t, hta, htb, htc⟩ := ih a (by omega)
          (fun i h => hf i (by omega)) lo hb
        exact ⟨t, hta, by omega, htc⟩
      · have hstep := (hf b (by omega)).1
        exact ⟨b+1, by omega, by omega, by omega⟩

/-- Cut property on a geodesic whose level function is 1-Lipschitz.
The local distance-two property says any two positions at the boundary
level differ by at most two, as happens on a shortest path if those
vertices have a common neighbor. -/
theorem right_no_far (f : Nat → Nat) (n c : Nat) (hf : Lipschitz f n)
    (h0 : c+1 ≤ f 0) (hn : c+1 ≤ f n)
    (hcut : ∀ a b, a ≤ b → b ≤ n → f a = c+1 → f b = c+1 → b ≤ a+2)
    (t : Nat) (ht : t ≤ n) : c ≤ f t := by
  apply Classical.byContradiction
  intro hbad
  obtain ⟨a, _, hat, ha⟩ := cross_down f 0 t (c+1) (by omega)
    (fun i h => hf i (by omega)) h0 (by omega)
  obtain ⟨b, htb, hbn, hb⟩ := cross_up f t n (c+1) ht hf (by omega) hn
  have hgap1 : a+2 ≤ t := by
    apply Classical.byContradiction
    intro h
    have he : a=t ∨ a+1=t := by omega
    rcases he with he | he
    · subst t; omega
    · have hh := (hf a (by omega)).2
      rw [he] at hh
      omega
  have hgap2 : t+2 ≤ b := by
    apply Classical.byContradiction
    intro h
    have he : t=b ∨ t+1=b := by omega
    rcases he with he | he
    · subst b; omega
    · have hh := (hf t (by omega)).1
      rw [he] at hh
      omega
  have hc := hcut a b (by omega) hbn ha hb
  omega

theorem left_no_far (f : Nat → Nat) (n c : Nat) (hf : Lipschitz f n)
    (h0 : f 0 ≤ c) (hn : f n ≤ c)
    (hcut : ∀ a b, a ≤ b → b ≤ n → f a = c → f b = c → b ≤ a+2)
    (t : Nat) (ht : t ≤ n) : f t ≤ c+1 := by
  apply Classical.byContradiction
  intro hbad
  obtain ⟨a, _, hat, ha⟩ := cross_up f 0 t c (by omega)
    (fun i h => hf i (by omega)) h0 (by omega)
  obtain ⟨b, htb, hbn, hb⟩ := cross_down f t n c ht hf (by omega) hn
  have hgap1 : a+2 ≤ t := by
    apply Classical.byContradiction
    intro h
    have he : a=t ∨ a+1=t := by omega
    rcases he with he | he
    · subst t; omega
    · have hh := (hf a (by omega)).1
      rw [he] at hh
      omega
  have hgap2 : t+2 ≤ b := by
    apply Classical.byContradiction
    intro h
    have he : t=b ∨ t+1=b := by omega
    rcases he with he | he
    · subst b; omega
    · have hh := (hf t (by omega)).2
      rw [he] at hh
      omega
  have hc := hcut a b (by omega) hbn ha hb
  omega

theorem endpoint_budget (k B J D R : Nat) (hk : 0 < k)
    (hB : B ≤ 26*k) (hJ : J ≤ 6*k) (hD : D ≤ 5*k) (hR : R ≤ 2*k) :
    R+B+4*(J+D+1)+4 ≤ 80*k := by omega

#print axioms prod_cube_bound
#print axioms prod_large_penalty
#print axioms missing_mass
#print axioms large_mass_bound
#print axioms bad_matching_bound
#print axioms right_no_far
#print axioms left_no_far
#print axioms endpoint_budget
end GeodesicConcentration34
