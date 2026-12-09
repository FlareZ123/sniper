import Std

/-! Independent finite weighted-moment identity for the mixed-Bell transient.
The literal power sum is reduced to factorial-weighted Stirling coefficients.
No external libraries or native evaluation are required. -/
namespace MixedBellTransientAgent80


def same (m a b : Int) : Prop := a % m = b % m

theorem same_add {m a b c d : Int} (h : same m a b) (g : same m c d) :
    same m (a+c) (b+d) := by
  unfold same at *
  rw [Int.add_emod, Int.add_emod b d, h, g]

theorem same_mul {m a b c d : Int} (h : same m a b) (g : same m c d) :
    same m (a*c) (b*d) := by
  unfold same at *
  rw [Int.mul_emod, Int.mul_emod b d, h, g]

theorem same_sub {m a b c d : Int} (h : same m a b) (g : same m c d) :
    same m (a-c) (b-d) := by
  unfold same at *
  rw [Int.sub_emod, Int.sub_emod b d, h, g]

theorem same_rfl (m a : Int) : same m a a := rfl

theorem same_zero_dvd {m a : Int} (h : m ∣ a) : same m a 0 := by
  unfold same
  simp [Int.emod_eq_zero_of_dvd h]

-- Sum of b^(N-1-j) f(j), with the upper limit not included.
def weighted (b : Int) (f : Int → Int) : Nat → Int
  | 0 => 0
  | n+1 => b * weighted b f n + f (n : Int)

theorem weighted_add (b : Int) (f g : Int → Int) (n : Nat) :
    weighted b (fun x => f x + g x) n = weighted b f n + weighted b g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [weighted, ih, Int.mul_add]; omega

theorem weighted_scale (b c : Int) (f : Int → Int) (n : Nat) :
    weighted b (fun x => c * f x) n = c * weighted b f n := by
  induction n with
  | zero => simp [weighted]
  | succ n ih =>
    simp only [weighted, ih, Int.mul_add]
    rw [← Int.mul_assoc b c, Int.mul_comm b c, Int.mul_assoc]

theorem weighted_sub (b : Int) (f g : Int → Int) (n : Nat) :
    weighted b (fun x => f x - g x) n = weighted b f n - weighted b g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [weighted, ih, Int.mul_sub]; omega

theorem weighted_telescope (b : Int) (f : Int → Int) (n : Nat) :
    b * weighted b f n - weighted b (fun x => f (x+1)) n =
      b^n * f 0 - f (n : Int) := by
  induction n with
  | zero => simp [weighted]
  | succ n ih =>
    simp only [weighted, Int.natCast_succ, Int.pow_succ, Int.mul_add]
    calc
      _ = b * (b * weighted b f n - weighted b (fun x => f (x+1)) n) +
          b * f (n:Int) - f ((n:Int)+1) := by
          rw [Int.mul_sub]; omega
      _ = _ := by
        rw [ih, Int.mul_sub, ← Int.mul_assoc, Int.mul_comm b (b^n)]
        omega

def falling (x : Int) : Nat → Int
  | 0 => 1
  | k+1 => (x-(k:Int)) * falling x k

def fact : Nat → Int
  | 0 => 1
  | k+1 => ((k:Int)+1) * fact k

theorem falling_shift (x : Int) (k : Nat) :
    falling (x+1) (k+1) = (x+1) * falling x k := by
  induction k with
  | zero => simp [falling]
  | succ k ih =>
    change (x+1-((k+1:Nat):Int))*falling (x+1) (k+1) = (x+1)*((x-(k:Int))*falling x k)
    rw [ih, Int.natCast_succ, show x+1-((k:Int)+1) = x-(k:Int) by omega]
    ac_rfl

theorem falling_diff (x : Int) (k : Nat) :
    falling (x+1) (k+1) - falling x (k+1) = ((k:Int)+1)*falling x k := by
  rw [falling_shift, falling]
  simp only [Int.add_mul, Int.sub_mul, Int.one_mul]
  omega

theorem falling_mul (x : Int) (k : Nat) :
    x * falling x k = falling x (k+1) + (k:Int) * falling x k := by
  simp only [falling, Int.sub_mul]; omega

