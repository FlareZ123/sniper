import Std

namespace NBEulerQuotient8

def sumOn {I : Type} (xs : List I) (f : I → Rat) : Rat := (xs.map f).sum

theorem sum_add {I : Type} (xs : List I) (f g : I → Rat) :
    sumOn xs (fun x => f x + g x) = sumOn xs f + sumOn xs g := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons x xs ih => simp only [sumOn, List.map_cons, List.sum_cons] at *; grind

theorem sum_scale {I : Type} (xs : List I) (a : Rat) (f : I → Rat) :
    sumOn xs (fun x => a * f x) = a * sumOn xs f := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons x xs ih => simp only [sumOn, List.map_cons, List.sum_cons] at *; grind

theorem sum_nonneg {I : Type} (xs : List I) (f : I → Rat)
    (h : ∀ x ∈ xs, 0 ≤ f x) : 0 ≤ sumOn xs f := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [sumOn, List.map_cons, List.sum_cons] at *
    grind

theorem sum_mono {I : Type} (xs : List I) (f g : I → Rat)
    (h : ∀ x ∈ xs, f x ≤ g x) : sumOn xs f ≤ sumOn xs g := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [sumOn, List.map_cons, List.sum_cons] at *
    grind

theorem sum_congr {I : Type} (xs : List I) (f g : I → Rat)
    (h : ∀ x ∈ xs, f x = g x) : sumOn xs f = sumOn xs g := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [sumOn, List.map_cons, List.sum_cons] at *
    grind

theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hn hn
    grind

-- Exact variance identity for a finite arbitrary probability mass.
theorem weighted_variance {I : Type} (xs : List I) (a z : I → Rat) (m : Rat)
    (ha : sumOn xs a = 1) (hm : sumOn xs (fun x => a x * z x) = m) :
    sumOn xs (fun x => a x * (z x-m)*(z x-m)) =
      sumOn xs (fun x => a x * z x * z x) - m*m := by
  have h := sum_congr xs (fun x => a x*(z x-m)*(z x-m))
    (fun x => a x*z x*z x + (-2*m)*(a x*z x) + (m*m)*a x)
    (fun x _ => by grind)
  rw [h, sum_add, sum_add, sum_scale, sum_scale, ha, hm]
  grind

theorem weighted_jensen {I : Type} (xs : List I) (a z : I → Rat) (m : Rat)
    (hn : ∀ x ∈ xs, 0 ≤ a x) (ha : sumOn xs a = 1)
    (hm : sumOn xs (fun x => a x * z x) = m) :
    m*m ≤ sumOn xs (fun x => a x*z x*z x) := by
  have h := sum_nonneg xs (fun x => a x*(z x-m)*(z x-m)) (fun x hx => by
    have hs := square_nonneg (z x-m)
    have hp := Rat.mul_nonneg (hn x hx) hs
    grind)
  rw [weighted_variance xs a z m ha hm] at h
  grind

-- Convert actual endpoint currents to the leverage and signed difference.
theorem endpoint_split (p q w z : Rat) (hs : p+q=w) (hd : p-q=z) :
    2*(p*p+q*q)=w*w+z*z := by grind

-- Exact finite edge-list tau identity, no positivity assumed here.
theorem tau_edge_sum {E : Type} (es : List E) (p q w z : E → Rat)
    (h : ∀ e ∈ es, p e+q e=w e ∧ p e-q e=z e) :
    6*sumOn es (fun e => p e*p e+q e*q e) =
      sumOn es (fun e => (1-w e)*(1-w e)+3*z e*z e) -
      sumOn es (fun _ => 1) + 2*sumOn es w + 2*sumOn es (fun e => w e*w e) := by
  induction es with
  | nil => simp [sumOn] <;> grind
  | cons e es ih =>
    have he := h e (by simp)
    have ht := ih (fun f hf => h f (by simp [hf]))
    have hx := endpoint_split _ _ _ _ he.1 he.2
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

