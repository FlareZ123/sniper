import Std
namespace Li84

-- n is the original row index minus one, j is the exponent minus one.
def w (j : Nat) : Rat := ((j : Rat)+2)*((j : Rat)+3)*((j : Rat)+4)
def p (j : Nat) : Rat := ((j : Rat)+2)*((j : Rat)+3)

def B : Nat → Nat → Rat
  | 0,j => if j = 0 then 1 else 0
  | n+1,0 => 6 * B n 0
  | n+1,j+1 => p (j+1) * (B n (j+1) + B n j)

def A : Nat → Nat → Rat
  | 0,j => if j = 0 then 1 else 0
  | n+1,0 => 6 * A n 0
  | n+1,j+1 => p (j+1) * A n (j+1) + (w (j+1) / ((j : Rat)+2)) * A n j

theorem w_step (j : Nat) : w j = ((j : Rat)+2) * p (j+1) := by
  simp [w,p,Rat.natCast_add]
  grind

theorem div_clear (j : Nat) : (w (j+1) / ((j : Rat)+2)) * w j = w (j+1)*p (j+1) := by
  rw [w_step j]
  have h : (j : Rat)+2 ≠ 0 := by grind
  rw [← Rat.mul_assoc, Rat.div_mul_cancel h]

theorem conjugation (n j : Nat) : 24 * A n j = w j * B n j := by
  induction n generalizing j with
  | zero =>
    cases j <;> simp [A,B,w] <;> grind
  | succ n ih =>
    cases j with
    | zero =>
      simp only [A,B]
      calc
        _ = 6 * (24 * A n 0) := by grind
        _ = 6 * (w 0 * B n 0) := by rw [ih]
        _ = _ := by grind
    | succ j =>
      simp only [A,B]
      calc
        _ = p (j+1) * (24 * A n (j+1)) + (w (j+1) / ((j : Rat)+2)) * (24 * A n j) := by grind
        _ = p (j+1) * (w (j+1) * B n (j+1)) + (w (j+1) / ((j : Rat)+2)) * (w j * B n j) := by rw [ih,ih]
        _ = w (j+1)*p (j+1)*B n (j+1) + ((w (j+1) / ((j : Rat)+2)) * w j) * B n j := by grind
        _ = _ := by rw [div_clear]; grind

theorem B_support (n j : Nat) (h : n < j) : B n j = 0 := by
  induction n generalizing j with
  | zero => simp [B]; omega
  | succ n ih =>
    cases j with
    | zero => omega
    | succ j =>
      simp only [B]
      rw [ih (j+1) (by omega), ih j (by omega)]
      grind

theorem A_support (n j : Nat) (h : n < j) : A n j = 0 := by
  have hc := conjugation n j
  rw [B_support n j h] at hc
  grind

theorem p_pos (j : Nat) : 0 < p j := by
  unfold p
  apply Rat.mul_pos <;> grind

theorem w_pos (j : Nat) : 0 < w j := by
  unfold w
  apply Rat.mul_pos
  · apply Rat.mul_pos <;> grind
  · grind

theorem B_positive (n j : Nat) (h : j ≤ n) : 0 < B n j := by
  induction n generalizing j with
  | zero =>
    have hj : j = 0 := by omega
    subst j
    simp [B]
    grind
  | succ n ih =>
    cases j with
    | zero =>
      simp only [B]
      exact Rat.mul_pos (by decide) (ih 0 (by omega))
    | succ j =>
      simp only [B]
      apply Rat.mul_pos (p_pos _)
      have hprev := ih j (by omega)
      by_cases hj : j+1 ≤ n
      · have hc := ih (j+1) hj
        grind
      · rw [B_support n (j+1) (by omega)]
        grind

theorem A_positive (n j : Nat) (h : j ≤ n) : 0 < A n j := by
  have hc := conjugation n j
  have hb := Rat.mul_pos (w_pos j) (B_positive n j h)
  grind

-- Ordinary polynomial coefficient sequence indexed by actual exponent.
def source (n : Nat) (k : Nat) : Rat :=
  match k with
  | 0 => 0
  | j+1 => A n j

def orbit (n : Nat) (k : Nat) : Rat :=
  match k with
  | 0 => 0
  | j+1 => B n j

def Euler (c : Rat) (f : Nat → Rat) : Nat → Rat := fun k => ((k : Rat)+c) * f k
def mult1x (f : Nat → Rat) : Nat → Rat
  | 0 => f 0
  | k+1 => f (k+1) + f k

