import Std

namespace Moller88

-- e = 8*eta, eta = 1-p-(13/8)*p^2. The proofs use rational
-- polynomial arithmetic, the same inequalities holding over the reals.
def e (p : Rat) : Rat := 8 - 8*p - 13*p*p

theorem square_bound (p : Rat) (h0 : 0 ≤ p) (h : 6*p ≤ 1) :
    36*(p*p) ≤ 1 := by
  have h6 : 0 ≤ 6*p := Rat.mul_nonneg (by decide) h0
  have hmul := Rat.mul_le_mul_of_nonneg_right h h6
  grind

theorem eta_positive (p : Rat) (h0 : 0 ≤ p) (h : 6*p ≤ 1) :
    0 < e p ∧ e p ≤ 8 := by
  have hs := square_bound p h0 h
  have hpp := Rat.mul_nonneg h0 h0
  unfold e
  constructor <;> grind

theorem eta_subsolution (p : Rat) (h0 : 0 ≤ p) (h : 6*p ≤ 1) :
    64*p ≤ e p*(8-e p) := by
  have hs := square_bound p h0 h
  have hcoef : 0 ≤ 40-208*p-169*(p*p) := by grind
  have hpp := Rat.mul_nonneg h0 h0
  have hprod := Rat.mul_nonneg hpp hcoef
  have heq : e p*(8-e p)-64*p = (p*p)*(40-208*p-169*(p*p)) := by
    unfold e; grind
  grind

theorem p_one_minus_p (p : Rat) (_h0 : 0 ≤ p) (h : 6*p ≤ 1) :
    36*(p*(1-p)) ≤ 5 := by
  have ha : 0 ≤ 1-6*p := by grind
  have hb : 0 ≤ 5-6*p := by grind
  have hp := Rat.mul_nonneg ha hb
  have heq : (1-6*p)*(5-6*p) = 5-36*(p*(1-p)) := by grind
  grind

-- u = q + 1/q - 2, A = 1-(2+u)*p+p^2.
def pair (p u : Rat) : Rat := 1-(2+u)*p+p*p

theorem curvature_identity (p u : Rat) :
    e p*e p-64*pair p u = p*(64*u-208*(p*(1-p))+169*p*p*p) := by
  unfold e pair
  grind

theorem curvature_two (p u : Rat) (h0 : 0 ≤ p) (h : 6*p ≤ 1)
    (hu : 1 ≤ 2*u) : 64*p ≤ 21*(e p*e p-64*pair p u) := by
  have hp1 := p_one_minus_p p h0 h
  have hpp := Rat.mul_nonneg h0 h0
  have hppp := Rat.mul_nonneg hpp h0
  have hcube : 0 ≤ 169*p*p*p := by
    have heq : 169*p*p*p = 169*(p*p*p) := by grind
    rw [heq]
    exact Rat.mul_nonneg (by decide) hppp
  have hc : 64 ≤ 21*(64*u-208*(p*(1-p))+169*p*p*p) := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_left hc h0
  rw [curvature_identity]
  grind

theorem curvature_three (p u : Rat) (h0 : 0 ≤ p) (h : 12*p ≤ 1)
    (hu : 4 ≤ 3*u) : 64*p ≤ e p*e p-64*pair p u := by
  have hpp := Rat.mul_nonneg h0 h0
  have hp1 : p*(1-p) ≤ p := by
    have heq : p*(1-p) = p-p*p := by grind
    grind
  have hppp := Rat.mul_nonneg hpp h0
  have hcube : 0 ≤ 169*p*p*p := by
    have heq : 169*p*p*p = 169*(p*p*p) := by grind
    rw [heq]
    exact Rat.mul_nonneg (by decide) hppp
  have hc : 64 ≤ 64*u-208*(p*(1-p))+169*p*p*p := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_left hc h0
  rw [curvature_identity]
  grind

theorem collision_margin (x y : Rat) (hx : 0 ≤ x) (hx2 : 2*x ≤ 1)
    (hy : 2*x < y) : 1 < (1+y)*(1-x) := by
  have hpos : 0 < 1-x := by grind
  have hmul := Rat.mul_lt_mul_of_pos_right hy hpos
  have hnon := Rat.mul_nonneg hx (show 0 ≤ 1-2*x by grind)
  have heq : 2*x*(1-x) = x+x*(1-2*x) := by grind
  have h : x < y*(1-x) := by grind
  have he : (1+y)*(1-x) = 1-x+y*(1-x) := by grind
  grind

