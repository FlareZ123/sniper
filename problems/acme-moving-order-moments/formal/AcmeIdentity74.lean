import Std
namespace AcmeIdentity74

-- Actual factors for one block of paired cycles.
def blockFactor (k : Nat) : Nat → Nat
  | 0 => 1
  | m+1 => blockFactor k m * (k*(2*m+1))
def odds : Nat → Nat
  | 0 => 1
  | m+1 => odds m * (2*m+1)
theorem odds_block (m : Nat) : odds m = blockFactor 1 m := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [odds, blockFactor, ih, Nat.one_mul]

def evens : Nat → Nat
  | 0 => 1
  | m+1 => evens m * (2*(m+1))
def factorial : Nat → Nat
  | 0 => 1
  | m+1 => factorial m * (m+1)

def oddTail (m : Nat) : Nat → Nat
  | 0 => 1
  | r+1 => oddTail m r * (2*(m+r)+1)
def evenTail (m : Nat) : Nat → Nat
  | 0 => 1
  | r+1 => evenTail m r * (2*(m+r+1))

theorem odds_split (m r : Nat) : odds (m+r) = odds m * oddTail m r := by
  induction r with
  | zero => simp [oddTail]
  | succ r ih =>
    rw [Nat.add_succ]
    change odds (m+r) * (2*(m+r)+1) = odds m * (oddTail m r * (2*(m+r)+1))
    rw [ih, Nat.mul_assoc]

theorem evens_split (m r : Nat) : evens (m+r) = evens m * evenTail m r := by
  induction r with
  | zero => simp [evenTail]
  | succ r ih =>
    rw [Nat.add_succ]
    simp only [evens, evenTail, ih, Nat.mul_assoc]

theorem even_factorial (n : Nat) : evens n = 2^n * factorial n := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [evens, factorial, ih, Nat.pow_succ]
    ac_rfl

theorem factorial_even (n : Nat) : factorial (2*n) = evens n * odds n := by
  induction n with
  | zero => decide
  | succ n ih =>
    have he : 2*(n+1) = (2*n+1)+1 := by omega
    rw [he]
    change factorial (2*n) * (2*n+1) * (2*n+1+1) = (evens n * (2*(n+1))) * (odds n * (2*n+1))
    rw [ih, show 2*n+1+1 = 2*(n+1) by omega]
    ac_rfl

