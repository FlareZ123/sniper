import EuclidGuard86

namespace Euclid86

abbrev scale (c : Nat) (p : List Nat) := p.map (c*·)

def weighted (w : Nat → Nat) (k : Nat) : List Nat → List Nat
  | [] => []
  | a::p => (w k*a)::weighted w (k+1) p

def euler (p : List Nat) : List Nat := weighted id 0 p

def degreeSlack (d : Nat) (p : List Nat) : List Nat := weighted (fun i => d-i) 0 p

theorem coeff_weighted (w : Nat → Nat) (k : Nat) (p : List Nat) (i : Nat) :
    (weighted w k p).getD i 0 = w (k+i)*p.getD i 0 := by
  induction p generalizing k i with
  | nil => simp [weighted]
  | cons a p ih =>
    cases i with
    | zero => simp [weighted]
    | succ i =>
      simp only [weighted, List.getD_cons_succ, ih]
      have he : k+1+i = k+(i+1) := by omega
      rw [he]

theorem coeff_euler (p : List Nat) (i : Nat) : (euler p).getD i 0 = i*p.getD i 0 := by
  rw [euler, coeff_weighted, Nat.zero_add]
  rfl

theorem coeff_degreeSlack (d : Nat) (p : List Nat) (i : Nat) :
    (degreeSlack d p).getD i 0 = (d-i)*p.getD i 0 := by
  rw [degreeSlack, coeff_weighted, Nat.zero_add]

def eulerEval (x : Nat) : List Nat → Nat
  | [] => 0
  | _::p => x*(peval x p+eulerEval x p)

theorem eval_weight_id (x k : Nat) (p : List Nat) :
    peval x (weighted id k p) = k*peval x p + eulerEval x p := by
  induction p generalizing k with
  | nil => simp [weighted, peval, eulerEval]
  | cons a p ih =>
    simp only [weighted, id_eq, peval, ih, eulerEval, Nat.add_mul, Nat.one_mul, Nat.mul_add]
    rw [Nat.mul_left_comm x k]
    omega

theorem eval_euler (x : Nat) (p : List Nat) : peval x (euler p) = eulerEval x p := by
  simp [euler, eval_weight_id]

theorem euler_add (x : Nat) (p q : List Nat) :
    eulerEval x (padd p q) = eulerEval x p+eulerEval x q := by
  induction p generalizing q with
  | nil => simp [padd, eulerEval]
  | cons a p ih =>
    cases q with
    | nil => simp [padd, eulerEval]
    | cons b q => simp only [padd, eulerEval, eval_add, ih, Nat.mul_add]; omega

theorem euler_scale (x a : Nat) (p : List Nat) :
    eulerEval x (scale a p) = a*eulerEval x p := by
  induction p with
  | nil => simp [scale, eulerEval]
  | cons c p ih =>
    simp only [scale, List.map_cons, eulerEval, eval_scale, ih, Nat.mul_add]
    rw [Nat.mul_left_comm x a]
    rw [Nat.mul_left_comm x a]

theorem euler_mul (x : Nat) (p q : List Nat) :
    eulerEval x (pmul p q) = eulerEval x p*peval x q+peval x p*eulerEval x q := by
  induction p with
  | nil => simp [pmul, eulerEval, peval]
  | cons a p ih =>
    simp only [pmul, euler_add, euler_scale, eulerEval, eval_mul, ih, peval,
      Nat.mul_add, Nat.add_mul, Nat.mul_assoc]
    ac_rfl

theorem euler_F_succ (x t : Nat) : eulerEval x (F (t+1)) =
    (1+2*peval x (F t))*eulerEval x (F t) := by
  simp only [F, euler_add, euler_mul]
  grind

