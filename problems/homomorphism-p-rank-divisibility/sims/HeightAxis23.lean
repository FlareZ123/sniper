import Std

theorem minMixedDifference (i r : Nat) (hi : 0<i) (hr : 0<r) :
  (Int.ofNat (min i r) - Int.ofNat (min (i-1) r)) -
  (Int.ofNat (min i (r-1)) - Int.ofNat (min (i-1) (r-1))) =
  (if i=r then 1 else 0) := by
  rcases Nat.lt_trichotomy i r with h | h | h
  · have h1 : i ≤ r := by omega
    have h2 : i-1 ≤ r := by omega
    have h3 : i ≤ r-1 := by omega
    have h4 : i-1 ≤ r-1 := by omega
    simp [Nat.min_eq_left h1, Nat.min_eq_left h2, Nat.min_eq_left h3, Nat.min_eq_left h4, Nat.ne_of_lt h]
  · subst r
    have h1 : i-1 ≤ i := by omega
    simp [Nat.min_eq_left h1, Nat.min_eq_right h1]
    omega
  · have h1 : r ≤ i := by omega
    have h2 : r ≤ i-1 := by omega
    have h3 : r-1 ≤ i := by omega
    have h4 : r-1 ≤ i-1 := by omega
    simp [Nat.min_eq_right h1, Nat.min_eq_right h2, Nat.min_eq_right h3, Nat.min_eq_right h4, Nat.ne_of_gt h]

def epow (p j a b n : Nat) : Nat × Nat :=
  let m := p^j
  ((n*a)%m, (n*b + p^(j-1)*(n*a/m))%m)

theorem e2j3 : ∀ a b : Fin 8, epow 2 3 a.val b.val 16 = (0,0) := by decide
theorem e3j2 : ∀ a b : Fin 9, epow 3 2 a.val b.val 27 = (0,0) := by decide
theorem e3primitive : ∀ a b : Fin 9, a.val%3≠0 → epow 3 2 a.val b.val 9 ≠ (0,0) := by decide
theorem e3split : epow 3 2 3 8 3 = (0,0) := by decide
theorem e2split : epow 2 3 2 7 4 = (0,0) := by decide
theorem valWitness : (1+2*3^4 : Nat)=163 ∧ 1+2*3^4+6*3^6=13*349 ∧ (1+2*3^4+6*3^6)%169=143 := by decide
theorem nontrivialPrimeTo3 : (3^81 : Nat)%163=162 ∧ (3^3 : Nat)%349≠1 := by decide

#print axioms minMixedDifference
#print axioms e2j3
#print axioms e3j2
#print axioms e3primitive
#print axioms e3split
#print axioms e2split
#print axioms valWitness
#print axioms nontrivialPrimeTo3
