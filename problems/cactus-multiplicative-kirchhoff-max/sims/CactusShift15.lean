import Std
set_option maxHeartbeats 0

namespace CactusShift15

-- h=1-c. All distance polynomials are scaled by a positive integer.
-- They are arithmetic checks for the real-valued graph proof; Rat is exact.
def cycleGain12 (p h : Rat) : Rat :=
  p*(p*p+9*p-30) + 2*h*p*(p*p+9*p-6) + h*h*p*(p*p+9*p+6)

def rootGainNumer6 (p h : Rat) : Rat :=
  p*(p*p+9*p-6) + h*p*(p*p+9*p+6)

theorem cycle_gain_identity (p h : Rat) :
    cycleGain12 p h =
      12*((p*p*p/3+3*p*p-3*p) -
        (1-h)*(p*p*p/3+3*p*p) +
        (1-h)*(1-h)*p*(p*p+9*p+6)/12) := by
  unfold cycleGain12
  grind

theorem positive_root_average (p h : Rat) (hp : 1 ≤ p) (hh : 0 ≤ h) :
    0 < rootGainNumer6 p h := by
  have hp0 : 0 ≤ p := by grind
  have hp2 := Rat.mul_le_mul_of_nonneg_right hp hp0
  have h1 : 0 ≤ p*p+9*p+6 := by grind
  have h2 : 4 ≤ p*p+9*p-6 := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_left h2 hp0
  have h4 := Rat.mul_nonneg hh hp0
  have h5 := Rat.mul_nonneg h4 h1
  unfold rootGainNumer6
  grind

theorem long_cycle_gain (p h : Rat) (hp : 3 ≤ p) (hh : 0 ≤ h) :
    0 < cycleGain12 p h := by
  have hp0 : 0 ≤ p := by grind
  have hp2 := Rat.mul_le_mul_of_nonneg_right hp hp0
  have h1 : 6 ≤ p*p+9*p-30 := by grind
  have h2 : 0 ≤ p*p+9*p-6 := by grind
  have h3 : 0 ≤ p*p+9*p+6 := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_left h1 hp0
  have h5 := Rat.mul_nonneg hh hp0
  have h6 := Rat.mul_nonneg h5 h2
  have h7 := Rat.mul_nonneg hh h5
  have h8 := Rat.mul_nonneg h7 h3
  unfold cycleGain12
  grind

theorem isolated_four (h : Rat) :
    cycleGain12 1 h = -20+8*h+16*h*h := by
  unfold cycleGain12
  grind

theorem isolated_five (h : Rat) :
    cycleGain12 2 h = -16+64*h+56*h*h := by
  unfold cycleGain12
  grind

-- Position order 0,1,2,3: triangle 012, bridge 23, 3 is the max-mass root.
-- The original cycle has adjacent resistance 3/4, opposite resistance 1.
def cycle4Index12 (a b r m : Rat) : Rat :=
  9*(a*b+b*r+r*m+m*a) + 12*(a*r+b*m)

def tail4Index12 (a b r m : Rat) : Rat :=
  8*(a*b+a*r+b*r) + 20*(a*m+b*m) + 12*r*m

def gain4 (h A B R M : Rat) : Rat :=
  tail4Index12 (1+h+A) (1+h+B) (2+h+R) (h+M) -
  cycle4Index12 (1+h+A) (1+h+B) (1+h+R) (1+h+M)

def gain4Base (A B R M : Rat) : Rat :=
  -20+34*M-6*A-6*B-14*R+11*M*A+8*M*B+3*M*R-A*B-4*A*R-B*R

theorem gain4_identity (h A B R M : Rat) :
    gain4 h A B R M =
    gain4Base A B R M + h*(8+6*A+6*B-2*R+22*M) + 16*h*h := by
  unfold gain4 gain4Base tail4Index12 cycle4Index12
  grind

