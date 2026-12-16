import Lean

namespace SunScaled12
set_option maxHeartbeats 2000000

/-- The arithmetic progression excludes all dyadic prime carriers below 8n
    and all exceptional near-endpoint prime pairs. -/
theorem residue_period (p b : Nat) (h : 2 ^ 120 % p = 1) (t : Nat) :
    2 ^ (b + 120*t) % p = 2^b % p := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [show b + 120*(t+1) = (b+120*t)+120 by omega, Nat.pow_add, Nat.mul_mod, ih, h]
    simp

theorem progression_residues (t : Nat) (n : Nat) (hn : n = 2^(51+120*t)) :
    n % 3 = 2 ∧ n % 5 = 3 ∧ n % 7 = 1 ∧ n % 11 = 2 ∧ n % 13 = 8 ∧ n % 17 = 8 := by
  subst n
  exact ⟨residue_period 3 51 (by decide) t,
    residue_period 5 51 (by decide) t,
    residue_period 7 51 (by decide) t,
    residue_period 11 51 (by decide) t,
    residue_period 13 51 (by decide) t,
    residue_period 17 51 (by decide) t⟩

-- Work with modular congruences as remainders. Each prime carrier has a
-- certified nontrivial divisor, with strict inequality supplied separately.
theorem exclude_dyadic (n : Nat)
    (h3 : n%3=2) (h5 : n%5=3) (h7 : n%7=1)
    (h11 : n%11=2) (h17 : n%17=8) :
    (n+1)%3=0 ∧ (2*n+1)%17=0 ∧ (3*n+1)%5=0 ∧
    (4*n+1)%3=0 ∧ (5*n+1)%11=0 ∧ (6*n+1)%7=0 ∧ (7*n+1)%3=0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · clear h5 h7 h11 h17; omega
  · clear h3 h5 h7 h11; omega
  · clear h3 h7 h11 h17; omega
  · clear h5 h7 h11 h17; omega
  · clear h3 h5 h7 h17; omega
  · clear h3 h5 h11 h17; omega
  · clear h5 h7 h11 h17; omega

theorem exclude_endpoint_pairs (n : Nat) (hn : n >= 4)
    (h3 : n%3=2) (h13 : n%13=8) :
    (2*n-1)%3=0 ∧ (2*n-3)%13=0 ∧
    (8*n-19)%3=0 ∧ (2*n-7)%3=0 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · clear h13; omega
  · clear h3; omega
  · clear h13; omega
  · clear h13; omega

/-- Balanced opposite-parity divisor pairs cannot survive near-eight. -/
theorem balanced_sum (q r d n : Int)
    (hq : 9 ≤ q) (hr : 9 ≤ r) (hqr : q*r=2*d)
    (hd : d < 8*n) (hn : 1024 ≤ n) : q+r+1 < 2*n := by
  have h := Int.mul_nonneg (show 0 ≤ q-9 by omega) (show 0 ≤ r-9 by omega)
  have he : (q-9)*(r-9) = q*r-9*q-9*r+81 := by grind
  rw [he,hqr] at h
  omega

/-- Dyadic minimum pair. -/
theorem min_dyadic (q t P : Int) (ht : 1 ≤ t) (h : q ≤ 2*P) :
    q*t + 2*P ≤ q + 2*P*t := by
  have h0 := Int.mul_nonneg (show 0 ≤ t-1 by omega) (show 0 ≤ 2*P-q by omega)
  grind

/-- Large-prime minimum pair. -/
theorem min_large (Q z r : Int) (hz : 1 ≤ z) (h : r ≤ Q) :
    Q+r*z ≤ Q*z+r := by
  have h0 := Int.mul_nonneg (show 0 ≤ z-1 by omega) (show 0 ≤ Q-r by omega)
  grind

/-- If the carrier has size P at least n-3 and is part of an even
    near-eight modulus, the even cofactor is at most 8. -/
