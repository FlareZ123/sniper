import Std

namespace UniformCsBoundary29

/- All arithmetic is unbounded.  Remainders and quotients are ordinary
   Euclidean ones; using Int avoids truncation in reservation identities. -/
theorem reserveBlock (b x : Int) (hb : b > 0) :
    (x-b)/b = x/b-1 ∧ (x-b)%b = x%b := by
  apply (Int.ediv_emod_unique hb).2
  have h := Int.emod_add_mul_ediv x b
  refine ⟨?_, Int.emod_nonneg x (by omega), Int.emod_lt_of_pos x hb⟩
  rw [Int.mul_sub, Int.mul_one]
  omega

theorem reserveSmall (b x z : Int) (hb : b > 0)
    (hz : 0 ≤ z ∧ z ≤ x%b) :
    (x-z)/b = x/b ∧ (x-z)%b = x%b-z := by
  apply (Int.ediv_emod_unique hb).2
  have h := Int.emod_add_mul_ediv x b
  have hr := Int.emod_lt_of_pos x hb
  omega

theorem reserveOne (b x : Int) (hb : b ≥ 3) :
    (x-1)/b = x/b - (if x%b=0 then 1 else 0) := by
  split
  next h =>
    have hp : (x-1)/b = x/b-1 ∧ (x-1)%b = b-1 := by
      apply (Int.ediv_emod_unique (by omega : 0 < b)).2
      have he := Int.emod_add_mul_ediv x b
      rw [Int.mul_sub, Int.mul_one]
      omega
    exact hp.1
  next h =>
    have hr := Int.emod_nonneg x (by omega : b ≠ 0)
    simpa using (reserveSmall b x 1 (by omega) (by omega)).1

/- Two useful consequences for a low profile: a reservation of b and 1
   preserves the availability of a merged b+1 class, and a low profile
   at visibility slack >=2 cannot contain a singleton. -/
theorem lowMergedQuota (b x : Int) (hb : b ≥ 3)
    (hr : x%b ≥ 1) : (x-(b+1))/b = x/b-1 := by
  have h := reserveBlock b x (by omega)
  have he : x-(b+1) = (x-b)-1 := by omega
  rw [he]
  have h' := reserveSmall b (x-b) 1 (by omega) (by omega)
  omega

theorem lowNoSingleton (b x : Int) (hb : b ≥ 3) (hr : x%b ≥ 2) : x ≠ 1 := by
  intro h
  subst x
  rw [Int.emod_eq_of_lt (by omega : 0 ≤ (1:Int)) (by omega : 1 < b)] at hr
  omega

/- Deficits of all coordinates are nonnegative.  Bound any one deficit
   by the total, and bound a second one after a zero remainder is used. -/
theorem member_le_sum (xs : List Nat) (x : Nat) (hx : x ∈ xs) : x ≤ xs.sum := by
  induction xs with
  | nil => simp at hx
  | cons a xs ih =>
    simp only [List.mem_cons, List.sum_cons] at hx ⊢
    rcases hx with h|h
    · omega
    · have h' := ih h
      omega

theorem lowRemainder (d r s : Nat) (h : d-r ≤ s) (hr : r ≤ d)
    (hs : s+2 ≤ d) : 2 ≤ r := by omega

theorem otherNonzero (d r s : Nat) (h : d-r ≤ s+1) (hr : r ≤ d)
    (hs : s+2 ≤ d) : 1 ≤ r := by omega

/- Whole-block detour: subtract b-1 from a donor with remainder b-1,
   then add b-1 to a positive-remainder intermediate. -/
theorem donorKeepsQuota (b x : Int) (hb : b ≥ 3) (hr : x%b=b-1) :
    (x-(b-1))/b=x/b := (reserveSmall b x (b-1) (by omega) (by omega)).1

theorem positiveRecipientGains (b x : Int) (hb : b ≥ 3) (hr : x%b≥1) :
    (x+(b-1))/b=x/b+1 := by
  suffices hh : (x+(b-1))/b=x/b+1 ∧ (x+(b-1))%b=x%b-1 from hh.1
  apply (Int.ediv_emod_unique (by omega : 0<b)).2
  have he := Int.emod_add_mul_ediv x b
  have hlt := Int.emod_lt_of_pos x (by omega : 0<b)
  refine ⟨?_, ?_, ?_⟩
  · show x%b-1+b*(x/b+1)=x+(b-1)
    rw [Int.mul_add, Int.mul_one]
    omega
  · omega
  · omega

/- The high-high bypass requires m >= 2t-2.  This follows whenever
   the residual t-1 heavy quotas occupy at most k labels. -/
theorem bypassBudget (d k t m : Nat) (hd : d≥2) (hk : k≥3)
    (hm : m≥d*(k-1)+2) (ht : t≤k+1) : m≥2*t-2 := by
  have h := Nat.mul_le_mul_right (k-1) hd
  omega

/- Congruent repeated baselines fit the total mass if the possible
   shortfall is smaller than one token. -/
theorem baselineFits (d n R : Nat) (hd : d > 0) (hcap : R < n+d)
    (hmod : R % d = n % d) : R ≤ n := by
  have hr := Nat.mod_add_div R d
  have hn := Nat.mod_add_div n d
  by_cases h : R ≤ n
  · exact h
  · have hdiv : R / d > n / d := by
      by_cases hdiv : R/d ≤ n/d
      · have hmul := Nat.mul_le_mul_left d hdiv
        omega
      · omega
    have hmul := Nat.mul_le_mul_left d (show n/d+1 ≤ R/d by omega)
    rw [Nat.mul_add, Nat.mul_one] at hmul
    omega

#print axioms reserveBlock
#print axioms reserveSmall
#print axioms reserveOne
#print axioms lowMergedQuota
#print axioms lowNoSingleton
#print axioms member_le_sum
#print axioms lowRemainder
#print axioms otherNonzero
#print axioms donorKeepsQuota
#print axioms positiveRecipientGains
#print axioms bypassBudget
#print axioms baselineFits

end UniformCsBoundary29
