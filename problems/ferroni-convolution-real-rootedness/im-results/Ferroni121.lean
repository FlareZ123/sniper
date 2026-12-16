import Std

/-! Formal exponential jets over the rationals. Coefficient n is the nth
    derivative at zero, not the ordinary power-series coefficient. -/
namespace Ferroni121

structure J where
  coeff : Nat → Rat

instance : CoeFun J (fun _ => Nat → Rat) := ⟨J.coeff⟩

@[ext] theorem J.ext (a b : J) (h : ∀ n, a n = b n) : a = b := by
  cases a; cases b; congr; funext n; exact h n

def C (a : Rat) : J := ⟨fun n => if n = 0 then a else 0⟩
def sh (a : J) : J := ⟨fun n => a (n+1)⟩
instance : Add J := ⟨fun a b => ⟨fun n => a n + b n⟩⟩
instance : Neg J := ⟨fun a => ⟨fun n => -a n⟩⟩
instance : Sub J := ⟨fun a b => ⟨fun n => a n - b n⟩⟩
instance : NatCast J := ⟨fun n => C (n : Rat)⟩
instance : IntCast J := ⟨fun n => C (n : Rat)⟩
instance (n : Nat) : OfNat J n := ⟨C (n : Rat)⟩

def conv : Nat → J → J → Rat
  | 0, a, b => a 0 * b 0
  | n+1, a, b => conv n (sh a) b + conv n a (sh b)
instance : Mul J := ⟨fun a b => ⟨fun n => conv n a b⟩⟩
instance : SMul Nat J := ⟨fun n a => (n : J) * a⟩
instance : SMul Int J := ⟨fun n a => (n : J) * a⟩
def jp (a : J) : Nat → J
  | 0 => 1
  | n+1 => jp a n * a
instance : HPow J Nat J := ⟨jp⟩

@[simp] theorem app_add (a b : J) (n : Nat) : (a+b) n = a n+b n := rfl
@[simp] theorem app_neg (a : J) (n : Nat) : (-a) n = -a n := rfl
@[simp] theorem app_sub (a b : J) (n : Nat) : (a-b) n = a n-b n := rfl
@[simp] theorem app_C (a : Rat) (n : Nat) : C a n = if n=0 then a else 0 := rfl
@[simp] theorem app_zero (n : Nat) : (0 : J) n = 0 := by change C 0 n = 0; simp
@[simp] theorem app_one_0 : (1 : J) 0 = 1 := rfl
@[simp] theorem app_mul (a b : J) (n : Nat) : (a*b) n = conv n a b := rfl
@[simp] theorem app_sh (a : J) (n : Nat) : sh a n = a (n+1) := rfl
@[simp] theorem app_mul_0 (a b : J) : (a*b) 0 = a 0*b 0 := rfl
@[simp] theorem sh_add (a b : J) : sh (a+b) = sh a+sh b := rfl
@[simp] theorem sh_neg (a : J) : sh (-a) = -sh a := rfl
@[simp] theorem sh_sub (a b : J) : sh (a-b) = sh a-sh b := rfl
@[simp] theorem sh_C (a : Rat) : sh (C a) = 0 := by ext n; simp
@[simp] theorem sh_zero : sh (0 : J) = 0 := sh_C 0
@[simp] theorem sh_one : sh (1 : J) = 0 := sh_C 1
@[simp] theorem sh_mul (a b : J) : sh (a*b) = sh a*b+a*sh b := rfl

-- The Leibniz convolution is a genuine commutative ring product.
theorem conv_comm (n : Nat) (a b : J) : conv n a b = conv n b a := by
  induction n generalizing a b with
  | zero => simp [conv,Rat.mul_comm]
  | succ n ih => simp only [conv]; rw [ih (sh a) b,ih a (sh b),Rat.add_comm]

theorem conv_add_left (n : Nat) (a b c : J) : conv n (a+b) c = conv n a c + conv n b c := by
  induction n generalizing a b c with
  | zero => simp [conv,Rat.add_mul]
  | succ n ih => simp only [conv,sh_add,ih]; grind

