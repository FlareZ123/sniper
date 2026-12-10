import Std

namespace BjornerFinite2

/-- The Boolean cube, with all subsets represented by exactly n bits. -/
abbrev Cube : Nat -> Type
  | 0 => Unit
  | n+1 => Bool × Cube n

def emp : (n : Nat) -> Cube n
  | 0 => ()
  | n+1 => (false, emp n)

def join : (n : Nat) -> Cube n -> Cube n -> Cube n
  | 0, _, _ => ()
  | n+1, a, b => (a.1 || b.1, join n a.2 b.2)

def meet : (n : Nat) -> Cube n -> Cube n -> Cube n
  | 0, _, _ => ()
  | n+1, a, b => (a.1 && b.1, meet n a.2 b.2)

theorem join_emp (n : Nat) (x : Cube n) : join n (emp n) x = x := by
  induction n with
  | zero => cases x; rfl
  | succ n ih =>
    change Bool × Cube n at x
    rcases x with ⟨b,t⟩
    simp [join, emp, ih] <;> rfl

theorem join_emp_right (n : Nat) (x : Cube n) : join n x (emp n) = x := by
  induction n with
  | zero => cases x; rfl
  | succ n ih =>
    change Bool × Cube n at x
    rcases x with ⟨b,t⟩
    simp [join, emp, ih] <;> rfl

theorem join_self (n : Nat) (x : Cube n) : join n x x = x := by
  induction n with
  | zero => cases x; rfl
  | succ n ih =>
    change Bool × Cube n at x
    rcases x with ⟨b,t⟩
    simp [join, ih] <;> rfl

theorem meet_emp (n : Nat) (x : Cube n) : meet n (emp n) x = emp n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change Bool × Cube n at x
    rcases x with ⟨b,t⟩
    simp [meet, emp, ih] <;> rfl

theorem meet_emp_right (n : Nat) (x : Cube n) : meet n x (emp n) = emp n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change Bool × Cube n at x
    rcases x with ⟨b,t⟩
    simp [meet, emp, ih] <;> rfl

def Mon (n : Nat) (f : Cube n -> Rat) : Prop :=
  ∀ x y, join n x y = y -> f x <= f y

def Submod (n : Nat) (f : Cube n -> Rat) : Prop :=
  ∀ x y, f (join n x y) + f (meet n x y) <= f x + f y

abbrev restrict {n : Nat} (f : Cube (n+1) -> Rat) (b : Bool) : Cube n -> Rat :=
  fun x => f (b,x)

theorem restrict_mon {n : Nat} {f : Cube (n+1) -> Rat} (h : Mon (n+1) f) (b : Bool) :
    Mon n (restrict f b) := by
  intro x y hxy
  apply h (b,x) (b,y)
  simp [join, hxy] <;> rfl

theorem restrict_submod {n : Nat} {f : Cube (n+1) -> Rat} (h : Submod (n+1) f) (b : Bool) :
    Submod n (restrict f b) := by
  intro x y
  have hh := h (b,x) (b,y)
  cases b <;> simpa [restrict, join, meet] using hh

/-- Sum of deletion losses over selected coordinates; recursive representation
    is exactly sum over i in X of f(X)-f(X without i). -/
def lossSum : (n : Nat) -> (Cube n -> Rat) -> Cube n -> Rat
  | 0, _, _ => 0
  | n+1, f, x =>
    (if x.1 then f x - f (false,x.2) else 0) + lossSum n (restrict f x.1) x.2

def energy : (n : Nat) -> (Cube n -> Rat) -> Cube n -> Rat
  | 0, _, _ => 0
  | n+1, f, x =>
    (if x.1 then (f x - f (false,x.2)) * (f x - f (false,x.2)) else 0) +
      energy n (restrict f x.1) x.2

/-- Full finite self-bounding inequality, no normalization assumption. -/
theorem loss_bound (n : Nat) (f : Cube n -> Rat) (hs : Submod n f) (x : Cube n) :
    lossSum n f x <= f x - f (emp n) := by
  induction n with
  | zero => cases x; change 0 <= f () - f (); grind
  | succ n ih =>
    change Bool × Cube n at x
    rcases x with ⟨b,t⟩
    have ht := ih (restrict f b) (restrict_submod hs b) t
    cases b with
    | false => simpa [lossSum,restrict,emp,Rat.zero_add] using ht
    | true =>
      have h := hs (false,t) (true,emp n)
      simp [join,meet,join_emp_right,meet_emp_right] at h
      simp [lossSum,restrict,emp] at ht ⊢
      grind

