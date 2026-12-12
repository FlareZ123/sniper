import Std

namespace Gate25

abbrev Law (A : Type) := List (Rat × A)

def expect {A : Type} : Law A → (A → Rat) → Rat
  | [], _ => 0
  | (w, a) :: l, f => w * f a + expect l f

def bind {A B : Type} (l : Law A) (f : A → Law B) : Law B :=
  l.flatMap (fun (w,a) => (f a).map (fun (v,b) => (w*v,b)))

def point {A : Type} (a : A) : Law A := [(1,a)]

theorem expect_append {A : Type} (l m : Law A) (f : A → Rat) :
    expect (l ++ m) f = expect l f + expect m f := by
  induction l with
  | nil => simp [expect] <;> grind
  | cons a l ih =>
    rcases a with ⟨w,x⟩
    simp [expect,ih]
    grind

theorem expect_scale {A : Type} (l : Law A) (f : A → Rat) (w : Rat) :
    expect (l.map (fun (v,b) => (w*v,b))) f = w * expect l f := by
  induction l with
  | nil => simp [expect] <;> grind
  | cons a l ih =>
    rcases a with ⟨v,x⟩
    simp [expect,ih]
    grind

theorem expect_bind {A B : Type} (l : Law A) (f : A → Law B) (g : B → Rat) :
    expect (bind l f) g = expect l (fun a => expect (f a) g) := by
  induction l with
  | nil => simp [bind,expect]
  | cons a l ih =>
    rcases a with ⟨w,x⟩
    simp [bind,List.flatMap_cons,expect_append,expect_scale,expect] at ih ⊢
    rw [ih]

theorem expect_add {A : Type} (l : Law A) (f g : A → Rat) :
    expect l (fun a => f a + g a) = expect l f + expect l g := by
  induction l with
  | nil => simp [expect] <;> grind
  | cons a l ih =>
    rcases a with ⟨w,x⟩
    simp [expect,ih]
    grind

theorem expect_sub {A : Type} (l : Law A) (f g : A → Rat) :
    expect l (fun a => f a - g a) = expect l f - expect l g := by
  induction l with
  | nil => simp [expect] <;> grind
  | cons a l ih =>
    rcases a with ⟨w,x⟩
    simp [expect,ih]
    grind

theorem expect_const {A : Type} (l : Law A) (c : Rat) :
    expect l (fun _ => c) = c * expect l (fun _ => 1) := by
  induction l with
  | nil => simp [expect] <;> grind
  | cons a l ih =>
    rcases a with ⟨w,x⟩
    simp [expect,ih]
    grind

theorem expect_mul {A : Type} (l : Law A) (f : A → Rat) (c : Rat) :
    expect l (fun a => c*f a) = c * expect l f := by
  induction l with
  | nil => simp [expect] <;> grind
  | cons a l ih =>
    rcases a with ⟨w,x⟩
    simp [expect,ih]
    grind

theorem expect_point {A : Type} (a : A) (f : A → Rat) : expect (point a) f = f a := by
  simp [point,expect] <;> grind

abbrev P := Rat × Rat

def andGate (a b : P) : P := (a.1*b.1,a.2*b.2)
def orGate (a b : P) : P := (a.1+b.1-a.1*b.1,a.2+b.2-a.2*b.2)
def pairGate (a b : P) : Law P := [(1/2,andGate a b),(1/2,orGate a b)]
def grow (l : Law P) : Law P := bind l (fun a => bind l (pairGate a))
def treeLaw : Nat → Rat → Rat → Law P
  | 0,p,q => point (p,q)
  | n+1,p,q => grow (treeLaw n p q)

def mass (l : Law P) : Rat := expect l (fun _ => 1)
def mx (l : Law P) : Rat := expect l Prod.fst
def my (l : Law P) : Rat := expect l Prod.snd
def mxy (l : Law P) : Rat := expect l (fun a => a.1*a.2)
def err (l : Law P) : Rat := expect l (fun a => a.1*(1-a.2))

