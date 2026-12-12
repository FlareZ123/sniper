import Std

namespace ExponentFive112

set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Ceiling of (m(m+2)+4)/4, written as square + integer offset.
def need (m : Nat) : Nat := (m+1)^2/4+1

theorem need_equiv (m : Nat) : need m = (m*(m+2)+7)/4 := by
  obtain ⟨b, hb⟩ : ∃ b, m=2*b ∨ m=2*b+1 := ⟨m/2, by omega⟩
  have h4 : b*(b*(2*2)) = 4*(b*b) := by
    change b*(b*4)=4*(b*b)
    ac_rfl
  rcases hb with rfl | rfl <;>
    simp only [need, Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] <;> rw [h4] <;> omega

theorem need_le_of_square_le (a b : Nat) (h : (a+1)^2 ≤ (b+1)^2) : need a ≤ need b := by
  unfold need
  omega

theorem need_mul_of_square_le (a b q : Nat)
    (hq : 0 < q) (h : (a+1)^2 ≤ q*(b+1)^2) : need a ≤ q*need b := by
  -- Avoid nonlinear division reasoning: n < 4*need(n) and
  -- 4*need(a) is the smallest multiple of four strictly above (a+1)^2.
  have hb : (b+1)^2 < 4*need b := by unfold need; omega
  have h' := Nat.mul_lt_mul_of_pos_left hb hq
  have hh : (a+1)^2 < 4*(q*need b) := by
    rw [← Nat.mul_assoc, Nat.mul_comm q 4, Nat.mul_assoc] at h'
    exact Nat.lt_of_le_of_lt h h'
  unfold need at *
  omega

theorem one_outside (a : Nat) : need (a+1) ≤ 2*need a := by
  by_cases ha : a < 2
  · have hh : a=0 ∨ a=1 := by omega
    rcases hh with rfl | rfl <;> decide
  · apply need_mul_of_square_le _ _ 2 (by decide)
    obtain ⟨t, rfl⟩ : ∃ t, a=t+2 := ⟨a-2, by omega⟩
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega

-- A character with at most half the elements outside its kernel
-- supplies enough disjoint quotient translates by induction.
theorem two_outside (a : Nat) (ha : 2 ≤ a) : need (a+2) ≤ 3*need a := by
  apply need_mul_of_square_le _ _ 3 (by decide)
  obtain ⟨t, rfl⟩ : ∃ t, a=t+2 := ⟨a-2, by omega⟩
  simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
  omega