theorem falling_dvd (x : Int) (k : Nat) : x ∣ falling x (k+1) := by
  induction k with
  | zero => simp [falling]
  | succ k ih =>
    obtain ⟨c, hc⟩ := ih
    refine ⟨(x-((k+1:Nat):Int))*c, ?_⟩
    change (x-((k+1:Nat):Int))*falling x (k+1) = _
    rw [hc]
    ac_rfl

theorem falling_zero (k : Nat) : falling 0 (k+1) = 0 := by
  simpa using falling_dvd 0 k

theorem weighted_const (b : Int) (N : Nat) :
    (b-1) * weighted b (fun _ => 1) N = b^N - 1 := by
  have h := weighted_telescope b (fun _ => 1) N
  rw [Int.sub_mul, Int.one_mul]
  simpa using h

theorem weighted_falling_step (b : Int) (N k : Nat) :
    (b-1) * weighted b (fun x => falling x (k+1)) N =
      ((k:Int)+1) * weighted b (fun x => falling x k) N - falling (N:Int) (k+1) := by
  have h := weighted_telescope b (fun x => falling x (k+1)) N
  have hshift : (fun x => falling (x+1) (k+1)) =
      (fun x => falling x (k+1) + ((k:Int)+1)*falling x k) := by
    funext x
    have hx := falling_diff x k
    omega
  rw [hshift, weighted_add, weighted_scale, falling_zero, Int.mul_zero, Int.zero_sub] at h
  rw [Int.sub_mul, Int.one_mul]
  omega

-- Algebraic heart: a single short factorial recursion replaces N terms.
theorem weighted_falling_mod (b : Int) (N k : Nat) :
    same (N:Int) ((b-1)^(k+1) * weighted b (fun x => falling x k) N)
      ((b^N-1) * fact k) := by
  induction k with
  | zero =>
    simp only [falling, fact, Nat.zero_add, Int.pow_one, Int.mul_one, weighted_const]
    rfl
  | succ k ih =>
    have hz : same (N:Int) (falling (N:Int) (k+1)) 0 := same_zero_dvd (falling_dvd (N:Int) k)
    have hs : same (N:Int)
        ((b-1) * weighted b (fun x => falling x (k+1)) N)
        (((k:Int)+1) * weighted b (fun x => falling x k) N) := by
      rw [weighted_falling_step]
      simpa only [Int.sub_zero] using same_sub (same_rfl (N:Int) _) hz
    have hm := same_mul (same_rfl (N:Int) ((b-1)^(k+1))) hs
    have hi := same_mul (same_rfl (N:Int) ((k:Int)+1)) ih
    unfold same at *
    rw [Int.pow_succ, Int.mul_assoc]
    rw [hm]
    have h1 : (b-1)^(k+1) * (((k:Int)+1)*weighted b (fun x => falling x k) N) =
        ((k:Int)+1) * ((b-1)^(k+1)*weighted b (fun x => falling x k) N) := by ac_rfl
    rw [h1, hi, fact]
    congr 1
    ac_rfl

-- Stirling numbers are defined by their literal ordinary recurrence.
def stirling : Nat → Nat → Int
  | 0, k => if k=0 then 1 else 0
  | n+1, 0 => 0
  | n+1, k+1 => ((k:Int)+1)*stirling n (k+1) + stirling n k

theorem stirling_high (n k : Nat) (h : n<k) : stirling n k = 0 := by
  induction n generalizing k with
  | zero => simp [stirling, show k≠0 by omega]
  | succ _n ih =>
    cases k with
    | zero => omega
    | succ k => simp [stirling, ih k (by omega), ih (k+1) (by omega)]

def sum (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sum f n + f n

theorem sum_congr {f g : Nat → Int} (n : Nat) (h : ∀ k, k<n → f k = g k) : sum f n = sum g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sum]
    rw [ih (fun k hk => h k (by omega)), h n (by omega)]

theorem sum_add (f g : Nat → Int) (n : Nat) : sum (fun k => f k+g k) n = sum f n + sum g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sum, ih]; omega

theorem sum_scale (a : Int) (f : Nat → Int) (n : Nat) : sum (fun k => a*f k) n = a*sum f n := by
  induction n with
  | zero => simp [sum]
  | succ n ih => simp [sum, ih, Int.mul_add]

theorem sum_shift (f : Nat → Int) (n : Nat) : sum f (n+1) = f 0 + sum (fun k => f (k+1)) n := by
  induction n with
  | zero => simp [sum]
  | succ n ih =>
    change sum f (n+1) + f (n+1) = f 0 + (sum (fun k => f (k+1)) n + f (n+1))
    rw [ih, Int.add_assoc]