theorem gain4_base_bound (A B R M : Rat) (hM : 1 ≤ M)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hR : 0 ≤ R)
    (hBM : B ≤ M) (hRM : R ≤ M) :
    3 ≤ gain4Base A B R M := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hBM hA
  have h2 := Rat.mul_le_mul_of_nonneg_right hRM hA
  have h3 := Rat.mul_le_mul_of_nonneg_right hRM hB
  have h4 := Rat.mul_le_mul_of_nonneg_right hM hA
  have h5 := Rat.mul_le_mul_of_nonneg_right hM hB
  have h6 := Rat.mul_le_mul_of_nonneg_right hM hR
  unfold gain4Base
  grind

theorem nonisolated_four (h A B R M : Rat) (hh : 0 ≤ h) (hM : 1 ≤ M)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hR : 0 ≤ R)
    (hBM : B ≤ M) (hRM : R ≤ M) : 3 ≤ gain4 h A B R M := by
  rw [gain4_identity]
  have hb := gain4_base_bound A B R M hM hA hB hR hBM hRM
  have hcoef : 0 ≤ 8+6*A+6*B-2*R+22*M := by grind
  have hl := Rat.mul_nonneg hh hcoef
  have hq := Rat.mul_nonneg hh hh
  grind

-- Position order 0,1,2,3,4: triangle 012, tail 2--3--4.
-- Cycle distances are 4/5 (adjacent) and 6/5 (nonadjacent).
def cycle5Index15 (a b r s m : Rat) : Rat :=
  12*(a*b+b*r+r*s+s*m+m*a) + 18*(a*r+a*s+b*s+b*m+r*m)

def tail5Index15 (a b r s m : Rat) : Rat :=
  10*(a*b+a*r+b*r) + 25*(a*s+b*s) + 40*(a*m+b*m) +
  15*(r*s+s*m) + 30*r*m

def gain5 (h A B R S M : Rat) : Rat :=
  tail5Index15 (1+h+A) (1+h+B) (2+h+R) (1+h+S) (h+M) -
  cycle5Index15 (1+h+A) (1+h+B) (1+h+R) (1+h+S) (1+h+M)

def pairGain5 (A B R S M : Rat) : Rat :=
  -2*A*B-8*A*R-2*B*R+7*A*S+7*B*S+28*A*M+22*B*M+
  3*R*S+12*R*M+3*S*M

theorem gain5_identity (h A B R S M : Rat) :
    gain5 h A B R S M =
      -20-5*A-5*B-25*R+20*S+95*M + pairGain5 A B R S M +
      h*(80+25*A+25*B+5*R+20*S+65*M)+70*h*h := by
  unfold gain5 pairGain5 tail5Index15 cycle5Index15
  grind

theorem pair_gain5_nonneg (A B R S M : Rat)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hR : 0 ≤ R) (hS : 0 ≤ S)
    (hM : 0 ≤ M) (hBM : B ≤ M) (hRM : R ≤ M) :
    0 ≤ pairGain5 A B R S M := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hBM hA
  have h2 := Rat.mul_le_mul_of_nonneg_right hRM hA
  have h3 := Rat.mul_le_mul_of_nonneg_right hRM hB
  have h4 := Rat.mul_nonneg hA hM
  have h5 := Rat.mul_nonneg hB hM
  have h6 := Rat.mul_nonneg hA hS
  have h7 := Rat.mul_nonneg hB hS
  have h8 := Rat.mul_nonneg hR hS
  have h9 := Rat.mul_nonneg hR hM
  have h10 := Rat.mul_nonneg hS hM
  unfold pairGain5
  grind

theorem nonisolated_five (h A B R S M : Rat) (hh : 0 ≤ h) (hM : 1 ≤ M)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hR : 0 ≤ R) (hS : 0 ≤ S)
    (hAM : A ≤ M) (hBM : B ≤ M) (hRM : R ≤ M) :
    40 ≤ gain5 h A B R S M := by
  rw [gain5_identity]
  have hM0 : 0 ≤ M := by grind
  have hp := pair_gain5_nonneg A B R S M hA hB hR hS hM0 hBM hRM
  have hcoef : 0 ≤ 80+25*A+25*B+5*R+20*S+65*M := by grind
  have hl := Rat.mul_nonneg hh hcoef
  have hq := Rat.mul_nonneg hh hh
  grind