/-- Each marginal increment at every base is nonnegative and at most delta. -/
def BoundedChanges : (n : Nat) -> (Cube n -> Rat) -> Rat -> Prop
  | 0, _, _ => True
  | n+1, f, d =>
    (∀ x, 0 <= f (true,x) - f (false,x) ∧ f (true,x) - f (false,x) <= d) ∧
    BoundedChanges n (restrict f false) d ∧ BoundedChanges n (restrict f true) d

/-- The n singleton increments above the empty set are at most delta. -/
def SmallSingletons : (n : Nat) -> (Cube n -> Rat) -> Rat -> Prop
  | 0, _, _ => True
  | n+1, f, d =>
    f (true,emp n) - f (false,emp n) <= d ∧ SmallSingletons n (restrict f false) d

theorem small_mono (n : Nat) (f g : Cube n -> Rat) (d : Rat)
    (h : ∀ x, f x - f (emp n) <= g x - g (emp n)) (hg : SmallSingletons n g d) :
    SmallSingletons n f d := by
  induction n with
  | zero => trivial
  | succ n ih =>
    rcases hg with ⟨h0,ht⟩
    constructor
    · have h1 := h (true,emp n)
      simp [emp] at h1
      grind
    · apply ih (restrict f false) (restrict g false) _ ht
      intro x
      simpa [restrict,emp] using h (false,x)

/-- Diminishing returns transfers singleton caps to all bases. -/
theorem changes_of_singletons (n : Nat) (f : Cube n -> Rat) (d : Rat)
    (hm : Mon n f) (hs : Submod n f) (hd : SmallSingletons n f d) :
    BoundedChanges n f d := by
  induction n with
  | zero => trivial
  | succ n ih =>
    rcases hd with ⟨h0,ht⟩
    refine ⟨?_,?_,?_⟩
    · intro t
      have hm' := hm (false,t) (true,t) (by simp [join,join_self] <;> rfl)
      have hs' := hs (false,t) (true,emp n)
      simp [join,meet,join_emp_right,meet_emp_right] at hs'
      grind
    · exact ih (restrict f false) (restrict_mon hm false) (restrict_submod hs false) ht
    · apply ih (restrict f true) (restrict_mon hm true) (restrict_submod hs true)
      apply small_mono n (restrict f true) (restrict f false) d _ ht
      intro t
      have hs' := hs (false,t) (true,emp n)
      simp [join,meet,join_emp_right,meet_emp_right] at hs'
      simp [restrict]
      grind

/-- Squared deletion energy bounded by delta times the sum of deletion losses. -/
theorem energy_loss (n : Nat) (f : Cube n -> Rat) (d : Rat)
    (h : BoundedChanges n f d) (x : Cube n) : energy n f x <= d * lossSum n f x := by
  induction n with
  | zero => simp [energy,lossSum]
  | succ n ih =>
    rcases h with ⟨hhead,hfalse,htrue⟩
    change Bool × Cube n at x
    rcases x with ⟨b,t⟩
    cases b with
    | false => simpa [energy,lossSum,Rat.zero_add] using ih (restrict f false) hfalse t
    | true =>
      have hb := hhead t
      have he := ih (restrict f true) htrue t
      have hmul := Rat.mul_le_mul_of_nonneg_right hb.2 hb.1
      simp [energy,lossSum] at he ⊢
      grind [Rat.mul_add]

/-- Product Bernoulli expectation on the exact n-bit cube. -/
def avg (p : Rat) : (n : Nat) -> (Cube n -> Rat) -> Rat
  | 0, f => f ()
  | n+1, f => (1-p) * avg p n (restrict f false) + p * avg p n (restrict f true)

def variance (p : Rat) (n : Nat) (f : Cube n -> Rat) : Rat :=
  avg p n (fun x => f x * f x) - avg p n f * avg p n f


theorem avg_mono (p : Rat) (hp : 0 <= p) (h1 : p <= 1) (n : Nat)
    (f g : Cube n -> Rat) (h : ∀ x, f x <= g x) : avg p n f <= avg p n g := by
  induction n with
  | zero => exact h ()
  | succ n ih =>
    have h0 := ih (restrict f false) (restrict g false) (fun x => h (false,x))
    have ht := ih (restrict f true) (restrict g true) (fun x => h (true,x))
    have hq : 0 <= 1-p := by grind
    have hb0 := Rat.mul_le_mul_of_nonneg_left h0 hq
    have hb1 := Rat.mul_le_mul_of_nonneg_left ht hp
    simp only [avg]
    grind