def T (f : Nat → Rat) : Nat → Rat := Euler 1 (Euler 2 (mult1x f))
def S (f : Nat → Rat) : Nat → Rat := Euler 1 (Euler 2 (Euler 3 f))

theorem orbit_step (n : Nat) : orbit (n+1) = T (orbit n) := by
  funext k
  cases k with
  | zero => simp [orbit,T,Euler,mult1x]
  | succ k =>
    cases k with
    | zero => simp [orbit,T,Euler,mult1x,B]; grind
    | succ k =>
      simp [orbit,T,Euler,mult1x,B,p,Rat.natCast_add]
      grind

theorem literal_conjugation (n k : Nat) : 24 * source n k = S (orbit n) k := by
  cases k with
  | zero => simp [source,S,Euler,orbit]
  | succ k =>
    simp only [source,S,Euler,orbit]
    have h := conjugation n k
    simp [w,Rat.natCast_add] at h ⊢
    grind

theorem literal_source_step (n k : Nat) (hk : k ≥ 1) :
    source (n+1) k = ((k : Rat)+1)*((k : Rat)+2)*source n k +
       (((k : Rat)+1)*((k : Rat)+2)*((k : Rat)+3)/(k : Rat))*source n (k-1) := by
  cases k with
  | zero => omega
  | succ k =>
    cases k with
    | zero => simp [source,A]; grind
    | succ j =>
      simp [source,A,w,p,Rat.natCast_add]
      grind

theorem literal_initial (k : Nat) : source 0 k = if k = 1 then 1 else 0 := by
  cases k with
  | zero => decide
  | succ k => simp [source,A]

theorem literal_support (n k : Nat) (h : k = 0 ∨ n+1 < k) : source n k = 0 := by
  cases k with
  | zero => rfl
  | succ k => exact A_support n k (by omega)

theorem literal_positive (n k : Nat) (h1 : 1 ≤ k) (h2 : k ≤ n+1) : 0 < source n k := by
  cases k with
  | zero => omega
  | succ k => exact A_positive n k (by omega)

-- Finite polynomial semantics and the actual differential operator.
def evalN (f : Nat → Rat) : Nat → Rat → Rat
  | 0, _ => f 0
  | d+1, x => evalN f d x + f (d+1) * x^(d+1)

def derivN (f : Nat → Rat) : Nat → Rat → Rat
  | 0, _ => 0
  | d+1, x => derivN f d x + ((d : Rat)+1)*f (d+1)*x^d

theorem eval_Euler (f : Nat → Rat) (c x : Rat) (d : Nat) :
    evalN (Euler c f) d x = x * derivN f d x + c * evalN f d x := by
  induction d with
  | zero => simp [evalN,derivN,Euler]; grind
  | succ d ih =>
    simp only [evalN,derivN,Euler] at *
    rw [ih]
    simp [Rat.natCast_add,Rat.pow_succ]
    grind

theorem eval_mult1x (f : Nat → Rat) (x : Rat) (d : Nat) :
    evalN (mult1x f) (d+1) x = evalN f (d+1) x + x * evalN f d x := by
  induction d with
  | zero => simp [evalN,mult1x]; grind
  | succ d ih =>
    simp only [evalN,mult1x] at *
    rw [ih]
    rw [Rat.pow_succ]
    grind

theorem eval_mult1x_support (f : Nat → Rat) (x : Rat) (d : Nat) (h : f (d+1) = 0) :
    evalN (mult1x f) (d+1) x = (1+x) * evalN f d x := by
  rw [eval_mult1x]
  simp only [evalN,h]
  grind

theorem eval_scaling (f g : Nat → Rat) (c x : Rat) (d : Nat)
    (h : ∀ k, c * f k = g k) : c * evalN f d x = evalN g d x := by
  induction d with
  | zero => exact h 0
  | succ d ih =>
    simp only [evalN]
    have h' := h (d+1)
    grind

theorem polynomial_conjugation (n : Nat) (x : Rat) :
    24 * evalN (source n) (n+1) x = evalN (S (orbit n)) (n+1) x :=
  eval_scaling _ _ _ _ _ (literal_conjugation n)

-- Root sign computation for the direct real interlacing argument.
-- f,g,df,dg are the evaluations of f,g and their derivatives.
theorem Euler_cross_identity (x c f g df dg : Rat)
    (h : x*df+c*f=0) :
    f*(x*dg+c*g)=x*(f*dg-df*g) := by grind