theorem conv_add_right (n : Nat) (a b c : J) : conv n a (b+c) = conv n a b + conv n a c := by
  rw [conv_comm n a (b+c),conv_add_left,conv_comm n b a,conv_comm n c a]

theorem conv_zero_right (n : Nat) (a : J) : conv n a 0 = 0 := by
  induction n generalizing a with
  | zero => simp [conv]
  | succ n ih => simp [conv,ih,Rat.add_zero]

theorem conv_C_right (n : Nat) (a : J) (c : Rat) : conv n a (C c) = a n*c := by
  induction n generalizing a with
  | zero => simp [conv]
  | succ n ih => simp [conv,ih,conv_zero_right,Rat.add_zero]

theorem conv_assoc (n : Nat) (a b c : J) : conv n (a*b) c = conv n a (b*c) := by
  induction n generalizing a b c with
  | zero => simp [conv,Rat.mul_assoc]
  | succ n ih =>
    simp only [conv,sh_mul,conv_add_left,conv_add_right,ih]
    grind

theorem C_add (a b : Rat) : C (a+b) = C a+C b := by
  ext n; by_cases h : n=0 <;> simp [h,Rat.add_zero]
theorem C_neg (a : Rat) : C (-a) = -C a := by
  ext n; by_cases h : n=0 <;> simp [h]
theorem C_mul (a b : Rat) : C (a*b) = C a*C b := by
  ext n; rw [app_mul,conv_C_right]; by_cases h : n=0 <;> simp [h]

instance : Lean.Grind.CommRing J where
  add_zero a := by ext n; simp [Rat.add_zero]
  add_comm a b := by ext n; simp [Rat.add_comm]
  add_assoc a b c := by ext n; simp [Rat.add_assoc]
  mul_assoc a b c := by ext n; simp only [app_mul]; exact conv_assoc n a b c
  mul_one a := by ext n; change conv n a (C 1)=a n; simp [conv_C_right]
  mul_comm a b := by ext n; exact conv_comm n a b
  one_mul a := by ext n; change conv n (C 1) a=a n; rw [conv_comm,conv_C_right,Rat.mul_one]
  right_distrib a b c := by ext n; simp only [app_mul,app_add]; exact conv_add_left n a b c
  mul_zero a := by ext n; simp only [app_mul,app_zero]; exact conv_zero_right n a
  left_distrib a b c := by ext n; simp only [app_mul,app_add]; exact conv_add_right n a b c
  zero_mul a := by ext n; rw [app_mul,conv_comm]; simp [conv_zero_right]
  pow_zero a := rfl
  pow_succ a n := rfl
  ofNat_succ n := by change C ((n+1 : Nat):Rat) = C (n:Rat) + C 1; rw [Lean.Grind.Semiring.natCast_succ,C_add]
  neg_add_cancel a := by ext n; simp only [app_add,app_neg,app_zero]; grind
  sub_eq_add_neg a b := by ext n; simp [Rat.sub_eq_add_neg]
  neg_zsmul i a := by
    change C ((-i:Int):Rat)*a = -(C (i:Rat)*a)
    ext n; simp only [app_mul,app_neg]; rw [conv_comm n (C ((-i:Int):Rat)) a,conv_comm n (C (i:Rat)) a,conv_C_right,conv_C_right,Rat.intCast_neg,Rat.mul_neg]
  zsmul_natCast_eq_nsmul n a := by change C ((n:Int):Rat)*a = C (n:Rat)*a; rw [Rat.intCast_natCast]
  intCast_ofNat n := by change C ((n:Int):Rat) = C (n:Rat); rw [Rat.intCast_natCast]
  intCast_neg i := by change C ((-i:Int):Rat) = -C (i:Rat); rw [Rat.intCast_neg,C_neg]

example (a b c : J) : (a+b)*c=a*c+b*c := by grind


/-- Explicit Pascal binomial coefficients (ordinary integer binomial, with
    zero outside the row). -/
