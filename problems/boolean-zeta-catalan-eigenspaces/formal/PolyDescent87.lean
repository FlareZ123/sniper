import OddCatalan87

namespace OddCatalan87.Poly
abbrev F5 := Fin 5
abbrev P := Nat → F5

def zero : P := fun _ => 0
def cst (a : F5) : P := fun i => if i = 0 then a else 0
def add (p q : P) : P := fun i => p i + q i
def smul (a : F5) (p : P) : P := fun i => a * p i
infixl:65 " +₅ " => add
infixr:75 " •₅ " => smul

def sh (p : P) : P := fun i => match i with
  | 0 => 0
  | j+1 => p j

def tail (p : P) : P := fun i => p (i+1)
def shN : Nat → P → P
  | 0, p => p
  | k+1, p => sh (shN k p)

def Bound (m : Nat) (p : P) : Prop := ∀ i, m < i → p i = 0

theorem no_zero_mul (a b : F5) (h : a ≠ 0) : a*b = 0 → b=0 :=
  (by decide : ∀ a b : F5, a ≠ 0 → a*b=0 → b=0) a b h

theorem zero_add (p : P) : zero +₅ p = p := by funext i; simp [zero,add]
theorem add_zero (p : P) : p +₅ zero = p := by funext i; simp [zero,add,Fin.add_zero]
theorem smul_zero (a : F5) : a •₅ zero = zero := by funext i; simp [smul,zero,Fin.mul_zero]
theorem smul_one (p : P) : 1 •₅ p = p := by funext i; simp [smul]; grind
theorem smul_four_four (p : P) : 4 •₅ (4 •₅ p) = p := by funext i; simp [smul]; grind
theorem add_assoc (p q r : P) : (p +₅ q) +₅ r = p +₅ (q +₅ r) := by funext i; simp [add]; grind
theorem add_comm (p q : P) : p +₅ q = q +₅ p := by funext i; simp [add]; grind
theorem add_four_self (p : P) : p +₅ (4 •₅ p) = zero := by funext i; simp [add,smul,zero]; grind
theorem add_cancel (p q r : P) (h : p +₅ r = q +₅ r) : p = q := by
  funext i
  have h' := congrFun h i
  simp [add] at h'
  grind
theorem smul_add (a : F5) (p q : P) : a •₅ (p +₅ q) = (a •₅ p) +₅ (a •₅ q) := by funext i; simp [add,smul]; grind
theorem smul_smul (a b : F5) (p : P) : a •₅ (b •₅ p) = (a*b) •₅ p := by funext i; simp [smul]; grind

theorem cst_zero : cst 0 = zero := by funext i; simp [cst,zero]
theorem cst_add (a b : F5) : cst (a+b) = cst a +₅ cst b := by funext i; cases i <;> simp [cst,add,Fin.add_zero]
theorem cst_smul (a b : F5) : cst (a*b) = a •₅ cst b := by funext i; cases i <;> simp [cst,smul,Fin.mul_zero]
theorem sh_zero : sh zero = zero := by funext i; cases i <;> rfl
theorem sh_add (p q : P) : sh (p +₅ q) = sh p +₅ sh q := by funext i; cases i <;> rfl
theorem sh_smul (a : F5) (p : P) : sh (a •₅ p) = a •₅ sh p := by funext i; cases i <;> simp [sh,smul,Fin.mul_zero]
theorem tail_add (p q : P) : tail (p +₅ q) = tail p +₅ tail q := rfl
theorem tail_smul (a : F5) (p : P) : tail (a •₅ p) = a •₅ tail p := rfl
theorem tail_sh (p : P) : tail (sh p) = p := rfl
theorem sh_tail (p : P) (h : p 0 = 0) : sh (tail p) = p := by funext i; cases i <;> simp [sh,tail,h]
theorem decomposition (p : P) : cst (p 0) +₅ sh (tail p) = p := by
  funext i
  cases i with
  | zero => simp [cst,sh,add,Fin.add_zero]
  | succ i => simp [cst,sh,tail,add]

theorem shN_add (k : Nat) (p q : P) : shN k (p +₅ q) = shN k p +₅ shN k q := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [shN,ih,sh_add]
theorem shN_smul (k : Nat) (a : F5) (p : P) : shN k (a •₅ p) = a •₅ shN k p := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [shN,ih,sh_smul]
theorem shN_comp (j k : Nat) (p : P) : shN j (shN k p) = shN (j+k) p := by
  induction j with
  | zero => simp [shN]
  | succ j ih => rw [shN,ih,show j+1+k=j+k+1 by omega,shN]
