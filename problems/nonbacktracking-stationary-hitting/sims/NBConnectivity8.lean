import Std

namespace NBConnectivity8

def sumOn {I : Type} (xs : List I) (f : I → Rat) : Rat := (xs.map f).sum

theorem sum_add {I : Type} (xs : List I) (f g : I → Rat) :
    sumOn xs (fun x => f x + g x) = sumOn xs f + sumOn xs g := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons x xs ih => simp only [sumOn,List.map_cons,List.sum_cons] at *; grind

theorem sum_scale {I : Type} (xs : List I) (a : Rat) (f : I → Rat) :
    sumOn xs (fun x => a*f x) = a*sumOn xs f := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons x xs ih => simp only [sumOn,List.map_cons,List.sum_cons] at *; grind

theorem sum_congr {I : Type} (xs : List I) (f g : I → Rat)
    (h : ∀ x ∈ xs, f x = g x) : sumOn xs f = sumOn xs g := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

theorem sum_mono {I : Type} (xs : List I) (f g : I → Rat)
    (h : ∀ x ∈ xs, f x ≤ g x) : sumOn xs f ≤ sumOn xs g := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

-- Rayleigh's contraction to a quotient singleton cut gives w >= invq.
-- The following is the complete star summation, not an average-degree bound.
theorem star_slack {E : Type} (es : List E) (w : E → Rat)
    (q invq beta : Rat) (hqb : invq*q=1) (hbet : invq ≤ beta)
    (hq : sumOn es (fun _ => 1)=q)
    (hw : ∀ e ∈ es, 0 ≤ w e ∧ invq ≤ w e ∧ w e ≤ 1) :
    1-beta*sumOn es w ≤ sumOn es (fun e => w e*(1-w e)) := by
  have h := sum_mono es (fun e => invq*(1-w e)) (fun e => w e*(1-w e)) (fun e he => by
    exact Rat.mul_le_mul_of_nonneg_right (hw e he).2.1 (by grind))
  have heq := sum_congr es (fun e => invq*(1-w e)) (fun e => invq*1+(-invq)*w e) (fun _ _ => by grind)
  rw [heq,sum_add,sum_scale,sum_scale,hq,hqb] at h
  have h2 := sum_mono es (fun e => invq*w e) (fun e => beta*w e) (fun e he => by exact Rat.mul_le_mul_of_nonneg_right hbet (hw e he).1)
  rw [sum_scale,sum_scale] at h2
  grind

-- Summing all quotient stars counts every external edge exactly twice.
theorem quotient_slack {V E : Type} (vs : List V) (ports : V → List E)
    (es : List E) (w : E → Rat) (q invq : V → Rat) (beta k : Rat)
    (hv : sumOn vs (fun _ => 1)=k)
    (hq : ∀ v ∈ vs, invq v*q v=1 ∧ invq v ≤ beta ∧ sumOn (ports v) (fun _ => 1)=q v)
    (hw : ∀ v ∈ vs, ∀ e ∈ ports v, 0 ≤ w e ∧ invq v ≤ w e ∧ w e ≤ 1)
    (hs : sumOn vs (fun v => sumOn (ports v) w)=2*sumOn es w)
    (hd : sumOn vs (fun v => sumOn (ports v) (fun e => w e*(1-w e)))=2*sumOn es (fun e => w e*(1-w e))) :
    k-2*beta*sumOn es w ≤ 2*sumOn es (fun e => w e*(1-w e)) := by
  have h := sum_mono vs (fun v => 1-beta*sumOn (ports v) w) (fun v => sumOn (ports v) (fun e => w e*(1-w e))) (fun v he => by
    exact star_slack _ _ _ _ _ (hq v he).1 (hq v he).2.1 (hq v he).2.2 (hw v he))
  have heq := sum_congr vs (fun v => 1-beta*sumOn (ports v) w) (fun v => 1+(-beta)*sumOn (ports v) w) (fun _ _ => by grind)
  rw [heq,sum_add,sum_scale,hv,hs,hd] at h
  grind