theorem expect_const_mass (l : Law P) (h : mass l = 1) (c : Rat) :
    expect l (fun _ => c) = c := by
  rw [expect_const]
  change c * mass l = c
  rw [h]
  grind

theorem err_def (l : Law P) : err l = mx l - mxy l := by
  unfold err mx mxy
  rw [← expect_sub]
  congr 1
  funext a
  grind

theorem grow_mass (l : Law P) (h : mass l = 1) : mass (grow l) = 1 := by
  unfold mass grow
  rw [expect_bind]
  have he (a : P) : expect l (fun b => expect (pairGate a b) (fun _ => 1)) = 1 := by
    have H (b : P) : expect (pairGate a b) (fun _ => 1) = 1 := by
      simp [pairGate,expect]
      grind
    simp only [H]
    exact h
  simp only [expect_bind,he]
  exact h

theorem grow_mx (l : Law P) (h : mass l = 1) : mx (grow l) = mx l := by
  unfold mx grow
  simp only [expect_bind]
  have H (a b : P) : expect (pairGate a b) Prod.fst = (1/2)*a.1+(1/2)*b.1 := by
    simp [pairGate,expect,andGate,orGate]
    grind
  simp only [H,expect_add,expect_const_mass l h,expect_mul]
  change 1/2*mx l + 1/2*mx l = mx l
  grind

theorem grow_my (l : Law P) (h : mass l = 1) : my (grow l) = my l := by
  unfold my grow
  simp only [expect_bind]
  have H (a b : P) : expect (pairGate a b) Prod.snd = (1/2)*a.2+(1/2)*b.2 := by
    simp [pairGate,expect,andGate,orGate]
    grind
  simp only [H,expect_add,expect_const_mass l h,expect_mul]
  change 1/2*my l + 1/2*my l = my l
  grind

-- The exact one-step cross moment over all pairs of independently sampled subtrees.
theorem gate_cross (a b : P) :
    expect (pairGate a b) (fun c => c.1*c.2) =
      (a.1*a.2)/2 + (b.1*b.2)/2 +
      (a.1*b.2)/2 + (a.2*b.1)/2 -
      (a.1*a.2*b.2)/2 - (a.1*a.2*b.1)/2 -
      (a.1*b.1*b.2)/2 - (a.2*b.1*b.2)/2 +
      a.1*a.2*b.1*b.2 := by
  simp [pairGate,expect,andGate,orGate]
  grind