theorem shN_apply (k : Nat) (p : P) (i : Nat) : shN k p i = if k ≤ i then p (i-k) else 0 := by
  induction k generalizing i with
  | zero => simp [shN]
  | succ k ih =>
    cases i with
    | zero => simp [shN,sh]
    | succ i =>
      rw [shN]
      change shN k p i = _
      rw [ih]
      by_cases h : k ≤ i
      · rw [ite_eq_left h, ite_eq_left (by omega : k+1 ≤ i+1)]
        congr 1 <;> omega
      · rw [ite_eq_right h, ite_eq_right (by omega : ¬ k+1 ≤ i+1)]

theorem bound_zero (m : Nat) : Bound m zero := by intro i hi; rfl
theorem bound_cst (a : F5) (m : Nat) : Bound m (cst a) := by intro i hi; simp [cst,show i ≠ 0 by omega]
theorem bound_mono {m n : Nat} {p : P} (h : Bound m p) (hmn : m ≤ n) : Bound n p := by intro i hi; exact h i (by omega)
theorem bound_add {m : Nat} {p q : P} (hp : Bound m p) (hq : Bound m q) : Bound m (p +₅ q) := by intro i hi; simp [add,hp i hi,hq i hi]
theorem bound_smul {m : Nat} {p : P} (a : F5) (hp : Bound m p) : Bound m (a •₅ p) := by intro i hi; simp [smul,hp i hi,Fin.mul_zero]
theorem bound_sh {m : Nat} {p : P} (hp : Bound m p) : Bound (m+1) (sh p) := by
  intro i hi
  cases i with
  | zero => rfl
  | succ i => exact hp i (by omega)
theorem bound_tail {m : Nat} {p : P} (hp : Bound (m+1) p) : Bound m (tail p) := by intro i hi; exact hp (i+1) (by omega)
theorem bound_shN {m : Nat} {p : P} (hp : Bound m p) (k : Nat) : Bound (m+k) (shN k p) := by
  induction k with
  | zero => exact hp
  | succ k ih => exact bound_sh ih

theorem tail_bound_zero {p : P} (hp : Bound 0 p) : tail p = zero := by funext i; exact hp (i+1) (by omega)

def U : Nat → P → P
  | 0,p => cst (p 0)
  | m+1,p => cst (p 0) +₅ (U m (tail p) +₅ sh (U m (tail p)))

theorem U_zero (m : Nat) : U m zero = zero := by
  induction m with
  | zero => exact cst_zero
  | succ m ih => simp only [U,show zero 0 = 0 by rfl,show tail zero = zero by rfl,cst_zero,ih,sh_zero,zero_add]
theorem U_add (m : Nat) (p q : P) : U m (p +₅ q) = U m p +₅ U m q := by
  induction m generalizing p q with
  | zero => exact cst_add (p 0) (q 0)
  | succ m ih =>
    simp only [U,show (p +₅ q) 0 = p 0 + q 0 by rfl, cst_add,tail_add,ih,sh_add]
    funext i
    simp only [add]
    grind

theorem U_smul (m : Nat) (a : F5) (p : P) : U m (a •₅ p) = a •₅ U m p := by
  induction m generalizing p with
  | zero => exact cst_smul a (p 0)
  | succ m ih => simp only [U,show (a •₅ p) 0 = a * p 0 by rfl,cst_smul,tail_smul,ih,sh_smul,smul_add]
theorem U_bound (m : Nat) (p : P) : Bound m (U m p) := by
  induction m generalizing p with
  | zero => exact bound_cst _ _
  | succ m ih =>
    exact bound_add (bound_cst _ _) (bound_add (bound_mono (ih _) (by omega)) (bound_sh (ih _)))
theorem U_extend (m : Nat) (p : P) (hp : Bound m p) : U (m+1) p = U m p := by
  induction m generalizing p with
  | zero =>
    change cst (p 0) +₅ (U 0 (tail p) +₅ sh (U 0 (tail p))) = cst (p 0)
    rw [tail_bound_zero hp,U_zero,sh_zero,zero_add,add_zero]
  | succ m ih =>
    have ht := bound_tail hp
    change cst (p 0) +₅ (U (m+1) (tail p) +₅ sh (U (m+1) (tail p))) = _
    rw [ih _ ht]
    rfl