theorem eval_eq_of_coeff (p q : List Nat) (h : ∀ i, p.getD i 0 = q.getD i 0) (x : Nat) :
    peval x p = peval x q := by
  induction p generalizing q with
  | nil =>
    induction q with
    | nil => rfl
    | cons a q ih =>
      have hz := h 0
      simp only [List.getD_nil, List.getD_cons_zero] at hz
      have ht : ∀ i, ([] : List Nat).getD i 0 = q.getD i 0 := by
        intro i
        simpa using h (i+1)
      simp [peval, ← hz, ← ih ht]
  | cons a p ih =>
    cases q with
    | nil =>
      have hz := h 0
      simp only [List.getD_nil, List.getD_cons_zero] at hz
      have ht : ∀ i, p.getD i 0 = ([] : List Nat).getD i 0 := by
        intro i
        simpa using h (i+1)
      simp [peval, hz, ih [] ht]
    | cons b q =>
      have hz := h 0
      simp only [List.getD_cons_zero] at hz
      have ht : ∀ i, p.getD i 0 = q.getD i 0 := by
        intro i
        simpa only [List.getD_cons_succ] using h (i+1)
      simp [peval, hz, ih q ht]

theorem coeff_eq_of_eval (p q : List Nat) (h : ∀ x, peval x p = peval x q) (i : Nat) :
    p.getD i 0 = q.getD i 0 := by
  let b := peval 1 p+peval 1 q+1
  have hb : 0 < b := by unfold b; omega
  have hp : peval 1 p < b := by unfold b; omega
  have hq : peval 1 q < b := by unfold b; omega
  rw [← digit_eval b p hb hp i, h b, digit_eval b q hb hq i]

theorem eval_degree_slack (d : Nat) (p : List Nat) (hd : p.length ≤ d+1) (x : Nat) :
    peval x (degreeSlack d p) + eulerEval x p = d*peval x p := by
  have hc : ∀ i, (padd (degreeSlack d p) (euler p)).getD i 0 = (scale d p).getD i 0 := by
    intro i
    rw [coeff_add, coeff_degreeSlack, coeff_euler, coeff_scale]
    by_cases hi : i ≤ d
    · rw [← Nat.add_mul, Nat.sub_add_cancel hi]
    · have hzero := getD_zero_of_length p i (by omega)
      rw [hzero]
      simp
  have he := eval_eq_of_coeff _ _ hc x
  rwa [eval_add, eval_euler, eval_scale] at he

/-- The nonconstant part of F_t/x. Its coefficient in degree j>=1 is a_(t,j+1). -/
def H : Nat → List Nat
  | 0 => []
  | t+1 => padd (pmul (padd [1] (F t)) (H t)) (F t)

theorem H_eval (x t : Nat) : peval x (F t) = x*(1+peval x (H t)) := by
  induction t with
  | zero => simp [F, H, peval]
  | succ t ih =>
    simp only [F, H, eval_add, eval_mul, peval, Nat.mul_zero, Nat.add_zero]
    let f := peval x (F t)
    let h := peval x (H t)
    change f+f*f = x*(1+((1+f)*h+f))
    change f=x*(1+h) at ih
    grind

theorem H_coeff (t j : Nat) (hj : 1 ≤ j) : (H t).getD j 0 = (F t).getD (j+1) 0 := by
  have hc := coeff_eq_of_eval (0::padd [1] (H t)) (F t) (fun x => by
    simp only [peval, eval_add, Nat.mul_zero, Nat.add_zero, Nat.zero_add]; exact (H_eval x t).symm) (j+1)
  simp only [List.getD_cons_succ, coeff_add] at hc
  have hzero : ([1] : List Nat).getD j 0 = 0 := getD_zero_of_length [1] j (by simpa using hj)
  rw [hzero, Nat.zero_add] at hc
  exact hc

/-- Upper-ratio witness, without signed coefficients. -/
def upperSlack : Nat → List Nat
  | 0 => []
  | t+1 => padd (pmul (padd [1] (scale 2 (F t))) (upperSlack t))
      (scale (2*(2^t-1)) (0::F t))

theorem upper_identity (x t : Nat) :
    (1+2*x)*eulerEval x (F t)+peval x (upperSlack t) = 2*(2^t)*x*peval x (F t)+x := by
  induction t with
  | zero => simp only [F, upperSlack, eulerEval, peval, Nat.mul_zero, Nat.add_zero, Nat.zero_add, Nat.pow_zero, Nat.mul_one]; grind
  | succ t ih =>
    rw [euler_F_succ]
    simp only [upperSlack, F, eval_add, eval_mul, eval_scale, peval, Nat.mul_zero, Nat.add_zero,
      Nat.zero_add, Nat.pow_succ]
    let d := 2^t
    let f := peval x (F t)
    let z := eulerEval x (F t)
    let u := peval x (upperSlack t)
    change (1+2*x)*((1+2*f)*z) + ((1+2*f)*u+2*(d-1)*(x*f)) = 2*(d*2)*x*(f+f*f)+x
    change (1+2*x)*z+u = 2*d*x*f+x at ih
    have hd : 0 < d := Nat.pow_pos (by decide)
    calc
      _ = (1+2*f)*((1+2*x)*z+u)+2*(d-1)*(x*f) := by
        simp only [Nat.mul_add, Nat.mul_assoc]; ac_rfl
      _ = (1+2*f)*(2*d*x*f+x)+2*(d-1)*(x*f) := by rw [ih]
      _ = 2*(d*2)*x*(f+f*f)+x := by
        have hs : d-1+1=d := by omega
        grind