theorem grow_mxy (l : Law P) (h : mass l = 1) :
    mxy (grow l) = mxy l + (mx l - mxy l)*(my l - mxy l) := by
  unfold mxy grow
  simp only [expect_bind,gate_cross]
  have H (a b : P) :
    (a.1*a.2)/2 + (b.1*b.2)/2 + (a.1*b.2)/2 + (a.2*b.1)/2 -
      (a.1*a.2*b.2)/2 - (a.1*a.2*b.1)/2 - (a.1*b.1*b.2)/2 - (a.2*b.1*b.2)/2 + a.1*a.2*b.1*b.2 =
    (a.1*a.2)/2 + (1/2)*(b.1*b.2) + (a.1/2)*b.2 + (a.2/2)*b.1 -
      (a.1*a.2/2)*b.2 - (a.1*a.2/2)*b.1 - (a.1/2)*(b.1*b.2) -
      (a.2/2)*(b.1*b.2) + (a.1*a.2)*(b.1*b.2) := by grind
  have inner (a : P) : expect l (fun b =>
    (a.1*a.2)/2 + (b.1*b.2)/2 + (a.1*b.2)/2 + (a.2*b.1)/2 -
      (a.1*a.2*b.2)/2 - (a.1*a.2*b.1)/2 - (a.1*b.1*b.2)/2 - (a.2*b.1*b.2)/2 + a.1*a.2*b.1*b.2) =
    (a.1*a.2)/2 + 1/2*mxy l + (a.1/2)*my l + (a.2/2)*mx l - (a.1*a.2/2)*my l - (a.1*a.2/2)*mx l - (a.1/2)*mxy l - (a.2/2)*mxy l + (a.1*a.2)*mxy l := by
    simp only [H,expect_add,expect_sub,expect_const_mass l h,expect_mul]
    rfl
  simp only [inner]
  have J (a : P) : (a.1*a.2)/2 + 1/2*mxy l + (a.1/2)*my l + (a.2/2)*mx l - (a.1*a.2/2)*my l - (a.1*a.2/2)*mx l - (a.1/2)*mxy l - (a.2/2)*mxy l + (a.1*a.2)*mxy l =
    (1/2)*(a.1*a.2) + 1/2*mxy l + (my l/2)*a.1 + (mx l/2)*a.2 - (my l/2)*(a.1*a.2) - (mx l/2)*(a.1*a.2) - (mxy l/2)*a.1 - (mxy l/2)*a.2 + (mxy l)*(a.1*a.2) := by grind
  simp only [J,expect_add,expect_sub,expect_const_mass l h,expect_mul]
  change 1/2*mxy l + 1/2*mxy l + (my l/2)*mx l + (mx l/2)*my l - (my l/2)*mxy l - (mx l/2)*mxy l - (mxy l/2)*mx l - (mxy l/2)*my l + (mxy l)*mxy l = mxy l + (mx l-mxy l)*(my l-mxy l)
  grind

theorem tree_marginals (n : Nat) (p q : Rat) :
    mass (treeLaw n p q) = 1 ∧ mx (treeLaw n p q) = p ∧ my (treeLaw n p q) = q := by
  induction n with
  | zero => simp [treeLaw,mass,mx,my,expect_point]
  | succ n ih =>
    rcases ih with ⟨h,hp,hq⟩
    simp [treeLaw,grow_mass _ h,grow_mx _ h,grow_my _ h,hp,hq]

theorem tree_cross_step (n : Nat) (p q : Rat) :
    err (treeLaw (n+1) p q) = err (treeLaw n p q) * (1-(q-p)-err (treeLaw n p q)) := by
  rcases tree_marginals n p q with ⟨h,hp,hq⟩
  simp only [treeLaw,err_def,grow_mx _ h,grow_mxy _ h,hp,hq]
  grind

theorem tree_cross_base (p q : Rat) : err (treeLaw 0 p q) = p*(1-q) := by
  simp [treeLaw,err,expect_point]

def logistic (δ e : Rat) : Nat → Rat
  | 0 => e
  | n+1 => let x := logistic δ e n; x*(1-δ-x)

theorem exact_cross (n : Nat) (p q : Rat) :
    err (treeLaw n p q) = logistic (q-p) (p*(1-q)) n := by
  induction n with
  | zero => simp [logistic,tree_cross_base]
  | succ n ih => rw [tree_cross_step,logistic,ih]

-- Scalar inequalities used in the real asymptotic proof, kernel-checked over Q.
theorem logistic_range (δ e : Rat) (n : Nat) (hd : 0 ≤ δ) (he : 0 < e)
    (hb : e < 1-δ) : 0 < logistic δ e n ∧ logistic δ e n < 1-δ := by
  induction n with
  | zero => exact ⟨he,hb⟩
  | succ n ih =>
    rcases ih with ⟨hp,hl⟩
    rw [logistic]
    constructor
    · apply Rat.mul_pos hp
      grind
    · have hfac : 1-δ-logistic δ e n ≤ 1 := by grind
      have hm := Rat.mul_le_mul_of_nonneg_left hfac (Rat.le_of_lt hp)
      grind

