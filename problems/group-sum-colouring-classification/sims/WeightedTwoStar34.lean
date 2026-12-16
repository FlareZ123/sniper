import Std

namespace WeightedTwoStar34

/-- Actual truncated torsion-exponent profile of a cyclic-factor partition. -/
def prof (xs : List Nat) (i : Nat) : Nat := (xs.map (fun a => min i a)).sum
/-- Number of parts strictly exceeding the truncation level. -/
def rk (xs : List Nat) (i : Nat) : Nat := (xs.map (fun a => if i < a then 1 else 0)).sum

theorem prof_step (xs : List Nat) (i : Nat) :
    prof xs (i+1) = prof xs i + rk xs i := by
  induction xs with
  | nil => simp [prof, rk]
  | cons a xs ih =>
    simp only [prof, rk, List.map_cons, List.sum_cons] at *
    by_cases h : i < a
    · simp [h, Nat.min_eq_left (show i ≤ a by omega), Nat.min_eq_left (show i+1 ≤ a by omega)]
      omega
    · simp [h, Nat.min_eq_right (show a ≤ i by omega), Nat.min_eq_right (show a ≤ i+1 by omega)]
      omega

theorem prof_le_total (xs : List Nat) (i : Nat) : prof xs i ≤ xs.sum := by
  induction xs with
  | nil => simp [prof]
  | cons a xs ih =>
    simp only [prof, List.map_cons, List.sum_cons] at *
    have := Nat.min_le_right i a
    omega

theorem rk_antitone (xs : List Nat) {i j : Nat} (h : i ≤ j) : rk xs j ≤ rk xs i := by
  induction xs with
  | nil => simp [rk]
  | cons a xs ih =>
    simp only [rk, List.map_cons, List.sum_cons] at *
    by_cases h1 : j < a
    · have h2 : i < a := by omega
      simp [h1,h2]; omega
    · by_cases h2 : i < a <;> simp [h1,h2] <;> omega

theorem rank_bound (xs : List Nat) (i : Nat) : (i+1) * rk xs i ≤ xs.sum := by
  induction xs with
  | nil => simp [rk]
  | cons a xs ih =>
    simp only [rk, List.map_cons, List.sum_cons] at *
    by_cases h : i < a
    · simp [h, Nat.mul_add]; omega
    · simp [h]; omega

