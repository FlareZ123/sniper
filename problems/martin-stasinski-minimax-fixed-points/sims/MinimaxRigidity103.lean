import Std

namespace MinimaxRigidity103
abbrev Series := Nat → Rat

def sumNat : Nat → (Nat → Rat) → Rat
  | 0, f => f 0
  | n+1, f => sumNat n f + f (n+1)

theorem sum_congr (n : Nat) (f g : Nat → Rat)
    (h : ∀ i, i ≤ n → f i = g i) : sumNat n f = sumNat n g := by
  induction n with
  | zero => exact h 0 (by omega)
  | succ n ih =>
    rw [sumNat, sumNat, ih (fun i hi => h i (by omega)), h (n+1) (by omega)]

theorem sum_zero (n : Nat) (f : Nat → Rat)
    (h : ∀ i, i ≤ n → f i = 0) : sumNat n f = 0 := by
  induction n with
  | zero => exact h 0 (by omega)
  | succ n ih => rw [sumNat, ih (fun i hi => h i (by omega)), h (n+1) (by omega)]; exact Rat.zero_add 0

theorem sum_single (n k : Nat) (f : Nat → Rat) (hk : k ≤ n)
    (h : ∀ i, i ≤ n → i ≠ k → f i = 0) : sumNat n f = f k := by
  induction n with
  | zero =>
    have he : k = 0 := by omega
    subst k
    rfl
  | succ n ih =>
    rw [sumNat]
    by_cases hkn : k = n+1
    · rw [sum_zero n f (fun i hi => h i (by omega) (by omega)), ← hkn, Rat.zero_add]
    · rw [ih (by omega) (fun i hi hik => h i (by omega) hik), h (n+1) (by omega) (by omega), Rat.add_zero]

theorem sum_add (n : Nat) (f g : Nat → Rat) :
    sumNat n (fun i => f i + g i) = sumNat n f + sumNat n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumNat, ih]; grind