theorem Euler_interlace_sign (x c f g df dg : Rat)
    (hx : x < 0) (hW : 0 < f*dg-df*g)
    (h : x*df+c*f=0) :
    f*(x*dg+c*g)<0 := by
  rw [Euler_cross_identity x c f g df dg h]
  have hnx : 0 < -x := by grind
  have hp := Rat.mul_pos hnx hW
  grind

-- Residue contribution to derivative of g/f: positive for every nonzero
-- denominator if the residue is strictly negative. This is a local
-- rational arithmetic lemma, not an assertion of analytic differentiability.
theorem negative_residue_contribution (c x r : Rat) (hc : c < 0) (h : x ≠ r) :
    0 < (-c) * (((x-r)*(x-r))⁻¹) := by
  have hxr : x-r ≠ 0 := by grind
  have hs : 0 < (x-r)*(x-r) := by
    by_cases hlt : x-r < 0
    · have hpos : 0 < -(x-r) := by grind
      have hh := Rat.mul_pos hpos hpos
      grind
    · have hpos : 0 < x-r := by grind
      exact Rat.mul_pos hpos hpos
  apply Rat.mul_pos (by grind)
  exact Rat.inv_pos.mpr hs

def sumR : List Rat → Rat
  | [] => 0
  | x::xs => x + sumR xs

theorem sumR_nonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ sumR xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs := ih (by intro y hy; exact h y (by simp [hy]))
    simp only [sumR]
    grind

theorem positive_linear_plus_residues (a : Rat) (xs : List Rat)
    (ha : 0 < a) (h : ∀ x ∈ xs, 0 ≤ x) : 0 < a + sumR xs := by
  have hsum := sumR_nonneg xs h
  grind

-- Single-Euler parameter obstruction, literal infinite coefficient orbit.
def single (c : Rat) : Nat → Nat → Rat
  | 0,j => if j = 0 then 1 else 0
  | n+1,0 => (1+c)*single c n 0
  | n+1,j+1 => ((j : Rat)+2+c)*(single c n (j+1)+single c n j)

theorem single_support (c : Rat) (n j : Nat) (h : n < j) : single c n j = 0 := by
  induction n generalizing j with
  | zero => simp [single]; omega
  | succ n ih =>
    cases j with
    | zero => omega
    | succ j =>
      simp only [single]
      rw [ih (j+1) (by omega), ih j (by omega)]
      grind

theorem single_first (c : Rat) (n : Nat) :
    single c n 0 = (1+c)^n := by
  induction n with
  | zero => simp [single]
  | succ n ih =>
    simp only [single,ih,Rat.pow_succ]
    grind

theorem single_leading_step (c : Rat) (n : Nat) :
    single c (n+1) (n+1) = ((n : Rat)+2+c)*single c n n := by
  simp only [single]
  rw [single_support c n (n+1) (by omega)]
  grind

def ends (c : Rat) (n : Nat) : Rat := single c n 0 * single c n n

theorem ends_step (c : Rat) (n : Nat) :
    ends c (n+1) = (1+c)*((n : Rat)+2+c)*ends c n := by
  unfold ends
  rw [single_leading_step]
  simp only [single]
  grind

theorem single_obstruction (c : Rat) (n : Nat) (hc : c ≤ -1)
    (hn : 0 < (n : Rat)+2+c) :
    ¬ (0 < ends c n ∧ 0 < ends c (n+1)) := by
  intro h
  have hh : 0 ≤ -(1+c) := by grind
  have hp := Rat.mul_nonneg hh (Rat.le_of_lt hn)
  have hq := Rat.mul_nonneg hp (Rat.le_of_lt h.1)
  have hs := ends_step c n
  grind

#print axioms conjugation
#print axioms B_support
#print axioms A_positive
#print axioms orbit_step
#print axioms literal_conjugation
#print axioms literal_source_step
#print axioms literal_initial
#print axioms literal_support
#print axioms literal_positive
#print axioms eval_Euler
#print axioms eval_mult1x_support
#print axioms polynomial_conjugation
#print axioms Euler_interlace_sign
#print axioms negative_residue_contribution
#print axioms positive_linear_plus_residues
#print axioms single_support
#print axioms single_first
#print axioms single_leading_step
#print axioms single_obstruction
end Li84