theorem small_even_cofactor (n P b t : Nat)
    (hn : n ≥ 1024) (hP : P+3 ≥ n) (hb : b ≥ P+1)
    (hm : b*t < 8*n) : t ≤ 8 := by
  by_cases ht : t ≤ 8
  · exact ht
  · have h1 : t ≥ 9 := by omega
    have h2 := Nat.mul_le_mul_left b h1
    omega

/-- If the carrier is dyadic with local order P, the first odd
    cofactor that can add an odd order in this range is 7. -/
theorem mixed_7_carrier (n P b : Nat) (hn : n ≥ 1024)
    (hP : P+3 ≥ n) (hb : b ≥ P+1) (hm : 7*b < 8*n)
    (hd : P ∣ b-1) : b=P+1 := by
  obtain ⟨j,hj⟩ := hd
  have hP0 : P>0 := by omega
  have hj0 : j>0 := by
    by_cases h : j=0
    · subst j
      simp at hj
      omega
    · omega
  by_cases he : j=1
  · subst j
    simp at hj
    omega
  · have hj2 : j≥2 := by omega
    have hh := Nat.mul_le_mul_left P hj2
    omega

/-- Scaling an integer sequence by two changes the congruence modulus
    exactly by removing one factor of two. This is the even branch. -/
theorem scaled_even_dvd (s x y : Int) :
    2*s ∣ 2*x-2*y ↔ s ∣ x-y := by
  constructor
  · rintro ⟨j,hj⟩
    exact ⟨j, by grind⟩
  · rintro ⟨j,hj⟩
    exact ⟨j, by grind⟩

/-- Odd moduli have exactly the same collisions after scaling. -/
theorem scaled_odd_dvd (s x y t : Int) (hs : s=2*t+1) :
    s ∣ 2*x-2*y ↔ s ∣ x-y := by
  constructor
  · rintro ⟨j,hj⟩
    refine ⟨j*(t+1)-(x-y), ?_⟩
    grind
  · rintro ⟨j,hj⟩
    exact ⟨2*j, by grind⟩

/-- The actual source sequences, with integer powers and exact collisions. -/
def tri (i : Nat) : Nat := i*(i-1)/2

def distinguishes (a : Int) (n m : Nat) : Prop :=
  ∀ i j : Nat, 1 ≤ i → i<j → j≤n → ¬ (m : Int) ∣ a^(tri j)-a^(tri i)

def scaledDistinguishes (a : Int) (n m : Nat) : Prop :=
  ∀ i j : Nat, 1 ≤ i → i<j → j≤n → ¬ (m : Int) ∣ 2*a^(tri j)-2*a^(tri i)

theorem literal_scaled_even (a : Int) (n m : Nat) :
    scaledDistinguishes a n (2*m) ↔ distinguishes a n m := by
  simp only [scaledDistinguishes, distinguishes, Int.natCast_mul]
  constructor <;> intro H i j hi hij hj hd
  · exact H i j hi hij hj ((scaled_even_dvd _ _ _).mpr hd)
  · exact H i j hi hij hj ((scaled_even_dvd _ _ _).mp hd)

theorem literal_scaled_odd (a : Int) (n m : Nat) :
    scaledDistinguishes a n (2*m+1) ↔ distinguishes a n (2*m+1) := by
  simp only [scaledDistinguishes, distinguishes, Int.natCast_add, Int.natCast_mul]
  constructor <;> intro H i j hi hij hj hd
  · exact H i j hi hij hj ((scaled_odd_dvd _ _ _ m rfl).mpr hd)
  · exact H i j hi hij hj ((scaled_odd_dvd _ _ _ m rfl).mp hd)

theorem tri_twice (i : Nat) : 2*tri i = i*(i-1) := by
  have hm : (i*(i-1))%2=0 := by
    rw [Nat.mul_mod]
    rcases Nat.mod_two_eq_zero_or_one i with h|h
    · simp [h]
    · have h2 : (i-1)%2=0 := by omega
      simp [h,h2]
  unfold tri
  omega

