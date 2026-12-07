import Std

/- Integer polynomials represented by finite expressions. The constructors generate
exactly Z[X]: constants, X, sum, product. Negative constants allow subtraction. -/
namespace NilpotentOrbit
inductive Poly where
  | C : Int → Poly
  | X : Poly
  | add : Poly → Poly → Poly
  | mul : Poly → Poly → Poly
  deriving Repr

def Poly.eval : Poly → Int → Int
  | .C c, _ => c
  | .X, x => x
  | .add p q, x => p.eval x + q.eval x
  | .mul p q, x => p.eval x * q.eval x

def Poly.neg (p : Poly) : Poly := .mul (.C (-1)) p
def Poly.sub (p q : Poly) : Poly := .add p q.neg

theorem eval_neg (p : Poly) (x : Int) : p.neg.eval x = -p.eval x := by
  simp [Poly.neg, Poly.eval]
theorem eval_sub (p q : Poly) (x : Int) : (p.sub q).eval x = p.eval x - q.eval x := by
  simp [Poly.sub, Poly.eval, eval_neg, Int.sub_eq_add_neg]

def Poly.quot (p : Poly) (a : Int) : Poly :=
  match p with
  | .C _ => .C 0
  | .X => .C 1
  | .add p q => .add (p.quot a) (q.quot a)
  | .mul p q => .add (.mul (p.quot a) q) (.mul (.C (p.eval a)) (q.quot a))

theorem diff_factor (p : Poly) (a x : Int) :
    p.eval x - p.eval a = (x-a) * (p.quot a).eval x := by
  induction p with
  | C c => simp [Poly.eval, Poly.quot]
  | X => simp [Poly.eval, Poly.quot]
  | add p q hp hq =>
    simp only [Poly.eval, Poly.quot]
    grind
  | mul p q hp hq =>
    simp only [Poly.eval, Poly.quot]
    grind

theorem eval_diff_dvd (p : Poly) (a x : Int) : (x-a) ∣ (p.eval x - p.eval a) :=
  ⟨(p.quot a).eval x, diff_factor p a x⟩

def falling (r : Int) : Nat → Poly
  | 0 => .C 1
  | k+1 => .mul (.add .X (.C (-r))) (falling (r+1) k)

theorem eval_falling_succ (r x : Int) (k : Nat) :
    (falling r (k+1)).eval x = (x-r) * (falling (r+1) k).eval x := by
  simp [falling, Poly.eval, Int.sub_eq_add_neg]