theorem U_stable (m n : Nat) (p : P) (hp : Bound m p) (hmn : m ≤ n) : U n p = U m p := by
  have h : ∀ k, U (m+k) p = U m p := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih => rw [show m+(k+1)=(m+k)+1 by omega,U_extend _ _ (bound_mono hp (by omega)),ih]
  rw [show n=m+(n-m) by omega,h]

def step (p : P) : P := p +₅ sh p
def stepN : Nat → P → P
  | 0,p => p
  | k+1,p => step (stepN k p)

theorem U_sh (m : Nat) (p : P) : U (m+1) (sh p) = step (U m p) := by
  simp only [U,show sh p 0 = 0 by rfl,cst_zero,tail_sh,zero_add,step]
theorem U_shN (m k : Nat) (p : P) : U (m+k) (shN k p) = stepN k (U m p) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [show m+(k+1)=(m+k)+1 by omega,shN,U_sh,ih,stepN]

theorem step_five (p : P) : stepN 5 p = p +₅ shN 5 p := by
  simp only [stepN,step,sh_add,shN]
  funext i
  simp only [add]
  grind


def J (m : Nat) (p : P) : P := fun i => if i ≤ m then p (m-i) else 0

theorem J_add (m : Nat) (p q : P) : J m (p +₅ q) = J m p +₅ J m q := by
  funext i
  by_cases h : i ≤ m <;> simp [J,add,h]
theorem J_smul (m : Nat) (a : F5) (p : P) : J m (a •₅ p) = a •₅ J m p := by
  funext i
  by_cases h : i ≤ m <;> simp [J,smul,h,Fin.mul_zero]
theorem J_bound (m : Nat) (p : P) : Bound m (J m p) := by
  intro i hi
  simp [J,show ¬i ≤ m by omega]
theorem J_invol (m : Nat) (p : P) (hp : Bound m p) : J m (J m p) = p := by
  funext i
  by_cases h : i ≤ m
  · simp [J,h,show m-i ≤ m by omega,show m-(m-i)=i by omega]
  · simp [J,h,hp i (by omega)]
theorem J_extend (m : Nat) (p : P) (hp : Bound m p) : J (m+1) p = sh (J m p) := by
  funext i
  cases i with
  | zero => simp [J,sh,hp (m+1) (by omega)]
  | succ i =>
    by_cases h : i ≤ m
    · simp [J,sh,h,show i+1≤m+1 by omega,show m+1-(i+1)=m-i by omega]
    · simp [J,sh,h,show ¬i+1≤m+1 by omega]
theorem J_sh (m : Nat) (p : P) : J (m+1) (sh p) = J m p := by
  funext i
  by_cases h : i ≤ m
  · simp only [J,ite_eq_left h,ite_eq_left (show i≤m+1 by omega)]
    rw [show m+1-i=(m-i)+1 by omega]
    rfl
  · by_cases h' : i=m+1
    · subst i; simp [J,sh,show ¬m+1 ≤ m by omega]
    · simp [J,h,show ¬i≤m+1 by omega]
theorem J_shN (m k : Nat) (p : P) : J (m+k) (shN k p) = J m p := by
  induction k with
  | zero => rfl
  | succ k ih => rw [show m+(k+1)=(m+k)+1 by omega,shN,J_sh,ih]
theorem J_extendN (m k : Nat) (p : P) (hp : Bound m p) : J (m+k) p = shN k (J m p) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [show m+(k+1)=(m+k)+1 by omega,J_extend _ _ (bound_mono hp (by omega)),ih,shN]

def L (m : Nat) (p : P) : P := J m (U m (J m p))

theorem L_add (m : Nat) (p q : P) : L m (p +₅ q) = L m p +₅ L m q := by simp only [L,J_add,U_add]
theorem L_smul (m : Nat) (a : F5) (p : P) : L m (a •₅ p) = a •₅ L m p := by simp only [L,J_smul,U_smul]
theorem L_bound (m : Nat) (p : P) : Bound m (L m p) := J_bound _ _

-- D = x*y^5 - x^5*y: the degree-six homogeneous determinant invariant.
-- In dehomogenized coefficient notation multiplication by x does not shift.
def D4 (p : P) : P := shN 4 p +₅ (4 •₅ p)
def D (p : P) : P := shN 5 p +₅ (4 •₅ sh p)

