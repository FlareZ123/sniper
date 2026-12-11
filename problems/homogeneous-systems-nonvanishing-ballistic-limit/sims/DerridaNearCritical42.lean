import Std

namespace DerridaNearCritical42

-- Exact scalar CDF recurrence, conditional crossing probabilities.
def update (p u cp cm : Rat) : Rat :=
  p*u*u + (1-p)*(2*u-u*u) - p*cp + (1-p)*cm

theorem reaction (p u cp cm : Rat) :
    update p u cp cm = u-(2*p-1)*u*(1-u)-p*cp+(1-p)*cm := by
  unfold update
  grind

-- Kernel comparison with (possibly different) signed errors.
theorem crossing_bound (p u f ip im ep em cp cm : Rat)
    (hp0 : 0 ≤ p) (hp1 : p ≤ 1)
    (hcp : cp ≤ 2*f*(f*ip+ep)) (hcm : 2*f*(f*im-em) ≤ cm) :
    u-(2*p-1)*u*(1-u) + (2*(1-p)*im-2*p*ip)*f*f
      - 2*f*(p*ep+(1-p)*em) ≤ update p u cp cm := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hcp hp0
  have h2 := Rat.mul_le_mul_of_nonneg_left hcm (show 0 ≤ 1-p by grind)
  rw [reaction]
  grind

theorem signed_kernel_coefficient (p ip im : Rat) :
    2*(1-p)*im-2*p*ip = im-ip-(2*p-1)*(im+ip) := by grind

-- Optimizing the exponential profile makes the leading loss independent of rank.
theorem sqrt_balance (s k d u f : Rat)
    (hd : d = s*k*k) (hf : f = k*(1-u)) :
    d*u*(1-u)+s*f*f = s*k*f := by grind

-- A positive kernel coefficient absorbs the reaction on the bulk branch;
-- on the exponential branch the remaining loss is at most d/k times f.
theorem adverse_absorption (d u f s k b : Rat)
    (hd : 0 ≤ d) (_hu0 : 0 ≤ u) (hu1 : u ≤ 1) (hf : 0 ≤ f)
    (hs : 0 ≤ s) (hk : 0 < k) (hb : d ≤ b*k)
    (hbranch : d*u*(1-u) ≤ s*f*f ∨ f = k*(1-u)) :
    d*u*(1-u)-s*f*f ≤ b*f := by
  have hb0 : 0 ≤ b := by
    have hprod : 0*k ≤ b*k := by grind
    exact Rat.le_of_mul_le_mul_right hprod hk
  have hf2 := Rat.mul_nonneg hf hf
  have hs2 := Rat.mul_nonneg hs hf2
  have hbf := Rat.mul_nonneg hb0 hf
  rcases hbranch with h | h
  · grind
  · have h1 := Rat.mul_le_mul_of_nonneg_right hb (show 0 ≤ 1-u by grind)
    have h2 := Rat.mul_le_mul_of_nonneg_left hu1 hd
    have h3 := Rat.mul_le_mul_of_nonneg_right h2 (show 0 ≤ 1-u by grind)
    have heq : b*k*(1-u) = b*f := by rw [h]; grind
    have hbnd : d*u*(1-u) ≤ b*f := by
      calc
        _ ≤ d*1*(1-u) := h3
        _ = d*(1-u) := by grind
        _ ≤ b*k*(1-u) := h1
        _ = b*f := heq
    have hnon : 0 ≤ s*f*f := by grind
    grind

-- If f is the sine-squared bulk density, f^2 = a*d*u*(1-u).
-- The branch condition f <= k*(1-u) gives the one-sided log slope bound.
theorem bulk_derivative (a d u f k : Rat)
    (ha : 0 ≤ a) (hd : 0 ≤ d) (hu0 : 0 ≤ u) (hu1 : u < 1)
    (hf0 : 0 ≤ f) (hf : f*f = a*d*u*(1-u))
    (hbranch : f ≤ k*(1-u)) :
    -a*d ≤ a*d*(1-2*u)/2 ∧ -k*f ≤ a*d*(1-2*u)/2 := by
  have had := Rat.mul_nonneg ha hd
  have hpos : 0 < 1-u := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hbranch hf0
  have h2 : (a*d*u)*(1-u) ≤ (k*f)*(1-u) := by grind
  have h3 := Rat.le_of_mul_le_mul_right h2 hpos
  have h4 := Rat.mul_le_mul_of_nonneg_left (show 0 ≤ u by exact hu0) had
  have h5 := Rat.mul_nonneg had (show 0 ≤ 1-u by grind)
  grind