def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, j+1 => choose n j + choose n (j+1)

theorem choose_zero (n : Nat) : choose n 0 = 1 := by cases n <;> rfl
theorem choose_above (n j : Nat) (h : n < j) : choose n j = 0 := by
  induction n generalizing j with
  | zero => cases j <;> simp [choose] at *
  | succ n ih =>
    cases j with
    | zero => omega
    | succ j => simp [choose,ih j (by omega),ih (j+1) (by omega)]

/-- Sum over 0 <= j < n. -/
def sumN : Nat → (Nat → Rat) → Rat
  | 0, _ => 0
  | n+1, f => sumN n f + f n

theorem sumN_congr (n : Nat) (f g : Nat → Rat) (h : ∀ j, j<n → f j=g j) :
    sumN n f = sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sumN,sumN,ih (fun j hj => h j (by omega)),h n (by omega)]

theorem sumN_add (n : Nat) (f g : Nat → Rat) :
    sumN n (fun j => f j+g j) = sumN n f+sumN n g := by
  induction n with
  | zero => simp [sumN,Rat.add_zero]
  | succ n ih => simp only [sumN,ih]; grind

theorem sumN_shift (n : Nat) (f : Nat → Rat) :
    sumN (n+1) f = f 0+sumN n (fun j => f (j+1)) := by
  induction n with
  | zero => simp [sumN,Rat.add_zero,Rat.zero_add]
  | succ n ih => rw [sumN,ih,sumN,Rat.add_assoc]

def binomSum (n : Nat) (a b : J) : Rat :=
  sumN (n+1) (fun j => (choose n j : Rat) * a j * b (n-j))

/-- The recursive Leibniz product is exactly the literal finite binomial sum. -/
theorem conv_eq_binom (n : Nat) (a b : J) : conv n a b = binomSum n a b := by
  induction n generalizing a b with
  | zero => simp [conv,binomSum,sumN,choose,Rat.zero_add]
  | succ n ih =>
    simp only [conv,ih]
    let f : Nat → Rat := fun j => (choose n j : Rat)*a (j+1)*b (n-j)
    let g : Nat → Rat := fun j => (choose n j : Rat)*a j*b (n-j+1)
    have h₁ : binomSum n (sh a) b = sumN (n+1) f := rfl
    have h₂ : binomSum n a (sh b) = sumN (n+1) g := rfl
    have h₃ : binomSum (n+1) a b = a 0*b (n+1) +
        sumN (n+1) (fun j => f j+g (j+1)) := by
      unfold binomSum
      rw [sumN_shift]
      simp only [choose, Nat.sub_zero, Rat.natCast_ofNat, Rat.one_mul]
      congr 1
      apply sumN_congr
      intro j hj
      dsimp [f,g]
      rw [Rat.natCast_add]
      have he : n+1-(j+1)=n-j := by omega
      rw [he]
      by_cases hj' : j=n
      · subst j; rw [choose_above n (n+1) (by omega)]; simp; grind
      · have hh : n-(j+1)+1=n-j := by omega
        rw [hh]; grind
    have h₄ : sumN (n+1) (fun j => g (j+1)) = sumN n (fun j => g (j+1)) := by
      rw [sumN]; dsimp [g]; rw [choose_above n (n+1) (by omega)]; simp [Rat.add_zero]
    rw [h₁,h₂,h₃,sumN_add,h₄,sumN_shift (n:=n) g]
    simp only [g,choose_zero,Rat.natCast_ofNat,Rat.one_mul,Nat.sub_zero]
    grind


/-- The literal sum j=2,...,n-2, empty if n<4. -/
def sourceSum (n : Nat) (F : J) : Rat :=
  sumN (n+1) (fun j => if 2 ≤ j ∧ j+2 ≤ n then
    (choose n j : Rat)*F j*F (n-j) else 0)

/-- F stores source p_n for n>=2, with two initial zero EGF coefficients.
    The separate source p_1=1 is a constant row, not included in F. -/
