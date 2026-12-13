import Std
namespace Ferroni84

abbrev Poly := Nat → Rat
def zeroP : Poly := fun _ => 0
def oneP : Poly := fun i => if i = 0 then 1 else 0
def add (f g : Poly) : Poly := fun i => f i + g i
def scale (a : Rat) (f : Poly) : Poly := fun i => a * f i
def sh (f : Poly) : Poly := fun i => f (i+1)
def X (f : Poly) : Poly
  | 0 => 0
  | i+1 => f i
def der (f : Poly) : Poly := fun i => ((i : Rat)+1)*f (i+1)
def conv (f g : Poly) : Nat → Rat
  | 0 => f 0 * g 0
  | n+1 => f 0 * g (n+1) + conv (sh f) g n

@[simp] theorem sh_add (f g : Poly) : sh (add f g) = add (sh f) (sh g) := rfl
@[simp] theorem sh_scale (c : Rat) (f : Poly) : sh (scale c f) = scale c (sh f) := rfl
@[simp] theorem sh_X (f : Poly) : sh (X f) = f := rfl
@[simp] theorem sh_zero : sh zeroP = zeroP := rfl
@[simp] theorem sh_one : sh oneP = zeroP := by funext i; simp [sh,oneP,zeroP]
@[simp] theorem conv_zeroL (g : Poly) (n : Nat) : conv zeroP g n = 0 := by
  induction n with
  | zero => simp [conv,zeroP]
  | succ n ih => simp [conv,zeroP,ih]; grind
@[simp] theorem conv_zeroR (f : Poly) (n : Nat) : conv f zeroP n = 0 := by
  induction n generalizing f with
  | zero => simp [conv,zeroP]
  | succ n ih => simp [conv,zeroP,ih]; grind
theorem conv_addL (f g h : Poly) (n : Nat) :
    conv (add f g) h n = conv f h n + conv g h n := by
  induction n generalizing f g with
  | zero => simp [conv,add]; grind
  | succ n ih =>
    simp only [conv,add,sh_add,ih]
    grind
theorem conv_addR (f g h : Poly) (n : Nat) :
    conv f (add g h) n = conv f g n + conv f h n := by
  induction n generalizing f with
  | zero => simp [conv,add]; grind
  | succ n ih =>
    simp only [conv,add,ih]
    grind
theorem conv_scaleL (a : Rat) (f g : Poly) (n : Nat) :
    conv (scale a f) g n = a * conv f g n := by
  induction n generalizing f with
  | zero => simp [conv,scale]; grind
  | succ n ih =>
    simp only [conv,scale,sh_scale,ih]
    grind
theorem conv_scaleR (a : Rat) (f g : Poly) (n : Nat) :
    conv f (scale a g) n = a * conv f g n := by
  induction n generalizing f with
  | zero => simp [conv,scale]; grind
  | succ n ih =>
    simp only [conv,scale,ih]
    grind
theorem conv_oneL (g : Poly) (n : Nat) : conv oneP g n = g n := by
  cases n with
  | zero => simp [conv,oneP]
  | succ n => simp [conv,oneP]; grind
theorem conv_oneR (f : Poly) (n : Nat) : conv f oneP n = f n := by
  induction n generalizing f with
  | zero => simp [conv,oneP]
  | succ n ih => simp [conv,oneP,ih,sh]; grind
theorem conv_XL (f g : Poly) (n : Nat) : conv (X f) g n = X (conv f g) n := by
  cases n <;> simp [conv,X] <;> grind
theorem conv_XR (f g : Poly) (n : Nat) : conv f (X g) n = X (conv f g) n := by
  induction n generalizing f with
  | zero => simp [conv,X]
  | succ n ih =>
    cases n with
    | zero => simp [conv,X]; grind
    | succ n =>
      change f 0 * g (n+1) + conv (sh f) (X g) (n+1) = conv f g (n+1)
      rw [ih (sh f)]
      rfl
theorem der_add (f g : Poly) : der (add f g) = add (der f) (der g) := by
  funext i; simp [der,add]; grind
