import Std

namespace LahSquare120

/-- Literal OEIS A268434 recurrence, with negative indices zero. -/
def T : Nat → Int → Nat
  | 0, k => if k = 0 then 1 else 0
  | n+1, k => T n (k-1) + (n*n + k.toNat*k.toNat) * T n k

theorem T_neg (n : Nat) (k : Int) (hk : k < 0) : T n k = 0 := by
  induction n generalizing k with
  | zero => simp [T, show k ≠ 0 by omega]
  | succ n ih => simp [T, ih k hk, ih (k-1) (by omega)]

theorem T_zero (n : Nat) : T (n+1) 0 = 0 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [T]
    rw [show (0 : Int)-1 = -1 by decide, T_neg (n+1) (-1) (by omega), ih]
    simp

theorem T_above (n : Nat) (k : Int) (hk : (n : Int) < k) : T n k = 0 := by
  induction n generalizing k with
  | zero => simp [T, show k ≠ 0 by omega]
  | succ n ih => simp [T, ih k (by omega), ih (k-1) (by omega)]

theorem T_diag (n : Nat) : T n n = 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp [T, ih, T_above n (n+1) (by omega)]

/-- Quotient rows Q_n=H_{n+1}/x, as integer-indexed coefficient arrays. -/
def Q (n : Nat) (k : Int) : Nat := T (n+1) (k+1)

theorem Q_zero (k : Int) : Q 0 k = if k = 0 then 1 else 0 := by
  by_cases hk : k = 0
  · subst k; decide
  · rw [ite_eq_right hk]
    unfold Q
    by_cases hz : k+1 = 0
    · rw [hz]; exact T_zero 0
    · rw [T]
      simp [T, hk, hz]

theorem Q_neg (n : Nat) (k : Int) (hk : k < 0) : Q n k = 0 := by
  unfold Q
  by_cases h0 : k+1 = 0
  · rw [h0]; exact T_zero n
  · exact T_neg (n+1) (k+1) (by omega)

theorem Q_above (n : Nat) (k : Int) (hk : (n : Int) < k) : Q n k = 0 :=
  T_above (n+1) (k+1) (by omega)

theorem Q_diag (n : Nat) : Q n n = 1 := by
  unfold Q
  have he : (n : Int)+1 = ((n+1 : Nat) : Int) := by omega
  rw [he]; exact T_diag (n+1)

theorem Q_succ (n k : Nat) : Q (n+1) k =
    Q n ((k : Int)-1) + ((n+1)*(n+1)+(k+1)*(k+1))*Q n k := by
  unfold Q
  have h : ((k : Int)+1)-1 = ((k : Int)-1)+1 := by omega
  rw [T, h]
  simp

/-- Shifted Newton basis, at nodes 1², 2², ... . -/
def basis : Nat → Rat → Rat
  | 0, _ => 1
  | k+1, s => (s-((k+1 : Nat) : Rat)^2) * basis k s

theorem basis_step (k : Nat) (s : Rat) :
    s * basis k s = basis (k+1) s + ((k+1 : Nat) : Rat)^2*basis k s := by
  simp [basis, Rat.pow_succ]
  grind

def prodShift : Nat → Rat → Rat
  | 0, _ => 1
  | n+1, s => (s+((n+1 : Nat) : Rat)^2)*prodShift n s

def sumR : Nat → (Nat → Rat) → Rat
  | 0, _ => 0
  | n+1, f => sumR n f + f n

theorem sum_add (n : Nat) (f g : Nat → Rat) :
    sumR n (fun k => f k+g k) = sumR n f+sumR n g := by
  induction n with
  | zero => simp [sumR]; grind
  | succ n ih => simp [sumR, ih]; grind

theorem sum_mul (n : Nat) (s : Rat) (f : Nat → Rat) :
    sumR n (fun k => s*f k) = s*sumR n f := by
  induction n with
  | zero => simp [sumR]
  | succ n ih => simp [sumR, ih]; grind

theorem sum_congr (n : Nat) (f g : Nat → Rat) (h : ∀ k, k<n → f k=g k) :
    sumR n f=sumR n g := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sumR, sumR, ih (fun k hk => h k (by omega)), h n (by omega)]

