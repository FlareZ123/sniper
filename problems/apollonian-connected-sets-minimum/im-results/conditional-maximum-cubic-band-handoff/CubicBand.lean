import Std

namespace CubicBand

-- Pascal's binomial coefficients (including the usual zero convention).
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, d+1 => choose n d + choose n (d+1)

theorem choose_step (n d : Nat) : choose n d ≤ choose (n+1) d := by
  cases d with
  | zero => simp [choose]
  | succ d => simp only [choose]; omega

theorem choose_mono (m n d : Nat) (h : m ≤ n) : choose m d ≤ choose n d := by
  induction n with
  | zero =>
    have hm : m = 0 := by omega
    subst m
    exact Nat.le_refl _
  | succ n ih =>
    by_cases he : m = n+1
    · subst m; exact Nat.le_refl _
    · exact Nat.le_trans (ih (by omega)) (choose_step n d)

theorem choose_add_lower (m q d : Nat) :
    choose m (d+1) + q * choose m d ≤ choose (m+q) (d+1) := by
  induction q with
  | zero => simp
  | succ q ih =>
    have hm := choose_mono m (m+q) d (by omega)
    change choose m (d+1) + (q+1)*choose m d ≤ choose (m+q+1) (d+1)
    rw [show choose (m+q+1) (d+1) = choose (m+q) d + choose (m+q) (d+1) by rfl]
    rw [Nat.add_mul, Nat.one_mul]
    omega

theorem choose_one (n : Nat) : choose n 1 = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [choose, ih, Nat.add_comm]

theorem choose_mul (n d : Nat) :
    (d+1) * choose (n+1) (d+1) = (n+1) * choose n d := by
  induction n generalizing d with
  | zero => cases d <;> simp [choose]
  | succ n ih =>
    cases d with
    | zero => simp [choose_one, choose] <;> omega
    | succ d =>
      have h1 := ih d
      have h2 := ih (d+1)
      change (d+1+1) * choose (n+1+1) (d+1+1) =
        (n+1+1) * choose (n+1) (d+1)
      rw [choose]
      calc
        (d+1+1) * (choose (n+1) (d+1) + choose (n+1) (d+1+1)) =
          ((d+1) * choose (n+1) (d+1) + choose (n+1) (d+1)) +
            (d+1+1) * choose (n+1) (d+1+1) := by
              simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul]
        _ = (n+1) * choose n d + choose (n+1) (d+1) +
            (n+1) * choose n (d+1) := by rw [h1, h2]
        _ = (n+1) * (choose n d + choose n (d+1)) + choose (n+1) (d+1) := by
          rw [Nat.mul_add]; omega
        _ = (n+1+1) * choose (n+1) (d+1) := by
          rw [show choose n d + choose n (d+1) = choose (n+1) (d+1) by rfl]
          simp only [Nat.add_mul, Nat.one_mul]

-- All natural n,d are allowed, including d>n.
theorem choose_three_nested (n d : Nat) :
    choose (d+3) 3 * choose (n+3) (d+3) =
      choose (n+3) 3 * choose n d := by
  have h1 := choose_mul (n+2) (d+2)
  have h2 := choose_mul (n+1) (d+1)
  have h3 := choose_mul n d
  have h4 := choose_mul (d+2) 2
  have h5 := choose_mul (d+1) 1
  have h6 := choose_mul (n+2) 2
  have h7 := choose_mul (n+1) 1
  change 3 * choose (d+3) 3 = (d+3) * choose (d+2) 2 at h4
  change 2 * choose (d+2) 2 = (d+2) * choose (d+1) 1 at h5
  change 3 * choose (n+3) 3 = (n+3) * choose (n+2) 2 at h6
  change 2 * choose (n+2) 2 = (n+2) * choose (n+1) 1 at h7
  rw [choose_one] at h5 h7
  have hD : 6 * choose (d+3) 3 = (d+3)*(d+2)*(d+1) := by
    calc
      6 * choose (d+3) 3 = 2 * (3 * choose (d+3) 3) := by change (2*3) * choose (d+3) 3 = _; ac_rfl
      _ = 2 * ((d+3) * choose (d+2) 2) := by rw [h4]
      _ = (d+3) * (2 * choose (d+2) 2) := by ac_rfl
      _ = (d+3) * ((d+2) * (d+1)) := by rw [h5]
      _ = _ := by ac_rfl
  have hN : 6 * choose (n+3) 3 = (n+3)*(n+2)*(n+1) := by
    calc
      6 * choose (n+3) 3 = 2 * (3 * choose (n+3) 3) := by change (2*3) * choose (n+3) 3 = _; ac_rfl
      _ = 2 * ((n+3) * choose (n+2) 2) := by rw [h6]
      _ = (n+3) * (2 * choose (n+2) 2) := by ac_rfl
      _ = (n+3) * ((n+2) * (n+1)) := by rw [h7]
      _ = _ := by ac_rfl
  have h : 6 * (choose (d+3) 3 * choose (n+3) (d+3)) =
      6 * (choose (n+3) 3 * choose n d) := by
    calc
      _ = (6 * choose (d+3) 3) * choose (n+3) (d+3) := by ac_rfl
      _ = ((d+3)*(d+2)*(d+1)) * choose (n+3) (d+3) := by rw [hD]
      _ = (d+2)*(d+1)*((d+3)*choose (n+3) (d+3)) := by ac_rfl
      _ = (d+2)*(d+1)*((n+3)*choose (n+2) (d+2)) := by rw [h1]
      _ = (n+3)*(d+1)*((d+2)*choose (n+2) (d+2)) := by ac_rfl
      _ = (n+3)*(d+1)*((n+2)*choose (n+1) (d+1)) := by rw [h2]
      _ = (n+3)*(n+2)*((d+1)*choose (n+1) (d+1)) := by ac_rfl
      _ = (n+3)*(n+2)*((n+1)*choose n d) := by rw [h3]
      _ = ((n+3)*(n+2)*(n+1))*choose n d := by ac_rfl
      _ = (6*choose (n+3) 3)*choose n d := by rw [hN]
      _ = _ := by ac_rfl
  omega