theorem D_eq_sh_D4 (p : P) : D p = sh (D4 p) := by simp only [D,D4,sh_add,sh_smul,shN]

theorem D4_add (p q : P) : D4 (p +₅ q) = D4 p +₅ D4 q := by
  simp only [D4,shN_add,smul_add]
  funext i
  simp only [add]
  grind
theorem D4_smul (a : F5) (p : P) : D4 (a •₅ p) = a •₅ D4 p := by
  simp only [D4,shN_smul,smul_add]
  funext i
  simp only [add,smul]
  grind
theorem D4_sh (p : P) : D4 (sh p) = sh (D4 p) := by
  simp only [D4,sh_add,sh_smul]
  rfl

theorem D_add (p q : P) : D (p +₅ q) = D p +₅ D q := by simp only [D_eq_sh_D4,D4_add,sh_add]
theorem D_smul (a : F5) (p : P) : D (a •₅ p) = a •₅ D p := by simp only [D_eq_sh_D4,D4_smul,sh_smul]
theorem D4_zero : D4 zero = zero := by simp only [D4,shN,sh_zero,smul_zero,zero_add]
theorem D_zero : D zero = zero := by rw [D_eq_sh_D4,D4_zero,sh_zero]
theorem D4_bound (m : Nat) (p : P) (hp : Bound m p) : Bound (m+4) (D4 p) := by
  exact bound_add (bound_shN hp 4) (bound_smul _ (bound_mono hp (by omega)))
theorem D_bound (m : Nat) (p : P) (hp : Bound m p) : Bound (m+6) (D p) := by
  rw [D_eq_sh_D4]
  exact bound_mono (bound_sh (D4_bound m p hp)) (by omega)

theorem D4_inj (p q : P) (h : D4 p = D4 q) : p=q := by
  funext i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    have he := congrFun h i
    simp only [D4,add,smul,shN_apply] at he
    by_cases hi : 4 ≤ i
    · rw [ite_eq_left hi,ite_eq_left hi,ih (i-4) (by omega)] at he
      grind
    · rw [ite_eq_right hi,ite_eq_right hi] at he
      grind

theorem D_inj (p q : P) (h : D p = D q) : p=q := by
  apply D4_inj
  have hh := congrArg tail h
  simp only [D_eq_sh_D4,tail_sh] at hh
  exact hh

theorem U_D (m : Nat) (p : P) (hp : Bound m p) : U (m+6) (D p) = D (U m p) := by
  rw [D,U_add,U_smul,
    U_stable (m+5) (m+6) _ (bound_shN hp 5) (by omega),
    U_stable (m+1) (m+6) _ (bound_sh hp) (by omega),
    U_shN,step_five,U_sh,step,D]
  funext i
  simp only [add,smul]
  grind

theorem J_D (m : Nat) (p : P) (hp : Bound m p) : J (m+6) (D p) = 4 •₅ D (J m p) := by
  rw [D,J_add,J_smul]
  have h5 : J (m+6) (shN 5 p) = sh (J m p) := by
    rw [show m+6=(m+1)+5 by omega,J_shN,J_extend m p hp]
  have h1 : J (m+6) (sh p) = shN 5 (J m p) := by
    rw [show m+6=(m+5)+1 by omega,J_sh,J_extendN m 5 p hp]
  rw [h5,h1,D]
  funext i
  simp only [add,smul]
  grind

theorem L_D (m : Nat) (p : P) (hp : Bound m p) : L (m+6) (D p) = D (L m p) := by
  simp only [L,J_D m p hp,U_smul,U_D m (J m p) (J_bound _ _),J_smul,
    J_D m (U m (J m p)) (U_bound _ _),smul_four_four]


-- Horner evaluation of the homogeneous form sum_i p(i) x^(m-i) y^i.
def eval : Nat → P → F5 → F5 → F5
  | 0,p,_,_ => p 0
  | m+1,p,x,y => p 0 * x^(m+1) + y * eval m (tail p) x y

theorem pow_one (m : Nat) : (1:F5)^m = 1 := by
  induction m with
  | zero => rfl
  | succ m ih => rw [Fin.pow_succ,ih]; decide
theorem pow_zero_succ (m : Nat) : (0:F5)^(m+1) = 0 := by rw [Fin.pow_succ,Fin.mul_zero]
theorem pow_product (x y : F5) (m : Nat) : (x*y)^m = x^m * y^m := by
  induction m with
  | zero => rfl
  | succ m ih => rw [Fin.pow_succ,ih,Fin.pow_succ,Fin.pow_succ]; grind