theorem sum_shift (n : Nat) (f : Nat → Rat) (h : f 0=0) :
    sumR (n+1) f = sumR n (fun k => f (k+1)) := by
  induction n with
  | zero => simp [sumR,h]; grind
  | succ n ih => rw [sumR, ih, sumR]

theorem newton_rep (n : Nat) (s : Rat) :
    sumR (n+1) (fun k => (Q n k : Rat)*basis k s)=prodShift n s := by
  induction n with
  | zero => simp [sumR, Q_zero, basis, prodShift]; grind
  | succ n ih =>
    let a : Nat → Rat := fun k => (Q n ((k : Int)-1) : Rat)*basis k s
    let b : Nat → Rat := fun k => (((n+1 : Nat) : Rat)^2+((k+1 : Nat) : Rat)^2)*(Q n k : Rat)*basis k s
    have hab : sumR (n+2) (fun k => (Q (n+1) k : Rat)*basis k s) = sumR (n+2) a+sumR (n+2) b := by
      rw [← sum_add]
      apply sum_congr
      intro k _
      rw [Q_succ]
      simp only [a,b,Rat.natCast_add,Rat.natCast_mul,Rat.pow_succ,Rat.pow_zero,Rat.one_mul]
      grind
    have h0 : a 0=0 := by simp [a, Q_neg n (-1) (by omega)]
    have ha : sumR (n+2) a = sumR (n+1) (fun k => (Q n k : Rat)*basis (k+1) s) := by
      rw [sum_shift (n+1) a h0]
      apply sum_congr
      intro k _
      simp [a]
    have hb : sumR (n+2) b = sumR (n+1) b := by
      have hz : Q n (n+1) = 0 := Q_above n (n+1) (by omega)
      simp [sumR,b,hz]; grind
    rw [hab,ha,hb,← sum_add]
    have hc : sumR (n+1) (fun k => (Q n k : Rat)*basis (k+1) s+b k) =
        sumR (n+1) (fun k => (s+((n+1 : Nat) : Rat)^2)*((Q n k : Rat)*basis k s)) := by
      apply sum_congr
      intro k _
      have he := basis_step k s
      unfold b
      grind
    rw [hc,sum_mul,ih,prodShift]

/-- Exact differential recurrence after x=-y², G(y)=y P(-y²).
    p,p1,p2 stand for the jets P(x), P'(x), P''(x). -/
def j0 (y p : Rat) := y*p
def j1 (y p p1 : Rat) := p-2*y^2*p1
def j2 (y p1 p2 : Rat) := -6*y*p1+4*y^3*p2

theorem square_operator (y p p1 p2 : Rat) :
    -y^2*j0 y p+(y^2*j2 y p1 p2+3*y*j1 y p p1+j0 y p)/4 =
    y*((-y^2+1)*p-3*y^2*p1+y^4*p2) := by
  simp only [j0,j1,j2,Rat.pow_succ,Rat.pow_zero,Rat.one_mul]
  grind

theorem root_flux (y p1 p2 : Rat) :
    3*j1 y 0 p1+y*j2 y p1 p2 = -4*y^2*(3*p1-y^2*p2) := by
  simp only [j1,j2,Rat.pow_succ,Rat.pow_zero,Rat.one_mul]
  grind

/-- If y>0 and the jet curvature has the proved sign, the update at a root
    has the same sign as the old derivative.  This is division-free. -/
theorem flux_sign (y g1 g2 : Rat) (hy : 0<y) (hcurv : 0<g1*(3*g1+y*g2)) :
    0 < g1*((y^2*g2+3*y*g1)/4) := by
  have h : g1*((y^2*g2+3*y*g1)/4) = (y/4)*(g1*(3*g1+y*g2)) := by
    simp only [Rat.pow_succ,Rat.pow_zero,Rat.one_mul]; grind
  rw [h]
  exact Rat.mul_pos (by grind) hcurv

#print axioms T_neg
#print axioms T_zero
#print axioms T_above
#print axioms T_diag
#print axioms Q_zero
#print axioms Q_neg
#print axioms Q_above
#print axioms Q_diag
#print axioms Q_succ
#print axioms newton_rep
#print axioms square_operator
#print axioms root_flux
#print axioms flux_sign
end LahSquare120
