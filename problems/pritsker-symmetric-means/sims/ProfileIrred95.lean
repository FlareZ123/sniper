import Std

/-! Finite coefficient algebra for the irreducible root-scale construction.
    Integer coefficient lists are in increasing degree order. No assertion
    of real-root existence or analytic weighted approximation is formalized. -/
namespace ProfileIrred95

abbrev Poly := List Int

def add : Poly -> Poly -> Poly
  | [], ys => ys
  | xs, [] => xs
  | a::xs, b::ys => (a+b)::add xs ys

def scale (c : Int) (xs : Poly) : Poly := xs.map (fun x => c*x)

def mul : Poly -> Poly -> Poly
  | [], _ => []
  | a::xs, ys => add (scale a ys) (0 :: mul xs ys)

def red (xs : Poly) : Poly := xs.map (fun x => x % 2)

def mono (n : Nat) : Poly := List.replicate n 0 ++ [1]

@[simp] theorem red_nil : red [] = [] := rfl
@[simp] theorem red_cons (x : Int) (xs : Poly) : red (x::xs) = (x%2)::red xs := rfl
@[simp] theorem add_nil (xs : Poly) : add xs [] = xs := by cases xs <;> rfl
@[simp] theorem red_idem (xs : Poly) : red (red xs) = red xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [ih]

theorem red_add (xs ys : Poly) : red (add xs ys) = red (add (red xs) (red ys)) := by
  induction xs generalizing ys with
  | nil => simp [add]
  | cons a xs ih =>
    cases ys with
    | nil => simp
    | cons b ys =>
      simp only [add, red_cons, List.cons.injEq]
      constructor
      . omega
      . exact ih ys