theorem avg_add (p : Rat) (n : Nat) (f g : Cube n -> Rat) :
    avg p n (fun x => f x + g x) = avg p n f + avg p n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [avg]
    rw [ih (fun x => f (false,x)) (fun x => g (false,x)),
        ih (fun x => f (true,x)) (fun x => g (true,x))]
    grind

theorem avg_sub (p : Rat) (n : Nat) (f g : Cube n -> Rat) :
    avg p n (fun x => f x - g x) = avg p n f - avg p n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [avg]
    rw [ih (fun x => f (false,x)) (fun x => g (false,x)),
        ih (fun x => f (true,x)) (fun x => g (true,x))]
    grind

theorem avg_scale (p c : Rat) (n : Nat) (f : Cube n -> Rat) :
    avg p n (fun x => c * f x) = c * avg p n f := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [avg]
    rw [ih (fun x => f (false,x)),ih (fun x => f (true,x))]
    grind

theorem avg_const (p c : Rat) (n : Nat) : avg p n (fun _ => c) = c := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [avg,ih]
    grind

/-- Exact conditional variance identity for a Bernoulli product. -/
theorem variance_split (p : Rat) (n : Nat) (f : Cube (n+1) -> Rat) :
    variance p (n+1) f = (1-p) * variance p n (restrict f false) +
      p * variance p n (restrict f true) +
      p*(1-p)*(avg p n (restrict f true) - avg p n (restrict f false))*
        (avg p n (restrict f true) - avg p n (restrict f false)) := by
  simp only [variance,avg,restrict]
  grind

theorem variance_nonneg (p : Rat) (hp : 0 <= p) (h1 : p <= 1) (n : Nat)
    (f : Cube n -> Rat) : 0 <= variance p n f := by
  induction n with
  | zero => simp only [variance,avg]; grind
  | succ n ih =>
    rw [variance_split]
    have hq : 0 <= 1-p := by grind
    have h0 := Rat.mul_nonneg hq (ih (restrict f false))
    have ht := Rat.mul_nonneg hp (ih (restrict f true))
    let a := avg p n (restrict f true) - avg p n (restrict f false)
    have ha : 0 <= a*a := by
      by_cases h : 0 <= a
      · exact Rat.mul_nonneg h h
      · have hb : 0 <= -a := by grind
        have hc := Rat.mul_nonneg hb hb
        grind
    have hd := Rat.mul_nonneg (Rat.mul_nonneg hp hq) ha
    grind [Rat.mul_assoc]

/-- Expected deletion energy, split according to the first bit. -/
theorem avg_energy_split (p : Rat) (n : Nat) (f : Cube (n+1) -> Rat) :
    avg p (n+1) (energy (n+1) f) =
      (1-p)*avg p n (energy n (restrict f false)) +
      p*avg p n (energy n (restrict f true)) +
      p*avg p n (fun t => (f (true,t)-f (false,t))*(f (true,t)-f (false,t))) := by
  have e0 : restrict (energy (n+1) f) false = energy n (restrict f false) := by
    funext t
    change 0 + energy n (restrict f false) t = energy n (restrict f false) t
    exact Rat.zero_add _
  have e1 : restrict (energy (n+1) f) true =
      (fun t => (f (true,t)-f (false,t))*(f (true,t)-f (false,t)) +
        energy n (restrict f true) t) := by
    funext t
    rfl
  simp only [avg]
  rw [e0,e1,avg_add]
  grind

/-- Exact tensorized variance bound, for all functions on a finite Bernoulli
    product. This is the finite Efron-Stein inequality in deletion form. -/
theorem variance_energy (p : Rat) (hp : 0 <= p) (h1 : p <= 1) (n : Nat)
    (f : Cube n -> Rat) : variance p n f <= (1-p)*avg p n (energy n f) := by
  induction n with
  | zero => simp only [variance,avg,energy]; grind
  | succ n ih =>
    rw [variance_split,avg_energy_split]
    have hq : 0 <= 1-p := by grind
    have hf := ih (restrict f false)
    have ht := ih (restrict f true)
    have hm0 := Rat.mul_le_mul_of_nonneg_left hf hq
    have hm1 := Rat.mul_le_mul_of_nonneg_left ht hp
    let g : Cube n -> Rat := fun t => f (true,t)-f (false,t)
    have vg := variance_nonneg p hp h1 n g
    have hmean : avg p n g = avg p n (restrict f true)-avg p n (restrict f false) := by
      exact avg_sub p n (restrict f true) (restrict f false)
    have hj : avg p n g * avg p n g <= avg p n (fun t => g t * g t) := by
      unfold variance at vg
      grind
    have hm2 := Rat.mul_le_mul_of_nonneg_left hj (Rat.mul_nonneg hp hq)
    rw [hmean] at hm2
    simp only [g] at hm2
    grind [Rat.mul_assoc,Rat.mul_comm,Rat.mul_add]