theorem der_scale (a : Rat) (f : Poly) : der (scale a f) = scale a (der f) := by
  funext i; simp [der,scale]; grind
theorem sh_der (f : Poly) : sh (der f) = add (der (sh f)) (sh (sh f)) := by
  funext i; simp [sh,der,add,Rat.natCast_add]; grind
theorem der_conv (f g : Poly) (n : Nat) :
    der (conv f g) n = conv (der f) g n + conv f (der g) n := by
  induction n generalizing f with
  | zero => simp [der,conv,sh]; grind
  | succ n ih =>
    have hh := ih (sh f)
    simp only [der] at hh
    simp only [der,conv,sh_der,conv_addL,Rat.natCast_add]
    -- expanding only the necessary coefficient of the convolution
    simp only [conv,sh] at hh ⊢
    clear ih
    grind

def D (t b : Rat) (f : Poly) : Poly :=
  add (add (X (X (der f))) (X (der f))) (add (scale t (der f)) (scale b (X f)))
theorem X_add (f g : Poly) : X (add f g) = add (X f) (X g) := by
  funext n; cases n <;> simp [X,add] <;> grind
theorem X_scale (a : Rat) (f : Poly) : X (scale a f) = scale a (X f) := by
  funext n; cases n <;> simp [X,scale]
theorem D_add (t b : Rat) (f g : Poly) : D t b (add f g) = add (D t b f) (D t b g) := by
  simp only [D,der_add,X_add]
  funext n
  simp only [add,scale]
  grind
theorem D_scale (t b a : Rat) (f : Poly) : D t b (scale a f) = scale a (D t b f) := by
  simp only [D,der_scale,X_scale]
  funext n
  simp only [add,scale]
  grind

theorem conv_product (t b c : Rat) (f g : Poly) :
    D t (b+c) (conv f g) = add (conv (D t b f) g) (conv f (D t c g)) := by
  have hd : der (conv f g) = add (conv (der f) g) (conv f (der g)) := by
    funext n; exact der_conv f g n
  simp only [D,hd,X_add]
  funext n
  simp only [add,scale,conv_addL,conv_addR,conv_scaleL,conv_scaleR,conv_XL,conv_XR]
  cases n with
  | zero => simp only [X]; grind
  | succ n =>
    cases n with
    | zero => simp only [X,conv_XL,conv_XR]; grind
    | succ n => simp only [X,conv_XL,conv_XR]; grind

def iterD (t b : Rat) (f : Poly) : Nat → Poly
  | 0 => f
  | n+1 => iterD t (b+1) (D t b f) n
theorem iter_add (t b : Rat) (f g : Poly) (n : Nat) :
    iterD t b (add f g) n = add (iterD t b f n) (iterD t b g n) := by
  induction n generalizing b f g with
  | zero => rfl
  | succ n ih => simp only [iterD,D_add,ih]
theorem iter_scale (t b a : Rat) (f : Poly) (n : Nat) :
    iterD t b (scale a f) n = scale a (iterD t b f n) := by
  induction n generalizing b f with
  | zero => rfl
  | succ n ih => simp only [iterD,D_scale,ih]
theorem iter_last (t b : Rat) (f : Poly) (n : Nat) :
    iterD t b f (n+1) = D t (b+(n : Rat)) (iterD t b f n) := by
  induction n generalizing b f with
  | zero => simp [iterD]; congr 1; grind
  | succ n ih =>
    change iterD t (b+1) (D t b f) (n+1) = D t (b+((n+1 : Nat):Rat)) (iterD t (b+1) (D t b f) n)
    rw [ih]
    congr 1
    simp [Rat.natCast_add]; grind
def J (t b : Rat) (f : Poly) : Poly := fun n => iterD t b f n 0
theorem J_add (t b : Rat) (f g : Poly) (n : Nat) :
    J t b (add f g) n = J t b f n + J t b g n := by simp [J,iter_add,add]
theorem J_scale (t b a : Rat) (f : Poly) (n : Nat) :
    J t b (scale a f) n = a * J t b f n := by simp [J,iter_scale,scale]