-- D = sum (w-b)(1-w) is both the global chord deficit and
-- the expected omitted excess of a uniform spanning tree.
-- M = number of external edges; k = number of removed tree edges (not blocks).
-- Direct external leverage bound gives the first constraint.
theorem first_deficit (D k Wext M b beta N : Rat)
    (hb : 0 ≤ b) (hbeta : 0 ≤ beta)
    (hstar : k/2-beta*Wext-b*M ≤ D)
    (hbudget : Wext ≤ N+b*M) :
    k/2-beta*N-(1+beta)*b*M ≤ D := by
  have h := Rat.mul_le_mul_of_nonneg_left hbudget hbeta
  grind

-- Expected external excess <= k + D.  This uses tree inclusion exactly,
-- not a bound on the number of cycles or on the quotient order.
theorem second_deficit (D k Wext M b beta : Rat)
    (hb : 0 ≤ b) (hbeta : 0 ≤ beta) (hk : 0 ≤ k)
    (hstar : k/2-beta*Wext-b*M ≤ D)
    (homit : Wext ≤ (1-b)*k+D+b*M) :
    (1+beta)*(D+b*M) ≥ (1/2-beta)*k := by
  have h := Rat.mul_le_mul_of_nonneg_left homit hbeta
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg hbeta hb) hk
  grind

-- A tree with lambda parallel edges per quotient interface has degree
-- deficiency parity correct for the two block sizes.
theorem odd_port_parity (d r : Nat) (hd : d%2=1) (hr : r%2=1) : (d+2-r)%2=0 := by
  by_cases h : r ≤ d+2
  · omega
  · have h2 : d+2-r=0 := by omega
    simp [h2]

theorem even_port_parity (r : Nat) (hr : r%2=0) : (r/2)*2=r := by omega

-- For K_b minus a graph of maximum degree <=2, every nontrivial
-- internal cut has size >= b-3 (use the smaller side).
theorem dense_block_cut (b s c : Rat) (hs : 1 ≤ s) (hhalf : 2*s ≤ b)
    (hb : 6 ≤ b) (hc : s*(b-s-2) ≤ c) : b-3 ≤ c := by
  have hp := Rat.mul_nonneg (by grind : 0 ≤ s-1) (by grind : 0 ≤ b-3-s)
  grind

-- The asymptotic constraints are D >= alpha/2-1/lambda and
-- (lambda+1)D >= (lambda-2)alpha/2.  alpha in [0,1].
-- Maximize 2 alpha/lambda-D.  The discrepancy coefficient is 1/3 + 1/3 times this maximum.
theorem optimize3 (alpha D : Rat) (ha : alpha ≤ 1) (h : alpha/2-1/3 ≤ D) :
    2*alpha/3-D ≤ 1/2 := by grind

theorem optimize4 (alpha D : Rat) (h : alpha/2-1/4 ≤ D) :
    2*alpha/4-D ≤ 1/4 := by grind

theorem optimize5 (alpha D : Rat) (h1 : alpha/2-1/5 ≤ D) (h2 : alpha/4 ≤ D) :
    2*alpha/5-D ≤ 3/25 := by
  by_cases h : alpha ≤ 4/5 <;> grind

theorem optimize6 (alpha D : Rat) (h1 : alpha/2-1/6 ≤ D) (h2 : 2*alpha/7 ≤ D) :
    2*alpha/6-D ≤ 1/27 := by
  by_cases h : alpha ≤ 7/9 <;> grind

theorem optimize_large (alpha D lam : Rat) (ha : 0 ≤ alpha) (hl : 7 ≤ lam)
    (h : (lam-2)*alpha ≤ 2*(lam+1)*D) : 2*alpha ≤ lam*D := by
  have hp := Rat.mul_nonneg (by grind : 0 ≤ lam-7) (by grind : 0 ≤ lam+1)
  have hlp : 0 < 2*(lam+1) := by grind
  have hn : 0 ≤ lam*(lam-2)-4*(lam+1) := by grind
  have h0 := Rat.mul_nonneg hn ha
  have h1 := Rat.mul_le_mul_of_nonneg_left h (by grind : 0 ≤ lam)
  have h2 : (2*(lam+1))*(2*alpha) ≤ (2*(lam+1))*(lam*D) := by grind
  exact Rat.le_of_mul_le_mul_left h2 hlp

#print axioms star_slack
#print axioms quotient_slack
#print axioms first_deficit
#print axioms second_deficit
#print axioms odd_port_parity
#print axioms even_port_parity
#print axioms dense_block_cut
#print axioms optimize3
#print axioms optimize4
#print axioms optimize5
#print axioms optimize6
#print axioms optimize_large
end NBConnectivity8