theorem sum_mod {m : Int} {f g : Nat → Int} (n : Nat) (h : ∀ k, k<n → same m (f k) (g k)) :
    same m (sum f n) (sum g n) := by
  induction n with
  | zero => rfl
  | succ n ih => exact same_add (ih (fun k hk => h k (by omega))) (h n (by omega))

theorem weighted_sum (b : Int) (f : Nat → Int → Int) (n N : Nat) :
    weighted b (fun x => sum (fun k => f k x) n) N = sum (fun k => weighted b (f k) N) n := by
  induction n with
  | zero =>
    change weighted b (fun _ => 0) N = 0
    induction N with
    | zero => rfl
    | succ N ih => simp [weighted, ih]
  | succ n ih =>
    change weighted b (fun x => sum (fun k => f k x) n + f n x) N = _
    rw [weighted_add, ih, sum]

-- Complete moment recurrence, including the upper boundary zero.
theorem stirling_moment_recur (n : Nat) (f : Nat → Int) :
    sum (fun k => stirling (n+1) k * f k) (n+2) =
    sum (fun k => stirling n k * ((k:Int)*f k + f (k+1))) (n+1) := by
  rw [show n+2=n+1+1 by omega, sum_shift]
  simp only [stirling, Int.zero_mul, Int.zero_add]
  have he : sum (fun k => (((k:Int)+1)*stirling n (k+1)+stirling n k)*f (k+1)) (n+1) =
      sum (fun k => ((k:Int)+1)*stirling n (k+1)*f (k+1)+stirling n k*f (k+1)) (n+1) := by
    apply sum_congr
    intro k _
    rw [Int.add_mul]
  rw [he, sum_add]
  let g : Nat → Int := fun k => (k:Int)*stirling n k*f k
  have hs : sum (fun k => ((k:Int)+1)*stirling n (k+1)*f (k+1)) (n+1) = sum g (n+1) := by
    have hz : g 0 = 0 := by simp [g]
    have hh : g (n+1)=0 := by simp [g, stirling_high n (n+1) (by omega)]
    have ht := sum_shift g (n+1)
    rw [sum, hh, Int.add_zero, hz, Int.zero_add] at ht
    have hf : (fun k => g (k+1)) = (fun k : Nat => ((k:Int)+1)*stirling n (k+1)*f (k+1)) := by
      funext k
      simp [g]
    rw [hf] at ht
    exact ht.symm
  rw [hs, ← sum_add]
  apply sum_congr
  intro k _
  dsimp [g]
  rw [Int.mul_add]
  ac_rfl

theorem power_stirling (x : Int) (n : Nat) :
    x^n = sum (fun k => stirling n k * falling x k) (n+1) := by
  induction n with
  | zero => simp [sum, stirling, falling]
  | succ n ih =>
    rw [Int.pow_succ, Int.mul_comm (x^n) x, ih, ← sum_scale]
    rw [show n+1+1=n+2 by omega, stirling_moment_recur]
    apply sum_congr
    intro k _
    rw [← Int.mul_assoc, Int.mul_comm x (stirling n k), Int.mul_assoc, falling_mul]
    rw [Int.add_comm]

-- Small numerator of the generalized Fubini moment (denominator (b-1)^(n+1)).
def numerator (b : Int) (n : Nat) : Int :=
    sum (fun k => (b-1)^(n-k) * fact k * stirling n k) (n+1)

/-- All N, b, n: a congruence of the literal finite geometric power sum with
    the short Stirling numerator; neither primality nor a unit hypothesis is needed. -/
