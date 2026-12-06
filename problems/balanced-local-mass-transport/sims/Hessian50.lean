import Std

/- Exact finite algebra used in the bounded discrete Hessian theorem.
   No infinite-series, measure-theoretic, or analytic compactness claims here. -/
namespace Hessian50
abbrev Point (d : Nat) := Fin d → Int

def add (a b : Point d) : Point d := fun i => a i + b i

def inc (f : Point d → Rat) (a u : Point d) : Rat := f (add a u) - f a

def cross (f : Point d → Rat) (a u v : Point d) : Rat :=
  f (add (add a u) v) - f (add a u) - f (add a v) + f a

theorem add_comm (a b : Point d) : add a b = add b a := by
  funext i
  unfold add
  omega

theorem add_assoc (a b c : Point d) : add (add a b) c = add a (add b c) := by
  funext i
  unfold add
  omega

theorem cross_inc (f : Point d → Rat) (a u v : Point d) :
    cross f a u v = inc f (add a u) v - inc f a v := by
  unfold cross inc
  grind

theorem cross_symm (f : Point d → Rat) (a u v : Point d) :
    cross f a u v = cross f a v u := by
  have h : add (add a u) v = add (add a v) u := by
    funext i
    unfold add
    omega
  unfold cross
  rw [h]
  grind

def endpoint (a : Point d) : List (Point d) → Point d
  | [] => a
  | u :: us => endpoint (add a u) us

def lin (f : Point d → Rat) (a : Point d) : List (Point d) → Rat
  | [] => 0
  | u :: us => inc f a u + lin f a us

structure Term (d : Nat) where
  base : Point d
  dir₁ : Point d
  dir₂ : Point d

def termVal (f : Point d → Rat) (t : Term d) : Rat :=
  cross f t.base t.dir₁ t.dir₂

def terms (a : Point d) : List (Point d) → List (Term d)
  | [] => []
  | u :: us => (us.map (fun v => ⟨a,u,v⟩)) ++ terms (add a u) us

def eval (f : Point d → Rat) : List (Term d) → Rat
  | [] => 0
  | t :: ts => termVal f t + eval f ts

theorem eval_append (f : Point d → Rat) (xs ys : List (Term d)) :
    eval f (xs ++ ys) = eval f xs + eval f ys := by
  induction xs with
  | nil => simp [eval] <;> grind
  | cons x xs ih => simp only [List.cons_append, eval, ih]; grind

theorem linear_shift (f : Point d → Rat) (a u : Point d) (us : List (Point d)) :
    lin f (add a u) us - lin f a us = eval f (us.map (fun v => ⟨a,u,v⟩)) := by
  induction us with
  | nil => simp [lin,eval] <;> grind
  | cons v vs ih =>
    simp only [lin,List.map_cons,eval,termVal,cross_inc]
    grind

/-- The second-order remainder of a lattice path is literally a sum of
    elementary mixed second differences, with repeated directions allowed. -/
theorem path_remainder (f : Point d → Rat) (a : Point d) (us : List (Point d)) :
    f (endpoint a us) - f a - lin f a us = eval f (terms a us) := by
  induction us generalizing a with
  | nil => simp [endpoint,lin,terms,eval] <;> grind
  | cons u us ih =>
    simp only [endpoint,lin,terms,eval_append]
    have h := ih (add a u)
    have h' := linear_shift f a u us
    unfold inc
    grind

/-- The representation uses exactly L(L-1)/2 terms; the doubled
    identity avoids integer division. -/
theorem terms_count (a : Point d) (us : List (Point d)) :
    2 * (terms a us).length = us.length * (us.length - 1) := by
  induction us generalizing a with
  | nil => simp [terms]
  | cons u us ih =>
    simp only [terms,List.length_append,List.length_map,List.length_cons]
    have h := ih (add a u)
    cases hn : us.length with
    | zero => simp_all
    | succ n =>
      rw [hn] at h
      have hsub : n + 1 - 1 = n := by omega
      simp only [hsub] at h ⊢
      grind

/-- A second-difference block annihilates every affine test; this includes
    pure second differences by taking the two directions equal. -/
theorem affine_cross (f : Point d → Rat) (a u v : Point d)
    (hu : inc f (add a u) v = inc f a v) : cross f a u v = 0 := by
  rw [cross_inc, hu]
  grind

/-- A coefficient of either sign uses balanced masses. The actual
    support is a square or a collinear triple when the directions agree. -/