theorem J_shift (t b : Rat) (f : Poly) :
    sh (J t b f) = J t (b+1) (D t b f) := rfl
-- Derivative-coefficient convolution, i.e. the binomial convolution.
def bc (f g : Poly) : Nat → Rat
  | 0 => f 0 * g 0
  | n+1 => bc (sh f) g n + bc f (sh g) n
theorem jet_product (t b c : Rat) (f g : Poly) (n : Nat) :
    J t (b+c) (conv f g) n = bc (J t b f) (J t c g) n := by
  induction n generalizing b c f g with
  | zero => rfl
  | succ n ih =>
    change J t (b+c+1) (D t (b+c) (conv f g)) n =
      bc (J t (b+1) (D t b f)) (J t c g) n + bc (J t b f) (J t (c+1) (D t c g)) n
    rw [conv_product,J_add]
    have h1 : b+c+1 = (b+1)+c := by grind
    have h2 : b+c+1 = b+(c+1) := by grind
    rw [show J t (b+c+1) (conv (D t b f) g) n = _ from h1 ▸ ih (b+1) c (D t b f) g]
    rw [show J t (b+c+1) (conv f (D t c g)) n = _ from h2 ▸ ih b (c+1) f (D t c g)]

def Z : Poly := X oneP
def qP (t : Rat) : Poly := add (add (X Z) Z) (scale t oneP)
theorem D_one (t b : Rat) : D t b oneP = scale b Z := by
  funext n
  cases n with
  | zero => simp [D,add,scale,X,der,oneP,Z]; grind
  | succ n =>
    cases n with
    | zero => simp [D,add,scale,X,der,oneP,Z]; grind
    | succ n => simp [D,add,scale,X,der,oneP,Z]; grind
theorem D_Z (t b : Rat) : D t b Z = add (add (scale (1+b) (X Z)) Z) (scale t oneP) := by
  funext n
  cases n with
  | zero => simp [D,add,scale,X,der,oneP,Z]; grind
  | succ n =>
    cases n with
    | zero => simp [D,add,scale,X,der,oneP,Z]; grind
    | succ n =>
      cases n with
      | zero => simp [D,add,scale,X,der,oneP,Z]; grind
      | succ n => simp [D,add,scale,X,der,oneP,Z]; grind
theorem D_y (t : Rat) : D t (-1) (add oneP Z) = scale t oneP := by
  rw [D_add,D_one,D_Z]
  funext n; simp only [add,scale]; grind

def U (t : Rat) : Poly := J t (-1) oneP
def Y (t : Rat) : Poly := J t (-1) (add oneP Z)
theorem U_zero (t : Rat) : U t 0 = 1 := rfl
theorem U_one (t : Rat) : U t 1 = 0 := by
  change D t (-1) oneP 0 = 0
  rw [D_one]; simp [scale,Z,X]
theorem Y_zero (t : Rat) : Y t 0 = 1 := by simp [Y,J,iterD,add,oneP,Z,X]; grind
theorem Y_one (t : Rat) : Y t 1 = t := by
  change D t (-1) (add oneP Z) 0 = t
  rw [D_y]; simp [scale,oneP]
theorem iter_zero (t b : Rat) (n : Nat) : iterD t b zeroP n = zeroP := by
  have dz (c : Rat) : D t c zeroP = zeroP := by
    funext j
    cases j with
    | zero => simp [D,add,scale,X,der,zeroP]; grind
    | succ j =>
      cases j <;> simp [D,add,scale,X,der,zeroP] <;> grind
  induction n generalizing b with
  | zero => rfl
  | succ n ih => simp only [iterD,dz,ih]
theorem Y_high (t : Rat) (n : Nat) : Y t (n+2) = 0 := by
  change iterD t ((-1 : Rat)+1) (D t (-1) (add oneP Z)) (n+1) 0 = 0
  rw [D_y,iter_scale]
  have h : (-1 : Rat)+1 = 0 := by grind
  rw [h]
  change scale t (iterD t (0+1) (D t 0 oneP) n) 0 = 0
  rw [D_one]
  have hz : scale 0 Z = zeroP := by funext i; simp [scale,zeroP]
  rw [hz,iter_zero]
  simp [scale,zeroP]