theorem eval_zero (m : Nat) (x y : F5) : eval m zero x y = 0 := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [eval,show zero 0=0 by rfl,show tail zero=zero by rfl,ih,Fin.zero_mul,Fin.mul_zero]; decide

theorem eval_add (m : Nat) (p q : P) (x y : F5) : eval m (p +₅ q) x y = eval m p x y + eval m q x y := by
  induction m generalizing p q with
  | zero => rfl
  | succ m ih => simp only [eval,show (p+₅q) 0=p 0+q 0 by rfl,tail_add,ih]; grind

theorem eval_smul (m : Nat) (a : F5) (p : P) (x y : F5) : eval m (a •₅ p) x y = a * eval m p x y := by
  induction m generalizing p with
  | zero => rfl
  | succ m ih => simp only [eval,show (a •₅ p) 0=a*p 0 by rfl,tail_smul,ih]; grind

theorem tail_cst (a : F5) : tail (cst a) = zero := by funext i; simp [tail,cst,zero]
theorem eval_cst (m : Nat) (a x y : F5) : eval m (cst a) x y = a * x^m := by
  cases m with
  | zero => simp [eval,cst,Fin.mul_one]
  | succ m => simp [eval,cst,tail_cst,eval_zero,Fin.mul_zero,Fin.add_zero]

theorem eval_sh (m : Nat) (p : P) (x y : F5) : eval (m+1) (sh p) x y = y * eval m p x y := by
  simp [eval,sh,tail_sh,Fin.zero_mul]

theorem eval_extend (m : Nat) (p : P) (hp : Bound m p) (x y : F5) : eval (m+1) p x y = x * eval m p x y := by
  induction m generalizing p with
  | zero =>
    change p 0*x^1 + y*eval 0 (tail p) x y = x*p 0
    rw [tail_bound_zero hp,eval_zero]
    grind
  | succ m ih =>
    change p 0 * x^(m+1+1) + y*eval (m+1) (tail p) x y = x*(p 0*x^(m+1)+y*eval m (tail p) x y)
    rw [ih _ (bound_tail hp),Fin.pow_succ]
    grind

theorem eval_extendN (m k : Nat) (p : P) (hp : Bound m p) (x y : F5) :
    eval (m+k) p x y = x^k * eval m p x y := by
  induction k with
  | zero => simp [Fin.pow_zero]; grind
  | succ k ih => rw [show m+(k+1)=(m+k)+1 by omega,eval_extend _ _ (bound_mono hp (by omega)),ih,Fin.pow_succ]; grind

theorem eval_shN (m k : Nat) (p : P) (x y : F5) : eval (m+k) (shN k p) x y = y^k * eval m p x y := by
  induction k with
  | zero => simp [shN,Fin.pow_zero]; grind
  | succ k ih => rw [show m+(k+1)=(m+k)+1 by omega,shN,eval_sh,ih,Fin.pow_succ]; grind

theorem eval_homogeneous (m : Nat) (p : P) (c x y : F5) :
    eval m p (c*x) (c*y) = c^m * eval m p x y := by
  induction m generalizing p with
  | zero => simp [eval,Fin.pow_zero]; grind
  | succ m ih => simp only [eval,ih,pow_product]; rw [Fin.pow_succ c m]; grind

theorem J_cst (m : Nat) (a : F5) : J m (cst a) = shN m (cst a) := by
  funext i
  rw [shN_apply]
  by_cases h : i=m
  · subst i; simp [J,cst]
  · by_cases hi : i≤m
    · simp [J,cst,hi,show ¬m≤i by omega,show m-i ≠ 0 by omega]
    · simp [J,cst,hi,show m≤i by omega,show i-m ≠ 0 by omega]

theorem eval_J (m : Nat) (p : P) (x y : F5) : eval m (J m p) x y = eval m p y x := by
  induction m generalizing p with
  | zero => simp [eval,J]
  | succ m ih =>
    calc
      eval (m+1) (J (m+1) p) x y = eval (m+1) (J (m+1) (cst (p 0) +₅ sh (tail p))) x y := by rw [decomposition]
      _ = eval (m+1) (J (m+1) (cst (p 0))) x y + eval (m+1) (J m (tail p)) x y := by rw [J_add,eval_add,J_sh]
      _ = y^(m+1)*p 0 + x*eval m (J m (tail p)) x y := by
        have hsh : eval (m+1) (shN (m+1) (cst (p 0))) x y = y^(m+1)*p 0 := by
          simpa [eval,cst] using eval_shN 0 (m+1) (cst (p 0)) x y
        rw [J_cst,hsh,eval_extend _ _ (J_bound _ _)]
      _ = eval (m+1) p y x := by rw [ih,eval]; grind

