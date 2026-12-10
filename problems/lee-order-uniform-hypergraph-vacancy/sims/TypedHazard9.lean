import Std

namespace TypedHazard9

-- All fields are symbolic rational stand-ins for finite expectations.
-- K is the edge size, M the expected number of selected edges,
-- B the expected number of singleton losses attributed to this type,
-- X the target covered fraction, S the sum of selected edge times.
structure Budget where
  k : Rat
  m : Rat
  b : Rat
  x : Rat
  s : Rat
  inv : Rat

 def sum (l : List Budget) (f : Budget -> Rat) : Rat := (l.map f).sum

 theorem sum_add (l : List Budget) (f g : Budget -> Rat) :
    sum l (fun i => f i + g i) = sum l f + sum l g := by
  induction l with
  | nil => simp [sum] <;> grind
  | cons a l ih => simp [sum, List.sum_cons] at *; grind

 theorem sum_mul (l : List Budget) (f : Budget -> Rat) (c : Rat) :
    sum l (fun i => c * f i) = c * sum l f := by
  induction l with
  | nil => simp [sum]
  | cons a l ih => simp [sum, List.sum_cons] at *; grind

 theorem sum_congr (l : List Budget) (f g : Budget -> Rat)
    (h : ∀ i ∈ l, f i = g i) : sum l f = sum l g := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have ha := h a (by simp)
    have ht := ih (fun i hi => h i (by simp [hi]))
    simp [sum, List.sum_cons] at *; grind

 theorem sum_nonneg (l : List Budget) (f : Budget -> Rat)
    (h : ∀ i ∈ l, 0 ≤ f i) : 0 ≤ sum l f := by
  induction l with
  | nil => simp [sum]
  | cons a l ih =>
    have ha := h a (by simp)
    have ht := ih (fun i hi => h i (by simp [hi]))
    simp [sum, List.sum_cons] at *; grind

-- Per-type loss attribution: k_i m_i + b_i = N x_i.
-- With inv_i = 1/k_i, edge-count loss is b_i inv_i, no greater than b_i.
 theorem type_mass (l : List Budget) (N : Rat)
    (hm : ∀ i ∈ l, i.k * i.m + i.b = N * i.x)
    (hi : ∀ i ∈ l, i.k * i.inv = 1)
    (hb : ∀ i ∈ l, 0 ≤ i.b)
    (hinv : ∀ i ∈ l, i.inv ≤ 1) :
    N * sum l (fun i => i.x * i.inv) ≤ sum l (fun i => i.m) + sum l (fun i => i.b) := by
  have hpoint : ∀ i ∈ l, i.m+i.b = N*(i.x*i.inv)+i.b*(1-i.inv) := by
    intro i hi'
    have h := hm i hi'
    have h' := hi i hi'
    have hmul := congrArg (fun q : Rat => q*i.inv) h
    grind
  have heq := sum_congr l (fun i => i.m+i.b) (fun i => N*(i.x*i.inv)+i.b*(1-i.inv)) hpoint
  rw [sum_add, sum_add, sum_mul] at heq
  have hn := sum_nonneg l (fun i => i.b*(1-i.inv)) (by
    intro i hi'
    exact Rat.mul_nonneg (hb i hi') (by have := hinv i hi'; grind))
  grind

-- The exact entropy cancellation, after integrating total alive hazard.
-- ell = log(1-p), E is conditional singleton-set cross entropy,
-- J is the time-discounted singleton count.  L is a lower bound for log Z.
 theorem pressure_cancel (N p T J E ell m b weightedMass weightedTimes L : Rat)
    (hm : weightedMass = N*(1-p)-b)
    (hs : weightedTimes = N*(1-(T+1)*p)-b*T+J)
    (hl : L ≥ T*weightedMass + ell*m - weightedTimes + m+b-J-E-(m+b)*ell) :
    L ≥ N*(T-(1-p))+m+b-2*J-E-b*ell := by
  grind

 theorem typed_pressure_lower (l : List Budget) (N p T J E ell L : Rat)
    (hm : ∀ i ∈ l, i.k * i.m + i.b = N * i.x)
    (hi : ∀ i ∈ l, i.k * i.inv = 1)
    (hb : ∀ i ∈ l, 0 ≤ i.b)
    (hinv : ∀ i ∈ l, i.inv ≤ 1)
    (hx : sum l (fun i => i.x) = 1-p)
    (hell : ell ≤ 0)
    (ht : sum l (fun i => i.k * i.s) = N*(1-(T+1)*p)-sum l (fun i => i.b)*T+J)
    (hl : L ≥ T*sum l (fun i => i.k*i.m) + ell*sum l (fun i => i.m)
        - sum l (fun i => i.k*i.s) + sum l (fun i => i.m) + sum l (fun i => i.b)
        - J-E-(sum l (fun i => i.m)+sum l (fun i => i.b))*ell) :
    L ≥ N*(T-(1-p))+N*sum l (fun i => i.x*i.inv)-2*J-E := by
  have hsum := sum_congr l (fun i => i.k*i.m+i.b) (fun i => N*i.x) hm
  rw [sum_add, sum_mul, hx] at hsum
  have hb' := sum_nonneg l (fun i => i.b) hb
  have hm' := type_mass l N hm hi hb hinv
  have hcan := pressure_cancel N p T J E ell (sum l (fun i => i.m)) (sum l (fun i => i.b))
    (sum l (fun i => i.k*i.m)) (sum l (fun i => i.k*i.s)) L (by grind) ht hl
  have hn : 0 ≤ sum l (fun i => i.b)*(-ell) := Rat.mul_nonneg hb' (by grind)
  grind

-- Joint survival pair-hazard simplification at the root p.
-- P is p^(k-1); X = D*p^k = D*P*p; theta = X/(1-p).
 theorem pair_hazard_at_stop (D C P p X theta q r : Rat)
    (_hp : 0 < p) (hP : 0 < P) (hD : 0 < D)
    (hq : q = 1-p) (_hqpos : 0 < q)
    (hx : X = D*P*p) (htheta : theta*q = X)
    (hr : r*(D*P) = theta*C) : r*q = C*p := by
  have hpos : 0 < D*P := Rat.mul_pos hD hP
  have hne : D*P ≠ 0 := by grind
  have he : (r*q)*(D*P) = (C*p)*(D*P) := by grind
  grind

end TypedHazard9

#print axioms TypedHazard9.type_mass
#print axioms TypedHazard9.pressure_cancel
#print axioms TypedHazard9.typed_pressure_lower
#print axioms TypedHazard9.pair_hazard_at_stop
