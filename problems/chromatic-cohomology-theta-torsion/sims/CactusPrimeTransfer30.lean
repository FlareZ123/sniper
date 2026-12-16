import Std

namespace CactusPrimeTransfer30

/-- Actual graded Hilbert contribution of the interval F[x]/x^len[start],
after imposing x^k. This is characteristic independent. -/
def capContribution (start len k grade : Nat) : Int :=
  if start ≤ grade ∧ grade < start + min len k then 1 else 0

/-- A cap increase from k-1 to k adds exactly the k-th element of each
interval whose length is at least k, in its actual shifted grade. -/
theorem cap_step (s l k g : Nat) (hk : 0 < k) :
    capContribution s l k g - capContribution s l (k-1) g =
      if k ≤ l ∧ g + 1 = s+k then 1 else 0 := by
  unfold capContribution
  by_cases h : k ≤ l
  · have h' : k-1 ≤ l := by omega
    rw [Nat.min_eq_right h, Nat.min_eq_right h']
    split <;> split <;> split <;> omega
  · have hl : l ≤ k-1 := by omega
    have hl' : l ≤ k := by omega
    rw [Nat.min_eq_left hl', Nat.min_eq_left hl]
    simp [h]

/-- The two shifted successive differences recover the exact length and
birth grade, not merely the total rank. -/
theorem interval_reconstruction (s l k birth : Nat) (hk : 0 < k) :
    (capContribution s l k (birth+k-1) - capContribution s l (k-1) (birth+k-1)) -
    (capContribution s l (k+1) (birth+k) - capContribution s l k (birth+k)) =
      if l=k ∧ s=birth then 1 else 0 := by
  rw [cap_step s l k _ hk]
  have h : (k+1)-1=k := by omega
  have h2 := cap_step s l (k+1) (birth+k) (by omega)
  rw [h] at h2
  rw [h2]
  split <;> split <;> split <;> omega

abbrev Interval := Nat × Nat

def profile (xs : List Interval) (k grade : Nat) : Int :=
  (xs.map (fun x => capContribution x.1 x.2 k grade)).sum

def multiplicity (xs : List Interval) (birth k : Nat) : Int :=
  (xs.map (fun x => if x.2=k ∧ x.1=birth then 1 else 0)).sum

/-- Exact recovery for an arbitrary finite sum of homogeneous intervals. -/
theorem profile_reconstruction (xs : List Interval) (birth k : Nat) (hk : 0 < k) :
    (profile xs k (birth+k-1) - profile xs (k-1) (birth+k-1)) -
    (profile xs (k+1) (birth+k) - profile xs k (birth+k)) = multiplicity xs birth k := by
  induction xs with
  | nil => simp [profile,multiplicity]
  | cons x xs ih =>
    have h := interval_reconstruction x.1 x.2 k birth hk
    simp only [profile,multiplicity,List.map_cons,List.sum_cons] at ih ⊢
    omega

/-- A persistent one-dimensional rank jump for all root caps k>=a is
precisely replacement of a length-(a-1) interval by one length-a interval
with the same birth. -/
theorem persistent_jump (s a k g : Nat) (ha : 1 ≤ a) :
    capContribution s a k g - capContribution s (a-1) k g =
      if a ≤ k ∧ g+1=s+a then 1 else 0 := by
  unfold capContribution
  by_cases h : a ≤ k
  · have h' : a-1 ≤ k := by omega
    rw [Nat.min_eq_left h,Nat.min_eq_left h']
    split <;> split <;> split <;> omega
  · have h1 : k ≤ a := by omega
    have h2 : k ≤ a-1 := by omega
    rw [Nat.min_eq_right h1,Nat.min_eq_right h2]
    simp [h]

/-- The transient one-dimensional jump at root cap k=a is precisely the
crossing-pair correction: (a+1,s),(a-1,s+1) -> (a,s),(a,s+1). -/
theorem transient_jump (s a k g : Nat) (ha : 1 ≤ a) :
    capContribution s a k g + capContribution (s+1) a k g -
      capContribution s (a+1) k g - capContribution (s+1) (a-1) k g =
      if k=a ∧ g=s+a then 1 else 0 := by
  unfold capContribution
  by_cases hlt : k < a
  · have h1 : k ≤ a := by omega
    have h2 : k ≤ a+1 := by omega
    have h3 : k ≤ a-1 := by omega
    rw [Nat.min_eq_right h1,Nat.min_eq_right h2,Nat.min_eq_right h3]
    have hn : k ≠ a := by omega
    simp [hn] <;> omega
  · by_cases heq : k=a
    · subst k
      have h1 : a ≤ a+1 := by omega
      have h2 : a-1 ≤ a := by omega
      rw [Nat.min_self,Nat.min_eq_right h1,Nat.min_eq_left h2]
      split <;> split <;> split <;> split <;> omega
    · have h1 : a ≤ k := by omega
      have h2 : a+1 ≤ k := by omega
      have h3 : a-1 ≤ k := by omega
      rw [Nat.min_eq_left h1,Nat.min_eq_left h2,Nat.min_eq_left h3]
      simp only [heq,false_and,ite_false]
      split <;> split <;> split <;> split <;> omega

/-- Inserting the root as an additional minimum-cap mark splits one gap.
The odd-gap count increases by two exactly when both resulting gaps are odd. -/
theorem odd_gap_insertion (u v : Nat) :
    u%2 + v%2 = (u+v)%2 + (if u%2=1 ∧ v%2=1 then 2 else 0) := by
  split <;> omega

/-- The terminal torsion order is of the same parity as the original index. -/
theorem terminal_order_parity (m a : Nat) (ha : a ≤ m) (hb : m+2 ≤ 2*a) :
    2 ≤ 2*a-m ∧ 2*a-m ≤ m ∧ (2*a-m)%2=m%2 := by omega

/-- Every admissible terminal order is actually realized by a legal uniform
cap on an odd cycle: the midpoint (m+b)/2 is integral. -/
theorem realize_terminal_order (m b : Nat) (hb : 2 ≤ b) (hbm : b ≤ m)
    (hpar : b%2=m%2) :
    let a := (m+b)/2
    1 ≤ a ∧ a ≤ m ∧ 2*a-m=b := by
  dsimp
  omega

#print axioms cap_step
#print axioms interval_reconstruction
#print axioms profile_reconstruction
#print axioms persistent_jump
#print axioms transient_jump
#print axioms odd_gap_insertion
#print axioms terminal_order_parity
#print axioms realize_terminal_order

end CactusPrimeTransfer30