theorem eval_U (m : Nat) (p : P) (x y : F5) : eval m (U m p) x y = eval m p x (x+y) := by
  induction m generalizing p with
  | zero => simp [eval,U,cst]
  | succ m ih =>
    simp only [U,eval_add,eval_cst,eval_sh]
    rw [eval_extend _ _ (U_bound _ _),ih,eval]
    grind

theorem eval_L (m : Nat) (p : P) (x y : F5) : eval m (L m p) x y = eval m p (x+y) y := by
  rw [L,eval_J,eval_U,eval_J]
  congr 1 <;> grind

theorem eval_y0 (m : Nat) (p : P) : eval m p 1 0 = p 0 := by
  cases m with
  | zero => rfl
  | succ m => simp [eval,pow_one,Fin.mul_one,Fin.zero_mul,Fin.add_zero]

theorem eval_x0 (m : Nat) (p : P) : eval m p 0 1 = p m := by
  induction m generalizing p with
  | zero => rfl
  | succ m ih => simp [eval,pow_zero_succ,Fin.mul_zero,ih,tail]; grind


-- Four nonzero affine points and polynomial division by y^4-x^4.
def Van4 (m : Nat) (p : P) : Prop := ∀ t : F5, t≠0 → eval m p 1 t = 0

theorem nonzero_pow4 (t : F5) (ht : t≠0) : t^4=1 :=
  (by decide : ∀ t : F5, t≠0 → t^4=1) t ht

theorem eval_D4 (m : Nat) (p : P) (hp : Bound m p) : Van4 (m+4) (D4 p) := by
  intro t ht
  rw [D4,eval_add,eval_shN,eval_smul,eval_extendN _ _ _ hp,pow_one,nonzero_pow4 t ht]
  grind

theorem four_coeffs (a b c d : F5)
    (h1 : a+1*(b+1*(c+1*d))=0)
    (h2 : a+2*(b+2*(c+2*d))=0)
    (h3 : a+3*(b+3*(c+3*d))=0)
    (h4 : a+4*(b+4*(c+4*d))=0) : a=0 ∧ b=0 ∧ c=0 ∧ d=0 :=
  (by decide : ∀ a b c d : F5,
    a+1*(b+1*(c+1*d))=0 → a+2*(b+2*(c+2*d))=0 →
    a+3*(b+3*(c+3*d))=0 → a+4*(b+4*(c+4*d))=0 →
    a=0 ∧ b=0 ∧ c=0 ∧ d=0) a b c d h1 h2 h3 h4

theorem van4_bound3 (p : P) (hp : Bound 3 p) (h : Van4 3 p) : p=zero := by
  have he (t : F5) : eval 3 p 1 t = p 0+t*(p 1+t*(p 2+t*p 3)) := by
    simp [eval,tail,pow_one,Fin.mul_one]
  have h1 := h 1 (by decide)
  have h2 := h 2 (by decide)
  have h3 := h 3 (by decide)
  have h4 := h 4 (by decide)
  rw [he] at h1 h2 h3 h4
  obtain ⟨h0,h1,h2,h3⟩ := four_coeffs _ _ _ _ h1 h2 h3 h4
  funext i
  change p i=0
  by_cases hi : 3 < i
  · exact hp i hi
  · have hh : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by omega
    rcases hh with rfl | rfl | rfl | rfl <;> assumption

theorem van4_small (m : Nat) (p : P) (hp : Bound m p) (hm : m≤3) (h : Van4 m p) : p=zero := by
  apply van4_bound3 p (bound_mono hp hm)
  intro t ht
  have he := eval_extendN m (3-m) p hp 1 t
  rw [show m+(3-m)=3 by omega,pow_one,h t ht] at he
  exact he.trans (by decide)

