import Std

namespace CyclicSweepAgent78

def Solution (a b c : Nat) : Prop := 1 < c ∧ c < b ∧ b < a ∧ a^b + b^c = c^a

def Primitive (a b c : Nat) : Prop := a.gcd b = 1 ∧ a.gcd c = 1 ∧ b.gcd c = 1

theorem literal_remainder {a b c m : Nat} (h : Solution a b c) :
    ((a^b)%m + (b^c)%m)%m = (c^a)%m := by
  obtain ⟨_,_,_,he⟩ := h
  rw [Nat.mod_add_mod]
  rw [Nat.add_mod_mod]
  rw [he]

theorem odd_square_mod8 (x : Nat) (hx : x%2 = 1) : x^2%8 = 1 := by
  have h8 : (x%8)%2 = x%2 := by omega
  have hm : x%8 = 1 ∨ x%8 = 3 ∨ x%8 = 5 ∨ x%8 = 7 := by omega
  rw [Nat.pow_mod]
  rcases hm with h | h | h | h <;> rw [h] <;> decide

theorem odd_even_pow_mod8 (x n : Nat) (hx : x%2 = 1) (hn : n%2 = 0) : x^n%8 = 1 := by
  have hn' : n = 2*(n/2) := by omega
  rw [hn', Nat.pow_mul, Nat.pow_mod, odd_square_mod8 x hx]
  simp

theorem odd_odd_pow_mod8 (x n : Nat) (hx : x%2 = 1) (hn : n%2 = 1) : x^n%8 = x%8 := by
  have hn' : n = 2*(n/2)+1 := by omega
  have he := odd_even_pow_mod8 x (2*(n/2)) hx (by omega)
  rw [hn', Nat.pow_add, Nat.mul_mod, he, Nat.pow_one, Nat.one_mul, Nat.mod_mod]

theorem even_pow_mod8 (x n : Nat) (hx : x%2 = 0) (hn : 3 ≤ n) : x^n%8 = 0 := by
  have hm : x%8 = 0 ∨ x%8 = 2 ∨ x%8 = 4 ∨ x%8 = 6 := by omega
  have h3 : x^3%8 = 0 := by
    rw [Nat.pow_mod]
    rcases hm with h | h | h | h <;> rw [h] <;> decide
  have hn' : n = 3+(n-3) := by omega
  rw [hn', Nat.pow_add, Nat.mul_mod, h3, Nat.zero_mul, Nat.zero_mod]

theorem no_two_even {x y : Nat} (hg : x.gcd y = 1) (hx : x%2 = 0) (hy : y%2 = 0) : False := by
  have hd := Nat.dvd_gcd (Nat.dvd_iff_mod_eq_zero.mpr hx) (Nat.dvd_iff_mod_eq_zero.mpr hy)
  rw [hg] at hd
  omega

theorem parity_classes {a b c : Nat} (h : Solution a b c) (hp : Primitive a b c) :
    (a%2=0 ∧ b%8=1 ∧ c%2=1) ∨
    (a%2=1 ∧ b%2=0 ∧ c%8=1) ∨
    (a%8=7 ∧ b%2=1 ∧ c%2=0) := by
  obtain ⟨hc, hcb, hba, heq⟩ := h
  obtain ⟨hab, hac, hbc⟩ := hp
  have hm := literal_remainder (m:=8) (show Solution a b c from ⟨hc,hcb,hba,heq⟩)
  rcases Nat.mod_two_eq_zero_or_one a with ha | ha <;>
  rcases Nat.mod_two_eq_zero_or_one b with hb | hb <;>
  rcases Nat.mod_two_eq_zero_or_one c with hcc | hcc
  · exact False.elim (no_two_even hab ha hb)
  · exact False.elim (no_two_even hab ha hb)
  · exact False.elim (no_two_even hac ha hcc)
  · have hcc3 : 3 ≤ c := by omega
    rw [even_pow_mod8 a b ha (by omega), odd_odd_pow_mod8 b c hb hcc, odd_even_pow_mod8 c a hcc ha] at hm
    omega
  · exact False.elim (no_two_even hbc hb hcc)
  · rw [odd_even_pow_mod8 a b ha hb, even_pow_mod8 b c hb (by omega), odd_odd_pow_mod8 c a hcc ha] at hm
    omega
  · rw [odd_odd_pow_mod8 a b ha hb, odd_even_pow_mod8 b c hb hcc, even_pow_mod8 c a hcc (by omega)] at hm
    omega
  · have hh1 : (a%8)%2=1 := by omega
    have hh2 : (b%8)%2=1 := by omega
    have hh3 : (c%8)%2=1 := by omega
    rw [odd_odd_pow_mod8 a b ha hb, odd_odd_pow_mod8 b c hb hcc, odd_odd_pow_mod8 c a hcc ha] at hm
    omega

-- Exact integer arithmetical core of the interval bounds. Scale log data by
-- an arbitrary positive denominator, so no assumptions on a real library.
theorem interval_bounds (a b E D la lc A C : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hD : 0 < D)
    (hla : D*la ≤ A) (hua : A ≤ D*(la+E))
    (hlc : D*lc ≤ C) (huc : C ≤ D*(lc+E)) :
    D*(a*lc-b*la-b*E) ≤ a*C-b*A ∧
    a*C-b*A ≤ D*(a*lc-b*la+a*E) := by
  have h1 := Int.mul_le_mul_of_nonneg_left hlc ha
  have h2 := Int.mul_le_mul_of_nonneg_left huc ha
  have h3 := Int.mul_le_mul_of_nonneg_left hla hb
  have h4 := Int.mul_le_mul_of_nonneg_left hua hb
  simp only [Int.mul_add, Int.mul_sub] at *
  grind [Int.mul_assoc, Int.mul_comm]

theorem candidate_required (D L H T V : Int) (hD : 0 < D)
    (hL : D*L ≤ V) (hH : V ≤ D*H) (hp : 0 < V) (hu : V < D*T) :
    L < T ∧ 0 < H := by
  constructor
  · by_cases ht0 : L < T
    · exact ht0
    have ht : T ≤ L := by omega
    have hm := Int.mul_le_mul_of_nonneg_left ht (by omega : 0 ≤ D)
    omega
  · by_cases hh0 : 0 < H
    · exact hh0
    have hh : H ≤ 0 := by omega
    have hm := Int.mul_le_mul_of_nonneg_left hh (by omega : 0 ≤ D)
    simp at hm
    omega

theorem jump_safe (H step j : Int) (hs : 0 < step) (hj : 0 ≤ j)
    (h : j < (-H)/step + 1) : H+step*j ≤ 0 := by
  have hj' : j ≤ (-H)/step := by omega
  have hm := (Int.le_ediv_iff_mul_le hs).mp hj'
  rw [Int.mul_comm] at hm
  omega

-- A lower cursor skips every x permanently once the real upper certificate
-- becomes nonpositive. This is the exact logic of both nested loops.
theorem permanent_skip (H step j fLater fNow : Int)
    (hs : 0 < step) (hj : 0 ≤ j) (h : j < (-H)/step+1)
    (hnow : fNow ≤ H+step*j) (hlater : fLater ≤ fNow) : fLater ≤ 0 := by
  have hx := jump_safe H step j hs hj h
  omega

theorem monotone_break (lo T fNow fLater : Int)
    (hlo : lo ≤ fNow) (ht : T ≤ lo) (hmono : fNow ≤ fLater) : T ≤ fLater := by omega

-- Binary modular exponentiation, with the same mathematical invariant as
-- uint64 wraparound (m = 2^64). No enormous integer powers are evaluated.
def powMod (a n m : Nat) : Nat :=
  if h : n = 0 then 1 % m else
    let r := powMod a (n/2) m
    if n%2=0 then (r*r)%m else ((r*r)%m*a)%m
termination_by n
decreasing_by exact Nat.div_lt_self (by omega) (by decide)

theorem powMod_correct (a n m : Nat) : powMod a n m = a^n % m := by
  rw [powMod]
  split
  · rename_i h; simp [h]
  · rename_i h
    have ih := powMod_correct a (n/2) m
    simp only [ih]
    split
    · rename_i he
      have hn : n = n/2+n/2 := by omega
      have hx : a^n % m = (a^(n/2)%m * (a^(n/2)%m))%m := by
        rw [← Nat.mul_mod, ← Nat.pow_add, ← hn]
      exact hx.symm
    · rename_i he
      have hn : n = n/2+n/2+1 := by omega
      have hx : a^n % m = (((a^(n/2)%m * (a^(n/2)%m))%m)*a)%m := by
        rw [← Nat.mul_mod (a^(n/2)) (a^(n/2)), ← Nat.pow_add]
        rw [Nat.mod_mul_mod, ← Nat.pow_succ]
        congr 2
      exact hx.symm
termination_by n
decreasing_by exact Nat.div_lt_self (by omega) (by decide)

def modularTest (a b c m : Nat) : Bool :=
  ((powMod a b m + powMod b c m)%m == powMod c a m)

theorem modularTest_required {a b c m : Nat} (h : Solution a b c) : modularTest a b c m = true := by
  simp [modularTest, powMod_correct, literal_remainder h]

-- Ceiling and floor inequalities, expressed without division of rationals.
def ceildiv (x y : Nat) := x/y + if x%y = 0 then 0 else 1

theorem ceildiv_upper (x y : Nat) (hy : 0 < y) : x ≤ ceildiv x y * y := by
  unfold ceildiv
  have h := Nat.div_add_mod x y
  have hr := Nat.mod_lt x hy
  split
  · rename_i hm; rw [Nat.add_zero, Nat.mul_comm]; omega
  · rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm (x/y) y]; omega

theorem floor_lower (x y : Nat) : (x/y)*y ≤ x := Nat.div_mul_le_self x y

-- Cross-multiplied rational bounds: lo <= Q*num/den <= hi.
def scaledBound (Q lo hi num den : Nat) : Prop := lo*den ≤ Q*num ∧ Q*num ≤ hi*den

theorem initial_scaledBound (Q num den : Nat) (hd : 0 < den) :
    scaledBound Q (Q*num/den) (ceildiv (Q*num) den) num den :=
  ⟨floor_lower (Q*num) den, ceildiv_upper (Q*num) den hd⟩

theorem mul_scaledBound (Q lo1 hi1 num1 den1 lo2 hi2 num2 den2 : Nat)
    (hQ : 0 < Q) (h1 : scaledBound Q lo1 hi1 num1 den1)
    (h2 : scaledBound Q lo2 hi2 num2 den2) :
    scaledBound Q (lo1*lo2/Q) (ceildiv (hi1*hi2) Q) (num1*num2) (den1*den2) := by
  obtain ⟨h1l,h1h⟩ := h1
  obtain ⟨h2l,h2h⟩ := h2
  have hl := Nat.mul_le_mul h1l h2l
  have hh := Nat.mul_le_mul h1h h2h
  have fl := Nat.mul_le_mul_right (den1*den2) (floor_lower (lo1*lo2) Q)
  have ce := Nat.mul_le_mul_right (den1*den2) (ceildiv_upper (hi1*hi2) Q hQ)
  constructor
  · apply Nat.le_of_mul_le_mul_right (c:=Q) _ hQ
    calc
      (lo1*lo2/Q*(den1*den2))*Q ≤ (lo1*lo2)*(den1*den2) := by
        simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using fl
      _ ≤ Q*(num1*num2)*Q := by
        simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hl
  · apply Nat.le_of_mul_le_mul_right (c:=Q) _ hQ
    calc
      Q*(num1*num2)*Q ≤ (hi1*hi2)*(den1*den2) := by
        simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hh
      _ ≤ (ceildiv (hi1*hi2) Q*(den1*den2))*Q := by
        simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using ce

theorem divide_scaledBound (Q lo hi num den j : Nat) (hj : 0 < j)
    (h : scaledBound Q lo hi num den) :
    scaledBound Q (lo/j) (ceildiv hi j) num (den*j) := by
  obtain ⟨hl,hh⟩ := h
  have f := Nat.mul_le_mul_right den (floor_lower lo j)
  have c := Nat.mul_le_mul_right den (ceildiv_upper hi j hj)
  constructor
  · exact Nat.le_trans (by simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using f) hl
  · exact Nat.le_trans hh (by simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using c)

theorem add_scaledBound (Q lo1 hi1 n1 d1 lo2 hi2 n2 d2 : Nat)
    (h1 : scaledBound Q lo1 hi1 n1 d1) (h2 : scaledBound Q lo2 hi2 n2 d2) :
    scaledBound Q (lo1+lo2) (hi1+hi2) (n1*d2+n2*d1) (d1*d2) := by
  obtain ⟨h1l,h1h⟩ := h1
  obtain ⟨h2l,h2h⟩ := h2
  have l := Nat.add_le_add (Nat.mul_le_mul_right d2 h1l) (Nat.mul_le_mul_right d1 h2l)
  have h := Nat.add_le_add (Nat.mul_le_mul_right d2 h1h) (Nat.mul_le_mul_right d1 h2h)
  constructor
  · simpa [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using l
  · simpa [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h

#print axioms initial_scaledBound
#print axioms mul_scaledBound
#print axioms divide_scaledBound
#print axioms add_scaledBound
theorem atanh_tail_bound59 : 2*(2^59:Nat)*9 < 8*49*3^49 := by decide

theorem atanh_tail_bound56 : 2*(2^56:Nat)*9 < 8*41*3^41 := by decide

-- Exact rational endpoint comparisons used in the published coarse cutoff.
theorem endpoint_F : (2:Nat)*10^9 + 114*1285^2*1248^2 + 31*128^3*10^6 < 360000*10^9 := by decide

theorem endpoint_54 : 54*13^3*10 < (4:Nat)*300000 := by decide

theorem endpoint_31 : 31*13^3*100 < (23:Nat)*300000 := by decide

theorem endpoint_88 : 88*13^2*100 < (5:Nat)*300000 := by decide

-- Structurally recursive variant for kernel reduction of finite certificates.
def powModFuel (a m : Nat) : Nat → Nat → Nat
  | 0, _ => 1%m
  | f+1, n =>
    let r := powModFuel a m f (n/2)
    if n%2=0 then (r*r)%m else ((r*r)%m*a)%m

theorem powModFuel_correct (a m f n : Nat) (hn : n < 2^f) :
    powModFuel a m f n = a^n%m := by
  induction f generalizing n with
  | zero =>
    simp at hn
    simp [powModFuel, hn]
  | succ f ih =>
    rw [Nat.pow_succ] at hn
    have hhalf : n/2 < 2^f := by omega
    simp only [powModFuel, ih _ hhalf]
    split
    · rename_i he
      have heq : n = n/2+n/2 := by omega
      rw [← Nat.mul_mod, ← Nat.pow_add, ← heq]
    · rename_i he
      have heq : n = n/2+n/2+1 := by omega
      rw [← Nat.mul_mod (a^(n/2)) (a^(n/2)), ← Nat.pow_add, Nat.mod_mul_mod, ← Nat.pow_succ]
      congr 2
      omega

def fastTest (a b c : Nat) : Bool :=
  ((powModFuel a (2^64) 24 b + powModFuel b (2^64) 24 c)%(2^64) == powModFuel c (2^64) 24 a)

theorem fastTest_required {a b c : Nat} (h : Solution a b c) (ha : a<2^24) : fastTest a b c = true := by
  have hb : b<2^24 := Nat.lt_trans h.2.2.1 ha
  have hc : c<2^24 := Nat.lt_trans h.2.1 hb
  simp [fastTest, powModFuel_correct _ _ _ _ ha, powModFuel_correct _ _ _ _ hb, powModFuel_correct _ _ _ _ hc, literal_remainder h]

#print axioms powModFuel_correct
#print axioms fastTest_required
-- The complete directed-rounding candidate list printed by the independent
-- C++ sweep over 3 <= b <= 359999. The separate interval proof establishes
-- exhaustiveness; these finite modular checks are kernel-evaluated here.
def candidates : List (Nat × Nat × Nat) := [
  (27,18,9),
  (729,486,81),
  (3125,1250,25),
  (3375,2250,225),
  (3125,2500,625),
  (19683,4374,9),
  (9261,6174,441),
  (19683,8748,81),
  (19683,13122,729),
  (19683,17496,6561),
  (35937,23958,1089),
  (59319,39546,1521),
  (91125,60750,2025),
  (132651,88434,2601),
  (185193,123462,3249),
  (250047,166698,3969),
  (328509,219006,4761),
  (823543,235298,49),
  (421875,281250,5625),
  (356663,302039,50340),
  (759375,303750,225),
  (531441,354294,6561)]

def checkTriple (t : Nat × Nat × Nat) : Bool :=
  let (a,b,c) := t
  !(a.gcd b == 1 && a.gcd c == 1 && b.gcd c == 1) || !fastTest a b c

theorem all_candidates_excluded : candidates.all checkTriple = true := by decide

theorem excluded_candidate (a b c : Nat) (hm : (a,b,c) ∈ candidates)
    (hp : Primitive a b c) (ha : a<2^24) : ¬Solution a b c := by
  intro h
  have hcheck := List.all_eq_true.mp all_candidates_excluded _ hm
  obtain ⟨h1,h2,h3⟩ := hp
  simp [checkTriple, h1,h2,h3,fastTest_required h ha] at hcheck

#print axioms all_candidates_excluded
#print axioms excluded_candidate
#print axioms powMod_correct
#print axioms modularTest_required
#print axioms ceildiv_upper
#print axioms endpoint_F
#print axioms literal_remainder
#print axioms odd_square_mod8
#print axioms parity_classes
#print axioms interval_bounds
#print axioms candidate_required
#print axioms jump_safe
#print axioms permanent_skip
#print axioms monotone_break
end CyclicSweepAgent78