theorem upper_ratio (t j : Nat) (hj : 1 ≤ j) :
    (j+1)*(F t).getD (j+1) 0 + 2*j*(F t).getD j 0 ≤ 2*(2^t)*(F t).getD j 0 := by
  let p := padd (pmul [1,2] (euler (F t))) (upperSlack t)
  let q := padd (scale (2*(2^t)) (0::F t)) [0,1]
  have he : ∀ x, peval x p = peval x q := by
    intro x
    simp only [p, q, eval_add, eval_mul, eval_euler, eval_scale, peval, Nat.mul_zero, Nat.add_zero,
      Nat.zero_add, Nat.mul_one]
    rw [Nat.mul_comm x 2, ← Nat.mul_assoc]
    exact upper_identity x t
  have hc := coeff_eq_of_eval p q he (j+1)
  simp only [p, q, coeff_add, coeff_scale, pmul, List.getD_cons_succ, coeff_euler, Nat.one_mul] at hc
  cases j with
  | zero => omega
  | succ j =>
    simp only [List.getD_cons_succ, List.getD_nil, Nat.add_zero] at hc
    rw [show (fun x : Nat => x) = (fun x => 1*x) by funext x; simp] at hc
    rw [coeff_scale, Nat.one_mul, coeff_euler] at hc
    rw [Nat.mul_assoc]
    omega

/-- Discrete convex-envelope lower ratio witness. For every integer r>=0,
    d*a_(j+1) + 2^r*j*a_j >= (r+1)*d*a_j. -/
def lowerSlack : Nat → Nat → List Nat
  | 0, r => [0,2^r-(r+1)]
  | t+1, 0 => padd (pmul (scale 2 (padd [1] (F t))) (lowerSlack t 0))
      (padd (scale (2^t) (F t)) (degreeSlack (2^t) (F t)))
  | t+1, r+1 => padd (scale 2 (lowerSlack t r))
      (pmul (scale 2 (F t)) (lowerSlack t (r+1)))

theorem one_add_le_pow_two (r : Nat) : r+1 ≤ 2^r := by
  induction r with
  | zero => decide
  | succ r ih => rw [Nat.pow_succ]; omega