theorem four_cosets (a k : Nat) (h : k ≤ a) : need (a+k) ≤ 4*need a := by
  apply need_mul_of_square_le _ _ 4 (by decide)
  have h1 : a+k+1 ≤ 2*(a+1) := by omega
  have h2 := Nat.mul_le_mul h1 h1
  simpa only [Nat.pow_two, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h2

theorem quotient_cut (m k : Nat) (hk : 0<k) (h : k≤m/2) :
    need m ≤ min 5 (k+1)*need (m-k) := by
  have hm : m-k+k=m := by omega
  have ha : k≤m-k := by omega
  by_cases h1 : k=1
  · subst k
    rw [show min 5 (1+1)=2 by decide, ← hm]
    exact one_outside (m-1)
  by_cases h2 : k=2
  · subst k
    rw [show min 5 (2+1)=3 by decide, ← hm]
    exact two_outside (m-2) ha
  have h4 : 4 ≤ min 5 (k+1) := by omega
  have ht := four_cosets (m-k) k ha
  rw [hm] at ht
  exact Nat.le_trans ht (Nat.mul_le_mul_right _ h4)

theorem step_ratio (m : Nat) (hm : 66≤m) : 13*need (m+2) ≤ 16*need m := by
  have h1 : 4*need (m+2) ≤ (m+3)^2+4 := by unfold need; rw [show m+2+1=m+3 by omega]; omega
  have h2 : (m+1)^2+1 ≤ 4*need m := by unfold need; omega
  have h3 : 13*((m+3)^2+4) ≤ 16*((m+1)^2+1) := by
    obtain ⟨t,rfl⟩ : ∃ t, m=t+66 := ⟨m-66, by omega⟩
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega
  omega

theorem large_cutoff (m : Nat) (hm : 66≤m) :
    need m * 13^(m/2+1) ≤ 16^(m/2+1) := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases hsmall : m<68
    · have h : m=66 ∨ m=67 := by omega
      rcases h with rfl | rfl <;> decide
    · have hp : 66≤m-2 := by omega
      have h := ih (m-2) (by omega) hp
      have hr := step_ratio (m-2) hp
      have hm' : m-2+2=m := by omega
      have he : m/2+1=((m-2)/2+1)+1 := by omega
      rw [hm'] at hr
      rw [he, Nat.pow_succ, Nat.pow_succ]
      calc
        need m * (13^((m-2)/2+1)*13) = (13*need m)*13^((m-2)/2+1) := by ac_rfl
        _ ≤ (16*need (m-2))*13^((m-2)/2+1) := Nat.mul_le_mul_right _ hr
        _ = 16*(need (m-2)*13^((m-2)/2+1)) := by ac_rfl
        _ ≤ 16*16^((m-2)/2+1) := Nat.mul_le_mul_left _ h
        _ = _ := Nat.mul_comm _ _

-- t=1 bounds the total nontrivial Fourier magnitudes and t=2 their squares.
-- The derivation is the character-imbalance second moment in the manuscript.
def den (k t : Nat) : Nat := k*k*16^(t*k)
def num (m d k t : Nat) : Nat :=
  (5^d-1)*k*k*8^(t*k)+4*m*5^(d-1)*(13^(t*k)+5^(t*k))

def candidate (m d k : Nat) : Prop :=
  0<m ∧ 2≤d ∧ d≤m ∧ 0<k ∧ k≤m ∧ m/2<k ∧
  need (m-k)<5^(d-1) ∧ min 5 (k+1)*need (m-k)<need m ∧
  2*(m-k)<5^(d-1) ∧ 2^d<need m ∧ 2*m<5^d ∧
  den k 1 ≤ num m d k 1 ∧
  5^d*den k 2 ≤ (need m-1)*(den k 2+num m d k 2)

instance (m d k : Nat) : Decidable (candidate m d k) := by
  unfold candidate; infer_instance

theorem small_sieve : ∀ (m k : Fin 66) (d : Fin 11),
    candidate m.val d.val k.val → d.val=2 ∧ 7≤m.val ∧ m.val≤9 ∧ k.val=m.val-2 := by decide

theorem rank_cutoff : ∀ m : Fin 66, need m ≤ 2^11 := by decide

-- All cyclic exponent-five sets of size at most two meet the bound;
-- any three nonzero distinct elements of F5 generate all five subset sums.
theorem rank_one : ∀ m : Fin 3, need m.val ≤ m.val+1 := by decide

-- Fiber count from fixed-cardinality sums in each of two residue classes.
def fixedLower (n t : Nat) : Nat :=
  if t=0 ∨ t=n then 1 else if n=4 ∧ t=2 then 3 else (n+1)/2

def residueLower (b c q : Nat) : Nat :=
  (List.range (b+1)).foldl (fun u t =>
    (List.range (c+1)).foldl (fun v s =>
      if (t+2*s)%5=q then max v (min 5 (1+fixedLower b t+fixedLower c s)) else v) u) 0

def planeLower (b c : Nat) : Nat :=
  (List.range 5).foldl (fun u q => u+residueLower b c q) 0

theorem plane_sieve : ∀ (b c : Fin 8), c.val≤b.val →
    5≤b.val+c.val → b.val+c.val≤7 →
    min 25 (need (b.val+c.val+2)) ≤ planeLower b.val c.val := by decide

#print axioms plane_sieve

#print axioms need_equiv
#print axioms quotient_cut
#print axioms step_ratio
#print axioms large_cutoff
#print axioms small_sieve
#print axioms rank_cutoff
#print axioms rank_one

end ExponentFive112
