import Std

namespace ShiftFourMoments16

-- The two polynomials in the exact boundary identity.
def U (a b c d : Rat) : Rat :=
  b + 3*c + 2*d - a*a - 9*a*b - 8*a*c - 6*b*b +
  6*a*a*a + 24*a*a*b - 12*a*a*a*a

def V (a b c d : Rat) : Rat :=
  b + 3*c + 2*d - a*a - 5*a*b + 4*a*c + 4*a*d -
  12*b*b - 8*b*c + 2*a*a*a + 6*a*a*b + 4*a*a*c

theorem U_identity (a b c d : Rat) : U a b c d =
  2*(d-2*c+b) + 7*(1-2*a)*(c-b) + 6*(1-2*a)*(1-2*a)*b +
  a*(b-a) + 6*(a*c-b*b) + 6*a*a*a*(1-2*a) := by
  unfold U
  grind

theorem V_identity (a b c d : Rat) : V a b c d =
  (1-2*a)*((6-6*a)*b+a*(b-a)+(3-2*a)*(c-b)+2*(d-b)) +
  12*(a*c-b*b)+8*(a*d-b*c) := by
  unfold V
  grind

theorem U_pos (a b c d : Rat)
    (ha : 0 < a) (hh : 2*a < 1) (hab : a ≤ b) (hbc : b ≤ c)
    (hcurv : 0 ≤ d-2*c+b) (hcs : b*b ≤ a*c) : 0 < U a b c d := by
  rw [U_identity]
  have h0 : 0 ≤ a := by grind
  have hb : 0 < b := by grind
  have h : 0 < 1-2*a := by grind
  have hn : 0 ≤ 1-2*a := by grind
  have h2 : 0 ≤ 2*(d-2*c+b) := Rat.mul_nonneg (by decide) hcurv
  have h3 : 0 ≤ 7*(1-2*a)*(c-b) :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) hn) (by grind)
  have h4 : 0 < 6*(1-2*a)*(1-2*a)*b :=
    Rat.mul_pos (Rat.mul_pos (Rat.mul_pos (by decide) h) h) hb
  have h5 : 0 ≤ a*(b-a) := Rat.mul_nonneg h0 (by grind)
  have h6 : 0 ≤ 6*(a*c-b*b) := Rat.mul_nonneg (by decide) (by grind)
  have h7 : 0 ≤ 6*a*a*a*(1-2*a) :=
    Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide) h0) h0) h0) hn
  grind

theorem V_nonneg (a b c d : Rat)
    (ha : 0 ≤ a) (hh : 2*a ≤ 1) (hab : a ≤ b) (hbc : b ≤ c)
    (hcd : c ≤ d) (hcs : b*b ≤ a*c) (hcs2 : b*c ≤ a*d) : 0 ≤ V a b c d := by
  rw [V_identity]
  have hb : 0 ≤ b := by grind
  have h : 0 ≤ 1-2*a := by grind
  have h2 : 0 ≤ (6-6*a)*b := Rat.mul_nonneg (by grind) hb
  have h3 : 0 ≤ a*(b-a) := Rat.mul_nonneg ha (by grind)
  have h4 : 0 ≤ (3-2*a)*(c-b) := Rat.mul_nonneg (by grind) (by grind)
  have h5 : 0 ≤ 2*(d-b) := Rat.mul_nonneg (by decide) (by grind)
  have h6 : 0 ≤ (1-2*a)*((6-6*a)*b+a*(b-a)+(3-2*a)*(c-b)+2*(d-b)) :=
    Rat.mul_nonneg h (by grind)
  have h7 : 0 ≤ 12*(a*c-b*b) := Rat.mul_nonneg (by decide) (by grind)
  have h8 : 0 ≤ 8*(a*d-b*c) := Rat.mul_nonneg (by decide) (by grind)
  grind

-- Cumulants are the first three Euler derivatives of the mean.
def variance (a b : Rat) := b-a*a
def third (a b c : Rat) := c-3*a*b+2*a*a*a
def fourth (a b c d : Rat) := d-4*a*c-3*b*b+12*a*a*b-6*a*a*a*a

theorem cumulant_U (a b c d : Rat) :
    variance a b + 3*third a b c + 2*fourth a b c d = U a b c d := by
  unfold variance third fourth U
  grind