theorem U_identity (t : Rat) (n : Nat) :
    bc (U t) (sh (U t)) n = U t n - Y t n := by
  unfold U Y
  rw [J_shift,D_one]
  have h : (-1 : Rat)+1 = 0 := by grind
  rw [h]
  rw [← jet_product t (-1) 0 oneP (scale (-1) Z)]
  have he : (-1 : Rat)+0 = -1 := by grind
  rw [he]
  have hc : conv oneP (scale (-1) Z) = scale (-1) Z := by
    funext i; exact conv_oneL _ _
  rw [hc,J_scale,J_add]
  grind


theorem conv_q (t : Rat) (f : Poly) :
    conv (qP t) f = add (add (X (X f)) (X f)) (scale t f) := by
  unfold qP Z
  funext n
  simp only [conv_addL,conv_scaleL,conv_XL,conv_oneL,add,scale]
  have h : conv oneP f = f := by funext i; exact conv_oneL _ _
  have hZ : conv (X oneP) f = X f := by funext i; rw [conv_XL,h]
  rw [h,hZ]
theorem D_q (t b : Rat) (f : Poly) :
    D t b (conv (qP t) f) =
      conv (qP t) (add (D t (b+2) f) f) := by
  simp only [conv_q,D]
  funext n
  cases n with
  | zero => simp [X,der,add,scale]; grind
  | succ n =>
    cases n with
    | zero => simp [X,der,add,scale]; grind
    | succ n =>
      cases n with
      | zero => simp [X,der,add,scale]; grind
      | succ n =>
        cases n <;> simp [X,der,add,scale,Rat.natCast_add] <;> grind

def P (t : Rat) : Nat → Poly
  | 0 => oneP
  | k+1 => add (D t ((k : Rat)+3) (P t k)) (P t k)
theorem U_second_poly (t : Rat) : iterD t (-1) oneP 2 = scale (-1) (qP t) := by
  change D t ((-1 : Rat)+1) (D t (-1) oneP) = _
  rw [D_one,D_scale]
  have h : (-1 : Rat)+1=0 := by grind
  rw [h,D_Z]
  unfold qP
  congr 1
  funext i
  simp [add,scale]; grind

theorem U_high_poly (t : Rat) (n : Nat) :
    iterD t (-1) oneP (n+2) = scale (-1) (conv (qP t) (P t n)) := by
  induction n with
  | zero =>
    rw [U_second_poly]
    have h : conv (qP t) oneP = qP t := by funext i; exact conv_oneR _ _
    rw [P,h]
  | succ n ih =>
    change iterD t (-1) oneP ((n+2)+1) = _
    rw [iter_last,ih,D_scale,D_q]
    congr 2
    have h : (-1 : Rat)+((n+2 : Nat):Rat)+2 = (n:Rat)+3 := by
      simp [Rat.natCast_add]; grind
    rw [h,P]
theorem U_high (t : Rat) (n : Nat) : U t (n+2) = -t * P t n 0 := by
  change iterD t (-1) oneP (n+2) 0 = _
  rw [U_high_poly]
  simp [scale,conv,qP,add,X,Z,oneP]; grind

theorem bc_addL (f g h : Poly) (n : Nat) :
    bc (add f g) h n = bc f h n + bc g h n := by
  induction n generalizing f g h with
  | zero => simp [bc,add]; grind
  | succ n ih => simp only [bc,sh_add,ih]; grind
theorem bc_addR (f g h : Poly) (n : Nat) :
    bc f (add g h) n = bc f g n + bc f h n := by
  induction n generalizing f g h with
  | zero => simp [bc,add]; grind
  | succ n ih => simp only [bc,sh_add,ih]; grind
