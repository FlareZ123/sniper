import Std

namespace FlatIndexBudget12

/-- A small perturbation cannot defeat the block impurity penalty. -/
theorem purification (kappa D gap loss tau : Rat)
    (_hk : 0 < kappa) (_hD : 0 ≤ D)
    (hg : kappa*D ≤ gap) (hl : loss ≤ (kappa/2)*D)
    (hn : gap-loss ≤ tau) : (kappa/2)*D ≤ tau := by
  have he : kappa*D-(kappa/2)*D = (kappa/2)*D := by grind
  grind

/-- The probability of a large probe coordinate is forced by its second moment
    and the sparse probe's first moment. -/
theorem probe_event (invd second small large prob : Rat)
    (hs : invd/2 ≤ second) (hdec : second ≤ small+large)
    (hsmall : small ≤ invd/4) (hlarge : large ≤ prob) : invd/4 ≤ prob := by grind

/-- A hidden sign with large explained variance has a large-mean event. -/
theorem hidden_event (h prob : Rat)
    (hh : 1/2 ≤ h) (hp : h ≤ 1/4+3*prob/4) : 1/3 ≤ prob := by grind

/-- The independent large-mean events make the midpoint gain dominate the
    old coordinate's entire Lipschitz contribution. -/
theorem swap_gain (mu pa pb invd cost gain : Rat)
    (hm : 0 < mu) (hd : 0 < invd) (ha : 1/3 ≤ pa) (hb : invd/4 ≤ pb)
    (hc : cost ≤ (mu*invd)/48) (hg : mu*(pa*pb)-cost ≤ gain) :
    mu*invd/16 ≤ gain := by
  have hpa : 0 ≤ pa := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hb hpa
  have h2 := Rat.mul_le_mul_of_nonneg_right ha (show 0 ≤ invd/4 by grind)
  have he : (1/3:Rat)*(invd/4) = invd/12 := by grind
  have h3 : invd/12 ≤ pa*pb := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 (show 0 ≤ mu by grind)
  grind

/-- The local chord defect bounds the full-band deviation from the chord. -/
theorem flat_band (beta theta h : Rat)
    (ht : 1/2 ≤ theta) (hh : 0 ≤ h) (hb : theta*h ≤ beta) : h ≤ 2*beta := by
  have h1 := Rat.mul_le_mul_of_nonneg_right ht hh
  grind

/-- Probe-label impurity is small when the other two block gains are small. -/
theorem label_purity (gamma beta tau D : Rat)
    (hg : 0 < gamma) (hb : beta ≤ gamma/4096) (ht : tau ≤ beta/16)
    (hi : gamma/16*D ≤ gamma/8192+beta/4+tau) : D ≤ 1/128 := by
  apply Rat.le_of_mul_le_mul_left _ (show 0 < gamma/16 by grind)
  grind

/-- The gain on the probe band dominates the total flat-band deficit. -/
theorem flat_improvement (beta crossGain flatLoss tau : Rat)
    (hb : 0 < beta) (hg : 2*beta ≤ crossGain)
    (hl : flatLoss ≤ beta/4) (ht : tau ≤ beta/16) :
    tau < crossGain-flatLoss := by grind

/-- Counting good coordinates using a trace and entropy budget. -/
theorem coordinate_intersection (d strong bad : Rat)
    (hd : 0 < d) (hs : 15*d/16 ≤ strong) (hb : bad ≤ d/4) :
    bad < strong := by grind

/-- Surviving a partition correction and graph rounding leaves a square witness. -/
theorem witness (b core correction rounding padding final : Rat)
    (hb : 0 < b) (hc : 3*b/64 ≤ core)
    (hp : correction ≤ b/128) (hr : rounding ≤ b/128)
    (ht : padding ≤ b/128) (hf : core-correction-rounding-padding ≤ final) :
    b/128 < final/2 := by grind

/-- Discrete convexity with a uniform lower bound on consecutive second differences
    forces linear growth of first differences. -/
theorem increment_growth (g : Nat → Rat) (c : Rat)
    (h : ∀ i, c ≤ (g (i+2)-g (i+1))-(g (i+1)-g i)) (i n : Nat) :
    (n:Rat)*c ≤ (g (i+n+1)-g (i+n))-(g (i+1)-g i) := by
  induction n with
  | zero => simp; grind
  | succ n ih =>
    have ht := h (i+n)
    have he : ((n+1:Nat):Rat)*c = (n:Rat)*c+c := by grind
    have hidx : i+(n+1)+1 = i+n+2 := by omega
    have hidx2 : i+(n+1) = i+n+1 := by omega
    rw [he,hidx,hidx2]
    grind

/-- A uniform short-step second difference lower bound grows quadratically at
    the double-step endpoints, without any real differentiability premise. -/
theorem long_second_difference (g : Nat → Rat) (c : Rat)
    (h : ∀ i, c ≤ (g (i+2)-g (i+1))-(g (i+1)-g i)) (i m n : Nat) :
    (m:Rat)*(n:Rat)*c ≤ (g (i+m+n)-g (i+m))-(g (i+n)-g i) := by
  induction n with
  | zero => simp; grind
  | succ n ih =>
    have ht := increment_growth g c h (i+n) m
    have hidx : i+n+m = i+m+n := by omega
    rw [hidx] at ht
    have hidx2 : i+m+(n+1) = i+m+n+1 := by omega
    have hidx3 : i+(n+1) = i+n+1 := by omega
    have he : (m:Rat)*((n+1:Nat):Rat)*c = (m:Rat)*(n:Rat)*c+(m:Rat)*c := by grind
    rw [he,hidx2,hidx3]
    grind

/-- The m-by-m instance is the exact telescoping modulus inequality. -/
theorem modulus_square (g : Nat → Rat) (c : Rat)
    (h : ∀ i, c ≤ (g (i+2)-g (i+1))-(g (i+1)-g i)) (i m : Nat) :
    (m:Rat)*(m:Rat)*c ≤ g (i+m+m)-2*g (i+m)+g i := by
  have ht := long_second_difference g c h i m m
  grind

#print axioms purification
#print axioms probe_event
#print axioms hidden_event
#print axioms swap_gain
#print axioms flat_band
#print axioms label_purity
#print axioms flat_improvement
#print axioms coordinate_intersection
#print axioms witness
#print axioms increment_growth
#print axioms long_second_difference
#print axioms modulus_square

end FlatIndexBudget12
