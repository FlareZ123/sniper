import Std

namespace Agent68

/--
Arithmetic core of the distinct-tail support bound.
For a nonempty tail, r = number_of_parts + number_of_even_parts is at least 1.
The exceptional case r = 1 is exactly one odd cycle.
-/
theorem support_pair_bound
    (A a b r s m n : Nat)
    (hA : 3 <= A)
    (ha : a <= A) (hb : b <= A)
    (hrle : r <= a) (hsle : s <= b)
    (hm : 1 <= m) (hn : 1 <= n)
    (hrel1 : 2 * (m - 1) = a - r)
    (hrel2 : 2 * (n - 1) = b - s)
    (hempty1 : r = 0 <-> a = 0 /\ m = 1)
    (hempty2 : s = 0 <-> b = 0 /\ n = 1)
    (hodd1 : r = 1 -> a % 2 = 1)
    (hodd2 : s = 1 -> b % 2 = 1)
    (hdistinct : r = 1 -> s = 1 -> a = b -> False) :
    m + n <= A := by
  by_cases hr0 : r = 0
  · have hE1 := hempty1.mp hr0
    by_cases hs0 : s = 0
    · have hE2 := hempty2.mp hs0
      omega
    · have hspos : 1 <= s := by omega
      have hnBound : 2*n <= b+1 := by omega
      omega
  · have hrpos : 1 <= r := by omega
    by_cases hs0 : s = 0
    · have hE2 := hempty2.mp hs0
      have hmBound : 2*m <= a+1 := by omega
      omega
    · have hspos : 1 <= s := by omega
      by_cases hr2 : 2 <= r
      · have hmBound : 2*m <= a := by omega
        have hnBound : 2*n <= b+1 := by omega
        omega
      · have hr1 : r = 1 := by omega
        by_cases hs2 : 2 <= s
        · have hmBound : 2*m <= a+1 := by omega
          have hnBound : 2*n <= b := by omega
          omega
        · have hs1 : s = 1 := by omega
          have haodd := hodd1 hr1
          have hbodd := hodd2 hs1
          have hne : a ≠ b := hdistinct hr1 hs1
          have hab : a+b <= 2*A-2 := by omega
          omega

end Agent68

#print axioms Agent68.support_pair_bound