theorem hypergeom_second_difference (t L : Rat) :
    t*(t-1)-2*(t-L)*(t-1)+(t-L)*(t-1-L) = L*(L-1) := by grind


-- A ratio bound propagated directly, avoiding real square roots or division.
theorem recurrence_step (p a b c E : Rat) (hE : E ≤ 8) (hb : 0 ≤ b)
    (hsub : 64*p ≤ E*(8-E)) (hprev : E*b ≤ 8*a)
    (hnext : a-p*b ≤ c) : E*a ≤ 8*c := by
  have hnon : 0 ≤ 8-E := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hsub hb
  have h2 := Rat.mul_le_mul_of_nonneg_right hprev hnon
  have h3 := Rat.mul_le_mul_of_nonneg_left hnext (show 0 ≤ (8 : Rat) by decide)
  grind

theorem high_leading (N L : Rat) (hN : 4 ≤ N) (hL : N ≤ 2*L) :
    N*(N-1) ≤ 6*L*(L-1) := by
  have h1 : 0 ≤ 2*(L-1) := by grind
  have h2 : N-2 ≤ 2*(L-1) := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right hL h1
  have h4 := Rat.mul_le_mul_of_nonneg_left h2 (show 0 ≤ N by grind)
  have h5 := Rat.mul_nonneg (show 0 ≤ N by grind) (show 0 ≤ N-4 by grind)
  grind

theorem strict_concave_logconcave (u v w : Rat) (hu : 0 < u) (hv : 0 < v)
    (hw : 0 < w) (hc : u+w < 2*v) : u*w < v*v := by
  have h1 := Rat.mul_pos (show 0 < 2*v-(u+w) by grind)
    (show 0 < 2*v+(u+w) by grind)
  have h2 : 0 ≤ (u-w)*(u-w) := by
    by_cases h : 0 ≤ u-w
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ w-u := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  grind

-- Scalar threshold proof using exact natural-number recurrence.
def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n+n

theorem tri_ge (m : Nat) (hm : 3 ≤ m) : m ≤ tri m := by
  induction m with
  | zero => omega
  | succ n ih =>
    by_cases h : 3 ≤ n
    · have h' := ih h
      simp only [tri]
      omega
    · have hn : n=2 := by omega
      subst n
      decide

def err (m : Nat) : Nat := m*m-m+1

theorem err_double (m : Nat) (hm : 3 ≤ m) : err (m+1) ≤ 2*err m := by
  have h := Nat.mul_le_mul_right m hm
  have h0 := Nat.mul_le_mul_left m (show 1 ≤ m by omega)
  unfold err
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
  omega

theorem low_threshold (m : Nat) (hm : 6 ≤ m) :
    63*err m < (m-1)*2^(tri m-m) := by
  induction m with
  | zero => omega
  | succ n ih =>
    by_cases h : 6 ≤ n
    · have old := ih h
      have he := err_double n (by omega)
      have ht := tri_ge n (by omega)
      have hx : tri (n+1)-(n+1) = (tri n-n)+(n-1) := by
        simp only [tri]
        omega
      have hp : 2 ≤ 2^(n-1) := by
        calc
          2 = 2^1 := by decide
          _ ≤ 2^(n-1) := Nat.pow_le_pow_right (by decide) (by omega)
      have hn : n-1 ≤ n := by omega
      rw [hx, Nat.pow_add, show n+1-1=n by omega]
      calc
        63*err (n+1) ≤ 63*(2*err n) := Nat.mul_le_mul_left _ he
        _ = (63*err n)*2 := by ac_rfl
        _ < ((n-1)*2^(tri n-n))*2 := Nat.mul_lt_mul_of_pos_right old (by decide)
        _ ≤ (n*2^(tri n-n))*2 := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hn)
        _ ≤ (n*2^(tri n-n))*2^(n-1) := Nat.mul_le_mul_left _ hp
        _ = n*(2^(tri n-n)*2^(n-1)) := by ac_rfl
    · have hn : n=5 := by omega
      subst n
      decide