/-- Finite submodular concentration: the full unbounded-n inequality
    Var(f(X)) <= (1-p) delta E[f(X)-f(empty)] for independent Bernoulli bits. -/
theorem submodular_variance (p : Rat) (hp : 0 <= p) (h1 : p <= 1) (n : Nat)
    (f : Cube n -> Rat) (d : Rat) (hd : 0 <= d) (hm : Mon n f)
    (hs : Submod n f) (hc : SmallSingletons n f d) :
    variance p n f <= (1-p)*d*(avg p n f - f (emp n)) := by
  have hq : 0 <= 1-p := by grind
  have hchange := changes_of_singletons n f d hm hs hc
  have hpoint : ∀ x, energy n f x <= d * (f x - f (emp n)) := by
    intro x
    exact Rat.le_trans (energy_loss n f d hchange x)
      (Rat.mul_le_mul_of_nonneg_left (loss_bound n f hs x) hd)
  have he := avg_mono p hp h1 n (energy n f) (fun x => d*(f x - f (emp n))) hpoint
  rw [avg_scale,avg_sub,avg_const] at he
  have ha := variance_energy p hp h1 n f
  have hb := Rat.mul_le_mul_of_nonneg_left he hq
  grind [Rat.mul_assoc]

/-- The expected squared centered deviation is the variance. -/
theorem centered_second_moment (p : Rat) (n : Nat) (f : Cube n -> Rat) :
    avg p n (fun x => (f x - avg p n f)*(f x - avg p n f)) = variance p n f := by
  let a := avg p n f
  have he : (fun x => (f x-a)*(f x-a)) =
      (fun x => (f x*f x - (2*a)*f x) + a*a) := by
    funext x
    grind
  change avg p n (fun x => (f x-a)*(f x-a)) = variance p n f
  rw [he,avg_add,avg_sub,avg_scale,avg_const]
  unfold variance a
  grind

/-- Chebyshev in multiplied form, avoiding division and absolute-value conventions. -/
theorem chebyshev (p : Rat) (hp : 0 <= p) (h1 : p <= 1) (n : Nat)
    (f : Cube n -> Rat) (e : Rat) :
    (e*e)*avg p n (fun x => if e*e <= (f x-avg p n f)*(f x-avg p n f)
      then 1 else 0) <= variance p n f := by
  rw [← centered_second_moment p n f, ← avg_scale]
  apply avg_mono p hp h1 n
  intro x
  split
  · rename_i h
    simpa using h
  · have hs : 0 <= (f x-avg p n f)*(f x-avg p n f) := by
      by_cases h : 0 <= f x-avg p n f
      · exact Rat.mul_nonneg h h
      · have hh : 0 <= -(f x-avg p n f) := by grind
        have hm := Rat.mul_nonneg hh hh
        grind
    simpa using hs

/-- Independent Bernoulli unions have parameter 2p-p², exactly. -/
theorem avg_union (p : Rat) (n : Nat) (f : Cube n -> Rat) :
    avg p n (fun x => avg p n (fun y => f (join n x y))) =
      avg (2*p-p*p) n f := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [avg,join]
    rw [avg_add,avg_scale,avg_scale,avg_add,avg_scale,avg_scale]
    change (1-p)*((1-p)*(avg p n (fun x => avg p n (fun y => f (false,join n x y)))) +
      p*(avg p n (fun x => avg p n (fun y => f (true,join n x y))))) +
      p*((1-p)*(avg p n (fun x => avg p n (fun y => f (true,join n x y)))) +
      p*(avg p n (fun x => avg p n (fun y => f (true,join n x y))))) = _
    rw [ih (restrict f false),ih (restrict f true)]
    grind

/-- A rank gap between pair unions and individual samples yields separation. -/
theorem separation_of_gap (a b u F G g : Rat)
    (hgap : F+g <= G) (ha : a <= F+g/4) (hb : b <= F+g/4)
    (hu : G-g/4 <= u) : g <= 2*u-a-b := by grind

#print axioms loss_bound
#print axioms changes_of_singletons
#print axioms energy_loss
#print axioms avg_mono
#print axioms variance_split
#print axioms variance_nonneg
#print axioms variance_energy
#print axioms submodular_variance
#print axioms centered_second_moment
#print axioms chebyshev
#print axioms avg_union
#print axioms separation_of_gap

end BjornerFinite2