theorem cumulant_V (a b c d : Rat) :
    let v := variance a b
    let t := third a b c
    let u := fourth a b c d
    (1+2*a)*(v+3*t+2*u)+v*(4*a*a*a-a-12*a*v+4*t)+
      3*(v+2*t)*(2*a*a+a-2*v) = V a b c d := by
  dsimp [variance, third, fourth, V]
  grind

theorem positive_boundary_scalar (a b c d L : Rat)
    (ha : 0 < a) (hh : 2*a < 1) (hab : a ≤ b) (hbc : b ≤ c)
    (hcd : c ≤ d) (hcurv : 0 ≤ d-2*c+b) (hcs : b*b ≤ a*c)
    (hcs2 : b*c ≤ a*d) (hL : 0 ≤ L) : 0 < U a b c d + L*V a b c d := by
  have hU := U_pos a b c d ha hh hab hbc hcurv hcs
  have hV := V_nonneg a b c d (by grind) (by grind) hab hbc hcd hcs hcs2
  have hLV := Rat.mul_nonneg hL hV
  grind

-- The two pair kernels behind the moment log-convexity assumptions.
theorem pair_cs (i j : Rat) :
    i*j*j*j+j*i*i*i-2*i*i*j*j = i*j*(i-j)*(i-j) := by grind

theorem pair_cs2 (i j : Rat) :
    i*j*j*j*j+j*i*i*i*i-i*i*j*j*j-j*j*i*i*i =
      i*j*(i+j)*(i-j)*(i-j) := by grind

#print axioms U_identity
#print axioms V_identity
#print axioms U_pos
#print axioms V_nonneg
#print axioms cumulant_U
#print axioms cumulant_V
#print axioms positive_boundary_scalar
#print axioms pair_cs
#print axioms pair_cs2
end ShiftFourMoments16
namespace Distribution16
abbrev Entry := Nat × Rat

def Good : List Entry → Prop
  | [] => True
  | e::l => 0 ≤ e.2 ∧ Good l

def M (k : Nat) : List Entry → Rat
  | [] => 0
  | e::l => e.2*(e.1 : Rat)^k + M k l


theorem nat_square_ge (n : Nat) : (n : Rat) ≤ (n : Rat)*(n : Rat) := by
  cases n with
  | zero => simp
  | succ n =>
    have h : (1:Rat) ≤ ((n+1 : Nat):Rat) := by
      change ((1:Nat):Rat) ≤ ((n+1 : Nat):Rat)
      exact Rat.natCast_le_natCast.mpr (Nat.succ_le_succ (Nat.zero_le n))
    have h0 : 0 ≤ ((n+1 : Nat):Rat) := Rat.natCast_nonneg
    have := Rat.mul_le_mul_of_nonneg_right h h0
    grind

theorem rat_pow_nonneg (x : Rat) (h : 0 ≤ x) (k : Nat) : 0 ≤ x^k := by
  induction k with
  | zero => simp [Rat.pow_zero]; decide
  | succ k ih => rw [Rat.pow_succ]; exact Rat.mul_nonneg ih h

theorem moment_monotone (k : Nat) (l : List Entry) (hg : Good l) : M (k+1) l ≤ M (k+2) l := by
  induction l with
  | nil => simp [M] <;> grind
  | cons e l ih =>
    have hw : 0 ≤ e.2 := hg.1
    have hl := ih hg.2
    have hx : 0 ≤ (e.1 : Rat) := Rat.natCast_nonneg
    have hp := rat_pow_nonneg (e.1:Rat) hx k
    have hm := Rat.mul_le_mul_of_nonneg_right (nat_square_ge e.1) hp
    have hm2 := Rat.mul_le_mul_of_nonneg_left hm hw
    simp only [M, Rat.pow_succ]
    grind

theorem curvature (l : List Entry) (hg : Good l) : 0 ≤ M 4 l-2*M 3 l+M 2 l := by
  induction l with
  | nil => simp [M] <;> grind
  | cons e l ih =>
    have hx : 0 ≤ (e.1 : Rat) := Rat.natCast_nonneg
    have hw := hg.1
    have hl := ih hg.2
    have hs : 0 ≤ ((e.1:Rat)-1)*((e.1:Rat)-1) := by
      rcases (Rat.le_total (a:=0) (b:=(e.1:Rat)-1)) with h|h
      · exact Rat.mul_nonneg h h
      · have ht : 0 ≤ 1-(e.1:Rat) := by grind
        have hs := Rat.mul_nonneg ht ht
        grind
    have hp := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hw hx) hx) hs
    simp only [M, Rat.pow_succ, Rat.pow_zero]
    grind