theorem tau_identity {E : Type} (es : List E) (p q w z : E → Rat)
    (h : ∀ e ∈ es, p e+q e=w e ∧ p e-q e=z e)
    (t ell : Rat)
    (ht : 12*t = sumOn es (fun e => (1-w e)*(1-w e)+3*z e*z e))
    (hl : ell = sumOn es (fun _ => 1)) :
    6*sumOn es (fun e => p e*p e+q e*q e) =
      12*t-ell+2*sumOn es w+2*sumOn es (fun e => w e*w e) := by
  rw [ht,hl]
  exact tau_edge_sum es p q w z h

-- Cinkir's bridgeless tau ceiling gives a strict leverage deficit.
theorem tau_ceiling {E : Type} (es : List E) (p q w z : E → Rat)
    (h : ∀ e ∈ es, p e+q e=w e ∧ p e-q e=z e)
    (hw : ∀ e ∈ es, 0 ≤ w e ∧ w e ≤ 1) (t ell : Rat)
    (ht : 12*t = sumOn es (fun e => (1-w e)*(1-w e)+3*z e*z e))
    (hl : ell = sumOn es (fun _ => 1)) (hceil : 12*t ≤ ell) :
    3*sumOn es (fun e => p e*p e+q e*q e) ≤ 2*sumOn es w := by
  have hid := tau_identity es p q w z h t ell ht hl
  have hs := sum_mono es (fun e => w e*w e) w (fun e he => by
    have hx := Rat.mul_le_mul_of_nonneg_right (hw e he).2 (hw e he).1
    grind)
  grind

-- Missing matching loss, each disjoint pair is counted exactly once.
theorem matching_loss (ps : List (Rat × Rat)) :
    sumOn ps (fun x => (x.1-x.2)*(x.1-x.2)) ≤
      2*sumOn ps (fun x => x.1*x.1+x.2*x.2) := by
  have h := sum_mono ps (fun x => (x.1-x.2)*(x.1-x.2))
      (fun x => 2*(x.1*x.1+x.2*x.2)) (fun x _ => by
        have hs := square_nonneg (x.1+x.2)
        grind)
  rw [sum_scale] at h
  exact h