-- Bridge and triangle contributions with block-mass normalization.
theorem bridge_expand (X Y h : Rat) :
    (X+h)*(Y+h) = X*Y+h*(X+Y)+h*h := by grind

theorem triangle_expand (X Y Z h : Rat) :
    (2/3:Rat)*((X+1+h)*(Y+1+h)+(X+1+h)*(Z+1+h)+(Y+1+h)*(Z+1+h)) =
    (2/3:Rat)*(X*Y+X*Z+Y*Z)+(4/3:Rat)*(1+h)*(X+Y+Z)+2*(1+h)*(1+h) := by
  grind

theorem triangle_branch_step (mass a r r' lam M : Rat)
    (hm : 0 < mass) (ha : r ≤ a) (hr : r' ≤ r) (hl : (2/3:Rat) ≤ lam)
    (hM : 2*a+mass ≤ M) :
    (2/3:Rat)*(r-r'+mass) ≤ lam*(M-r-r') := by
  have hx : 0 ≤ M-r-r' := by grind
  have hy := Rat.mul_le_mul_of_nonneg_right hl hx
  grind

-- Generic adjacent two-block interchange (L and R are external masses).
theorem adjacent_swap (a b lam mu L R : Rat) :
    lam*L*(b+R)+mu*(L+a)*R -
    (mu*L*(a+R)+lam*(L+b)*R) =
    (b*lam-a*mu)*(L-R) := by grind

theorem strict_TB_multiplier (h : Rat) (hh : 0 ≤ h) :
    (1+h)*(2/3:Rat)-(4+2*h) < 0 := by grind

-- One unbalanced split moves a triangle across e consecutive bridges.
-- The two sums of j-1 and e-j cancel; this checks the resulting factor.
theorem balanced_shift (a b lam mu e t k S : Rat) :
    (b*mu-a*lam)*(e*b*(t-2*k-1)+a*S-a*S) =
    e*b*(b*mu-a*lam)*(t-2*k-1) := by grind


-- Derive the closed forms from exact sums of the resistance entries.
def sumR (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => sumR f n + f (n+1)

theorem sum_one (n : Nat) :
    sumR (fun j => (j:Rat)) n = (n:Rat)*(n+1)/2 := by
  induction n with
  | zero => grind [sumR]
  | succ n ih =>
    rw [sumR, ih]
    grind

theorem sum_square (n : Nat) :
    sumR (fun j => (j:Rat)*j) n = (n:Rat)*(n+1)*(2*(n:Rat)+1)/6 := by
  induction n with
  | zero => grind [sumR]
  | succ n ih =>
    rw [sumR, ih]
    grind

theorem sum_cycle_entries (k : Rat) (n : Nat) :
    sumR (fun j => (j:Rat)*(k-j)) n =
    k*(n:Rat)*(n+1)/2 - (n:Rat)*(n+1)*(2*(n:Rat)+1)/6 := by
  induction n with
  | zero => grind [sumR]
  | succ n ih =>
    rw [sumR, ih]
    grind

-- k rotations cancel the 1/k of the cycle resistance; 1/2 for unordered pairs.
def cycleK (k : Nat) : Rat :=
  sumR (fun j => (j:Rat)*((k:Rat)-j)) k / 2

theorem cycle_K_formula (k : Nat) :
    cycleK k = (k:Rat)*((k:Rat)*(k:Rat)-1)/12 := by
  unfold cycleK
  rw [sum_cycle_entries]
  grind

-- Adding a new endpoint to an n-vertex path adds distances 1,...,n.
def pathK : Nat → Rat
  | 0 => 0
  | n+1 => pathK n + sumR (fun j => (j:Rat)) n

theorem path_K_formula (n : Nat) :
    pathK n = ((n:Rat)*(n:Rat)*(n:Rat)-n)/6 := by
  induction n with
  | zero => grind [pathK]
  | succ n ih =>
    rw [pathK, ih, sum_one]
    grind

theorem tri_tail_entries (n : Nat) :
    sumR (fun j => 3*(j:Rat)+4/3) n =
    3*(n:Rat)*(n+1)/2+4*(n:Rat)/3 := by
  induction n with
  | zero => grind [sumR]
  | succ n ih =>
    rw [sumR, ih]
    grind

def tailK (p : Nat) : Rat :=
  2 + sumR (fun j => 3*(j:Rat)+4/3) p + pathK p

theorem K_difference (p : Nat) :
    tailK p-cycleK (p+3) = (p:Rat)*((p:Rat)*(p:Rat)+9*(p:Rat)+6)/12 := by
  unfold tailK
  rw [tri_tail_entries, path_K_formula, cycle_K_formula]
  grind

-- p=n+1 guarantees the terminal tail vertex exists.
def rootTrans (p : Nat) : Rat := 4/3+sumR (fun j => (j:Rat)) p
def terminalTrans (n : Nat) : Rat :=
  4/3+3*((n+1:Nat):Rat)+sumR (fun j => (j:Rat)) n

theorem transmission_difference (n : Nat) :
    rootTrans (n+1)-terminalTrans n = -2*((n+1:Nat):Rat) := by
  unfold rootTrans terminalTrans
  rw [sum_one, sum_one]
  grind

-- A constant weight w plus +1 at the root and -1 at the terminal.
-- The two exceptional masses have product -1 and mutual resistance p.
theorem exact_internal_gain (n : Nat) (h : Rat) :
    12*((1+h)*(1+h)*(tailK (n+1)-cycleK (n+4)) +
      (1+h)*(rootTrans (n+1)-terminalTrans n) - ((n+1:Nat):Rat)) =
    cycleGain12 ((n+1:Nat):Rat) h := by
  have hn : n+4 = (n+1)+3 := by omega
  rw [hn, K_difference, transmission_difference]
  unfold cycleGain12
  grind

theorem exact_root_sum_gain (n : Nat) (h : Rat) :
    6*(2*(1+h)*(tailK (n+1)-cycleK (n+4))+
      (rootTrans (n+1)-terminalTrans n)) =
    rootGainNumer6 ((n+1:Nat):Rat) h := by
  have hn : n+4 = (n+1)+3 := by omega
  rw [hn, K_difference, transmission_difference]
  unfold rootGainNumer6
  grind



-- Pairwise rotation bound for a cycle of length >=5.
-- After averaging the cyclic cut, the unchorded path distance is twice
-- the original resistance. The chord loses at most 10/(3*k).
theorem cycle_pair_margin (k d : Rat) (hk : 5 ≤ k)
    (hd : 1 ≤ d) (hd' : d ≤ k-1) :
    10/3 < d*(k-d) := by
  have ha : 0 ≤ d-1 := by grind
  have hb : 0 ≤ k-1-d := by grind
  have hc := Rat.mul_nonneg ha hb
  grind

theorem isolated_at_c_zero_four : 0 < cycleGain12 1 1 := by
  rw [isolated_four]
  grind

theorem isolated_at_c_zero_five : 0 < cycleGain12 2 1 := by
  rw [isolated_five]
  grind

#print axioms cycle_pair_margin
#print axioms isolated_at_c_zero_four
#print axioms isolated_at_c_zero_five
#print axioms sum_one
#print axioms sum_square
#print axioms sum_cycle_entries
#print axioms cycle_K_formula
#print axioms path_K_formula
#print axioms tri_tail_entries
#print axioms K_difference
#print axioms transmission_difference
#print axioms exact_internal_gain
#print axioms exact_root_sum_gain
#print axioms cycle_gain_identity
#print axioms positive_root_average
#print axioms long_cycle_gain
#print axioms isolated_four
#print axioms isolated_five
#print axioms gain4_identity
#print axioms gain4_base_bound
#print axioms nonisolated_four
#print axioms gain5_identity
#print axioms pair_gain5_nonneg
#print axioms nonisolated_five
#print axioms bridge_expand
#print axioms triangle_expand
#print axioms triangle_branch_step
#print axioms adjacent_swap
#print axioms strict_TB_multiplier
#print axioms balanced_shift

end CactusShift15