-- This is coefficient-level polynomial division, not just evaluation-function equality.
theorem factor4 (m : Nat) (p : P) (hp : Bound m p) (h : Van4 m p) :
    p=zero ∨ ∃ k : Nat, ∃ q : P, m=k+4 ∧ Bound k q ∧ p=D4 q := by
  induction m using Nat.strongRecOn generalizing p with
  | ind m ih =>
    by_cases hm : m≤3
    · exact Or.inl (van4_small m p hp hm h)
    · let a := cst (p 0)
      let r := tail p +₅ shN 3 a
      have ha : Bound (m-4) a := bound_cst _ _
      have hr : Bound (m-1) r := by
        apply bound_add
        · intro i hi
          exact hp (i+1) (by omega)
        · exact bound_mono (bound_shN (bound_cst (p 0) 0) 3) (by omega)
      have hsplit : p = sh r +₅ (4 •₅ D4 a) := by
        rw [show sh r=sh (tail p) +₅ shN 4 a by simp only [r,sh_add,shN]]
        have hdec := congrFun (decomposition p)
        funext i
        have hi := hdec i
        change cst (p 0) i + sh (tail p) i = p i at hi
        simp only [D4,add,smul,a]
        grind
      have hd : Van4 m (D4 a) := by
        simpa [show m-4+4=m by omega] using eval_D4 (m-4) a ha
      have hv : Van4 (m-1) r := by
        intro t ht
        have he := h t ht
        rw [hsplit,eval_add,eval_smul,hd t ht] at he
        have hsh : eval m (sh r) 1 t = t*eval (m-1) r 1 t := by
          simpa [show m-1+1=m by omega] using eval_sh (m-1) r 1 t
        rw [hsh] at he
        apply no_zero_mul t _ ht
        grind
      rcases ih (m-1) (by omega) r hr hv with hz | ⟨k,q,hk,hq,hfactor⟩
      · right
        refine ⟨m-4,4 •₅ a,by omega,bound_smul _ ha,?_⟩
        rw [hsplit,hz,sh_zero,zero_add,D4_smul]
      · right
        refine ⟨k+1,sh q +₅ (4 •₅ a),by omega,bound_add (bound_sh hq) (bound_smul _ (bound_cst _ _)),?_⟩
        rw [hsplit,hfactor,D4_add,D4_sh,D4_smul]