-- The internal/external projection comparison after orthogonality.
theorem projection_error (a b c : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (horth : a*a=c) (hc : c ≤ a*b) : a ≤ b := by
  by_cases h : a ≤ b
  · exact h
  · have hh : 0 < a := by grind
    have hlt : b < a := by grind
    have hmul := Rat.mul_lt_mul_of_pos_right hlt hh
    grind

-- Centered ordinary port group: the common deviation is fixed by the
-- opposite total special deviation; clearing denominators avoids division.
theorem bulk_group (d r M T U : Rat) (hr : 0 ≤ r) (hM : 0 < M)
    (hMdef : M=d-r) (hT : 0 ≤ T) (hU : 0 ≤ U)
    (hbal : M*U ≤ r*T) (hd : 2*r ≤ d) :
    M*(r*T*T+M*U*U) ≤ M*(2*r*T*T) := by
  have hrM : r ≤ M := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hbal hU
  have h2 := Rat.mul_le_mul_of_nonneg_right hbal (Rat.mul_nonneg hr hT)
  have h3 := Rat.mul_le_mul_of_nonneg_right hrM (Rat.mul_nonneg (Rat.mul_nonneg hr hT) hT)
  have h4 : M*M*U*U ≤ r*r*T*T := by
    have h5 := Rat.mul_le_mul_of_nonneg_left hbal (Rat.mul_nonneg (by grind : 0 ≤ M) hU)
    grind
  grind

-- Rooted cycle formula (sum j^2), finite and exact for all lengths.
def sqSum : Nat → Nat
  | 0 => 0
  | n+1 => sqSum n+(n+1)*(n+1)

theorem square_sum (n : Nat) : 6*sqSum n=n*(n+1)*(2*n+1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sqSum]
    grind

-- Weighted edge-list identity; L is the physical edge length.
theorem weighted_tau_edge_sum {E : Type} (es : List E) (L p q w z : E → Rat)
    (h : ∀ e ∈ es, p e+q e=w e ∧ p e-q e=z e) :
    6*sumOn es (fun e => L e*(p e*p e+q e*q e)) =
      sumOn es (fun e => L e*((1-w e)*(1-w e)+3*z e*z e)) -
      sumOn es L + 2*sumOn es (fun e => L e*w e) +
      2*sumOn es (fun e => L e*w e*w e) := by
  induction es with
  | nil => simp [sumOn] <;> grind
  | cons e es ih =>
    have he := h e (by simp)
    have ht := ih (fun f hf => h f (by simp [hf]))
    have hx := endpoint_split _ _ _ _ he.1 he.2
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

-- The weighted tau bound, with any nonnegative mixture variance subtracted.
theorem weighted_tau_ceiling {E : Type} (es : List E) (L p q w z : E → Rat)
    (h : ∀ e ∈ es, p e+q e=w e ∧ p e-q e=z e)
    (hw : ∀ e ∈ es, 0 ≤ L e ∧ 0 ≤ w e ∧ w e ≤ 1)
    (hc : sumOn es (fun e => L e*((1-w e)*(1-w e)+3*z e*z e)) ≤ sumOn es L) :
    3*sumOn es (fun e => L e*(p e*p e+q e*q e)) ≤ 2*sumOn es (fun e => L e*w e) := by
  have hid := weighted_tau_edge_sum es L p q w z h
  have hs := sum_mono es (fun e => L e*w e*w e) (fun e => L e*w e) (fun e he => by
    have hL := (hw e he).1
    have h0 := Rat.mul_nonneg hL (hw e he).2.1
    have h1 := Rat.mul_le_mul_of_nonneg_left (hw e he).2.2 h0
    grind)
  grind

-- Extreme-potential argument: two omitted-neighbor losses are charged once.
theorem block_oscillation (b hi lo mean fhi flo : Rat)
    (hhi : (b*(hi-mean)-(hi-lo))/2 ≤ fhi)
    (hlo : (b*(mean-lo)-(hi-lo))/2 ≤ -flo)
    (hsrc : fhi-flo ≤ 4) : (b-2)*(hi-lo) ≤ 8 := by grind

-- Weighted external-edge variance, when centering by a nonnegative mu.
theorem port_centering (p mu : Rat) (hp : 0 ≤ p) (hm : 0 ≤ mu) :
    (p-mu)*(p-mu) ≤ p*p+mu*mu := by
  have h := Rat.mul_nonneg hp hm
  grind

-- Scalar aggregation of the uniform port estimate.
theorem uniform_port_bound (delta S W I A B C k M l r d : Rat)
    (hS : 3*S ≤ 2*(W+I)) (hW : W ≤ k-1+A) (hI : I ≤ B)
    (hdel : delta ≤ S+C) (hl : 0 < l)
    (hA : l*A=2*(M-k)) (hB : l*B=k*r*(r-1))
    (hC : 0 ≤ C) (hd : 0 ≤ d) :
    3*l*(delta-C) ≤ 2*l*(k-1)+4*(M-k)+2*k*r*(r-1) := by
  have h0 : 3*(delta-C) ≤ 2*(k-1+A+B) := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left h0 (by grind : 0 ≤ l)
  grind

#print axioms weighted_variance
#print axioms weighted_jensen
#print axioms endpoint_split
#print axioms tau_identity
#print axioms tau_ceiling
#print axioms matching_loss
#print axioms projection_error
#print axioms bulk_group
#print axioms square_sum
#print axioms weighted_tau_edge_sum
#print axioms weighted_tau_ceiling
#print axioms block_oscillation
#print axioms port_centering
#print axioms uniform_port_bound
end NBEulerQuotient8
