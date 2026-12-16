import Lean
import PalindromicBridge32

namespace PalindromicLocal47

/-- Literal three-digit palindrome in base m: both end digits r are
nonzero, and the middle digit s is within the base. -/
def ThreePalindrome (n m : Int) : Prop :=
  ∃ r s : Int, 0 < r ∧ r < m ∧ 0 ≤ s ∧ s < m ∧
    n = r * (m*m+1) + s*m

/-- No digit-length premise is hidden: it follows from the literal digits.
Conversely Euclidean division reconstructs both legal digits. -/
theorem literal_digits_iff (n m : Int) (hm : 2 ≤ m) :
    ThreePalindrome n m ↔
    m*m ≤ n ∧ n < m*(m*m) ∧ n % m = n / (m*m) := by
  have hmpos : 0 < m := by omega
  have hm0 : 0 ≤ m := by omega
  let p := m*m
  have hp : 0 < p := Int.mul_pos hmpos hmpos
  have hp0 : 0 ≤ p := by omega
  change ThreePalindrome n m ↔ p ≤ n ∧ n < m*p ∧ n%m=n/p
  constructor
  · rintro ⟨r,s,hr,hrm,hs,hsm,he⟩
    have he' : n=r*p+s*m+r := by
      change n=r*(p+1)+s*m at he
      rw [Int.mul_add, Int.mul_one] at he
      omega
    have hsm0 : 0 ≤ s*m := Int.mul_nonneg hs hm0
    have hsmhi : s*m ≤ p-m := by
      have hh := Int.mul_le_mul_of_nonneg_right (a:=s) (b:=m-1) (c:=m) (by omega) hm0
      rw [Int.sub_mul, Int.one_mul] at hh
      exact hh
    have hulo : 0 ≤ s*m+r := by omega
    have huhi : s*m+r < p := by omega
    have hlo : r*p ≤ n := by omega
    have hhi : n < (r+1)*p := by rw [Int.add_mul, Int.one_mul]; omega
    have hrp : p ≤ r*p := by
      have hh := Int.mul_le_mul_of_nonneg_right (a:=1) (b:=r) (c:=p) (by omega) hp0
      simpa using hh
    have hmp : (r+1)*p ≤ m*p := Int.mul_le_mul_of_nonneg_right (by omega) hp0
    have hqlo : r ≤ n/p := (Int.le_ediv_iff_mul_le hp).2 hlo
    have hqhi : n/p < r+1 := Int.ediv_lt_of_lt_mul hp hhi
    have hq : n/p=r := by omega
    have he'' : n=r+m*(r*m+s) := by
      rw [he', Int.mul_add]
      dsimp [p]
      ac_rfl
    have hk : n%m=r := by
      rw [he'', Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by omega) hrm]
    exact ⟨by omega,by omega,by omega⟩
  · rintro ⟨hn,hN,hkr⟩
    let r := n/p
    let u := n%p
    let s := u/m
    have hr : 1 ≤ r := (Int.le_ediv_iff_mul_le hp).2 (by simpa using hn)
    have hrm : r<m := Int.ediv_lt_of_lt_mul hp hN
    have hu0 : 0 ≤ u := Int.emod_nonneg n (by omega)
    have hup : u<p := Int.emod_lt_of_pos n hp
    have hs : 0 ≤ s := Int.ediv_nonneg hu0 hm0
    have hsm : s<m := Int.ediv_lt_of_lt_mul hmpos hup
    have hmdiv : m ∣ p := ⟨m,rfl⟩
    have hk : u%m=r := (Int.emod_emod_of_dvd n hmdiv).trans hkr
    have hru : u+p*r=n := Int.emod_add_mul_ediv n p
    have hsu : u%m+m*s=u := Int.emod_add_mul_ediv u m
    rw [hk] at hsu
    refine ⟨r,s,by omega,hrm,hs,hsm,?_⟩
    change n=r*(p+1)+s*m
    rw [Int.mul_comm p r] at hru
    rw [Int.mul_add,Int.mul_one]
    rw [Int.mul_comm m s] at hsu
    omega