theorem tri_difference (i j : Nat) (hi : 1≤i) (hij : i≤j) :
    2*(tri j-tri i) = (j-i)*(j+i-1) := by
  have h1 := tri_twice i
  have h2 := tri_twice j
  have h3 : j*(j-1) = i*(i-1)+(j-i)*(j+i-1) := by
    apply Int.ofNat_inj.mp
    simp only [Int.natCast_mul, Int.natCast_add, Int.ofNat_sub (show 1≤j by omega), Int.ofNat_sub hi, Int.ofNat_sub hij, Int.ofNat_sub (show 1≤j+i by omega)]
    grind
  omega

theorem dyadic_tri_injective (k i j : Nat) (hi : 1 ≤ i) (hij : i<j) (hj : j≤2^k) :
    ¬ 2^k ∣ tri j-tri i := by
  intro h
  have hm := Nat.mul_dvd_mul_left 2 h
  have hp : 2^(k+1) = 2*2^k := by rw [Nat.pow_succ,Nat.mul_comm]
  rw [← hp, tri_difference i j hi (by omega)] at hm
  let x := j-i
  let y := j+i-1
  have hxy : x+y=2*j-1 := by dsimp [x,y]; omega
  have hx : 0 < x := by dsimp [x]; omega
  have hy : 0 < y := by dsimp [y]; omega
  have hx' : x < 2^(k+1) := by rw [hp]; dsimp [x]; omega
  have hy' : y < 2^(k+1) := by rw [hp]; dsimp [y]; omega
  change 2^(k+1) ∣ x*y at hm
  rcases Nat.mod_two_eq_zero_or_one x with he|ho
  · have hyodd : y%2=1 := by omega
    have hc : Nat.Coprime 2 y := by
      rw [Nat.coprime_iff_gcd_eq_one, Nat.gcd_rec, hyodd,Nat.gcd_one_left]
    have hdiv := (hc.pow_left (k+1)).dvd_of_dvd_mul_right hm
    have := Nat.le_of_dvd hx hdiv
    omega
  · have hc : Nat.Coprime 2 x := by
      rw [Nat.coprime_iff_gcd_eq_one, Nat.gcd_rec, ho,Nat.gcd_one_left]
    have hdiv := (hc.pow_left (k+1)).dvd_of_dvd_mul_left hm
    have := Nat.le_of_dvd hy hdiv
    omega

/-- Frozen A44 progression, all five certified residues. -/
theorem original_period (p b : Nat) (h : 2 ^ 24 % p = 1) (t : Nat) :
    2 ^ (b + 24*t) % p = 2^b % p := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [show b + 24*(t+1) = (b+24*t)+24 by omega, Nat.pow_add, Nat.mul_mod, ih, h]
    simp

theorem original_progression (t n : Nat) (hn : n=2^(19+24*t)) :
    (n+1)%3=0 ∧ (2*n+1)%17=0 ∧ (3*n+1)%5=0 ∧
    (4*n-5)%3=0 ∧ (4*n-1)%7=0 := by
  have h3 : n%3=2 := by rw [hn, original_period 3 19 (by decide)]
  have h17 : n%17=8 := by rw [hn, original_period 17 19 (by decide)]
  have h5 : n%5=3 := by rw [hn, original_period 5 19 (by decide)]
  have h7 : n%7=2 := by rw [hn, original_period 7 19 (by decide)]
  have hlarge : n≥2^19 := by rw [hn]; exact Nat.pow_le_pow_right (by decide) (by omega)
  clear hn
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · clear h5 h7 h17; omega
  · clear h3 h5 h7; omega
  · clear h3 h7 h17; omega
  · clear h5 h7 h17; omega
  · clear h3 h5 h17; omega

#print axioms literal_scaled_even
#print axioms literal_scaled_odd
#print axioms tri_twice
#print axioms tri_difference
#print axioms dyadic_tri_injective
#print axioms original_progression

#print axioms residue_period
#print axioms progression_residues
#print axioms exclude_dyadic
#print axioms exclude_endpoint_pairs
#print axioms balanced_sum
#print axioms min_dyadic
#print axioms min_large
#print axioms small_even_cofactor
#print axioms mixed_7_carrier
#print axioms scaled_even_dvd
#print axioms scaled_odd_dvd
end SunScaled12