theorem square_moments (a u v : Point d) (w : Int) (i : Fin d) :
    w * a i + w * (add (add a u) v) i =
      w * (add a u) i + w * (add a v) i := by
  unfold add
  grind

def D (h : Int → Rat) (n : Int) : Rat := h n - h (n-1)
def D2 (h : Int → Rat) (n : Int) : Rat := D (D h) n

def tailPrimitive (n : Nat) : Rat := Rat.divInt (-1) ((n : Int) + 1)
def tailDelta (n : Nat) : Rat := tailPrimitive (n+1) - tailPrimitive n

/-- The positive part of the one-dimensional nonclosedness example is
    the exact telescoping sequence 1/((n+1)(n+2)). -/
theorem tail_step (n : Nat) : tailDelta n =
    Rat.divInt 1 (((n : Int) + 1) * ((n : Int) + 2)) := by
  unfold tailDelta tailPrimitive
  have h₁ : (n : Int) + 1 ≠ 0 := by omega
  have h₂ : ((n+1 : Nat) : Int) + 1 ≠ 0 := by omega
  rw [Rat.divInt_sub_divInt (-1) (-1) h₂ h₁]
  congr 1 <;> grind

/-- Common box padding: half a distribution of mean x and half an
    atom at 2y-x has mean y. -/
theorem padding_mean (x y : Rat) :
    x / 2 + (2*y-x)/2 = y := by grind