theorem bc_scaleL (a : Rat) (f g : Poly) (n : Nat) :
    bc (scale a f) g n = a * bc f g n := by
  induction n generalizing f g with
  | zero => simp [bc,scale]; grind
  | succ n ih => simp only [bc,sh_scale,ih]; grind
theorem bc_scaleR (a : Rat) (f g : Poly) (n : Nat) :
    bc f (scale a g) n = a * bc f g n := by
  induction n generalizing f g with
  | zero => simp [bc,scale]; grind
  | succ n ih => simp only [bc,sh_scale,ih]; grind
theorem bc_zeroL (g : Poly) (n : Nat) : bc zeroP g n = 0 := by
  induction n generalizing g with
  | zero => simp [bc,zeroP]
  | succ n ih => simp [bc,ih]; grind
theorem bc_oneL (g : Poly) (n : Nat) : bc oneP g n = g n := by
  induction n generalizing g with
  | zero => simp [bc,oneP]
  | succ n ih => simp [bc,bc_zeroL,ih,sh]; grind
theorem bc_symm (f g : Poly) (n : Nat) : bc f g n = bc g f n := by
  induction n generalizing f g with
  | zero => simp [bc]; grind
  | succ n ih =>
    simp only [bc]
    rw [ih (sh f) g,ih f (sh g)]
    grind

def F (t : Rat) : Poly
  | 0 => 0
  | 1 => 0
  | n+2 => P t n 0
theorem U_as_F (t : Rat) : U t = add oneP (scale (-t) (F t)) := by
  funext n
  cases n with
  | zero => simp [U_zero,oneP,add,scale,F]; grind
  | succ n =>
    cases n with
    | zero => simp [U_one,oneP,add,scale,F]; grind
    | succ n =>
      rw [U_high]
      simp [F,oneP,add,scale]; grind
theorem Y_as_line (t : Rat) : Y t = add oneP (scale t Z) := by
  funext n
  cases n with
  | zero => simp [Y_zero,oneP,Z,X,add,scale]; grind
  | succ n =>
    cases n with
    | zero => simp [Y_one,oneP,Z,X,add,scale]; grind
    | succ n =>
      rw [Y_high]
      simp [Z,X,oneP,add,scale]; grind
theorem sh_U (t : Rat) : sh (U t) = scale (-t) (sh (F t)) := by
  rw [U_as_F,sh_add,sh_one,sh_scale]
  funext i; simp [zeroP,add]; grind
theorem source_ode (t : Rat) (ht : t ≠ 0) (n : Nat) :
    F t (n+1) = Z n + F t n + t * bc (F t) (sh (F t)) n := by
  have h := U_identity t n
  rw [sh_U,U_as_F,Y_as_line,bc_addL,bc_scaleL,bc_scaleR,bc_scaleR,bc_oneL] at h
  simp only [scale,add,sh] at h
  grind

theorem conv_tail (f g : Poly) (n : Nat) :
    conv f g (n+1) = conv f (sh g) n + f (n+1) * g 0 := by
  induction n generalizing f with
  | zero => simp [conv,sh]
  | succ n ih =>
    change f 0 * g (n+2) + conv (sh f) g (n+1) =
      f 0 * g (n+2) + conv (sh f) (sh g) n + f (n+2) * g 0
    rw [ih (sh f)]
    simp [sh]; grind
-- Pascal binomial coefficients (rational embedding of the integers).
def choose : Nat → Nat → Rat
  | 0,j => if j = 0 then 1 else 0
  | _n+1,0 => 1
  | n+1,j+1 => choose n j + choose n (j+1)
theorem choose_zero (n : Nat) : choose n 0 = 1 := by cases n <;> rfl
theorem choose_out (n j : Nat) (h : n < j) : choose n j = 0 := by
  induction n generalizing j with
  | zero => simp [choose]; omega
  | succ n ih =>
    cases j with
    | zero => omega
    | succ j =>
      simp only [choose]
      rw [ih j (by omega),ih (j+1) (by omega)]
      grind