theorem weighted_power_mod (b : Int) (N n : Nat) :
    same (N:Int) ((b-1)^(n+1) * weighted b (fun x => x^n) N)
      ((b^N-1)*numerator b n) := by
  have hw : (fun x : Int => x^n) = (fun x : Int => sum (fun k => stirling n k * falling x k) (n+1)) := by
    funext x
    exact power_stirling x n
  rw [hw, weighted_sum]
  unfold numerator
  rw [← sum_scale, ← sum_scale]
  apply sum_mod
  intro k hk
  rw [weighted_scale]
  have he : n+1 = (n-k)+(k+1) := by omega
  have hh : (b-1)^(n+1) = (b-1)^(n-k)*(b-1)^(k+1) := by
    rw [he, Int.pow_add]
  have h := same_mul (same_rfl (N:Int) ((b-1)^(n-k)*stirling n k)) (weighted_falling_mod b N k)
  have hleft : (b-1)^(n+1) * (stirling n k * weighted b (fun x => falling x k) N) =
      ((b-1)^(n-k)*stirling n k) * ((b-1)^(k+1)*weighted b (fun x => falling x k) N) := by
    rw [hh]
    ac_rfl
  have hright : (b^N-1)*((b-1)^(n-k)*fact k*stirling n k) =
      ((b-1)^(n-k)*stirling n k)*((b^N-1)*fact k) := by ac_rfl
  rw [hleft, hright]
  exact h

-- Explicit finite sum bridge, so the recurrence for weighted is not an assumption.
theorem weighted_literal (b : Int) (f : Int → Int) (N : Nat) :
    weighted b f N = sum (fun j => b^(N-1-j)*f (j:Int)) N := by
  induction N with
  | zero => rfl
  | succ N ih =>
    rw [weighted, ih, sum]
    have he : N+1-1-N=0 := by omega
    simp only [he, Int.pow_zero, Int.one_mul]
    congr 1
    rw [← sum_scale]
    apply sum_congr
    intro j hj
    have h : N+1-1-j = (N-1-j)+1 := by omega
    rw [h, Int.pow_succ]
    ac_rfl

theorem same_of_dvd_sub {m a b : Int} (h : m ∣ a-b) : same m a b := by
  unfold same
  rw [Int.emod_eq_emod_iff_emod_sub_eq_zero]
  exact Int.emod_eq_zero_of_dvd h

theorem dvd_sub_of_same {m a b : Int} (h : same m a b) : m ∣ a-b := by
  unfold same at h
  exact Int.dvd_of_emod_eq_zero (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp h)

theorem same_scale_mod {m a b : Int} (c : Int) (h : same m a b) :
    same (c*m) (c*a) (c*b) := by
  obtain ⟨d,hd⟩ := dvd_sub_of_same h
  apply same_of_dvd_sub
  refine ⟨d, ?_⟩
  rw [← Int.mul_sub, hd, Int.mul_assoc]

theorem weighted_power_scaled (p b : Int) (N n : Nat) :
    same (p*(N:Int)) ((b-1)^(n+1)*p^n*weighted b (fun x => x^n) N)
      ((b^N-1)*p^n*numerator b n) := by
  cases n with
  | zero =>
    simp only [Int.pow_zero, Int.mul_one, Nat.zero_add, Int.pow_one, numerator, sum, fact, stirling, Int.zero_add]
    rw [weighted_const]
    simp [same]
  | succ n =>
    have h := same_scale_mod p (weighted_power_mod b N (n+1))
    have g := same_mul (same_rfl (p*(N:Int)) (p^n)) h
    have hl : (b-1)^(n+1+1)*p^(n+1)*weighted b (fun x => x^(n+1)) N =
        p^n*(p*((b-1)^(n+1+1)*weighted b (fun x => x^(n+1)) N)) := by
      rw [Int.pow_succ p n]; ac_rfl
    have hr : (b^N-1)*p^(n+1)*numerator b (n+1) =
        p^n*(p*((b^N-1)*numerator b (n+1))) := by
      rw [Int.pow_succ p n]; ac_rfl
    rw [hl, hr]
    exact g

-- The actual weighted nonunit numerator after the substitution j=p*l.
def nonunitNumerator (p N n : Nat) : Int :=
    (2:Int)^(p-1)*weighted (2^p) (fun x => ((p:Int)*x)^n) N

theorem nonunit_literal (p N n : Nat) :
    nonunitNumerator p N n =
      (2:Int)^(p-1)*sum (fun j => (2^p)^(N-1-j)*((p:Int)*(j:Int))^n) N := by
  unfold nonunitNumerator
  rw [weighted_literal]

theorem int_mul_pow (x y : Int) (n : Nat) : (x*y)^n = x^n*y^n := by
  induction n with
  | zero => simp
  | succ n ih => simp only [Int.pow_succ, ih]; ac_rfl