/-- Interpolation preserves the common amount of available mass. -/
theorem interpolation_floor (u v c t : Rat) (hu : c ≤ u) (hv : c ≤ v)
    (ht : 0 ≤ t) (ht' : t ≤ 1) : c ≤ (1-t)*u + t*v := by
  have h₁ := Rat.mul_nonneg (a := 1-t) (b := u-c) (by grind) (by grind)
  have h₂ := Rat.mul_nonneg (a := t) (b := v-c) ht (by grind)
  grind

def recip (n : Nat) : Rat := 1 / ((n : Rat)+1)
def harm : Nat → Rat
  | 0 => 0
  | n+1 => harm n + recip (n+1)

theorem reciprocal_pos (n : Nat) : 0 < recip n := by
  unfold recip
  have hn := Rat.natCast_nonneg (a := n)
  have h : 0 < (n : Rat)+1 := by grind
  rw [Rat.div_def]
  have hp := Rat.inv_pos.mpr h
  grind

theorem reciprocal_decreasing {a b : Nat} (hab : a ≤ b) : recip b ≤ recip a := by
  unfold recip
  have ha := Rat.natCast_nonneg (a := a)
  have hb := Rat.natCast_nonneg (a := b)
  have hle := Rat.natCast_le_natCast.mpr hab
  have hpa : 0 < (a : Rat)+1 := by grind
  have hpb : 0 < (b : Rat)+1 := by grind
  have hp := reciprocal_pos a
  unfold recip at hp
  by_cases h : 1 / ((b : Rat)+1) ≤ 1 / ((a : Rat)+1)
  · exact h
  · have hh : 1 / ((a : Rat)+1) < 1 / ((b : Rat)+1) := by grind
    have hl := (Rat.lt_div_iff hpb).mp hh
    have he := Rat.div_mul_cancel (a := (1 : Rat)) (Rat.ne_of_gt hpa)
    have hm := Rat.mul_le_mul_of_nonneg_left
      (a := (a : Rat)+1) (b := (b : Rat)+1) (c := 1/((a : Rat)+1)) (by grind)
      (Rat.le_of_lt hp)
    grind

theorem harm_diff_lower (a m : Nat) (c : Rat)
    (hc : ∀ k : Nat, k < m → c ≤ recip (a+k+1)) :
    (m : Rat)*c ≤ harm (a+m)-harm a := by
  induction m with
  | zero => simp <;> grind
  | succ m ih =>
    have h₁ := ih (fun k hk => hc k (by omega))
    have h₂ := hc m (by omega)
    rw [show a+(m+1)=a+m+1 by omega, harm]
    push_cast
    grind

theorem harm_diff_upper (a m : Nat) (c : Rat)
    (hc : ∀ k : Nat, k < m → recip (a+k+1) ≤ c) :
    harm (a+m)-harm a ≤ (m : Rat)*c := by
  induction m with
  | zero => simp <;> grind
  | succ m ih =>
    have h₁ := ih (fun k hk => hc k (by omega))
    have h₂ := hc m (by omega)
    rw [show a+(m+1)=a+m+1 by omega, harm]
    push_cast
    grind

theorem harm_double (n : Nat) (hn : 0 < n) :
    (1:Rat)/3 ≤ harm (2*n)-harm n ∧ harm (2*n)-harm n ≤ 1 := by
  have hl := harm_diff_lower n n (recip (3*n-1)) (fun k hk =>
    reciprocal_decreasing (by omega))
  have hu := harm_diff_upper n n (recip (n-1)) (fun k _ =>
    reciprocal_decreasing (by omega))
  rw [show n+n=2*n by omega] at hl hu
  have hc : (0:Rat)<(n:Rat) := Rat.natCast_pos.mpr hn
  have h₃ : (0:Rat)<3*(n:Rat) := by grind
  have hn₁ : ((n-1:Nat):Rat)+1 = (n:Rat) := by
    have hh : n-1+1=n := by omega
    have hh' := congrArg (fun a : Nat => (a:Rat)) hh
    push_cast at hh'
    exact hh'
  have hn₃ : ((3*n-1:Nat):Rat)+1 = 3*(n:Rat) := by
    have hh : 3*n-1+1=3*n := by omega
    have hh' := congrArg (fun a : Nat => (a:Rat)) hh
    push_cast at hh'
    exact hh'
  unfold recip at hl hu
  rw [hn₃] at hl
  rw [hn₁] at hu
  have h₁ := Rat.div_mul_cancel (a := (1:Rat)) (Rat.ne_of_gt hc)
  have h₂ := Rat.div_mul_cancel (a := (1:Rat)) (Rat.ne_of_gt h₃)
  have h4 : (3:Rat) * (1/3) = 1 := by
    rw [Rat.mul_comm]
    exact Rat.div_mul_cancel (a := (1:Rat)) (by decide : (3:Rat) ≠ 0)
  constructor <;> grind

theorem harm_dyadic (k : Nat) : (k : Rat)/3 ≤ harm (2^k) := by
  induction k with
  | zero =>
    have hp := reciprocal_pos 1
    simp [harm]
    grind
  | succ k ih =>
    have hp : 0 < 2^k := Nat.pow_pos (by decide)
    have h := (harm_double (2^k) hp).1
    rw [Nat.pow_succ, Nat.mul_comm (2^k) 2]
    push_cast
    have h3 : (3:Rat) ≠ 0 := by decide
    rw [Rat.div_def] at ih ⊢ h
    grind

/-- A rational solution of the tail recurrence has the exact double
    primitive modulo an affine sequence. -/
theorem tail_slope (h : Nat → Rat)
    (he : ∀ n, (h (n+2)-h (n+1))-(h (n+1)-h n) =
        recip (n+1)-recip (n+2)) (n : Nat) :
    h (n+1)-h n = h 1-h 0+recip 1-recip (n+1) := by
  induction n with
  | zero => grind
  | succ n ih => have h' := he n; grind

theorem tail_integrated (h : Nat → Rat)
    (he : ∀ n, (h (n+2)-h (n+1))-(h (n+1)-h n) =
        recip (n+1)-recip (n+2)) (n : Nat) :
    h n-h 0 = (n:Rat)*(h 1-h 0+recip 1)-harm n := by
  induction n with
  | zero => simp [harm] <;> grind
  | succ n ih =>
    have h' := tail_slope h he n
    rw [harm]
    push_cast
    grind

/-- The affine slope cancels. Arbitrarily large dyadic intervals give an
    obstruction to a bounded second primitive (even on the positive ray). -/
theorem tail_dyadic_obstruction (h : Nat → Rat)
    (he : ∀ n, (h (n+2)-h (n+1))-(h (n+1)-h n) =
        recip (n+1)-recip (n+2)) (k : Nat) :
    (k:Rat)/3-1 ≤ h (2*(2^k))-2*h (2^k)+h 0 := by
  have hp : 0 < 2^k := Nat.pow_pos (by decide)
  have hl := harm_dyadic k
  have hu := (harm_double (2^k) hp).2
  have h₁ := tail_integrated h he (2^k)
  have h₂ := tail_integrated h he (2*(2^k))
  push_cast at h₂
  grind


#print axioms cross_symm
#print axioms linear_shift
#print axioms path_remainder
#print axioms terms_count
#print axioms square_moments
#print axioms tail_step
#print axioms padding_mean
#print axioms interpolation_floor
#print axioms harm_double
#print axioms harm_dyadic
#print axioms tail_integrated
#print axioms tail_dyadic_obstruction
end Hessian50