def mulP (f g : Poly) : Poly := fun n => f n * g n
theorem choose_row (n : Nat) :
    choose (n+1) = add (choose n) (X (choose n)) := by
  funext j
  cases j with
  | zero => simp [choose_zero,add,X]; grind
  | succ j => simp [choose,add,X]; grind
theorem mulP_addL (f g h : Poly) : mulP (add f g) h = add (mulP f h) (mulP g h) := by
  funext j; simp [mulP,add]; grind
theorem mulP_X (f g : Poly) : mulP (X f) g = X (mulP f (sh g)) := by
  funext j; cases j <;> simp [mulP,X,sh]
theorem literal_binomial (f g : Poly) (n : Nat) :
    bc f g n = conv (mulP (choose n) f) g n := by
  induction n generalizing f g with
  | zero => simp [bc,conv,mulP,choose]
  | succ n ih =>
    rw [choose_row,mulP_addL,conv_addL,mulP_X,conv_XL,conv_tail]
    simp only [bc,ih,X,mulP]
    rw [choose_out n (n+1) (by omega)]
    grind

theorem P_const_step (t : Rat) (n : Nat) :
    P t (n+1) 0 = t * P t n 1 + P t n 0 := by
  simp [P,D,add,scale,der,X]; grind
theorem P_zero_const (n : Nat) : P 0 n 0 = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [P_const_step,ih]; grind
theorem source_ode_all (t : Rat) (n : Nat) :
    F t (n+1) = Z n + F t n + t * bc (F t) (sh (F t)) n := by
  by_cases ht : t = 0
  · subst t
    cases n with
    | zero => simp [F,Z,X]; grind
    | succ n =>
      cases n with
      | zero => simp [F,Z,X,oneP,P]; grind
      | succ n =>
        simp [F,Z,X,oneP,P_zero_const]; grind
  · exact source_ode t ht n
theorem F_initial (t : Rat) : F t 0 = 0 ∧ F t 1 = 0 ∧ F t 2 = 1 := by
  exact ⟨rfl,rfl,rfl⟩
theorem literal_recurrence (t : Rat) (n : Nat) :
    F t (n+3) = F t (n+2) +
      (t/2) * conv (mulP (choose (n+3)) (F t)) (F t) (n+3) := by
  have h := source_ode_all t (n+2)
  have he : bc (F t) (F t) (n+3) = 2*bc (F t) (sh (F t)) (n+2) := by
    change bc (sh (F t)) (F t) (n+2) + bc (F t) (sh (F t)) (n+2) = _
    rw [bc_symm (sh (F t)) (F t)]
    grind
  rw [← literal_binomial,he]
  simp [Z,X,oneP] at h
  grind

