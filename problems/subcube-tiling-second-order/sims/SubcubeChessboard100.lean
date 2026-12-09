import Std

namespace SubcubeChessboard100

-- Powers over nonnegative rationals: the elementary convex tangent
-- inequality, with exponent n+1 (so no division by the exponent).
theorem sq_nonneg (a : Rat) : 0 <= a*a := by
  by_cases h : 0 <= a
  · exact Rat.mul_nonneg h h
  · have hn : 0 <= -a := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

theorem power_tangent (a m : Rat) (ha : 0 <= a) (hm : 0 <= m)
    (n : Nat) :
    m^(n+1) + ((n+1 : Nat) : Rat)*m^n*(a-m) <= a^(n+1) := by
  induction n with
  | zero => simp [Rat.pow_succ]; grind
  | succ n ih =>
    have h1 := Rat.mul_le_mul_of_nonneg_left ih ha
    have hc : 0 <= ((n+1 : Nat) : Rat)*m^n :=
      Rat.mul_nonneg Rat.natCast_nonneg (Rat.pow_nonneg hm)
    have h2 := Rat.mul_nonneg hc (sq_nonneg (a-m))
    rw [Rat.pow_succ m (n+1), Rat.pow_succ a (n+1), Rat.pow_succ m n]
    have hcast : ((n+1+1 : Nat) : Rat) = ((n+1 : Nat) : Rat)+1 := by
      rw [Rat.natCast_add]; rfl
    rw [hcast]
    -- Use m^(n+1)=m^n*m everywhere in the lower-degree inequality.
    rw [Rat.pow_succ m n] at h1
    grind

structure Sample where
  w : Rat
  x : Rat

def mass : List Sample → Rat
  | [] => 0
  | a::as => a.w + mass as

def first : List Sample → Rat
  | [] => 0
  | a::as => a.w*a.x + first as

def moment (n : Nat) : List Sample → Rat
  | [] => 0
  | a::as => a.w*a.x^n + moment n as

def valid : List Sample → Prop
  | [] => True
  | a::as => 0 <= a.w ∧ 0 <= a.x ∧ valid as

theorem first_nonneg (xs : List Sample) (h : valid xs) : 0 <= first xs := by
  induction xs with
  | nil => simp [first]
  | cons a as ih =>
    have hp := Rat.mul_nonneg h.1 h.2.1
    have ht := ih h.2.2
    simp only [first]
    grind

theorem sum_tangent (xs : List Sample) (h : valid xs) (m : Rat) (hm : 0 <= m)
    (n : Nat) :
    mass xs*m^(n+1) + ((n+1 : Nat) : Rat)*m^n*(first xs-m*mass xs)
      <= moment (n+1) xs := by
  induction xs with
  | nil => simp [mass,first,moment]; grind
  | cons a as ih =>
    have h1 := power_tangent a.x m h.2.1 hm n
    have h2 := Rat.mul_le_mul_of_nonneg_left h1 h.1
    have h3 := ih h.2.2
    simp only [mass,first,moment]
    grind

-- Finite weighted Jensen for every positive integer power.
theorem power_Jensen (xs : List Sample) (h : valid xs) (hm : mass xs = 1)
    (n : Nat) : first xs^(n+1) <= moment (n+1) xs := by
  have ht := sum_tangent xs h (first xs) (first_nonneg xs h) n
  rw [hm] at ht
  grind

theorem pow_mono (a b : Rat) (ha : 0 <= a) (hab : a <= b) (n : Nat) :
    a^n <= b^n := by
  have hb : 0 <= b := Rat.le_trans ha hab
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    have h1 := Rat.mul_le_mul_of_nonneg_right ih ha
    have h2 := Rat.mul_le_mul_of_nonneg_left hab (Rat.pow_nonneg (n:=n) hb)
    exact Rat.le_trans h1 h2

theorem pow_add_rat (a : Rat) (n m : Nat) : a^(n+m)=a^n*a^m := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Nat.add_succ, Rat.pow_succ, ih, Rat.pow_succ]
    grind

theorem pow_mul_rat (a : Rat) (n m : Nat) : a^(n*m)=(a^n)^m := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Nat.mul_succ, pow_add_rat, ih, Rat.pow_succ]

-- If P i is the probability of the pattern replicated over i cuts,
-- Jensen at each cut gives P i ^ q <= P(i+1).
theorem replication (P : Nat → Rat) (h0 : ∀ i, 0 <= P i) (q : Nat)
    (hstep : ∀ i, P i ^ q <= P (i+1)) (n : Nat) :
    P 0 ^ (q^n) <= P n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.pow_succ, pow_mul_rat]
    exact Rat.le_trans (pow_mono _ _ (Rat.pow_nonneg (h0 0)) ih q) (hstep n)

-- Replication followed by a weighted merge: q^n copies of a smaller
-- tile are bijective with one larger tile, up to tile fugacity factors.
theorem replication_merge (P : Nat → Rat) (h0 : ∀ i, 0 <= P i) (q n : Nat)
    (hstep : ∀ i, P i ^ q <= P (i+1))
    (wSmall wBig pBig : Rat) (hw : 0 <= wBig)
    (hmerge : wBig*P n = wSmall^(q^n)*pBig) :
    wBig*P 0^(q^n) <= wSmall^(q^n)*pBig := by
  have hh := Rat.mul_le_mul_of_nonneg_left (replication P h0 q hstep n) hw
  rw [hmerge] at hh
  exact hh

-- Chessboard replication to the unique fully parallel tiling:
-- its probability times the partition function is exactly w^m.
theorem chessboard_tile (P : Nat → Rat) (h0 : ∀ i, 0 <= P i) (q n : Nat)
    (hstep : ∀ i, P i ^ q <= P (i+1)) (Z w : Rat) (hZ : 0 <= Z)
    (hfull : Z*P n = w^(q^n)) : Z*P 0^(q^n) <= w^(q^n) := by
  have hh := Rat.mul_le_mul_of_nonneg_left (replication P h0 q hstep n) hZ
  rw [hfull] at hh
  exact hh

-- Binary abundance: either squares already occupy a positive fraction,
-- or lines do and the one-cut merge lower bound implies square abundance.
theorem binary_square_abundance (l s : Rat) (_hl : 0 <= l)
    (hcover : 3/4 <= l+s) (hmerge : l*l/4 <= s) : 1/16 <= s := by
  by_cases hs : 1/16 <= s
  · exact hs
  · have hlt : 1/2 <= l := by grind
    have hsq := pow_mono (1/2) l (by grind) hlt 2
    rw [Rat.pow_succ, Rat.pow_succ, Rat.pow_succ, Rat.pow_succ] at hsq
    grind

end SubcubeChessboard100
#print axioms SubcubeChessboard100.power_tangent
#print axioms SubcubeChessboard100.first_nonneg
#print axioms SubcubeChessboard100.sum_tangent
#print axioms SubcubeChessboard100.power_Jensen
#print axioms SubcubeChessboard100.pow_mono
#print axioms SubcubeChessboard100.pow_add_rat
#print axioms SubcubeChessboard100.pow_mul_rat
#print axioms SubcubeChessboard100.replication
#print axioms SubcubeChessboard100.replication_merge
#print axioms SubcubeChessboard100.chessboard_tile
#print axioms SubcubeChessboard100.binary_square_abundance