-- Homogeneous projective zeros at y=0, x=0, and the four nonzero affine points
-- imply the determinant invariant divides the polynomial. Degree drops six.
theorem factor_projective (m : Nat) (p : P) (hp : Bound m p)
    (h0 : eval m p 1 0=0) (hinf : eval m p 0 1=0) (h : Van4 m p) :
    p=zero ∨ ∃ k : Nat, ∃ q : P, m=k+6 ∧ Bound k q ∧ p=D q := by
  rw [eval_y0] at h0
  rw [eval_x0] at hinf
  by_cases hm : m≤1
  · left
    funext i
    change p i=0
    by_cases hi : i=0
    · simpa [hi] using h0
    · by_cases hi' : i=m
      · simpa [hi'] using hinf
      · exact hp i (by omega)
  · let q := tail p
    have hq : Bound (m-2) q := by
      intro i hi
      change p (i+1)=0
      by_cases hlast : i+1=m
      · simpa [hlast] using hinf
      · exact hp (i+1) (by omega)
    have heq : p=sh q := (sh_tail p h0).symm
    have hv : Van4 (m-2) q := by
      intro t ht
      have he := h t ht
      rw [heq] at he
      have hsh : eval m (sh q) 1 t=t*eval (m-1) q 1 t := by
        simpa [show m-1+1=m by omega] using eval_sh (m-1) q 1 t
      rw [hsh] at he
      have hext : eval (m-1) q 1 t=1*eval (m-2) q 1 t := by
        simpa [show m-2+1=m-1 by omega] using eval_extend (m-2) q hq 1 t
      rw [hext] at he
      apply no_zero_mul t _ ht
      grind
    rcases factor4 (m-2) q hq hv with hz | ⟨k,r,hk,hr,hf⟩
    · left; rw [heq,hz,sh_zero]
    · right
      exact ⟨k,r,by omega,hr,by rw [heq,hf,D_eq_sh_D4]⟩


-- Formal coefficient equations for the symmetric-power shears. Unlike equations
-- of value functions on F5, these quantify over every coefficient.
def Eig (m : Nat) (p : P) : Prop := U m p +₅ L m p = 3 •₅ p
def Rev (m : Nat) (e : F5) (p : P) : Prop := J m p = e •₅ p
def Sector (m : Nat) (p : P) : Prop := (m%4=3 ∧ Rev m 1 p) ∨ (m%4=1 ∧ Rev m 4 p)

theorem eval_eig (m : Nat) (p : P) (h : Eig m p) : OddCatalan87.EigenThree (eval m p) := by
  intro x y
  have he := congrArg (fun q => eval m q x y) h
  change eval m (U m p +₅ L m p) x y = eval m (3 •₅ p) x y at he
  rwa [eval_add,eval_U,eval_L,eval_smul] at he

theorem eval_rev (m : Nat) (e : F5) (p : P) (h : Rev m e p) : OddCatalan87.Reversal e (eval m p) := by
  intro x y
  have he := congrArg (fun q => eval m q x y) h
  change eval m (J m p) x y = eval m (e •₅ p) x y at he
  rwa [eval_J,eval_smul] at he

theorem eval_sector (m : Nat) (p : P) (he : Eig m p) (hr : Sector m p) :
    eval m p 1 0=0 ∧ eval m p 0 1=0 ∧ Van4 m p := by
  have hh : OddCatalan87.Homogeneous m (eval m p) := by
    intro c x y _
    exact eval_homogeneous m p c x y
  have hs : (m%4=3 ∧ OddCatalan87.Reversal 1 (eval m p)) ∨
      (m%4=1 ∧ OddCatalan87.Reversal 4 (eval m p)) := by
    rcases hr with ⟨hm,hj⟩ | ⟨hm,hj⟩
    · exact Or.inl ⟨hm,eval_rev m 1 p hj⟩
    · exact Or.inr ⟨hm,eval_rev m 4 p hj⟩
  obtain ⟨h0,h1,h2,h3,h4,hi⟩ := OddCatalan87.literal_all_degrees m (eval m p) hh (eval_eig m p he) hs
  refine ⟨h0,hi,?_⟩
  intro t ht
  have hh : t=1 ∨ t=2 ∨ t=3 ∨ t=4 :=
    (by decide : ∀ t : F5, t≠0 → t=1 ∨ t=2 ∨ t=3 ∨ t=4) t ht
  rcases hh with rfl | rfl | rfl | rfl <;> assumption

theorem descend_eig (m : Nat) (q : P) (hq : Bound m q) (h : Eig (m+6) (D q)) : Eig m q := by
  change U (m+6) (D q) +₅ L (m+6) (D q) = 3 •₅ D q at h
  rw [U_D m q hq,L_D m q hq,← D_add,← D_smul] at h
  exact D_inj _ _ h

theorem descend_rev (m : Nat) (e : F5) (q : P) (hq : Bound m q)
    (h : Rev (m+6) e (D q)) : Rev m (4*e) q := by
  change J (m+6) (D q) = e •₅ D q at h
  rw [J_D m q hq] at h
  apply D_inj
  calc
    D (J m q) = 4 •₅ (4 •₅ D (J m q)) := (smul_four_four _).symm
    _ = 4 •₅ (e •₅ D q) := by rw [h]
    _ = D ((4*e) •₅ q) := by rw [smul_smul,D_smul]

theorem descend_sector (m : Nat) (q : P) (hq : Bound m q) (h : Sector (m+6) (D q)) : Sector m q := by
  rcases h with ⟨hm,hj⟩ | ⟨hm,hj⟩
  · exact Or.inr ⟨by omega,descend_rev m 1 q hq hj⟩
  · exact Or.inl ⟨by omega,descend_rev m 4 q hq hj⟩

-- Complete all-degree F5 exclusion for the two sectors, including polynomial
-- factorization, exact degree drop and cancellation. This is not a finite scan.
theorem all_degree_mod5_exclusion (m : Nat) (p : P) (hp : Bound m p)
    (he : Eig m p) (hr : Sector m p) : p=zero := by
  induction m using Nat.strongRecOn generalizing p with
  | ind m ih =>
    obtain ⟨h0,hi,hv⟩ := eval_sector m p he hr
    rcases factor_projective m p hp h0 hi hv with hz | ⟨k,q,hk,hq,hf⟩
    · exact hz
    · subst m
      subst p
      have hq0 := ih k (by omega) q hq (descend_eig k q hq he) (descend_sector k q hq hr)
      rw [hq0,D_zero]

#print axioms factor_projective
#print axioms U_D
#print axioms L_D
#print axioms J_D
#print axioms D_inj
#print axioms all_degree_mod5_exclusion
end OddCatalan87.Poly