theorem high_threshold (m : Nat) (hm : 5 ≤ m) : 8*(m-2) ≤ 2^m := by
  induction m with
  | zero => omega
  | succ n ih =>
    by_cases h : 5 ≤ n
    · have old := ih h
      rw [Nat.pow_succ]
      calc
        8*(n+1-2) ≤ 8*(2*(n-2)) := Nat.mul_le_mul_left _ (by omega)
        _ = (8*(n-2))*2 := by ac_rfl
        _ ≤ 2^n*2 := Nat.mul_le_mul_right _ old
    · have hn : n=4 := by omega
      subst n
      decide

theorem q3_m3_low (q : Nat) (hq : 3 ≤ q) :
    3*q*(q+1) < 2*(q^3-3) := by
  have a : 3*q ≤ q*q := Nat.mul_le_mul_right q hq
  have b : 3*(q*q) ≤ q*(q*q) := Nat.mul_le_mul_right _ hq
  have c : q*q ≥ 9 := by
    calc 9 = 3*3 := by decide
         _ ≤ q*q := Nat.mul_le_mul hq hq
  rw [Nat.pow_succ, Nat.pow_succ, Nat.pow_one, Nat.mul_add, Nat.mul_one]
  have z : q*q*q = q*(q*q) := by ac_rfl
  rw [z, show 3*q*q = 3*(q*q) by ac_rfl]
  omega

-- The literal composition formula, not just a list of claimed numbers.
def comps : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (comps n).flatMap fun
    | [] => [[1]]
    | a::b => [1::a::b, (a+1)::b]

def qi (q : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => q*qi q n+1

def qf (q : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => qf q n*qi q (n+1)

def binom (n : Nat) : Nat → Nat
  | 0 => 1
  | d+1 => binom n d*(n-d)/(d+1)

def block (b : List Nat) : Nat := (b.map tri).sum

def weight (m q : Nat) (b : List Nat) : Int :=
  (-1 : Int)^(m-b.length) * (Int.ofNat (qf q m / ((b.map (qf q)).prod))) *
    (Int.ofNat (q^(block b)))

def s (m q d : Nat) : Int :=
  ((comps m).map fun b => weight m q b * Int.ofNat (binom (q^(tri m-block b)) d)).sum

def det (m q d : Nat) : Int :=
  let N := q^(tri m)
  s m q d*s m q d*Int.ofNat (d*(N-d)) -
    s m q (d-1)*s m q (d+1)*Int.ofNat ((d+1)*(N-d+1))

theorem literal_small_3 : det 3 2 2 = 686784 ∧ det 3 2 3 = 2446080 := by decide

theorem literal_small_4 : det 4 2 2 = 7039607500800 ∧
    det 4 2 3 = 3378536654438400 ∧ det 4 2 4 = 580181920088064000 := by decide

theorem literal_small_5 : det 5 2 2 = 6143133516115083264000 ∧
    det 5 2 3 = 1052794468274099947202150400 ∧
    det 5 2 4 = 57128035717201385523961135104000 ∧
    det 5 2 5 = 1621947180943732680592970593358315520 := by decide

theorem original_exceptions :
    s 3 2 3*s 3 2 3-s 3 2 2*s 3 2 4 = 526456 ∧
    s 3 2 4*s 3 2 4-s 3 2 3*s 3 2 5 = 828100 ∧
    s 4 2 5*s 4 2 5-s 4 2 4*s 4 2 6 = 1080938904741337600 ∧
    36*binom 32 5 < binom 64 5 := by decide

theorem finite_thresholds :
    8*(3-2) ≤ 2^3 ∧ 8*(4-2) ≤ 2^4 ∧ 8*(5-2) ≤ 2^5 ∧
    8*(3-2) ≤ 3^2 ∧ 8*(4-2) ≤ 3^3 ∧
    56 < 9*3^3 ∧ 42 < 3*3^5 := by decide

#print axioms square_bound
#print axioms eta_positive
#print axioms eta_subsolution
#print axioms p_one_minus_p
#print axioms curvature_identity
#print axioms curvature_two
#print axioms curvature_three
#print axioms collision_margin
#print axioms hypergeom_second_difference
#print axioms recurrence_step
#print axioms high_leading
#print axioms strict_concave_logconcave
#print axioms tri_ge
#print axioms err_double
#print axioms low_threshold
#print axioms high_threshold
#print axioms q3_m3_low
#print axioms literal_small_3
#print axioms literal_small_4
#print axioms literal_small_5
#print axioms original_exceptions
#print axioms finite_thresholds
end Moller88
