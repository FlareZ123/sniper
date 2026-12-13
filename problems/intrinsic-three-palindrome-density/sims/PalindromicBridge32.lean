import Lean

namespace PalindromicBridge32

-- The exact arithmetic statement behind the linear phase.  Here m is a base
-- and m^2 <= n < m^3 ensures exactly three digits.  No approximated phase.
theorem residue_bridge (n m : Int) (hm : 2 ≤ m)
    (hn : m*m ≤ n) (hN : n < m*(m*m)) :
    n % m = n / (m*m) ↔
    m*(m*m)-m*m < (n*(m*m-1)) % (m*(m*m)) := by
  let s := m*m
  let c := m*s
  let k := n%m
  let r := n/s
  let u := n%s
  let q := n/m
  let d := k*s-n
  change k=r ↔ c-s < (n*(s-1))%c
  change s ≤ n at hn
  change n < c at hN
  have hmpos : 0 < m := by omega
  have hs : 0 < s := Int.mul_pos hmpos hmpos
  have hc : 0 < c := Int.mul_pos hmpos hs
  have hq : k+m*q=n := Int.emod_add_mul_ediv n m
  have hr : u+s*r=n := Int.emod_add_mul_ediv n s
  have hk0 : 0 ≤ k := Int.emod_nonneg n (by omega)
  have hkm : k < m := Int.emod_lt_of_pos n hmpos
  have hu0 : 0 ≤ u := Int.emod_nonneg n (by omega)
  have hus : u < s := Int.emod_lt_of_pos n hs
  have hr1 : 1 ≤ r := by
    by_cases h : 1 ≤ r
    · exact h
    · have hh : s*r ≤ s*0 := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      simp at hh
      omega
  have hprod : n*s = k*s+c*q := by
    have hh := congrArg (fun x : Int => x*s) hq
    change (k+m*q)*s=n*s at hh
    rw [Int.add_mul] at hh
    have hcc : (m*q)*s=c*q := by dsimp [c]; ac_rfl
    rw [hcc] at hh
    exact hh.symm
  have hphase : (n*(s-1))%c=d%c := by
    have he : n*(s-1)=d+c*q := by
      rw [Int.mul_sub, Int.mul_one, hprod]
      dsimp [d]
      omega
    rw [he, Int.add_mul_emod_self_left]
  rw [hphase]
  have hdlo : -c < d := by
    have hh : 0 ≤ k*s := Int.mul_nonneg hk0 (by omega)
    dsimp [d]; omega
  have hdhi : d < c-s := by
    have hh : k*s ≤ (m-1)*s := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    rw [Int.sub_mul, Int.one_mul] at hh
    change k*s ≤ c-s at hh
    dsimp [d]; omega
  have hu_ne : k=r → u≠0 := by
    intro hkr huz
    have hmdiv : m ∣ s := ⟨m,rfl⟩
    have he := Int.emod_emod_of_dvd n hmdiv
    change u%m=k at he
    rw [huz, Int.zero_emod] at he
    omega
  have hkr : k=r ↔ -s<d ∧ d<0 := by
    constructor
    · intro he
      have hu_pos : 0 < u := by have := hu_ne he; omega
      have hks : k*s=s*r := by rw [he, Int.mul_comm]
      dsimp [d]; omega
    · intro hd
      by_cases he : k=r
      · exact he
      · by_cases hlt : k<r
        · have hh : (k+1)*s ≤ r*s := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
          rw [Int.add_mul, Int.one_mul, Int.mul_comm r s] at hh
          dsimp [d] at hd
          omega
        · have hh : (r+1)*s ≤ k*s := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
          rw [Int.add_mul, Int.one_mul, Int.mul_comm r s] at hh
          dsimp [d] at hd
          omega
  rw [hkr]
  by_cases hd0 : 0 ≤ d
  · rw [Int.emod_eq_of_lt hd0 (by omega)]
    omega
  · have hadd : (d+c)%c=d%c := by
      simpa using Int.add_mul_emod_self_left d c 1
    have hrem : (d+c)%c=d+c := Int.emod_eq_of_lt (by omega) (by omega)
    rw [hrem] at hadd
    omega

-- Integer determinant separation: two distinct rational centers with
-- positive denominators have cross-numerator gap at least one.
theorem farey_numerator (a b c d : Int) (h : a*d ≠ b*c) :
    1 ≤ a*d-b*c ∨ 1 ≤ b*c-a*d := by omega

-- The literal three-digit arithmetic: n = r*m^2 + middle*m + r.
-- Given two Euclidean decompositions, equality of end digits is equivalent
-- to the palindromic reconstruction formula.
theorem digit_reconstruction (m n r s k : Int)
    (h : n=r*m*m+s*m+k) :
    k=r ↔ n=r*(m*m+1)+s*m := by
  rw [Int.mul_add, Int.mul_one, ← Int.mul_assoc]
  omega

#print axioms residue_bridge
#print axioms farey_numerator
#print axioms digit_reconstruction

end PalindromicBridge32