def Source (t : Rat) (F : J) : Prop :=
  F 0 = 0 ∧ F 1 = 0 ∧ F 2 = 1 ∧
  ∀ n, 3 ≤ n → F n = F (n-1) + (t/2)*sourceSum n F

theorem conv_sourceSum (n : Nat) (F : J) (h0 : F 0=0) (h1 : F 1=0) :
    conv n F F = sourceSum n F := by
  rw [conv_eq_binom]; unfold binomSum sourceSum
  apply sumN_congr
  intro j hj
  by_cases h : 2≤j ∧ j+2≤n
  · simp [h]
  · simp only [ite_eq_right h]
    have he : j=0 ∨ j=1 ∨ n-j=0 ∨ n-j=1 := by omega
    rcases he with e|e|e|e <;> simp [e,h0,h1]

def X : J := ⟨fun n => if n=1 then 1 else 0⟩
@[simp] theorem app_X (n : Nat) : X n = if n=1 then 1 else 0 := rfl
@[simp] theorem sh_X : sh X = 1 := by ext n; change (if n+1=1 then (1:Rat) else 0) = C 1 n; simp
@[simp] theorem app_Cmul (t : Rat) (a : J) (n : Nat) : (C t*a) n = t*a n := by
  rw [app_mul,conv_comm,conv_C_right,Rat.mul_comm]

theorem small_sourceSum (F : J) (n : Nat) (hn : n<4) : sourceSum n F=0 := by
  unfold sourceSum
  have h : sumN (n+1) (fun j => if 2≤j ∧ j+2≤n then (choose n j:Rat)*F j*F (n-j) else 0) =
      sumN (n+1) (fun _=>0) := by
    apply sumN_congr; intro j _; have hh : ¬(2≤j ∧ j+2≤n) := by omega
    simp [hh]
  rw [h]
  have hz : ∀ k, sumN k (fun _=>0)=0 := by
    intro k; induction k with
    | zero => rfl
    | succ k ih => rw [sumN,ih,Rat.add_zero]
  exact hz _

theorem integrated_source (t : Rat) (F : J) (h : Source t F) :
    sh (F-C (t/2)*(F*F)) = X+F := by
  have ⟨h0,h1,h2,hr⟩ := h
  ext n
  simp only [app_sh,app_sub,app_add,app_X]
  rw [app_Cmul,app_mul,conv_sourceSum (n+1) F h0 h1]
  cases n with
  | zero => rw [small_sourceSum F 1 (by omega),h0,h1]; simp [Rat.sub_eq_add_neg,Rat.add_zero]
  | succ n =>
    cases n with
    | zero => rw [small_sourceSum F 2 (by omega),h2,h1]; simp [Rat.sub_eq_add_neg,Rat.add_zero]
    | succ n =>
      have he : (n+1+1+1)-1=n+1+1 := by omega
      rw [hr (n+1+1+1) (by omega),he]
      simp only [show n+1+1 ≠ 1 by omega,ite_false]
      grind

theorem half_twice (t : Rat) : t/2+t/2=t := by grind

/-- Exact differential equation (1-tF)F'=x+F, derived from the literal source. -/
theorem source_ode (t : Rat) (F : J) (h : Source t F) :
    (1-C t*F)*sh F = X+F := by
  have hi := integrated_source t F h
  simp only [sh_sub,sh_mul,sh_C] at hi
  have hc : C (t/2)+C (t/2)=C t := by rw [← C_add,half_twice]
  grind

def V (t : Rat) (F : J) : J := 1-C t*F
def Z (F : J) : J := sh F

theorem sh_V (t : Rat) (F : J) : sh (V t F) = -(C t*Z F) := by
  simp only [V,Z,sh_sub,sh_one,sh_mul,sh_C]; grind