theorem red_scale (c : Int) (xs : Poly) : red (scale c xs) = red (scale (c%2) (red xs)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [scale, List.map_cons, red_cons, List.cons.injEq] at *
    constructor
    . rw [Int.mul_emod]
    . exact ih

theorem red_mul (xs ys : Poly) : red (mul xs ys) = red (mul (red xs) (red ys)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [mul, red_cons]
    rw [red_add, red_add (scale (x%2) (red ys))]
    rw [red_scale]
    simp only [red_cons]
    rw [ih]

@[simp] theorem mono_zero : mono 0 = [1] := rfl
@[simp] theorem mono_succ (n : Nat) : mono (n+1) = 0 :: mono n := by simp [mono, List.replicate_succ]
@[simp] theorem red_mono (n : Nat) : red (mono n) = mono n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [mono_succ, ih]

@[simp] theorem scale_one (xs : Poly) : scale 1 xs = xs := by simp [scale]
@[simp] theorem scale_zero (xs : Poly) : scale 0 xs = List.replicate xs.length 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [scale, List.replicate_succ, List.map_cons] at *; exact ih

theorem add_zero_left (n : Nat) (ys : Poly) (h : n <= ys.length) :
    add (List.replicate n 0) ys = ys := by
  induction n generalizing ys with
  | zero => rfl
  | succ n ih =>
    cases ys with
    | nil => simp at h
    | cons b ys =>
      simp only [List.replicate_succ, add, Int.zero_add, List.cons.injEq, true_and]
      apply ih
      simpa using h

theorem add_single_zero_right (xs : Poly) (h : xs ≠ []) : add xs [0] = xs := by
  cases xs with
  | nil => simp at h
  | cons a xs => simp [add]

@[simp] theorem mono_length (n : Nat) : (mono n).length = n+1 := by simp [mono]

theorem mul_mono (a b : Nat) : mul (mono a) (mono b) = mono (a+b) := by
  induction a with
  | zero =>
    simp only [mono_zero, mul, scale_one, Nat.zero_add]
    apply add_single_zero_right
    intro h
    have hl := mono_length b
    simp [h] at hl
  | succ a ih =>
    rw [mono_succ, mul, scale_zero, ih, mono_length]
    have he : a+1+b = (a+b)+1 := by omega
    rw [he, mono_succ]
    apply add_zero_left
    simp only [List.length_cons, mono_length]
    omega

/-! Evaluation of the coefficient model agrees with ordinary polynomial
    addition and multiplication. The congruence theorems above compare
    coefficient lists, not merely evaluations modulo two. -/
def eval (x : Int) : Poly -> Int
  | [] => 0
  | a::as => a+x*eval x as

theorem eval_add (x : Int) (p q : Poly) : eval x (add p q) = eval x p+eval x q := by
  induction p generalizing q with
  | nil => simp [eval, add]
  | cons a ps ih =>
    cases q with
    | nil => simp [eval]
    | cons b qs => simp [add, eval, ih, Int.mul_add]; omega

theorem eval_scale (x c : Int) (p : Poly) : eval x (scale c p) = c*eval x p := by
  induction p with
  | nil => simp [scale, eval]
  | cons a ps ih =>
    simp only [scale, List.map_cons, eval] at *
    rw [ih, Int.mul_add]
    grind

theorem eval_mul (x : Int) (p q : Poly) : eval x (mul p q) = eval x p*eval x q := by
  induction p with
  | nil => simp [mul, eval]
  | cons a ps ih =>
    simp only [mul, eval_add, eval_scale, eval, Int.zero_add, ih, Int.add_mul]
    grind

theorem eval_mono (x : Int) (n : Nat) : eval x (mono n) = x^n := by
  induction n with
  | zero => simp [eval]
  | succ n ih => simp [mono_succ, eval, ih, Int.pow_succ']

/-- The dyadic shifted Chebyshev recursion: C_1(X-A)=X-A,
    C_(2d)=C_d^2-2.  Lists are allowed trailing zeros, but these
    particular recursions have the exact monomial length. -/
def dyad (A : Int) : Nat -> Poly
  | 0 => [-A, 1]
  | j+1 => add (mul (dyad A j) (dyad A j)) [-2]

theorem dyad_mod_two (A : Int) (h : A%2=0) (j : Nat) : red (dyad A j) = mono (2^j) := by
  induction j with
  | zero =>
    have hn : (-A)%2=0 := by omega
    simp [dyad, hn, mono]
  | succ j ih =>
    simp only [dyad]
    rw [red_add, red_mul, ih, mul_mono, red_mono]
    have he : red [-2] = [0] := by decide
    rw [he, add_single_zero_right]
    . rw [red_mono, Nat.pow_succ]; congr 1; omega
    . intro hh
      have hl := mono_length (2^j+2^j)
      simp [hh] at hl

/-- A product of dyadic blocks retains the exact monomial congruence. -/
def pack (A : Int) : List Nat -> Poly
  | [] => [1]
  | j::js => mul (dyad A j) (pack A js)

theorem pack_mod_two (A : Int) (h : A%2=0) (js : List Nat) :
    red (pack A js) = mono ((js.map (fun j => 2^j)).sum) := by
  induction js with
  | nil => rfl
  | cons j js ih =>
    simp only [pack, List.map_cons, List.sum_cons]
    rw [red_mul, dyad_mod_two A h, ih, mul_mono, red_mono]

/-- Multiplication of independently shifted blocks; no numerical sampling. -/
theorem product_monomial_mod_two (p q : Poly) (a b : Nat)
    (hp : red p = mono a) (hq : red q = mono b) : red (mul p q) = mono (a+b) := by
  rw [red_mul, hp, hq, mul_mono, red_mono]

theorem add_zero_right (xs : Poly) (n : Nat) (h : n <= xs.length) :
    add xs (List.replicate n 0) = xs := by
  induction n generalizing xs with
  | zero => simp
  | succ n ih =>
    cases xs with
    | nil => simp at h
    | cons a xs =>
      simp only [List.replicate_succ, add, Int.add_zero, List.cons.injEq, true_and]
      apply ih
      simpa using h

/-- Lower-degree even correction preserves the full monomial congruence. -/
theorem even_correction (p q corr : Poly) (a b k : Nat)
    (hp : red p = mono a) (hq : red q = mono b)
    (hc : red corr = List.replicate k 0) (hk : k <= a+b+1) :
    red (add (mul p q) corr) = mono (a+b) := by
  rw [red_add, product_monomial_mod_two p q a b hp hq, hc, add_zero_right, red_mono]
  simpa using hk

/-- Constant coefficient of the correction, as a cleared integer identity.
    This is exactly the divisibility test for Eisenstein at 2 in the
    pen-and-paper construction (the Eisenstein theorem itself is cited). -/
theorem eisenstein_constant (p q t s : Int)
    (hp : p%2=0) (hq : q%2=0) (ht : t%2=1) (hs : s%4=2) :
    (p*q+t*s)%4=2 := by
  obtain ⟨a,ha⟩ : exists a : Int, p=2*a := ⟨p/2, by omega⟩
  obtain ⟨b,hb⟩ : exists b : Int, q=2*b := ⟨q/2, by omega⟩
  obtain ⟨c,hc⟩ : exists c : Int, t=2*c+1 := ⟨t/2, by omega⟩
  obtain ⟨d,hd⟩ : exists d : Int, s=4*d+2 := ⟨s/4, by omega⟩
  rw [ha,hb,hc,hd]
  have he : (2*a)*(2*b)+(2*c+1)*(4*d+2) = 4*(a*b+2*c*d+c+d)+2 := by grind
  rw [he]
  omega

end ProfileIrred95
#print axioms ProfileIrred95.red_add
#print axioms ProfileIrred95.red_scale
#print axioms ProfileIrred95.red_mul
#print axioms ProfileIrred95.mul_mono
#print axioms ProfileIrred95.dyad_mod_two
#print axioms ProfileIrred95.pack_mod_two
#print axioms ProfileIrred95.product_monomial_mod_two
#print axioms ProfileIrred95.eisenstein_constant
#print axioms ProfileIrred95.eval_add
#print axioms ProfileIrred95.eval_scale
#print axioms ProfileIrred95.eval_mul
#print axioms ProfileIrred95.eval_mono
#print axioms ProfileIrred95.even_correction