theorem int_pow_mul (b : Int) (p N : Nat) : (b^p)^N = b^(p*N) := by
  induction N with
  | zero => simp
  | succ N ih => rw [Int.pow_succ, ih, Nat.mul_succ, Int.pow_add]

/-- Exact reduced nonunit moment congruence, valid for q=p*N and every n.
For prime powers q the factors 2^p-1 and 2^q-1 are units. -/
theorem literal_nonunit_mod (p N n : Nat) :
    same ((p*N:Nat):Int) (((2:Int)^p-1)^(n+1)*nonunitNumerator p N n)
      (((2:Int)^(p*N)-1)*(2:Int)^(p-1)*(p:Int)^n*numerator (2^p) n) := by
  have hw : (fun x : Int => ((p:Int)*x)^n) = (fun x : Int => (p:Int)^n*x^n) := by
    funext x
    exact int_mul_pow (p:Int) x n
  unfold nonunitNumerator
  rw [hw, weighted_scale, Int.natCast_mul]
  have h := same_mul (same_rfl ((p:Int)*(N:Int)) ((2:Int)^(p-1))) (weighted_power_scaled (p:Int) (2^p) N n)
  rw [int_pow_mul] at h
  have hl : ((2:Int)^p-1)^(n+1)*((2:Int)^(p-1)*((p:Int)^n*weighted (2^p) (fun x => x^n) N)) =
       (2:Int)^(p-1)*(((2:Int)^p-1)^(n+1)*(p:Int)^n*weighted (2^p) (fun x => x^n) N) := by ac_rfl
  have hr : ((2:Int)^(p*N)-1)*(2:Int)^(p-1)*(p:Int)^n*numerator (2^p) n =
       (2:Int)^(p-1)*(((2:Int)^(p*N)-1)*(p:Int)^n*numerator (2^p) n) := by ac_rfl
  rw [hl, hr]
  exact h

-- The numerator is odd at b=4 for every positive moment, not just finite tests.
theorem stirling_one (n : Nat) (hn : 0<n) : stirling n 1 = 1 := by
  induction n with
  | zero => omega
  | succ n ih =>
    cases n with
    | zero => rfl
    | succ n =>
      rw [stirling]
      rw [ih (by omega)]
      simp [stirling]

theorem fact_even (k : Nat) (hk : 2≤k) : same 2 (fact k) 0 := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : 2≤k
    · have h' := same_mul (same_rfl 2 ((k:Int)+1)) (ih h)
      simpa only [fact, Int.mul_zero] using h'
    · have he : k=1 := by omega
      subst k
      unfold same
      decide

theorem three_odd (n : Nat) : same 2 ((3:Int)^n) 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Int.pow_succ]
    have h := same_mul ih (show same 2 3 1 by rfl)
    simpa using h

theorem sum_single_one (n : Nat) (hn : 2≤n) :
    sum (fun k => if k=1 then 1 else 0) n = 1 := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : 2≤n
    · rw [sum, ih h, ite_eq_right (by omega : n≠1), Int.add_zero]
    · have he : n=1 := by omega
      subst n
      decide

theorem numerator_four_odd (n : Nat) (hn : 0<n) : same 2 (numerator 4 n) 1 := by
  unfold numerator
  have hsum : sum (fun k => if k=1 then 1 else 0) (n+1) = 1 := sum_single_one (n+1) (by omega)
  have h : same 2 (sum (fun k => (4-1)^(n-k)*fact k*stirling n k) (n+1))
      (sum (fun k => if k=1 then 1 else 0) (n+1)) := by
    apply sum_mod
    intro k hk
    cases k with
    | zero =>
      cases n with
      | zero => omega
      | succ n => simp [stirling, same]
    | succ k =>
      cases k with
      | zero =>
        simp only [Nat.zero_add, fact, Int.natCast_zero, Int.zero_add,
          Int.one_mul, stirling_one n hn, Int.mul_one]
        simpa using three_odd (n-1)
      | succ k =>
        have h := same_mul (same_rfl 2 ((4-1:Int)^(n-(k+1+1)))) (fact_even (k+1+1) (by omega))
        have h' := same_mul h (same_rfl 2 (stirling n (k+1+1)))
        simpa [Int.mul_zero, Int.zero_mul] using h'
  rw [hsum] at h
  exact h

#print axioms weighted_power_mod
#print axioms literal_nonunit_mod
#print axioms numerator_four_odd
end MixedBellTransientAgent80