theorem block_bound (k m B : Nat) (h : 2*k*m ≤ B) : blockFactor k m ≤ B^m := by
  induction m with
  | zero => simp [blockFactor]
  | succ m ih =>
    simp only [blockFactor, Nat.pow_succ]
    have h' : 2*k*m ≤ B := by
      rw [Nat.mul_succ] at h
      omega
    have hb : k*(2*m+1) ≤ B := by
      have he : 2*k*(m+1) = k*(2*m+1)+k := by
        rw [Nat.mul_comm 2 k, Nat.mul_assoc, Nat.mul_add 2 m 1, Nat.mul_one, Nat.mul_add, Nat.mul_add]
        rw [Nat.mul_two, Nat.mul_one]
        omega
      omega
    exact Nat.mul_le_mul (ih h') hb

-- List of (cycle length, number of pairs), arbitrary finite profile.
def mass (l : List (Nat × Nat)) : Nat := (l.map fun km => km.1*km.2).sum
def pairs (l : List (Nat × Nat)) : Nat := (l.map Prod.snd).sum
def count (l : List (Nat × Nat)) : Nat := (l.map fun km => blockFactor km.1 km.2).prod

theorem profile_bound_aux (l : List (Nat × Nat)) (B : Nat) (h : 2*mass l ≤ B) :
    count l ≤ B^(pairs l) := by
  induction l with
  | nil => simp [count,pairs]
  | cons km l ih =>
    simp only [count, pairs, List.map_cons, List.prod_cons, List.sum_cons]
    rw [Nat.pow_add]
    simp only [mass, List.map_cons, List.sum_cons, Nat.mul_add] at h
    have h1 : 2*km.1*km.2 ≤ B := by
      rw [Nat.mul_assoc]
      omega
    have h2 : 2*mass l ≤ B := by
      simp only [mass]
      omega
    exact Nat.mul_le_mul (block_bound _ _ _ h1) (ih h2)

theorem profile_pairs (l : List (Nat × Nat))
    (h : ∀ km ∈ l, 2 ≤ km.1) : 2*pairs l ≤ mass l := by
  induction l with
  | nil => simp [pairs,mass]
  | cons km l ih =>
    have hk : 2 ≤ km.1 := h km (by simp)
    have hl : ∀ x ∈ l, 2 ≤ x.1 := by
      intro x hx
      exact h x (by simp [hx])
    have hp : 2*km.2 ≤ km.1*km.2 := Nat.mul_le_mul_right _ hk
    have ht := ih hl
    simp only [pairs,mass,List.map_cons,List.sum_cons,Nat.mul_add] at *
    omega

theorem residual_deficit (l : List (Nat × Nat))
    (h : ∀ km ∈ l, 2 ≤ km.1) (hr : 0 < mass l) :
    count l ≤ (2*mass l)^(mass l / 2) := by
  have hp := profile_pairs l h
  have hdiv : pairs l ≤ mass l / 2 := by omega
  exact Nat.le_trans (profile_bound_aux l _ (Nat.le_refl _))
    (Nat.pow_le_pow_right (by omega) hdiv)

theorem odds_lower_factorial (n : Nat) : factorial n ≤ odds n := by
  induction n with
  | zero => decide
  | succ n ih =>
    change factorial n * (n+1) ≤ odds n * (2*n+1)
    exact Nat.mul_le_mul ih (by omega)

theorem tail_lower (m r : Nat) : (2*m+1)^r ≤ oddTail m r := by
  induction r with
  | zero => simp [oddTail]
  | succ r ih =>
    simp only [oddTail,Nat.pow_succ]
    exact Nat.mul_le_mul ih (by omega)

-- Monotone tail geometric mean dominates total geometric mean.
theorem tail_mean (m r : Nat) : odds (m+r)^r ≤ oddTail m r^(m+r) := by
  have hp : odds m ≤ (2*m+1)^m := by
    rw [odds_block]
    exact block_bound 1 m (2*m+1) (by omega)
  have hp' : odds m^r ≤ (2*m+1)^(m*r) := by
    rw [Nat.pow_mul]
    exact Nat.pow_le_pow_left hp r
  have ht := tail_lower m r
  have ht' : (2*m+1)^(r*m) ≤ oddTail m r^m := by
    rw [Nat.pow_mul]
    exact Nat.pow_le_pow_left ht m
  rw [Nat.mul_comm m r] at hp'
  have h := Nat.le_trans hp' ht'
  rw [odds_split,Nat.mul_pow,Nat.pow_add]
  exact Nat.mul_le_mul_right _ h

-- Exact total of the odd deficits used in log-tail Taylor bounds.
def oddDeficitSum : Nat → Nat
  | 0 => 0
  | r+1 => oddDeficitSum r + (2*r+1)
theorem odd_deficit_sum (r : Nat) : oddDeficitSum r = r*r := by
  induction r with
  | zero => decide
  | succ r ih =>
    simp only [oddDeficitSum, ih, Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega

theorem half_cut (n r i : Nat) (h : 2*r ≤ n) (hi : i < r) :
    2*(2*i+1) ≤ 2*n := by omega

theorem pairs_zero_mass (l : List (Nat × Nat)) (hz : pairs l = 0) : mass l = 0 := by
  induction l with
  | nil => simp [mass]
  | cons km l ih =>
    simp only [pairs,List.map_cons,List.sum_cons] at hz
    have hm : km.2 = 0 := by omega
    have ht : pairs l = 0 := by simp only [pairs]; omega
    have ht' := ih ht
    simp [mass,hm] at *
    exact ht'

theorem first_nonidentity_mass (l : List (Nat × Nat))
    (h : ∀ km ∈ l, 2 ≤ km.1) (hr : 0 < mass l) : 2 ≤ mass l := by
  have hp := profile_pairs l h
  by_cases hn : pairs l = 0
  · have := pairs_zero_mass l hn; omega
  · omega

#print axioms odds_split
#print axioms evens_split
#print axioms even_factorial
#print axioms factorial_even
#print axioms residual_deficit
#print axioms odds_lower_factorial
#print axioms tail_mean
#print axioms odd_deficit_sum
#print axioms half_cut
#print axioms first_nonidentity_mass
end AcmeIdentity74