theorem logistic_shift_bound (δ e : Rat) (m n : Nat) (hd : 0 ≤ δ) (he : 0 < e)
    (hb : e < 1-δ) : logistic δ e (m+n) ≤ logistic δ e m * (1-δ)^n := by
  induction n with
  | zero => simp [Rat.pow_zero] <;> grind
  | succ n ih =>
    have hp := (logistic_range δ e (m+n) hd he hb).1
    have ha : 0 ≤ 1-δ := by grind
    have hstep : logistic δ e (m+n) * (1-δ-logistic δ e (m+n)) ≤ logistic δ e (m+n) * (1-δ) := by
      apply Rat.mul_le_mul_of_nonneg_left _ (Rat.le_of_lt hp)
      grind
    have hi := Rat.mul_le_mul_of_nonneg_right ih ha
    rw [Nat.add_succ,logistic,Rat.pow_succ]
    grind

theorem reciprocal_step (a x : Rat) (hx : 0 < x) (ha : x < a) :
    1/(x*(a-x)) = (1/a)*(1/x) + 1/(a*(a-x)) := by grind

theorem reciprocal_remainder (a x : Rat) (_hx : 0 < x) (ha : x < a) :
    1/(a*(a-x)) - 1/(a*a) = x/(a*a*(a-x)) := by grind

theorem reciprocal_increment (δ x : Rat) (hd : 0 ≤ δ) (hx : 0 < x) (hb : x < 1-δ) :
    1/x + 1 ≤ 1/(x*(1-δ-x)) := by
  have hy : 0 < 1-δ-x := by grind
  have hz : 0 < x*(1-δ-x) := Rat.mul_pos hx hy
  have hcancel : (1/(x*(1-δ-x))) * (x*(1-δ-x)) = 1 := Rat.div_mul_cancel (by grind)
  have hcancel2 : (1/x)*x = 1 := Rat.div_mul_cancel (by grind)
  have hpolyEq : (1/x+1)*(x*(1-δ-x)) = 1 - δ*(1+x)-x*x := by
    calc
      _ = ((1/x)*x+x)*(1-δ-x) := by grind
      _ = _ := by rw [hcancel2]; grind
  have hpoly : (1/x+1)*(x*(1-δ-x)) ≤ 1 := by
    rw [hpolyEq]
    have hnon := Rat.mul_nonneg hd (by grind : 0 ≤ 1+x)
    have hsq := Rat.mul_nonneg (Rat.le_of_lt hx) (Rat.le_of_lt hx)
    grind
  by_cases hn : 1/x + 1 ≤ 1/(x*(1-δ-x))
  · exact hn
  · have hlt : 1/(x*(1-δ-x)) < 1/x+1 := by grind
    have hm := Rat.mul_lt_mul_of_pos_right hlt hz
    rw [hcancel] at hm
    grind

theorem reciprocal_linear (δ e : Rat) (n : Nat) (hd : 0 ≤ δ) (he : 0 < e)
    (hb : e < 1-δ) : 1/e + (n : Rat) ≤ 1/logistic δ e n := by
  induction n with
  | zero => simp [logistic] <;> grind
  | succ n ih =>
    rcases logistic_range δ e n hd he hb with ⟨hp,hl⟩
    have h := reciprocal_increment δ (logistic δ e n) hd hp hl
    rw [logistic]
    grind

-- The four-cell derivative identity for arbitrary monotone Boolean gates:
-- changing (01),(10) positively and (00),(11) negatively.
theorem pair_pivotal_difference (x0 x1 y0 y1 : Rat) :
    x0*(1-y1)+x1*(1-y0)-x0*(1-y0)-x1*(1-y1) = (x1-x0)*(y1-y0) := by grind

#print axioms expect_bind
#print axioms grow_mxy
#print axioms tree_marginals
#print axioms exact_cross
#print axioms logistic_range
#print axioms logistic_shift_bound
#print axioms reciprocal_step
#print axioms reciprocal_remainder
#print axioms reciprocal_increment
#print axioms reciprocal_linear
#print axioms pair_pivotal_difference

end Gate25