theorem lower_identity (x t r : Nat) :
    (r+1)*(2^t)*peval x (F t)+peval x (lowerSlack t r) =
      (2^t)*peval x (H t)+(2^r)*eulerEval x (F t) := by
  induction t generalizing r with
  | zero =>
    simp only [F, H, lowerSlack, peval, eulerEval, Nat.pow_zero, Nat.mul_zero,
      Nat.add_zero, Nat.zero_add, Nat.mul_one]
    have hp := one_add_le_pow_two r
    have he := Nat.sub_add_cancel hp
    grind
  | succ t ih =>
    rw [euler_F_succ]
    cases r with
    | zero =>
      simp only [F, H, lowerSlack, eval_add, eval_mul, eval_scale, peval,
        Nat.mul_zero, Nat.add_zero, Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.zero_add]
      let d := 2^t
      let f := peval x (F t)
      let z := eulerEval x (F t)
      let h := peval x (H t)
      let c := peval x (lowerSlack t 0)
      let s := peval x (degreeSlack d (F t))
      change (d*2)*(f+f*f)+(2*(1+f)*c+(d*f+s)) =
        (d*2)*((1+f)*h+f)+(1+2*f)*z
      have hdeg := eval_degree_slack d (F t) (by rw [length_F]; exact Nat.le_refl _) x
      change s+z=d*f at hdeg
      have hi := ih 0
      simp only [Nat.zero_add, Nat.one_mul, Nat.pow_zero] at hi
      change d*f+c=d*h+z at hi
      grind
    | succ r =>
      simp only [F, H, lowerSlack, eval_add, eval_mul, eval_scale, peval,
        Nat.mul_zero, Nat.add_zero, Nat.pow_succ]
      let d := 2^t
      let f := peval x (F t)
      let z := eulerEval x (F t)
      let h := peval x (H t)
      let c := peval x (lowerSlack t r)
      let c' := peval x (lowerSlack t (r+1))
      let p := 2^r
      change (r+1+1)*(d*2)*(f+f*f)+(2*c+(2*f)*c') =
        (d*2)*((1+f)*h+f)+(p*2)*((1+2*f)*z)
      have hi := ih r
      change (r+1)*d*f+c=d*h+p*z at hi
      have hi' := ih (r+1)
      rw [Nat.pow_succ] at hi'
      change (r+1+1)*d*f+c'=d*h+(p*2)*z at hi'
      grind

theorem lower_ratio (t r j : Nat) (hj : 1 ≤ j) :
    (r+1)*(2^t)*(F t).getD j 0 ≤ (2^t)*(F t).getD (j+1) 0 + (2^r)*j*(F t).getD j 0 := by
  let p := padd (scale ((r+1)*(2^t)) (F t)) (lowerSlack t r)
  let q := padd (scale (2^t) (H t)) (scale (2^r) (euler (F t)))
  have he : ∀ x, peval x p = peval x q := by
    intro x
    simp only [p, q, eval_add, eval_scale, eval_euler]
    exact lower_identity x t r
  have hc := coeff_eq_of_eval p q he j
  simp only [p, q, coeff_add, coeff_scale, coeff_euler, H_coeff t j hj, Nat.mul_assoc] at hc ⊢
  omega

theorem lower_endpoint (t j : Nat) (hj : 1 ≤ j) (h : 2*j ≤ 2^t) :
    (F t).getD j 0 ≤ (F t).getD (j+1) 0 := by
  have hr := lower_ratio t 1 j hj
  have hmul := Nat.mul_le_mul_right ((F t).getD j 0) h
  have hd : 0 < 2^t := Nat.pow_pos (by decide)
  have he : (2^t)*(F t).getD j 0 ≤ (2^t)*(F t).getD (j+1) 0 := by
    simp only [Nat.pow_one, Nat.reduceAdd, Nat.mul_assoc] at hr hmul
    omega
  exact Nat.le_of_mul_le_mul_left he hd

theorem upper_endpoint (t j : Nat) (h : 2*(2^t)-1 ≤ 3*j) :
    (F t).getD (j+1) 0 ≤ (F t).getD j 0 := by
  have hd : 0 < 2^t := Nat.pow_pos (by decide)
  have hj : 1 ≤ j := by omega
  have hr := upper_ratio t j hj
  have hh : 2*(2^t) ≤ (j+1)+2*j := by omega
  have hmul := Nat.mul_le_mul_right ((F t).getD j 0) hh
  rw [Nat.add_mul] at hmul
  have he : (j+1)*(F t).getD (j+1) 0 ≤ (j+1)*(F t).getD j 0 := by omega
  exact Nat.le_of_mul_le_mul_left he (by omega)

/-- The only remaining assumptions in this formalization of the original
    are the large-iterate central log-concavity inequalities. -/
theorem unimodal_of_central_LC
    (hlc : ∀ t, 13 ≤ t → ∀ i, 49*(2^t) ≤ 100*i → 100*i ≤ 68*(2^t) →
      (F t).getD (i-1) 0 * (F t).getD (i+1) 0 ≤ (F t).getD i 0 * (F t).getD i 0) :
    ∀ t, Unimodal (fun i => (E t).getD i 0) (2^t) := by
  apply all_of_large_windows
  · intro t _ i hi hd; exact lower_endpoint t i hi hd
  · intro t _ i hi _; exact upper_endpoint t i hi
  · exact hlc

#print axioms upper_identity
#print axioms upper_ratio
#print axioms lower_identity
#print axioms lower_ratio
#print axioms lower_endpoint
#print axioms upper_endpoint
#print axioms unimodal_of_central_LC
end Euclid86