/-- Complete literal arithmetic-to-phase bridge, including digit bounds. -/
theorem literal_phase_iff (n m : Int) (hm : 2 ≤ m) :
    ThreePalindrome n m ↔
    m*m ≤ n ∧ n < m*(m*m) ∧
    m*(m*m)-m*m < (n*(m*m-1)) % (m*(m*m)) := by
  rw [literal_digits_iff n m hm]
  constructor
  · rintro ⟨hn,hN,h⟩
    exact ⟨hn,hN,(PalindromicBridge32.residue_bridge n m hm hn hN).1 h⟩
  · rintro ⟨hn,hN,h⟩
    exact ⟨hn,hN,(PalindromicBridge32.residue_bridge n m hm hn hN).2 h⟩

/-- Uniform short interval: bases inside this range are eligible for every
integer in the interval, not merely almost all integers. -/
theorem interval_eligibility (X H n m : Int) (hH : H ≤ X)
    (hn : X ≤ n) (hN : n ≤ X+H)
    (hs : m*m ≤ H) (hc : X+H < m*(m*m)) :
    m*m ≤ n ∧ n < m*(m*m) := by omega

/-- Low-numerator group split: count of positive integers a satisfying
H*a <= M^2*d times the group cap floor(2*M/d) is at most 2*M^3/H.
This is the exact scaled form, so no rational rounding is assumed. -/
theorem low_numerator_cap (M H d : Nat) :
    (M*M*d/H)*(2*M/d)*H ≤ 2*M*M*M := by
  calc
    (M*M*d/H)*(2*M/d)*H = (M*M*d/H*H)*(2*M/d) := by ac_rfl
    _ ≤ (M*M*d)*(2*M/d) := Nat.mul_le_mul_right _ (Nat.div_mul_le_self _ _)
    _ = (M*M)*(d*(2*M/d)) := by ac_rfl
    _ ≤ 2*M*M*M := by
      calc
        (M*M)*(d*(2*M/d)) ≤ (M*M)*(2*M) := Nat.mul_le_mul_left _ (Nat.mul_div_le (2*M) d)
        _ = 2*M*M*M := by ac_rfl

/-- The same cap holds for any distinct positive numerator list obeying the
cut. This explicitly verifies the counting step used in the split. -/
theorem low_numerator_list_cap (M H d : Nat) (hH : 0 < H)
    (as : List Nat) (hd : as.Nodup)
    (ha : ∀ a ∈ as, 0 < a ∧ H*a ≤ M*M*d) :
    as.length*(2*M/d)*H ≤ 2*M*M*M := by
  have hsub : as ⊆ List.range (M*M*d/H+1) := by
    intro a ham
    have h := (ha a ham).2
    rw [Nat.mul_comm H a] at h
    have hle := (Nat.le_div_iff_mul_le hH).2 h
    exact List.mem_range.2 (by omega)
  have hz : 0 ∉ as := by intro hz; have := (ha 0 hz).1; omega
  have hd' : (0::as).Nodup := List.nodup_cons.2 ⟨hz,hd⟩
  have hsub' : 0::as ⊆ List.range (M*M*d/H+1) := by
    intro a ham
    rcases List.mem_cons.1 ham with he|he
    · subst a; exact List.mem_range.2 (Nat.zero_lt_succ _)
    · exact hsub he
  have hl := hd'.length_le_of_subset hsub'
  simp at hl
  have hl' : as.length ≤ M*M*d/H := by omega
  exact Nat.le_trans (Nat.mul_le_mul_right H (Nat.mul_le_mul_right _ hl')) (low_numerator_cap M H d)

#print axioms literal_digits_iff
#print axioms literal_phase_iff
#print axioms interval_eligibility
#print axioms low_numerator_cap
#print axioms low_numerator_list_cap

end PalindromicLocal47