/-- The differentiated source equation, with no division by a jet required. -/
theorem source_aux_ode (t : Rat) (F : J) (h : Source t F) :
    V t F*sh (Z F)=1+Z F+C t*Z F*Z F := by
  have he : V t F*Z F=X+F := source_ode t F h
  have hd := congrArg sh he
  simp only [sh_mul,sh_add,sh_X,sh_V] at hd
  change -(C t*Z F)*Z F + V t F*sh (Z F)=1+Z F at hd
  grind


/-- Syntax of univariate polynomials over rational parameters; denotation
    is an ordinary polynomial, evaluated either in Rat or in exponential jets. -/
inductive P where
  | c : Rat → P
  | z : P
  | add : P → P → P
  | mul : P → P → P

instance : Add P := ⟨P.add⟩
instance : Mul P := ⟨P.mul⟩

def pd : P → P
  | .c _ => .c 0
  | .z => .c 1
  | .add a b => pd a+pd b
  | .mul a b => pd a*b+a*pd b

def evJ (z : J) : P → J
  | .c c => C c
  | .z => z
  | .add a b => evJ z a+evJ z b
  | .mul a b => evJ z a*evJ z b

def evR (z : Rat) : P → Rat
  | .c c => c
  | .z => z
  | .add a b => evR z a+evR z b
  | .mul a b => evR z a*evR z b

@[simp] theorem evJ_add (z : J) (a b : P) : evJ z (a+b)=evJ z a+evJ z b := rfl
@[simp] theorem evJ_mul (z : J) (a b : P) : evJ z (a*b)=evJ z a*evJ z b := rfl
@[simp] theorem evJ_c (z : J) (c : Rat) : evJ z (.c c)=C c := rfl
@[simp] theorem evJ_z (z : J) : evJ z .z=z := rfl

/-- Formal derivative of a polynomial evaluated on an arbitrary jet. -/
theorem chain (z : J) (a : P) : sh (evJ z a) = sh z*evJ z (pd a) := by
  induction a with
  | c c => simp only [evJ,pd,sh_C]; change (0:J)=sh z*0; grind
  | z => simp only [evJ,pd]; change sh z=sh z*1; grind
  | add a b ia ib => simp only [evJ,pd,sh_add,evJ_add,ia,ib]; grind
  | mul a b ia ib => simp only [evJ,pd,sh_mul,evJ_add,ia,ib]; grind

theorem evJ0 (z : J) (a : P) : evJ z a 0=evR (z 0) a := by
  induction a with
  | c c => simp [evJ,evR]
  | z => rfl
  | add a b ia ib => simp only [evJ,evR,app_add,ia,ib]
  | mul a b ia ib => simp only [evJ,evR,app_mul_0,ia,ib]

def Q (t : Rat) : P := P.c 1 + P.z + P.c t*P.z*P.z

/-- Index k=n-2, so the exact source-refinement factor n+1 is k+3. -/
def R (t : Rat) : Nat → P
  | 0 => P.c 1
  | k+1 => Q t*pd (R t k) + (P.c 1+P.c (((k+3:Nat):Rat)*t)*P.z)*R t k

theorem evQ (t : Rat) (z : J) : evJ z (Q t)=1+z+C t*z*z := rfl

theorem evPdQ (t : Rat) (z : J) : evJ z (pd (Q t))=1+C t*z+C t*z := by
  change (0:J)+1+((0*z+C t*1)*z+C t*z*1) = 1+C t*z+C t*z
  grind

theorem evRstep (t : Rat) (z : J) (k : Nat) :
    evJ z (R t (k+1))=evJ z (Q t)*evJ z (pd (R t k))+
      (1+((k+3:Nat):J)*C t*z)*evJ z (R t k) := by
  simp only [R,evJ_add,evJ_mul,evJ_c,evJ_z,C_mul]; rfl

theorem sh_pow_succ (v : J) (k : Nat) :
    sh (v^(k+1))=((k+1:Nat):J)*v^k*sh v := by
  induction k with
  | zero =>
    rw [Lean.Grind.Semiring.pow_succ,Lean.Grind.Semiring.pow_zero]
    have he : (↑(0+1:Nat):J)=1 := rfl
    rw [he]; grind [sh_mul,sh_one]
  | succ k ih =>
    rw [Lean.Grind.Semiring.pow_succ,sh_mul,ih]
    have hp : v^(k+1)=v^k*v := Lean.Grind.Semiring.pow_succ v k
    rw [hp]
    rw [Lean.Grind.Semiring.natCast_succ]
    grind