-- On the exponential branch, its selection condition implies the uniform
-- derivative bound. It is an exact algebraic comparison at the join too.
theorem tail_derivative (a d u k : Rat)
    (ha : 0 ≤ a) (hd : 0 ≤ d) (_hu0 : 0 ≤ u) (hu1 : u ≤ 1)
    (hbranch : k*k*(1-u) ≤ a*d*u) :
    -a*d ≤ -k*k*(1-u) := by
  have had := Rat.mul_nonneg ha hd
  have h := Rat.mul_le_mul_of_nonneg_left hu1 had
  grind

-- Normalized first-order reaction-Hamilton-Jacobi subsolution:
-- U = R(t)*(1-w), w = exp(l*(x-v*t)); the premises are exactly
-- the amplitude and velocity choices, with no numerical sampling.
theorem favorable_residual (r R Rd w e l v : Rat)
    (hr0 : 0 ≤ r) (hrR : r ≤ R) (hR1 : R ≤ 1)
    (hw0 : 0 ≤ w) (hw1 : w ≤ 1)
    (he0 : 0 ≤ e) (he1 : e ≤ 1)
    (hRd : Rd ≤ e*R*(1-R))
    (hl : l*l = 1-e) (hv : v*l = r*(1-e)) :
    Rd*(1-w) + v*R*l*w ≤
      (R*l*w)*(R*l*w) + (R*(1-w))*(1-R*(1-w)) := by
  have hR0 : 0 ≤ R := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hRd (show 0 ≤ 1-w by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_right hrR (show 0 ≤ (1-e)*R*w by
    exact Rat.mul_nonneg (Rat.mul_nonneg (by grind) hR0) hw0)
  have h3 := Rat.mul_nonneg (Rat.mul_nonneg hR0 (show 0 ≤ 1-R by grind)) (show 0 ≤ 1-w by grind)
  have h4 := Rat.mul_nonneg h3 (show 0 ≤ 1-e by grind)
  have h5 := Rat.mul_nonneg (Rat.mul_nonneg he0 hR0) (Rat.mul_nonneg hR0 (Rat.mul_nonneg hw0 (show 0 ≤ 1-w by grind)))
  have hA : (R*l*w)*(R*l*w) = R*R*(1-e)*w*w := by
    calc
      _ = R*R*(l*l)*w*w := by grind
      _ = _ := by rw [hl]
  have hB : v*R*l*w = r*((1-e)*R*w) := by
    calc
      _ = (v*l)*R*w := by grind
      _ = _ := by rw [hv]; grind
  rw [hA, hB]
  grind

-- The numerical-looking bound is a universal polynomial inequality.
theorem balanced_w_bound (w : Rat) : w*(1-2*w) ≤ 1/8 := by
  by_cases hw : 0 ≤ w-1/4
  · have h := Rat.mul_nonneg hw hw
    grind
  · have h0 : 0 ≤ 1/4-w := by grind
    have h := Rat.mul_nonneg h0 h0
    grind

-- Divide out the positive factor R*(1-w) from the balanced residual.
-- At w=1 the original residual is zero, so this stronger bound includes it.
theorem balanced_margin (R w : Rat)
    (hR0 : 1/2 ≤ R) (hR1 : R ≤ 3/4)
    (hw0 : 0 ≤ w) (hw1 : w ≤ 1) :
    w/128 ≤ -R*w*w*(1-2*w)/16 + (1-w)*(1-R*(1-w)*(1-w))/2 := by
  have hRpos : 0 ≤ R := by grind
  have hW : 0 ≤ 1-w := by grind
  have hW2 := Rat.mul_le_mul_of_nonneg_right (show 1-w ≤ 1 by grind) hW
  have hRprod := Rat.mul_le_mul_of_nonneg_left (show (1-w)*(1-w) ≤ 1 by grind) hRpos
  have hterm : 1/4 ≤ 1-R*(1-w)*(1-w) := by grind
  have hreact0 := Rat.mul_nonneg hW (show 0 ≤ 1-R*(1-w)*(1-w) by grind)
  by_cases hw : 3/4 ≤ w
  · have hA := Rat.mul_le_mul_of_nonneg_left hw (show 0 ≤ R by grind)
    have hB := Rat.mul_le_mul_of_nonneg_right hR0 (show 0 ≤ (3/4:Rat) by grind)
    have hC : 3/8 ≤ R*w := by grind
    have hD := Rat.mul_le_mul_of_nonneg_right hC (show 0 ≤ 2*w-1 by grind)
    have hE := Rat.mul_le_mul_of_nonneg_left (show 1/2 ≤ 2*w-1 by grind) (show 0 ≤ (3/8:Rat) by grind)
    have hF : 3/16 ≤ R*w*(2*w-1) := by grind
    have hG := Rat.mul_le_mul_of_nonneg_right hF hw0
    grind
  · have hA := balanced_w_bound w
    have hB := Rat.mul_le_mul_of_nonneg_left hA (Rat.mul_nonneg hRpos hw0)
    have hC := Rat.mul_le_mul_of_nonneg_right hR1 (show 0 ≤ w/8 by grind)
    have hD : R*w*w*(1-2*w) ≤ 3*w/32 := by grind
    have hE := Rat.mul_le_mul_of_nonneg_left hterm hW
    have hF : 1/16 ≤ (1-w)*(1-R*(1-w)*(1-w)) := by grind
    grind

-- Normalized p=3 diffusion subsolution with l=1/4 and v=1/64.
-- The left side is U_t; the first term on the right is |U_x| U_xx.
theorem balanced_residual (R Rd w : Rat)
    (hR0 : 1/2 ≤ R) (hR1 : R ≤ 3/4)
    (hw0 : 0 ≤ w) (hw1 : w ≤ 1)
    (hRd : Rd ≤ R*(1-R)/2) :
    Rd*(1-w)*(1-w) + R*w*(1-w)/128 ≤
      -R*R*w*w*(1-w)*(1-2*w)/16 +
        (R*(1-w)*(1-w))*(1-R*(1-w)*(1-w)) := by
  have hRpos : 0 ≤ R := by grind
  have hW : 0 ≤ 1-w := by grind
  have hW2 := Rat.mul_nonneg hW hW
  have h1 := Rat.mul_le_mul_of_nonneg_right hRd hW2
  have h2 := Rat.mul_le_mul_of_nonneg_right (balanced_margin R w hR0 hR1 hw0 hw1) (Rat.mul_nonneg hRpos hW)
  have h3 := Rat.mul_le_mul_of_nonneg_right (show 1-w ≤ 1 by grind) hW
  have h4 := Rat.mul_le_mul_of_nonneg_left (show (1-w)*(1-w) ≤ 1 by grind) hRpos
  have h5 := Rat.mul_le_mul_of_nonneg_left (show 1-R ≤ 1-R*(1-w)*(1-w) by grind) (Rat.mul_nonneg hRpos hW2)
  grind

end DerridaNearCritical42

#print axioms DerridaNearCritical42.reaction
#print axioms DerridaNearCritical42.crossing_bound
#print axioms DerridaNearCritical42.signed_kernel_coefficient
#print axioms DerridaNearCritical42.sqrt_balance
#print axioms DerridaNearCritical42.adverse_absorption
#print axioms DerridaNearCritical42.bulk_derivative
#print axioms DerridaNearCritical42.tail_derivative
#print axioms DerridaNearCritical42.favorable_residual
#print axioms DerridaNearCritical42.balanced_w_bound
#print axioms DerridaNearCritical42.balanced_margin
#print axioms DerridaNearCritical42.balanced_residual