theorem cross1 (j : Rat) (hj : 0 ≤ j) (l : List Entry) (hg : Good l) :
    0 ≤ j*j*j*M 1 l+j*M 3 l-2*j*j*M 2 l := by
  induction l with
  | nil => simp [M] <;> grind
  | cons e l ih =>
    have hx : 0 ≤ (e.1 : Rat) := Rat.natCast_nonneg
    have hw := hg.1
    have hl := ih hg.2
    have hs : 0 ≤ ((e.1:Rat)-j)*((e.1:Rat)-j) := by
      rcases (Rat.le_total (a:=0) (b:=(e.1:Rat)-j)) with h|h
      · exact Rat.mul_nonneg h h
      · have ht : 0 ≤ j-(e.1:Rat) := by grind
        have hs := Rat.mul_nonneg ht ht
        grind
    have hp := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hw hx) hj) hs
    simp only [M, Rat.pow_succ, Rat.pow_zero]
    grind

theorem cross2 (j : Rat) (hj : 0 ≤ j) (l : List Entry) (hg : Good l) :
    0 ≤ j*j*j*j*M 1 l+j*M 4 l-j*j*j*M 2 l-j*j*M 3 l := by
  induction l with
  | nil => simp [M] <;> grind
  | cons e l ih =>
    have hx : 0 ≤ (e.1 : Rat) := Rat.natCast_nonneg
    have hw := hg.1
    have hl := ih hg.2
    have hs : 0 ≤ ((e.1:Rat)-j)*((e.1:Rat)-j) := by
      rcases (Rat.le_total (a:=0) (b:=(e.1:Rat)-j)) with h|h
      · exact Rat.mul_nonneg h h
      · have ht : 0 ≤ j-(e.1:Rat) := by grind
        have hs := Rat.mul_nonneg ht ht
        grind
    have hsum : 0 ≤ (e.1:Rat)+j := by grind
    have hp := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hw hx) hj) hsum) hs
    simp only [M, Rat.pow_succ, Rat.pow_zero]
    grind

theorem cs1 (l : List Entry) (hg : Good l) : M 2 l*M 2 l ≤ M 1 l*M 3 l := by
  induction l with
  | nil => simp [M] <;> grind
  | cons e l ih =>
    have hx : 0 ≤ (e.1 : Rat) := Rat.natCast_nonneg
    have hw := hg.1
    have hl := ih hg.2
    have hp := Rat.mul_nonneg hw (cross1 (e.1:Rat) hx l hg.2)
    simp only [M, Rat.pow_succ, Rat.pow_zero]
    grind

theorem cs2 (l : List Entry) (hg : Good l) : M 2 l*M 3 l ≤ M 1 l*M 4 l := by
  induction l with
  | nil => simp [M] <;> grind
  | cons e l ih =>
    have hx : 0 ≤ (e.1 : Rat) := Rat.natCast_nonneg
    have hw := hg.1
    have hl := ih hg.2
    have hp := Rat.mul_nonneg hw (cross2 (e.1:Rat) hx l hg.2)
    simp only [M, Rat.pow_succ, Rat.pow_zero]
    grind

#print axioms moment_monotone
#print axioms curvature
#print axioms cs1
#print axioms cs2
end Distribution16

open Distribution16 ShiftFourMoments16

theorem shift_four_moments (l : List Entry) (hg : Good l) (L : Rat)
    (ha : 0 < M 1 l) (hh : 2*M 1 l < 1) (hL : 0 ≤ L) :
    0 < U (M 1 l) (M 2 l) (M 3 l) (M 4 l) +
          L*V (M 1 l) (M 2 l) (M 3 l) (M 4 l) := by
  exact positive_boundary_scalar _ _ _ _ _ ha hh
    (moment_monotone 0 l hg) (moment_monotone 1 l hg)
    (moment_monotone 2 l hg) (curvature l hg) (cs1 l hg) (cs2 l hg) hL

#print axioms shift_four_moments