theorem rank_zero_tail (xs : List Nat) (i k : Nat) (h : rk xs i = 0) :
    prof xs (i+k) = xs.sum := by
  induction xs with
  | nil => simp [prof]
  | cons a xs ih =>
    simp only [rk, List.map_cons, List.sum_cons] at h
    by_cases ha : i < a
    · simp [ha] at h
    · have hr : rk xs i = 0 := by
        simp [ha] at h
        exact h
      have ih' := ih hr
      simp only [prof, List.map_cons, List.sum_cons] at *
      simp [Nat.min_eq_right (show a ≤ i+k by omega), ih']

theorem rank_one_tail (xs : List Nat) (i k : Nat) (h : rk xs i = 1) :
    prof xs (i+k) = min xs.sum (prof xs i + k) := by
  induction xs with
  | nil => simp [rk] at h
  | cons a xs ih =>
    change (if i < a then 1 else 0) + rk xs i = 1 at h
    by_cases ha : i < a
    · have hr : rk xs i = 0 := by simp [ha] at h; omega
      have h0 := rank_zero_tail xs i 0 hr
      have hk := rank_zero_tail xs i k hr
      simp only [Nat.add_zero] at h0
      simp only [prof, List.map_cons, List.sum_cons] at *
      rw [h0, hk, Nat.min_eq_left (show i ≤ a by omega)]
      omega
    · have hr : rk xs i = 1 := by simpa [ha] using h
      have hk := ih hr
      simp only [prof, List.map_cons, List.sum_cons] at *
      rw [hk, Nat.min_eq_right (show a ≤ i by omega), Nat.min_eq_right (show a ≤ i+k by omega)]
      omega

theorem prof_growth (xs : List Nat) (i k : Nat) :
    min xs.sum (prof xs i + k) ≤ prof xs (i+k) := by
  induction k with
  | zero => simp [Nat.min_le_right]
  | succ k ih =>
    have hs : prof xs (i+(k+1)) = prof xs (i+k) + rk xs (i+k) := by
      simpa [Nat.add_assoc] using prof_step xs (i+k)
    have hu := prof_le_total xs (i+k)
    by_cases h : rk xs (i+k) = 0
    · have h0 := rank_zero_tail xs (i+k) 1 h
      have h0' : prof xs (i+(k+1)) = xs.sum := by simpa [Nat.add_assoc] using h0
      rw [h0']; exact Nat.min_le_left _ _
    · omega

theorem prof_mono (xs : List Nat) (i k : Nat) : prof xs i ≤ prof xs (i+k) := by
  have h := prof_growth xs i k
  have h' := prof_le_total xs i
  omega

theorem rank_one_min (xs ys : List Nat) (i k : Nat)
    (hn : xs.sum = ys.sum) (hp : prof xs i ≤ prof ys i) (hr : rk xs i = 1) :
    prof xs (i+k) ≤ prof ys (i+k) := by
  rw [rank_one_tail xs i k hr, hn]
  have h := prof_growth ys i k
  omega

/-- A terminal opposite tie with excess one forces a one-unit initial
    difference and a unique long part in the eventually smaller profile. -/
theorem opposite_tie (xs ys : List Nat) (j k : Nat) (hk : 0 < k)
    (hstart : prof xs j < prof ys j)
    (htie : prof ys (j+k) = prof xs j + k + 1)
    (hunsat : prof ys (j+k) < ys.sum) :
    prof ys j = prof xs j + 1 ∧ rk ys j = 1 := by
  have hg := prof_growth ys j k
  have h1 : prof ys j = prof xs j + 1 := by omega
  refine ⟨h1, ?_⟩
  have hs := prof_step ys j
  have hg' := prof_growth ys (j+1) (k-1)
  have he : j+1+(k-1) = j+k := by omega
  rw [he] at hg'
  by_cases h0 : rk ys j = 0
  · have hz := rank_zero_tail ys j k h0
    omega
  · omega

/-- After a one-unit crossing against a rank-one tail, a positive
    difference at any later unsaturated level forces a positive difference
    by j+2. The two profiles here are actual partition profiles. -/
theorem crossing_two (xs ys : List Nat) (j k : Nat) (hk : 2 ≤ k)
    (hn : xs.sum = ys.sum) (hstart : prof ys j = prof xs j+1)
    (hr : rk ys j = 1) (hcross : prof ys (j+k) < prof xs (j+k)) :
    prof ys (j+1) ≤ prof xs (j+1) ∧ prof ys (j+2) < prof xs (j+2) := by
  have hyk := rank_one_tail ys j k hr
  have hxk := prof_le_total xs (j+k)
  have hu : prof ys j+k < ys.sum := by omega
  have hy1 := rank_one_tail ys j 1 hr
  have hy2 := rank_one_tail ys j 2 hr
  have h1 : prof ys (j+1) = prof ys j+1 := by omega
  have h2 : prof ys (j+2) = prof ys j+2 := by omega
  have hx1 := prof_step xs j
  have hx2 : prof xs (j+2) = prof xs (j+1)+rk xs (j+1) := by
    simpa [Nat.add_assoc] using prof_step xs (j+1)
  have hbig : 2 ≤ rk xs j := by
    by_cases hb : 2 ≤ rk xs j
    · exact hb
    · have hb' : rk xs j = 0 ∨ rk xs j = 1 := by omega
      rcases hb' with h0 | h1'
      · have h0' := rank_zero_tail xs j 0 h0
        have hy := prof_le_total ys j
        simp at h0'
        omega
      · have hx := rank_one_tail xs j k h1'
        omega
  refine ⟨by omega, ?_⟩
  by_cases hbad : prof ys (j+2) < prof xs (j+2)
  · exact hbad
  · have hsmall : rk xs (j+1) ≤ 1 := by omega
    have hsmall' : rk xs (j+1)=0 ∨ rk xs (j+1)=1 := by omega
    rcases hsmall' with h0 | h1'
    · have hsat := rank_zero_tail xs (j+1) 1 h0
      have hsat' : prof xs (j+2) = xs.sum := by simpa [Nat.add_assoc] using hsat
      omega
    · have hx := rank_one_tail xs (j+1) (k-1) h1'
      have he : j+1+(k-1)=j+k := by omega
      rw [he] at hx
      omega

/-- The factor left after dividing a nonzero power-of-two gap by its
    least power is odd. -/
theorem power_gap (a b : Nat) (h : a < b) :
    2^b-2^a = 2^a*(2^(b-a)-1) ∧ (2^(b-a)-1)%2=1 := by
  have he : a+(b-a)=b := by omega
  have hp : 2^b=2^a*2^(b-a) := by rw [← Nat.pow_add, he]
  constructor
  · rw [hp, Nat.mul_sub, Nat.mul_one]
  · have hd : b-a = (b-a-1)+1 := by omega
    rw [hd, Nat.pow_succ]
    have hpos : 0 < 2^(b-a-1) := Nat.pow_pos (by decide)
    omega

theorem crossing_dominance (C B u r : Nat) (h : C < 2^r*B) :
    C*(2^(u+1)-2^u) < B*(2^(u+r+1)-2^(u+r)) := by
  have h1 : 2^(u+1)-2^u=2^u := by rw [Nat.pow_succ]; omega
  have h2 : 2^(u+r+1)-2^(u+r)=2^(u+r) := by rw [Nat.pow_succ]; omega
  rw [h1,h2,Nat.pow_add]
  have hp : 0 < 2^u := Nat.pow_pos (by decide)
  have hh := Nat.mul_lt_mul_of_pos_right h hp
  simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hh

theorem tail_dominance (C B d e f : Nat) (hd : 0<d)
    (he : e≤2*d) (hf : f≤8*d) (hb : 2*C+8<B) : C*e+f<B*d := by
  calc
    C*e+f ≤ C*(2*d)+8*d := Nat.add_le_add (Nat.mul_le_mul_left C he) hf
    _ = (2*C+8)*d := by rw [Nat.add_mul]; ac_rfl
    _ < B*d := Nat.mul_lt_mul_of_pos_right hb hd

/-- Count parity for the fixed cyclic factor 3, for every early filter. -/
theorem two_power_mod12 (r : Nat) (hr : 2 ≤ r) :
    2^r % 12 = 4 ∨ 2^r % 12 = 8 := by
  induction r with
  | zero => omega
  | succ r ih =>
    by_cases h : r = 1
    · subst r; decide
    · have hr' : 2 ≤ r := by omega
      rcases ih hr' with h4 | h8
      · right; rw [Nat.pow_succ, Nat.mul_mod, h4]
      · left; rw [Nat.pow_succ, Nat.mul_mod, h8]

theorem count3_odd (r : Nat) (hr : 2 ≤ r) : ((2^r+2)/6)%2 = 1 := by
  rcases two_power_mod12 r hr with h4 | h8 <;> omega

/-- The non-leading binomial expansion terms have at least the required
    extra factor; used after removing v2(k) from k. -/
theorem expansion_high (k e : Nat) (hk : 3 ≤ k) (he : 2^e ∣ k) : e+2 ≤ k := by
  have hpow : 2^e ≤ k := Nat.le_of_dvd (by omega) he
  have hlin : ∀ t : Nat, t+2 ≤ 2^t ∨ t ≤ 1 := by
    intro t
    induction t with
    | zero => omega
    | succ t ih =>
      rw [Nat.pow_succ]
      rcases ih with h | h
      · omega
      · have ht : t = 0 ∨ t = 1 := by omega
        rcases ht with h0 | h1 <;> subst t <;> decide
  have := hlin e
  omega

/-- Exact ordinary binomial coefficient via the multiplicative recurrence. -/
def choose (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun c i => c*(n-i)/(i+1)) 1

def coeff (s i : Nat) : Nat :=
  (List.range (2^(s-i)+1)).foldl (fun z a =>
    if a%2=1 then z + Nat.gcd a 3 * choose (2^s+1) (1+a*2^i) else z) 0

def signature (s : Nat) (xs : List Nat) : Nat :=
  (List.range s).foldl (fun z i => z + coeff s (i+1)*2^(prof xs (i+1))) 0

/-- Enumerate nonincreasing positive partitions of n with parts <= cap.
    fuel >= n suffices. -/
def parts : Nat → Nat → Nat → List (List Nat)
  | 0, n, _ => if n=0 then [[]] else []
  | f+1, n, cap => if n=0 then [[]] else
      (List.range (min n cap)).flatMap (fun i =>
        (parts f (n-(i+1)) (i+1)).map (fun xs => (i+1)::xs))

theorem parts_complete (xs : List Nat) (f n cap : Nat)
    (hf : xs.length ≤ f) (hn : xs.sum = n)
    (hp : ∀ a ∈ xs, 0 < a) (hc : ∀ a ∈ xs, a ≤ cap)
    (hs : xs.Pairwise (· ≥ ·)) : xs ∈ parts f n cap := by
  induction xs generalizing f n cap with
  | nil =>
    simp at hn; subst n
    cases f <;> simp [parts]
  | cons a xs ih =>
    cases f with
    | zero => simp at hf
    | succ f =>
      have ha : 0 < a := hp a (by simp)
      have ha' : a ≤ cap := hc a (by simp)
      have hsum : a + xs.sum = n := by simpa using hn
      have hne : n ≠ 0 := by omega
      have hsorted : (∀ b ∈ xs, a ≥ b) ∧ xs.Pairwise (· ≥ ·) := by simpa using hs
      have hsub : xs ∈ parts f (n-a) a := ih f (n-a) a (by simp at hf; omega)
        (by omega) (by intro b hb; exact hp b (by simp [hb])) hsorted.1 hsorted.2
      simp only [parts, ite_eq_right hne, List.mem_flatMap]
      refine ⟨a-1, ?_, ?_⟩
      · rw [List.mem_range]; omega
      · have he : a-1+1=a := by omega
        rw [he, List.mem_map]
        exact ⟨xs,hsub,rfl⟩

def baseOK (n : Nat) : Bool :=
  let sigs := (parts n n n).map (signature (n/2))
  sigs.Nodup

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_base : ([2,3,4,5,6,7,8,9].all baseOK) = true := by decide

/-- Last three coefficients at the first nontrivial tail q=8. -/
theorem tail_q8 : 2*coeff 5 3+8 < coeff 5 4 ∧ 64 < coeff 5 3 := by decide

#print axioms prof_step
#print axioms rank_bound
#print axioms rank_one_tail
#print axioms prof_growth
#print axioms rank_one_min
#print axioms opposite_tie
#print axioms crossing_two
#print axioms power_gap
#print axioms crossing_dominance
#print axioms tail_dominance
#print axioms count3_odd
#print axioms expansion_high
#print axioms parts_complete
#print axioms finite_base
#print axioms tail_q8
end WeightedTwoStar34