theorem pair_le_triple (d : Nat) : choose (d+3) 2 ≤ 3 * choose (d+3) 3 := by
  have h := choose_mul (d+2) 2
  change 3*choose (d+3) 3 = (d+3)*choose (d+2) 2 at h
  rw [h, show choose (d+3) 2 = choose (d+2) 1 + choose (d+2) 2 by rfl, choose_one]
  have hbase := choose_mono 2 (d+2) 2 (by omega)
  have h22 : choose 2 2 = 1 := by decide
  rw [h22] at hbase
  have hmul := Nat.mul_le_mul_left (d+2) hbase
  rw [Nat.mul_one] at hmul
  rw [show d+3 = (d+2)+1 by omega, Nat.add_mul, Nat.one_mul]
  omega

-- Marked pair in a j-subset: complete it to a marked triple.
-- Here n+3=a-1 and d+3=t-1, so d=t-4.
theorem marked_pair_bound (n d m : Nat) (h : n ≤ m) :
    choose (d+3) 2 * choose (n+3) (d+3) ≤
      3 * choose (n+3) 3 * choose m d := by
  calc
    _ ≤ (3 * choose (d+3) 3) * choose (n+3) (d+3) :=
      Nat.mul_le_mul_right _ (pair_le_triple d)
    _ = 3 * (choose (d+3) 3 * choose (n+3) (d+3)) := by ac_rfl
    _ = 3 * (choose (n+3) 3 * choose n d) := by rw [choose_three_nested]
    _ ≤ 3 * (choose (n+3) 3 * choose m d) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (choose_mono n m d h))
    _ = _ := by ac_rfl

-- For r>=a>=4, 3*C(r-1,3)-3*C(a-1,3) >= r-a.
theorem triple_budget (a q : Nat) (ha : 3 ≤ a) :
    q + 3*choose a 3 ≤ 3*choose (a+q) 3 := by
  induction q with
  | zero => simp
  | succ q ih =>
    have h2 := choose_mono 3 (a+q) 2 (by omega)
    have h3 : choose 3 2 = 3 := by decide
    rw [h3] at h2
    change q+1 + 3*choose a 3 ≤ 3*choose (a+q+1) 3
    rw [show choose (a+q+1) 3 = choose (a+q) 2 + choose (a+q) 3 by rfl]
    omega

-- Main late-insertion arithmetic: use a0=a-4, r=a+q, d=t-4.
-- k >= 1 + 3*C(r-1,3).  The error is the local path gap-pair count.
theorem late_insertion (a0 q d k : Nat)
    (hk : 1 + 3*choose (a0+3+q) 3 ≤ k) :
    choose (a0+q+2) (d+1) + choose (d+3) 2 * choose (a0+3) (d+3) ≤
      choose (k+a0+1) (d+1) := by
  have hb := triple_budget (a0+3) q (by omega)
  have hq : q+1+3*choose (a0+3) 3 ≤ k := by omega
  let e := k-q-1
  have he : 3*choose (a0+3) 3 ≤ e := by dsimp [e]; omega
  have hsum : a0+q+2+e = k+a0+1 := by dsimp [e]; omega
  have hmarked := marked_pair_bound a0 d (a0+q+2) (by omega)
  have hmul := Nat.mul_le_mul_right (choose (a0+q+2) d) he
  have hl := choose_add_lower (a0+q+2) e d
  rw [hsum] at hl
  omega

-- The cutoff forces k >= r and certifies the early-prefix comparison.
theorem cutoff_ge_r (r0 k : Nat)
    (hk : 1 + 3*choose (r0+3) 3 ≤ k) : r0+4 ≤ k := by
  have h := triple_budget 3 r0 (by omega)
  have h33 : choose 3 3 = 1 := by decide
  rw [h33, Nat.add_comm 3 r0] at h
  omega

theorem early_prefix (r0 d k : Nat)
    (hk : 1 + 3*choose (r0+3) 3 ≤ k) :
    choose (r0+2) (d+1) ≤ choose (k+d) (d+1) := by
  have h := cutoff_ge_r r0 k hk
  exact choose_mono _ _ _ (by omega)

#print axioms choose_mono
#print axioms choose_add_lower
#print axioms choose_mul
#print axioms choose_three_nested
#print axioms marked_pair_bound
#print axioms triple_budget
#print axioms late_insertion
#print axioms cutoff_ge_r
#print axioms early_prefix

end CubicBand