def iterSh : Nat → J → J
  | 0, f => f
  | n+1, f => sh (iterSh n f)

@[simp] theorem iterSh_app (n : Nat) (f : J) (j : Nat) : iterSh n f j=f (n+j) := by
  induction n generalizing j with
  | zero => simp [iterSh]
  | succ n ih => simp only [iterSh,app_sh,ih]; congr 1; omega

/-- The all-order jet identity equivalent to the paper's formula (5),
    multiplied by v^(n-1) so that formal inversion is unnecessary. -/
theorem refined_jet (t : Rat) (f : J) (hs : Source t f) (k : Nat) :
    (V t f)^(k+1)*iterSh (k+2) f = evJ (Z f) (Q t)*evJ (Z f) (R t k) := by
  let v := V t f
  let z := Z f
  let q := evJ z (Q t)
  have hv : sh v=-(C t*z) := sh_V t f
  have hz : v*sh z=q := by rw [show q=1+z+C t*z*z from evQ t z]; exact source_aux_ode t f hs
  change v^(k+1)*iterSh (k+2) f = q*evJ z (R t k)
  induction k with
  | zero =>
    change v^1*sh z=q*1
    have hp : v^1=v := by rw [Lean.Grind.Semiring.pow_succ,Lean.Grind.Semiring.pow_zero]; grind
    rw [hp,hz]; grind
  | succ k ih =>
    let r := evJ z (R t k)
    let dr := evJ z (pd (R t k))
    let g := iterSh (k+2) f
    have hcur : v^(k+1)*g=q*r := ih
    have hdiff : sh (v^(k+1)*g)=sh (q*r) := congrArg sh hcur
    have hp : v^(k+2)=v^(k+1)*v := Lean.Grind.Semiring.pow_succ v (k+1)
    have hp' : v^(k+1)=v^k*v := Lean.Grind.Semiring.pow_succ v k
    have hdq : sh q=sh z*(1+C t*z+C t*z) := by
      change sh (evJ z (Q t))=_; rw [chain,evPdQ]
    have hdr : sh r=sh z*dr := chain z (R t k)
    have hprod : v^(k+2)*sh g = v*sh (v^(k+1)*g)-((k+1:Nat):J)*sh v*(v^(k+1)*g) := by
      rw [sh_mul,sh_pow_succ,hp,hp']; grind
    have hcast : ((k+3:Nat):J)=((k+1:Nat):J)+2 := by
      rw [show k+3=(k+1)+2 by omega,Lean.Grind.Semiring.natCast_add]; rfl
    calc
      v^(k+1+1)*iterSh (k+1+2) f = v^(k+2)*sh g := by rfl
      _ = v*sh (v^(k+1)*g)-((k+1:Nat):J)*sh v*(v^(k+1)*g) := hprod
      _ = v*sh (q*r)-((k+1:Nat):J)*sh v*(q*r) := by rw [hcur]
      _ = q*(q*dr+(1+((k+3:Nat):J)*C t*z)*r) := by
        rw [sh_mul,hdq,hdr,hv,hcast]
        calc
          v*(sh z*(1+C t*z+C t*z)*r+q*(sh z*dr)) - ((k+1:Nat):J)*-(C t*z)*(q*r)
              = (v*sh z)*((1+C t*z+C t*z)*r+q*dr) + ((k+1:Nat):J)*C t*z*q*r := by grind
          _ = q*(q*dr+(1+(((k+1:Nat):J)+2)*C t*z)*r) := by rw [hz]; grind
      _ = q*evJ z (R t (k+1)) := by rw [evRstep]


theorem pow_at_zero (a : J) (n : Nat) : (a^n) 0=(a 0)^n := by
  induction n with
  | zero => rw [Lean.Grind.Semiring.pow_zero,Lean.Grind.Semiring.pow_zero]; rfl
  | succ n ih => rw [Lean.Grind.Semiring.pow_succ,app_mul_0,ih,Lean.Grind.Semiring.pow_succ]

/-- The literal original sequence is exactly the zero specialization of the
    differential refinement, for EVERY rational parameter and EVERY row. -/
theorem source_specialization (t : Rat) (f : J) (hs : Source t f) (k : Nat) :
    f (k+2)=evR 0 (R t k) := by
  have hv : V t f 0=1 := by
    rw [V,app_sub,app_one_0,app_Cmul,hs.1]; grind
  have hz : Z f 0=0 := hs.2.1
  have h := congrArg (fun a : J => a 0) (refined_jet t f hs k)
  simp only [app_mul_0,pow_at_zero,iterSh_app,Nat.add_zero,evJ0,hv,hz] at h
  have hq : evR 0 (Q t)=1 := by
    change (1:Rat)+0+t*0*0=1; grind
  have hp : (1:Rat)^(k+1)=1 := by
    clear h
    induction k with
    | zero => rw [Lean.Grind.Semiring.pow_succ,Lean.Grind.Semiring.pow_zero]; grind
    | succ k ih => rw [Lean.Grind.Semiring.pow_succ,ih]; grind
  rw [hp,hq] at h
  grind

/-- Direct recursion of the source; all calls obey the strict source bounds. -/
def sourceRow (t : Rat) (n : Nat) : Rat :=
  if n<2 then 0 else if n=2 then 1 else
    sourceRow t (n-1) + (t/2)*sumN (n+1) (fun j =>
      if 2 ≤ j ∧ j+2 ≤ n then
        (choose n j : Rat)*sourceRow t j*sourceRow t (n-j) else 0)
termination_by n
decreasing_by all_goals omega

def sourceJet (t : Rat) : J := ⟨sourceRow t⟩

theorem source_exists (t : Rat) : Source t (sourceJet t) := by
  refine ⟨?_,?_,?_,?_⟩
  · change sourceRow t 0=0; rw [sourceRow]; rfl
  · change sourceRow t 1=0; rw [sourceRow]; rfl
  · change sourceRow t 2=1; rw [sourceRow]; rfl
  · intro n hn
    change sourceRow t n=sourceRow t (n-1)+(t/2)*sourceSum n (sourceJet t)
    rw [sourceRow]; simp only [show ¬n<2 by omega,show n≠2 by omega,ite_false]
    rfl

theorem source_unique (t : Rat) (f g : J) (hf : Source t f) (hg : Source t g) : f=g := by
  ext n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h0 : n=0
    · subst n; rw [hf.1,hg.1]
    by_cases h1 : n=1
    · subst n; rw [hf.2.1,hg.2.1]
    by_cases h2 : n=2
    · subst n; rw [hf.2.2.1,hg.2.2.1]
    have hn : 3≤n := by omega
    rw [hf.2.2.2 n hn,hg.2.2.2 n hn,ih (n-1) (by omega)]
    have hsum : sourceSum n f=sourceSum n g := by
      unfold sourceSum; apply sumN_congr; intro j _
      by_cases hj : 2≤j ∧ j+2≤n
      · simp only [ite_eq_left hj]; rw [ih j (by omega),ih (n-j) (by omega)]
      · simp [hj]
    rw [hsum]

theorem literal_source_equals_refinement (t : Rat) (k : Nat) :
    sourceRow t (k+2)=evR 0 (R t k) := source_specialization t (sourceJet t) (source_exists t) k

#print axioms conv_eq_binom
#print axioms conv_sourceSum
#print axioms source_exists
#print axioms source_unique
#print axioms source_ode
#print axioms source_aux_ode
#print axioms chain
#print axioms refined_jet
#print axioms source_specialization
#print axioms literal_source_equals_refinement

end Ferroni121