theorem factor_falling (p : Poly) (r : Int) (k : Nat)
    (hz : ∀ i : Nat, i < k → p.eval (r+i) = 0) :
    ∃ q : Poly, ∀ x : Int, p.eval x = (falling r k).eval x * q.eval x := by
  induction k generalizing p r with
  | zero => exact ⟨p, by simp [falling, Poly.eval]⟩
  | succ k ih =>
    have hr : p.eval r = 0 := by simpa using hz 0 (Nat.zero_lt_succ k)
    have hq : ∀ i : Nat, i < k → (p.quot r).eval (r+1+i) = 0 := by
      intro i hi
      have he := hz (i+1) (by omega)
      have heq : r+↑(i+1) = r+1+↑i := by omega
      have he' : p.eval (r+1+i) = 0 := by rwa [heq] at he
      have hd := diff_factor p r (r+1+i)
      rw [hr, he'] at hd
      have hn : r+1+↑i-r ≠ 0 := by omega
      have hm : (r+1+↑i-r) * (p.quot r).eval (r+1+i) = 0 := by omega
      exact (Int.mul_eq_zero.mp hm).resolve_left hn
    obtain ⟨q,hq'⟩ := ih (p.quot r) (r+1) hq
    refine ⟨q, ?_⟩
    intro x
    have hd := diff_factor p r x
    rw [hr, Int.sub_zero, hq' x] at hd
    rw [eval_falling_succ]
    grind

def fact : Nat → Nat
  | 0 => 1
  | k+1 => (k+1) * fact k

theorem fact_pos (k : Nat) : 0 < fact k := by
  induction k with
  | zero => decide
  | succ k ih => exact Nat.mul_pos (Nat.zero_lt_succ k) ih

theorem fact_ge (k : Nat) : k ≤ fact k := by
  cases k with
  | zero => simp [fact]
  | succ k =>
    have h := fact_pos k
    simp only [fact]
    exact Nat.le_mul_of_pos_right (k+1) h

theorem eval_falling_end (r : Int) (k : Nat) :
    (falling r k).eval (r+k) = (fact k : Int) := by
  induction k generalizing r with
  | zero => simp [falling, fact, Poly.eval]
  | succ k ih =>
    rw [eval_falling_succ]
    have harg : r+↑(k+1) = r+1+↑k := by omega
    rw [harg, ih (r+1)]
    simp only [fact, Int.natCast_mul]
    have hcoef : r+1+↑k-r = ↑(k+1) := by omega
    rw [hcoef]

theorem eval_falling_root (r : Int) (k i : Nat) (hi : i < k) :
    (falling r k).eval (r+i) = 0 := by
  induction k generalizing r i with
  | zero => omega
  | succ k ih =>
    rw [eval_falling_succ]
    cases i with
    | zero => simp
    | succ i =>
      have harg : r+↑(i+1) = r+1+↑i := by omega
      rw [harg, ih (r+1) i (by omega)]
      simp

def orbit (p : Poly) (r : Int) : Nat → Int
  | 0 => r
  | n+1 => p.eval (orbit p r n)

theorem orbit_add (p : Poly) (r : Int) (m n : Nat) :
    orbit p r (m+n) = orbit p (orbit p r m) n := by
  induction n with
  | zero => simp [orbit]
  | succ n ih =>
    change p.eval (orbit p r (m+n)) = p.eval (orbit p (orbit p r m) n)
    rw [ih]

def FirstHit (p : Poly) (r : Int) (m : Nat) : Prop :=
  m > 0 ∧ orbit p r m = 0 ∧ ∀ i : Nat, i < m → orbit p r i ≠ 0

def Run (p : Poly) (r : Int) (k : Nat) : Prop :=
  (∀ i : Nat, i < k → p.eval (r+i) = r+i+1) ∧ p.eval (r+k) ≠ r+k+1

theorem run_iter (p : Poly) (r : Int) (k : Nat) (h : Run p r k) :
    ∀ i : Nat, i ≤ k → orbit p r i = r+i := by
  intro i hi
  induction i with
  | zero => simp [orbit]
  | succ i ih =>
    simp only [orbit]
    rw [ih (by omega), h.1 i (by omega)]
    omega

theorem step_dvd_orbit (p : Poly) (x : Int) (n : Nat) :
    (p.eval x-x) ∣ (orbit p x n - x) := by
  induction n with
  | zero => simp [orbit, Int.dvd_zero]
  | succ n ih =>
    have h := Int.dvd_trans ih (eval_diff_dvd p x (orbit p x n))
    have h' := Int.dvd_add h (Int.dvd_refl (p.eval x-x))
    have he : p.eval (orbit p x n) - p.eval x + (p.eval x-x) = orbit p x (n+1)-x := by
      simp only [orbit]; omega
    rwa [he] at h'

theorem step_dvd_hit (p : Poly) (x : Int) (n : Nat) (h : orbit p x n = 0) :
    (p.eval x-x) ∣ x := by
  have hd := step_dvd_orbit p x n
  rw [h, Int.zero_sub, Int.dvd_neg] at hd
  exact hd

theorem fixed_iter (p : Poly) (x : Int) (h : p.eval x = x) (n : Nat) : orbit p x n = x := by
  induction n with
  | zero => rfl
  | succ n ih => simp [orbit, ih, h]

theorem step_abs_le (p : Poly) (x : Int) (n : Nat) (hx : 0 < x)
    (h : orbit p x n = 0) : (p.eval x-x).natAbs ≤ x.natAbs := by
  have hd := Int.natAbs_dvd_natAbs.mpr (step_dvd_hit p x n h)
  exact Nat.le_of_dvd (Int.natAbs_pos.mpr (by omega)) hd

def witness (r : Int) (k : Nat) (c : Int) : Poly :=
  .sub (.add .X (.C 1)) (.mul (.C c) (falling r k))

theorem witness_run (r : Int) (k : Nat) (c : Int) (hc : c ≠ 0) :
    Run (witness r k c) r k := by
  constructor
  · intro i hi
    simp [witness, eval_sub, Poly.eval, eval_falling_root r k i hi]
  · intro he
    simp only [witness, eval_sub, Poly.eval, eval_falling_end] at he
    have hn : c * (fact k : Int) = 0 := by omega
    exact (Int.mul_eq_zero.mp hn).elim hc (by have hp := fact_pos k; omega)

theorem witness_first_hit (r : Int) (k : Nat) (c : Int)
    (hr : 0 < r) (hc : c ≠ 0) (he : r+↑k+1 = c*(fact k : Int)) :
    FirstHit (witness r k c) r (k+1) := by
  have hrun := witness_run r k c hc
  have hiter := run_iter _ _ _ hrun
  refine ⟨by omega, ?_, ?_⟩
  · change (witness r k c).eval (orbit (witness r k c) r k) = 0
    rw [hiter k (Nat.le_refl k)]
    simp only [witness, eval_sub, Poly.eval, eval_falling_end]
    omega
  · intro i hi
    rw [hiter i (by omega)]
    omega

def threshold (k : Nat) : Int := (fact k : Int) - k - 1

theorem threshold_step (k : Nat) (hk : k ≥ 2) : threshold k < threshold (k+1) := by
  have hp := fact_ge k
  simp only [threshold, fact, Int.natCast_mul]
  have h : (2:Int) ≤ fact k := by omega
  have hk' : (3:Int) ≤ ↑(k+1) := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hk' (show (0:Int) ≤ ↑(fact k) by omega)
  omega

theorem threshold_mono (i j : Nat) (hi : i ≥ 2) (hij : i ≤ j) : threshold i ≤ threshold j := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases h : i = j+1
    · simp [h]
    · have hle := ih (by omega)
      have hs := threshold_step j (by omega)
      omega

theorem counterexample_r (k : Nat) (hk : k ≥ 3) :
    let r : Int := 2*(fact k : Int)-k-1
    0 < r ∧ threshold k < r ∧ r < threshold (k+1) ∧
    (∀ s : Nat, s ≥ 3 → r ≠ threshold s) ∧
    Run (witness r k 2) r k ∧ FirstHit (witness r k 2) r (k+1) := by
  dsimp
  have hp := fact_ge k
  have hpos : (0:Int) < ↑(fact k) := by omega
  have hr : 0 < 2*(fact k : Int)-↑k-1 := by omega
  have hlow : threshold k < 2*(fact k : Int)-↑k-1 := by simp [threshold]; omega
  have hhigh : 2*(fact k : Int)-↑k-1 < threshold (k+1) := by
    simp only [threshold, fact, Int.natCast_mul]
    have hk' : (4:Int) ≤ ↑(k+1) := by omega
    have hmul := Int.mul_le_mul_of_nonneg_right hk' (show (0:Int) ≤ ↑(fact k) by omega)
    omega
  refine ⟨hr, hlow, hhigh, ?_, witness_run _ _ _ (by decide), witness_first_hit _ _ _ hr (by decide) (by omega)⟩
  intro s hs he
  by_cases hsk : s ≤ k
  · have hm := threshold_mono s k (by omega) hsk
    omega
  · have hm := threshold_mono (k+1) s (by omega) (by omega)
    omega

-- This is the literal negation of the proposed uniform bound, including the exclusion.
theorem no_universal_bound (B : Nat) :
    ∃ (r : Int) (k : Nat) (p : Poly), 0 < r ∧ B < k ∧
      (∀ s : Nat, s ≥ 3 → r ≠ threshold s) ∧
      Run p r k ∧ FirstHit p r (k+1) := by
  let k := B+3
  let r : Int := 2*(fact k : Int)-k-1
  have h := counterexample_r k (by dsimp [k]; omega)
  exact ⟨r,k,witness r k 2,h.1,by dsimp [k]; omega,h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2⟩

theorem fact_mono (i j : Nat) (h : i ≤ j) : fact i ≤ fact j := by
  induction j with
  | zero =>
    have hi : i=0 := by omega
    simp [hi]
  | succ j ih =>
    by_cases hi : i=j+1
    · simp [hi]
    · have h1 := ih (by omega)
      have h2 : fact j ≤ fact (j+1) := by
        simp only [fact]
        exact Nat.le_mul_of_pos_left (fact j) (by omega)
      omega

theorem fact_ge_six_mul (k : Nat) (hk : k ≥ 4) : 6*k ≤ fact k := by
  cases k with
  | zero => omega
  | succ j =>
    have h := fact_mono 3 j (by omega)
    have h6 : 6 ≤ fact j := by simpa [fact] using h
    simp only [fact]
    have hm := Nat.mul_le_mul_left (j+1) h6
    omega

theorem three_factor_bound (k : Nat) (hk : k ≥ 3) (a d c : Int)
    (ha : 0 < a) (hal : a < (fact (k+1) : Int)-2)
    (hd : d=1+(fact k : Int)*c) (hc : c ≠ 0)
    (hdlo : -a ≤ d) (hdhi : d ≤ a) :
    (↑((d+1)*(d+2)*(d+3)).natAbs : Int) > a+d+1 := by
  let F : Int := fact k
  have hf6 : F ≥ 6 := by
    have h := fact_mono 3 k hk
    change (6:Nat) ≤ fact k at h
    dsimp [F]; omega
  have hf : F ≥ ↑k := by
    have h := fact_ge k
    dsimp [F]; omega
  have ha' : a < (↑k+1)*F-2 := by
    simp only [fact, Int.natCast_mul] at hal
    dsimp [F]; simpa using hal
  have hd' : d=1+F*c := hd
  by_cases hcp : c > 0
  · have hmul := Int.mul_le_mul_of_nonneg_left (show (1:Int) ≤ c by omega) (show 0 ≤ F by omega)
    have hD : F+1 ≤ d := by omega
    have h1 := Int.mul_le_mul_of_nonneg_right (show F ≤ d+1 by omega) (show 0 ≤ F by omega)
    have h2 := Int.mul_le_mul_of_nonneg_left (show F ≤ d+2 by omega) (show 0 ≤ d+1 by omega)
    have h12 : F*F ≤ (d+1)*(d+2) := by omega
    have hk2 : (2:Int)*(↑k+1) ≤ F*F := by
      have hm := Int.mul_le_mul_of_nonneg_right (show (3:Int) ≤ F by omega) (show 0 ≤ F by omega)
      omega
    have h3 := Int.mul_le_mul_of_nonneg_right (show 2*(↑k+1) ≤ (d+1)*(d+2) by omega) (show 0 ≤ F by omega)
    have h4 := Int.mul_le_mul_of_nonneg_left (show F ≤ d+3 by omega) (show 0 ≤ (d+1)*(d+2) by exact Int.mul_nonneg (by omega) (by omega))
    have hpos : 0 ≤ (d+1)*(d+2)*(d+3) := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
    rw [Int.natAbs_of_nonneg hpos]
    have hmul' : 2*(↑k+1)*F = 2*((↑k+1)*F) := by grind
    omega
  · have hmul := Int.mul_le_mul_of_nonneg_left (show c ≤ (-1:Int) by omega) (show 0 ≤ F by omega)
    have hD : d ≤ 1-F := by omega
    have hpos : 0 ≤ (-d-1)*(-d-2)*(-d-3) := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
    have hneg : -((d+1)*(d+2)*(d+3)) = (-d-1)*(-d-2)*(-d-3) := by grind
    have habs : (↑((d+1)*(d+2)*(d+3)).natAbs : Int) = (-d-1)*(-d-2)*(-d-3) := by
      rw [← Int.natAbs_neg ((d+1)*(d+2)*(d+3)), hneg, Int.natAbs_of_nonneg hpos]
    rw [habs]
    by_cases hk3 : k=3
    · have hF : F=6 := by simp [F,hk3,fact]
      have h1 := Int.mul_le_mul_of_nonneg_right (show (4:Int) ≤ -d-1 by omega) (show 0 ≤ (3:Int) by decide)
      have h2 := Int.mul_le_mul_of_nonneg_left (show (3:Int) ≤ -d-2 by omega) (show 0 ≤ -d-1 by omega)
      have h12 : 12 ≤ (-d-1)*(-d-2) := by omega
      have h3 := Int.mul_le_mul_of_nonneg_right h12 (show 0 ≤ (2:Int) by decide)
      have h4 := Int.mul_le_mul_of_nonneg_left (show (2:Int) ≤ -d-3 by omega) (show 0 ≤ (-d-1)*(-d-2) by omega)
      have hA : a < 22 := by simpa [hk3,hF] using ha'
      omega
    · have h6k : 6*(↑k:Int) ≤ F := by
        have h := fact_ge_six_mul k (by omega)
        dsimp [F]; omega
      have h1 := Int.mul_le_mul_of_nonneg_right (show (2:Int) ≤ -d-1 by omega) (show 0 ≤ -d-2 by omega)
      have h12 : F ≤ (-d-1)*(-d-2) := by omega
      have h3 := Int.mul_le_mul_of_nonneg_right h12 (show 0 ≤ -d-3 by omega)
      have h4 := Int.mul_le_mul_of_nonneg_left (show 2*(↑k+1) ≤ -d-3 by omega) (show 0 ≤ F by omega)
      have hmul' : F*(2*(↑k+1)) = 2*((↑k+1)*F) := by grind
      omega

theorem run_at_threshold_terminal (p : Poly) (r : Int) (k m : Nat)
    (hr : 0 < r) (hk : k ≥ 3) (hhi : r < threshold (k+1))
    (hrun : Run p r k) (hhit : FirstHit p r m) :
    m=k+1 ∧ (fact k : Int) ∣ (r+↑k+1) := by
  have hiter := run_iter p r k hrun
  have hmk : k < m := by
    by_cases hn : k<m
    · exact hn
    · have he := hiter m (by omega)
      have hz := hhit.2.1
      omega
  let a : Int := r+↑k
  let d : Int := p.eval a-a
  let y : Int := a+d
  have ha : 0 < a := by dsimp [a]; omega
  have ha' : a < (fact (k+1) : Int)-2 := by
    dsimp [a]; simp only [threshold] at hhi; omega
  have hm : orbit p a (m-k) = 0 := by
    have ht := orbit_add p r k (m-k)
    have hsum : k+(m-k)=m := by omega
    rw [hsum, hhit.2.1, hiter k (Nat.le_refl k)] at ht
    exact ht.symm
  have hD := step_abs_le p a (m-k) ha hm
  have hdlo : -a ≤ d := by dsimp [d]; omega
  have hdhi : d ≤ a := by dsimp [d]; omega
  have hne : d≠1 := by dsimp [d,a]; have h := hrun.2; omega
  let g : Poly := p.sub (.add .X (.C 1))
  have hg : ∀ i : Nat, i<k → g.eval (r+i)=0 := by
    intro i hi
    simp [g,eval_sub,Poly.eval,hrun.1 i hi]
  obtain ⟨q,hq⟩ := factor_falling g r k hg
  have hqa := hq a
  have hfe : (falling r k).eval a = fact k := eval_falling_end r k
  rw [hfe] at hqa
  have hdq : d=1+(fact k : Int)*q.eval a := by
    simp only [g,eval_sub,Poly.eval] at hqa
    dsimp [d]; omega
  have hqc : q.eval a≠0 := by intro h; rw [h,Int.mul_zero] at hdq; omega
  have hy0 : 0 ≤ y := by dsimp [y]; omega
  have hpy : p.eval a = y := by dsimp [y,d]; omega
  by_cases hy : y=0
  · have hhitk : orbit p r (k+1)=0 := by
      change p.eval (orbit p r k)=0
      rw [hiter k (Nat.le_refl k)]
      exact hpy.trans hy
    have hme : m=k+1 := by
      by_cases hmn : m=k+1
      · exact hmn
      · have hn := hhit.2.2 (k+1) (by omega)
        exact False.elim (hn hhitk)
    refine ⟨hme, ?_⟩
    refine ⟨-(q.eval a), ?_⟩
    dsimp [y] at hy
    dsimp [a] at hy
    grind
  · exfalso
    have hypos : 0 < y := by omega
    have hm' : orbit p y (m-k-1)=0 := by
      have ht := orbit_add p a 1 (m-k-1)
      have hsum : 1+(m-k-1)=m-k := by omega
      rw [hsum,hm] at ht
      have he : orbit p a 1=y := by simpa [orbit] using hpy
      rw [he] at ht
      exact ht.symm
    let e : Int := p.eval y-y
    have heabs := step_abs_le p y (m-k-1) hypos hm'
    have heD : e.natAbs ≤ y.natAbs := heabs
    have hde : d ∣ e := by
      have h := eval_diff_dvd p a y
      have hx : y-a=d := by dsimp [y]; omega
      rw [hx,hpy] at h
      exact h
    have hfact := fact_mono 3 k hk
    change 6 ≤ fact k at hfact
    have hdabs : d.natAbs > 1 := by
      have hp : (0:Int) ≤ fact k := by omega
      by_cases hcp : q.eval a > 0
      · have hm := Int.mul_le_mul_of_nonneg_left (show (1:Int) ≤ q.eval a by omega) hp
        omega
      · have hm := Int.mul_le_mul_of_nonneg_left (show q.eval a ≤ (-1:Int) by omega) hp
        omega
    have he1 : e≠1 := by
      intro he
      have h := Int.natAbs_dvd_natAbs.mpr hde
      rw [he] at h
      have h1 := Nat.le_of_dvd (show 0 < (1:Int).natAbs by decide) h
      omega
    have hg3 : ∀ i : Nat, i<3 → g.eval ((a-3)+i)=0 := by
      intro i hi
      have hj : k-3+i<k := by omega
      have hh := hg (k-3+i) hj
      have heq : r+↑(k-3+i)=a-3+↑i := by dsimp [a]; omega
      rwa [heq] at hh
    obtain ⟨q3,hq3⟩ := factor_falling g (a-3) 3 hg3
    have hf3 : (falling (a-3) 3).eval y=(d+1)*(d+2)*(d+3) := by
      simp only [falling,Poly.eval]
      dsimp [y]
      grind
    have hgval : g.eval y=e-1 := by simp [g,e,eval_sub,Poly.eval]; omega
    have hdiv : ((d+1)*(d+2)*(d+3)) ∣ (e-1) := by
      refine ⟨q3.eval y, ?_⟩
      rw [← hgval, hq3 y,hf3]
    have hdivabs := Int.natAbs_dvd_natAbs.mpr hdiv
    have hle := Nat.le_of_dvd (Int.natAbs_pos.mpr (show e-1≠0 by omega)) hdivabs
    have hele : (e-1).natAbs ≤ y.natAbs+1 := by
      have h := Int.natAbs_sub_le e 1
      omega
    have hbig := three_factor_bound k hk a d (q.eval a) ha ha' hdq hqc hdlo hdhi
    dsimp [y] at hypos heD hele
    omega

theorem exact_threshold_iff (r : Int) (k : Nat) (hr : 0 < r) (hk : k ≥ 3)
    (hhi : r < threshold (k+1)) :
    (∃ (p : Poly) (m : Nat), Run p r k ∧ FirstHit p r m) ↔
    (fact k : Int) ∣ (r+↑k+1) := by
  constructor
  · intro h
    obtain ⟨p,m,hp,hm⟩ := h
    exact (run_at_threshold_terminal p r k m hr hk hhi hp hm).2
  · intro h
    obtain ⟨c,hc⟩ := h
    have hcne : c≠0 := by intro he; rw [he,Int.mul_zero] at hc; omega
    refine ⟨witness r k c,k+1,witness_run r k c hcne,witness_first_hit r k c hr hcne ?_⟩
    grind

#print axioms exact_threshold_iff
#print axioms run_at_threshold_terminal
#print axioms no_universal_bound
#print axioms factor_falling
#print axioms step_dvd_hit
end NilpotentOrbit