theorem conv_congr (f f' g g' : Poly) (n : Nat)
    (hf : ∀ i, i ≤ n → f i = f' i)
    (hg : ∀ i, i ≤ n → g i = g' i) :
    conv f g n = conv f' g' n := by
  induction n generalizing f f' g g' with
  | zero => simp only [conv]; rw [hf 0 (by omega),hg 0 (by omega)]
  | succ n ih =>
    simp only [conv]
    rw [hf 0 (by omega),hg (n+1) (by omega)]
    rw [ih (sh f) (sh f') g g' (by intro i hi; exact hf (i+1) (by omega))
      (by intro i hi; exact hg i (by omega))]
theorem conv_inner (f g : Poly) (n : Nat) (hf : f 0 = 0) (hg : g 0 = 0) :
    conv f g (n+2) = conv (sh f) (sh g) n := by
  change f 0 * g (n+2) + conv (sh f) g (n+1) = _
  rw [conv_tail,hf,hg]
  grind

-- Uniqueness for the literal binomial recurrence: all values below n+3 suffice.
theorem source_unique (t : Rat) (A : Poly)
    (h0 : A 0 = 0) (h1 : A 1 = 0) (h2 : A 2 = 1)
    (hs : ∀ n, A (n+3) = A (n+2) + (t/2) *
      conv (mulP (choose (n+3)) A) A (n+3)) :
    A = F t := by
  funext m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    cases m with
    | zero => exact h0
    | succ m =>
      cases m with
      | zero => exact h1
      | succ m =>
        cases m with
        | zero => exact h2
        | succ m =>
          rw [hs m,literal_recurrence,ih (m+2) (by omega)]
          have ha : mulP (choose (m+3)) A 0 = 0 := by simp [mulP,h0]
          have hf : mulP (choose (m+3)) (F t) 0 = 0 := by simp [mulP,F]
          rw [conv_inner _ _ (m+1) ha h0,conv_inner _ _ (m+1) hf (by rfl)]
          have he : conv (sh (mulP (choose (m+3)) A)) (sh A) (m+1) =
              conv (sh (mulP (choose (m+3)) (F t))) (sh (F t)) (m+1) := by
            apply conv_congr
            · intro i hi; simp only [sh,mulP]; rw [ih (i+1) (by omega)]
            · intro i hi; exact ih (i+1) (by omega)
          rw [he]

-- General nonautonomous Euler-Sturm family.
def G (t : Rat) (lam gam : Nat → Rat) : Nat → Poly
  | 0 => oneP
  | k+1 => add (D t (lam k) (G t lam gam k)) (scale (gam k) (G t lam gam k))
theorem G_zero_coeff (t : Rat) (lam gam : Nat → Rat) (k : Nat) :
    G t lam gam (k+1) 0 = gam k * G t lam gam k 0 + t * G t lam gam k 1 := by
  simp [G,D,add,scale,X,der]; grind
theorem G_succ_coeff (t : Rat) (lam gam : Nat → Rat) (k i : Nat) :
    G t lam gam (k+1) (i+1) =
      ((i:Rat)+1+gam k) * G t lam gam k (i+1) +
      ((i:Rat)+lam k)*G t lam gam k i +
      t*((i:Rat)+2)*G t lam gam k (i+2) := by
  cases i with
  | zero => simp [G,D,add,scale,X,der]; grind
  | succ i => simp [G,D,add,scale,X,der,Rat.natCast_add]; grind
theorem G_original (t : Rat) (k : Nat) :
    G t (fun k => (k:Rat)+3) (fun _ => 1) k = P t k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [G,P,ih]
    funext i; simp [add,scale]

-- Coefficients in t, with each fixed power of z a separate sequence.
def C (lam gam : Nat → Rat) : Nat → Nat → Poly
  | 0,i => if i = 0 then oneP else zeroP
  | k+1,0 => add (scale (gam k) (C lam gam k 0))
                   (X (C lam gam k 1))
  | k+1,i+1 => add (add (scale ((i:Rat)+1+gam k) (C lam gam k (i+1)))
                      (scale ((i:Rat)+lam k) (C lam gam k i)))
                 (scale ((i:Rat)+2) (X (C lam gam k (i+2))))
theorem weighted_support (lam gam : Nat → Rat) (k i j : Nat) (h : k < i+2*j) :
    C lam gam k i j = 0 := by
  induction k generalizing i j with
  | zero =>
    cases i with
    | zero =>
      have hj : j ≠ 0 := by omega
      simp [C,oneP,hj]
    | succ i => simp [C,zeroP]
  | succ k ih =>
    cases i with
    | zero =>
      cases j with
      | zero => omega
      | succ j =>
        simp only [C,add,scale,X]
        rw [ih 0 (j+1) (by omega),ih 1 j (by omega)]
        grind
    | succ i =>
      cases j with
      | zero =>
        simp only [C,add,scale,X]
        rw [ih (i+1) 0 (by omega),ih i 0 (by omega)]
        grind
      | succ j =>
        simp only [C,add,scale,X]
        rw [ih (i+1) (j+1) (by omega),ih i (j+1) (by omega),ih (i+2) j (by omega)]
        grind

def ev (t : Rat) (f : Poly) : Nat → Rat
  | 0 => f 0
  | n+1 => ev t f n + f (n+1)*t^(n+1)
theorem ev_add (t : Rat) (f g : Poly) (n : Nat) :
    ev t (add f g) n = ev t f n + ev t g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [ev,add,ih]; grind
theorem ev_scale (t a : Rat) (f : Poly) (n : Nat) :
    ev t (scale a f) n = a*ev t f n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [ev,scale,ih]; grind
theorem ev_X (t : Rat) (f : Poly) (n : Nat) :
    ev t (X f) (n+1) = t*ev t f n := by
  induction n with
  | zero => simp [ev,X]; grind
  | succ n ih =>
    change ev t (X f) (n+1) + f (n+1)*t^(n+2) = t*(ev t f n + f (n+1)*t^(n+1))
    rw [ih,Rat.pow_succ t (n+1)]
    grind
theorem ev_step_support (t : Rat) (f : Poly) (n : Nat) (h : f (n+1)=0) :
    ev t f (n+1) = ev t f n := by simp [ev,h]; grind

theorem C_semantics (t : Rat) (lam gam : Nat → Rat) (k i : Nat) :
    ev t (C lam gam k i) k = G t lam gam k i := by
  induction k generalizing i with
  | zero =>
    cases i <;> simp [C,G,ev,oneP,zeroP]
  | succ k ih =>
    have hs (j : Nat) : ev t (C lam gam k j) (k+1) = G t lam gam k j := by
      rw [ev_step_support _ _ _ (weighted_support lam gam k j (k+1) (by omega))]
      exact ih j
    cases i with
    | zero =>
      rw [G_zero_coeff]
      simp only [C,ev_add,ev_scale,ev_X,ih,hs]
    | succ i =>
      rw [G_succ_coeff]
      simp only [C,ev_add,ev_scale,ev_X,ih,hs]
      grind
theorem ev_truncate (t : Rat) (f : Poly) (a b : Nat)
    (h : a ≤ b) (hz : ∀ j, a < j → f j = 0) : ev t f b = ev t f a := by
  induction b with
  | zero =>
    have ha : a = 0 := by omega
    subst a
    rfl
  | succ b ih =>
    by_cases hab : a = b+1
    · subst a; rfl
    · rw [ev_step_support _ _ _ (hz (b+1) (by omega))]
      exact ih (by omega)
theorem degree_bound (t : Rat) (lam gam : Nat → Rat) (k : Nat) :
    G t lam gam k 0 = ev t (C lam gam k 0) (k/2) := by
  rw [← C_semantics]
  exact ev_truncate _ _ _ _ (by omega) (by intro j hj; exact weighted_support lam gam k 0 j (by omega))
theorem original_degree_bound (t : Rat) (k : Nat) :
    F t (k+2) = ev t (C (fun k => (k:Rat)+3) (fun _ => 1) k 0) (k/2) := by
  rw [F,← G_original,degree_bound]

-- Local sign and endpoint arithmetic for the continuous Sturm proof.
theorem q_negative_between (a b x : Rat) (ha : a < x) (hb : x < b) :
    (x-a)*(x-b) < 0 := by
  have hp : 0 < x-a := by grind
  have hn : 0 < b-x := by grind
  have hm := Rat.mul_pos hp hn
  grind
theorem endpoint_signs (a b lam gam : Rat)
    (ha : a ≤ -1) (hb : 0 ≤ b) (hl : gam < lam) (hg : 0 < gam) :
    lam*a+gam < 0 ∧ 0 < lam*b+gam := by
  have hpos : 0 < lam := by grind
  have h1 := Rat.mul_nonneg (Rat.le_of_lt hpos) (show 0 ≤ -1-a by grind)
  have h2 := Rat.mul_nonneg (Rat.le_of_lt hpos) hb
  grind

#print axioms der_conv
#print axioms conv_product
#print axioms jet_product
#print axioms U_identity
#print axioms U_high_poly
#print axioms U_high
#print axioms literal_binomial
#print axioms source_ode_all
#print axioms literal_recurrence
#print axioms source_unique
#print axioms weighted_support
#print axioms C_semantics
#print axioms degree_bound
#print axioms original_degree_bound
#print axioms q_negative_between
#print axioms endpoint_signs
end Ferroni84