theorem sum_pair (n k l : Nat) (f : Nat → Rat) (hk : k ≤ n) (hl : l ≤ n)
    (hkl : k ≠ l) (h : ∀ i, i ≤ n → i ≠ k → i ≠ l → f i = 0) :
    sumNat n f = f k + f l := by
  let g : Nat → Rat := fun i => if i = k then f k else 0
  let h' : Nat → Rat := fun i => if i = l then f l else 0
  have he : sumNat n f = sumNat n (fun i => g i + h' i) := by
    apply sum_congr
    intro i hi
    by_cases hik : i = k
    · subst i; simp [g, h', hkl, Rat.add_zero]
    · by_cases hil : i = l
      · subst i; simp [g,h',hik,Rat.zero_add]
      · simp [g,h',hik,hil,h i hi hik hil,Rat.zero_add]
  rw [he, sum_add, sum_single n k g hk (fun i _ hi => by simp [g,hi]),
    sum_single n l h' hl (fun i _ hi => by simp [h',hi])]
  simp [g,h']

def mul (f g : Series) (n : Nat) : Rat := sumNat n (fun i => f i * g (n-i))
def one : Series := fun n => if n = 0 then 1 else 0
def pow (f : Series) : Nat → Series
  | 0 => one
  | k+1 => mul (pow f k) f

def comp (f g : Series) (n : Nat) : Rat := sumNat n (fun k => f k * pow g k n)

def Below (f : Series) (k : Nat) : Prop := ∀ n, n < k → f n = 0

def Gap (f : Series) (k d : Nat) (a b : Rat) : Prop :=
    Below f k ∧ f k = a ∧ (∀ n, k < n → n < k+d → f n = 0) ∧ f (k+d) = b

theorem mul_below {f g : Series} {k l : Nat} (hf : Below f k) (hg : Below g l) :
    Below (mul f g) (k+l) := by
  intro n hn
  apply sum_zero
  intro i hi
  by_cases hik : i < k
  · rw [hf i hik, Rat.zero_mul]
  · rw [hg (n-i) (by omega), Rat.mul_zero]

theorem mul_at {f g : Series} {k l : Nat} (hf : Below f k) (hg : Below g l) :
    mul f g (k+l) = f k * g l := by
  unfold mul
  rw [sum_single (k+l) k _ (by omega)]
  · rw [show k+l-k = l by omega]
  · intro i hi hik
    by_cases hlt : i < k
    · rw [hf i hlt, Rat.zero_mul]
    · rw [hg (k+l-i) (by omega), Rat.mul_zero]

theorem gap_mul {f g : Series} {k l d : Nat} {a b c e : Rat}
    (hd : 0 < d) (hf : Gap f k d a b) (hg : Gap g l d c e) :
    Gap (mul f g) (k+l) d (a*c) (a*e+b*c) := by
  obtain ⟨hf0,hfk,hfmid,hfend⟩ := hf
  obtain ⟨hg0,hgl,hgmid,hgend⟩ := hg
  refine ⟨mul_below hf0 hg0, ?_, ?_, ?_⟩
  · rw [mul_at hf0 hg0,hfk,hgl]
  · intro n hn hn'
    apply sum_zero
    intro i hi
    by_cases hik : i < k
    · rw [hf0 i hik, Rat.zero_mul]
    · by_cases hil : n-i < l
      · rw [hg0 (n-i) hil, Rat.mul_zero]
      · by_cases hie : i = k
        · rw [hgmid (n-i) (by omega) (by omega), Rat.mul_zero]
        · rw [hfmid i (by omega) (by omega), Rat.zero_mul]
  · unfold mul
    rw [sum_pair (k+l+d) k (k+d) _ (by omega) (by omega) (by omega)]
    · have h1 : k+l+d-k = l+d := by omega
      have h2 : k+l+d-(k+d) = l := by omega
      rw [h1,h2,hfk,hgl,hfend,hgend]
    · intro i hi hik hikd
      by_cases hlt : i < k
      · rw [hf0 i hlt,Rat.zero_mul]
      · by_cases hlt2 : k+d < i
        · rw [hg0 (k+l+d-i) (by omega),Rat.mul_zero]
        · rw [hfmid i (by omega) (by omega),Rat.zero_mul]

theorem power_below {f : Series} {m : Nat} (hf : Below f m) (k : Nat) :
    Below (pow f k) (m*k) := by
  induction k with
  | zero => intro n hn; simp at hn
  | succ k ih =>
    rw [Nat.mul_succ,pow]
    exact mul_below ih hf

theorem gap_power {h : Series} {d : Nat} {c : Rat} (hd : 0 < d)
    (hh : Gap h 1 d 1 c) (k : Nat) :
    Gap (pow h k) k d 1 ((k:Rat)*c) := by
  induction k with
  | zero =>
    refine ⟨?_,?_,?_,?_⟩
    · intro n hn; omega
    · simp [pow,one]
    · intro n hn _; simp [pow,one,show n ≠ 0 by omega]
    · simp [pow,one,show d ≠ 0 by omega, Rat.zero_mul]
  | succ k ih =>
    have he := gap_mul hd ih hh
    rw [pow]
    have ha : (1:Rat)*1 = 1 := Rat.one_mul 1
    have hb : (1:Rat)*c + (k:Rat)*c*1 = ((k+1:Nat):Rat)*c := by grind
    rw [ha,hb] at he
    exact he

theorem comp_left_at {f h : Series} {m d : Nat} {c : Rat}
    (hm : 0 < m) (hd : 0 < d) (hf : Below f m) (hh : Gap h 1 d 1 c) :
    comp f h (m+d) = f m * ((m:Rat)*c) + f (m+d) := by
  unfold comp
  rw [sum_pair (m+d) m (m+d) _ (by omega) (by omega) (by omega)]
  · rw [(gap_power hd hh m).2.2.2, (gap_power hd hh (m+d)).2.1, Rat.mul_one]
  · intro k hk hkm hkmd
    by_cases hlt : k < m
    · rw [hf k hlt,Rat.zero_mul]
    · rw [(gap_power hd hh k).2.2.1 (m+d) (by omega) (by omega),Rat.mul_zero]

theorem comp_right_at {f h : Series} {m d : Nat} {c : Rat}
    (hm : 2 ≤ m) (hd : 0 < d) (hf : Below f m) (hh : Gap h 1 d 1 c) :
    comp h f (m+d) = f (m+d) := by
  unfold comp
  rw [sum_single (m+d) 1 _ (by omega)]
  · rw [hh.2.1,Rat.one_mul]
    -- pow f 1 = one*f, and its sole contribution is i=0.
    unfold pow mul
    rw [sum_single (m+d) 0 _ (by omega)]
    · simp [pow,one,Rat.one_mul]
    · intro i hi hne; simp [pow,one,hne,Rat.zero_mul]
  · intro k hk hk1
    by_cases hk0 : k < 1
    · rw [hh.1 k hk0,Rat.zero_mul]
    · by_cases hkd : k < 1+d
      · rw [hh.2.2.1 k (by omega) hkd,Rat.zero_mul]
      · have hb : m+d < m*k := by
          have h1 : m*(d+1) ≤ m*k := Nat.mul_le_mul_left m (by omega)
          have h2 : 2*d ≤ m*d := Nat.mul_le_mul_right d hm
          rw [Nat.mul_add,Nat.mul_one] at h1
          omega
        rw [power_below hf k (m+d) hb,Rat.mul_zero]

theorem no_commuting_gap {f h : Series} {m d : Nat} {c : Rat}
    (hm : 2 ≤ m) (hd : 0 < d) (hf : Below f m) (hfm : f m ≠ 0)
    (hh : Gap h 1 d 1 c) (hc : c ≠ 0) :
    comp f h (m+d) ≠ comp h f (m+d) := by
  rw [comp_left_at (by omega) hd hf hh,comp_right_at hm hd hf hh]
  intro he
  have hcast : (m:Rat) ≠ 0 := by
    intro hzero
    have hmzero := Rat.natCast_eq_zero_iff.mp hzero
    omega
  have hprod : f m * ((m:Rat)*c) ≠ 0 := by grind
  apply hprod
  grind

#print axioms sum_pair
#print axioms mul_below
#print axioms gap_mul
#print axioms power_below
#print axioms gap_power
#print axioms comp_left_at
#print axioms comp_right_at
#print axioms no_commuting_gap
end MinimaxRigidity103
