import Std

/-! Rational coefficient core of the normalized adjacency diagonalization. -/
namespace Normalized

def ev (c : Nat → Rat) (z : Rat) : Nat → Rat
  | 0 => c 0
  | n+1 => ev c z n + c (n+1) * z^(n+1)

def A (q M C u mu : Rat) (k : Nat) : Rat := u*M*q^k-(1/q)^k-mu*C

def B (q alpha beta H u mu : Rat) (k : Nat) : Rat := -u*alpha*q^k+beta*(1/q)^k+mu*H

def res (q M C H alpha beta u mu z : Rat) (c : Nat → Rat) (n : Nat) : Rat :=
  u*(M-alpha*z)*ev c (q*z) n + (beta*z-1)*ev c ((1/q)*z) n - mu*(C-H*z)*ev c z n

theorem mulPow (x y : Rat) (n : Nat) : (x*y)^n = x^n*y^n := by
  induction n with
  | zero => simp
  | succ n ih => simp only [Rat.pow_succ, ih]; grind

set_option maxHeartbeats 1000000 in
theorem res_step (q M C H alpha beta u mu z : Rat) (c : Nat → Rat) (n : Nat) :
    res q M C H alpha beta u mu z c (n+1) = res q M C H alpha beta u mu z c n +
      (A q M C u mu (n+1) + B q alpha beta H u mu (n+1)*z)*c (n+1)*z^(n+1) := by
  simp only [res, ev, mulPow, A, B]
  grind only

set_option maxHeartbeats 1000000 in
theorem residual_telescope (q M C H alpha beta u mu z : Rat) (c : Nat → Rat)
    (h0 : A q M C u mu 0 = 0)
    (hrec : ∀ k, A q M C u mu (k+1) * c (k+1) + B q alpha beta H u mu k * c k = 0) :
    ∀ n, res q M C H alpha beta u mu z c n = B q alpha beta H u mu n * c n * z^(n+1) := by
  intro n
  induction n with
  | zero =>
    simp [A, B, res, ev] at *
    grind only
  | succ n ih =>
    have h := hrec n
    clear hrec h0
    rw [res_step, ih, Rat.pow_succ z (n+1)]
    grind only


def coeff (q M C H alpha beta u mu : Rat) : Nat → Rat
  | 0 => 1
  | k+1 => -(B q alpha beta H u mu k * coeff q M C H alpha beta u mu k) / A q M C u mu (k+1)

theorem coeff_rec (q M C H alpha beta u mu : Rat)
    (hne : ∀ k, A q M C u mu (k+1) ≠ 0) :
    ∀ k, A q M C u mu (k+1) * coeff q M C H alpha beta u mu (k+1) +
      B q alpha beta H u mu k * coeff q M C H alpha beta u mu k = 0 := by
  intro k
  have h := Rat.div_mul_cancel (a := -(B q alpha beta H u mu k * coeff q M C H alpha beta u mu k)) (hne k)
  simp only [coeff]
  grind only

theorem eigen_equation (q M C H alpha beta u mu : Rat) (m : Nat)
    (h0 : A q M C u mu 0 = 0) (hm : B q alpha beta H u mu m = 0)
    (hne : ∀ k, A q M C u mu (k+1) ≠ 0) :
    ∀ z, res q M C H alpha beta u mu z (coeff q M C H alpha beta u mu) m = 0 := by
  intro z
  rw [residual_telescope q M C H alpha beta u mu z _ h0 (coeff_rec q M C H alpha beta u mu hne), hm]
  simp

theorem parameters (M C H X Y : Rat) (hc : C ≠ 0) (hf : X*C-H*M ≠ 0) :
    let u := (Y*C-H)/(X*C-H*M)
    let mu := (M*u-1)/C
    u*M-1-mu*C = 0 ∧ -u*X+Y+mu*H = 0 ∧ mu = (M*Y-X)/(X*C-H*M) := by
  dsimp
  have hu := Rat.div_mul_cancel (a := Y*C-H) hf
  have hmu := Rat.div_mul_cancel (a := M*((Y*C-H)/(X*C-H*M))-1) hc
  have hv := Rat.div_mul_cancel (a := M*Y-X) hf
  constructor
  · grind only
  constructor
  · have hh : (-((Y*C-H)/(X*C-H*M))*X + Y + ((M*((Y*C-H)/(X*C-H*M))-1)/C)*H)*C = 0 := by
      grind only
    grind only
  · have hh : (((M*((Y*C-H)/(X*C-H*M))-1)/C) - (M*Y-X)/(X*C-H*M))*C*(X*C-H*M) = 0 := by
      grind only
    grind only

theorem pow_gt_one (q : Rat) (hq : 1 < q) (n : Nat) : 1 < q^(n+1) := by
  induction n with
  | zero => simpa using hq
  | succ n ih =>
    have hp : 0 < q := by grind
    have h := Rat.mul_lt_mul_of_pos_right ih hp
    rw [Rat.pow_succ]
    grind

theorem inv_lt_one (q : Rat) (hq : 1 < q) : 1/q < 1 := by
  have hp : 0 < q := by grind
  have hq0 : q ≠ 0 := by grind
  have hi := Rat.div_mul_cancel (a := 1) hq0
  apply Rat.not_le.mp
  intro h
  have h' : (1:Rat) ≤ 1/q := h
  have hh := Rat.mul_le_mul_of_nonneg_right h' (show 0 ≤ q by grind)
  grind only

theorem invpow_lt_one (q : Rat) (hq : 1 < q) (n : Nat) : (1/q)^(n+1) < 1 := by
  have hi := inv_lt_one q hq
  have hp : 0 < 1/q := by
    rw [Rat.div_def, Rat.one_mul, Rat.inv_pos]
    grind
  induction n with
  | zero => simpa using hi
  | succ n ih =>
    have h := Rat.mul_lt_mul_of_pos_right ih hp
    rw [Rat.pow_succ]
    grind

theorem positive_A (q M C u mu : Rat) (hq : 1 < q) (hM : 0 < M) (hu : 0 < u)
    (h0 : A q M C u mu 0 = 0) (k : Nat) : 0 < A q M C u mu (k+1) := by
  have h1 := pow_gt_one q hq k
  have h2 := invpow_lt_one q hq k
  have h3 := Rat.mul_lt_mul_of_pos_left h1 (Rat.mul_pos hu hM)
  simp [A] at h0 ⊢
  grind only

theorem ev_difference (c : Nat → Rat) (q z W : Rat) (n : Nat) :
    ev c (q*z) n - W*ev c z n = ev (fun k => c k*(q^k-W)) z n := by
  induction n with
  | zero => simp [ev]; grind only
  | succ n ih => simp only [ev, mulPow]; grind only

theorem geometric_nonzero (q : Rat) (hq : 1 < q) (n : Nat) :
    ∀ (c : Nat → Rat) (z : Rat), c 0 ≠ 0 →
      ¬ (∀ j ≤ n, ev c (z*q^j) n = 0) := by
  induction n with
  | zero =>
    intro c z hc hall
    have h := hall 0 (by omega)
    simp [ev] at h
    exact hc h
  | succ n ih =>
    intro c z hc hall
    let b : Nat → Rat := fun k => c k*(q^k-q^(n+1))
    have hq' := pow_gt_one q hq n
    have hb : b 0 ≠ 0 := by
      intro hz
      change c 0 * (q^0-q^(n+1)) = 0 at hz
      rcases Rat.mul_eq_zero.mp hz with hz | hz
      · exact hc hz
      · simp only [Rat.pow_zero] at hz
        have hz' : (1:Rat) = q^(n+1) := by grind only
        exact Rat.ne_of_lt hq' hz'
    apply ih b z hb
    intro j hj
    have h1 := hall j (by omega)
    have h2 := hall (j+1) (by omega)
    have he := ev_difference c q (z*q^j) (q^(n+1)) (n+1)
    have hrew : q*(z*q^j) = z*q^(j+1) := by rw [Rat.pow_succ]; grind only
    rw [hrew,h1,h2] at he
    simp only [Rat.mul_zero, Rat.sub_self] at he
    change 0 = ev b (z*q^j) (n+1) at he
    have hbtop : b (n+1) = 0 := by simp only [b, Rat.sub_self, Rat.mul_zero]
    rw [ev, hbtop, Rat.zero_mul, Rat.add_zero] at he
    exact he.symm

/- A single theorem gives the nontrivial rational polynomial solution
   for every m. The two positive quantities F and G are exactly the
   denominators associated with the two paired ranks in the manuscript. -/
theorem rational_pencil (q M C H alpha beta : Rat) (m : Nat)
    (hq : 1 < q) (hM : 0 < M) (hC : 0 < C)
    (hF : 0 < alpha*q^m*C-H*M) (hG : 0 < beta*(1/q)^m*C-H) :
    let X := alpha*q^m
    let Y := beta*(1/q)^m
    let u := (Y*C-H)/(X*C-H*M)
    let mu := (M*u-1)/C
    0 < u ∧ ∃ c : Nat → Rat, c 0 = 1 ∧
      (∀ z, res q M C H alpha beta u mu z c m = 0) ∧
      (∀ z, ∃ j ≤ m, ev c (z*q^j) m ≠ 0) := by
  dsimp
  let X := alpha*q^m
  let Y := beta*(1/q)^m
  let u := (Y*C-H)/(X*C-H*M)
  let mu := (M*u-1)/C
  change 0 < u ∧ ∃ c : Nat → Rat, c 0 = 1 ∧
      (∀ z, res q M C H alpha beta u mu z c m = 0) ∧
      (∀ z, ∃ j ≤ m, ev c (z*q^j) m ≠ 0)
  have hf : 0 < X*C-H*M := hF
  have hg : 0 < Y*C-H := hG
  have hu : 0 < u := by
    change 0 < (Y*C-H)/(X*C-H*M)
    rw [Rat.div_def]
    exact Rat.mul_pos hg (Rat.inv_pos.mpr hf)
  have hp := parameters M C H X Y (Rat.ne_of_gt hC) (Rat.ne_of_gt hf)
  change u*M-1-mu*C = 0 ∧ -u*X+Y+mu*H = 0 ∧ mu=(M*Y-X)/(X*C-H*M) at hp
  have ha : A q M C u mu 0 = 0 := by
    simp only [A, Rat.pow_zero, Rat.mul_one]
    exact hp.1
  have hb : B q alpha beta H u mu m = 0 := by
    unfold B
    change -u*alpha*q^m + beta*(1/q)^m + mu*H = 0
    have hb' := hp.2.1
    dsimp [X,Y] at hb'
    grind only
  have hn : ∀ k, A q M C u mu (k+1) ≠ 0 := fun k => Rat.ne_of_gt (positive_A q M C u mu hq hM hu ha k)
  refine ⟨hu, coeff q M C H alpha beta u mu, rfl, eigen_equation q M C H alpha beta u mu m ha hb hn, ?_⟩
  intro z
  have h := geometric_nonzero q hq m (coeff q M C H alpha beta u mu) z (by change (1:Rat) ≠ 0; decide)
  classical
  by_cases hex : ∃ j ≤ m, ev (coeff q M C H alpha beta u mu) (z*q^j) m ≠ 0
  · exact hex
  · exfalso
    apply h
    intro j hj
    by_cases hz : ev (coeff q M C H alpha beta u mu) (z*q^j) m = 0
    · exact hz
    · exact False.elim (hex ⟨j,hj,hz⟩)

theorem power_unit_unique (p i j x y : Nat) (hp : 0 < p)
    (hx : ¬ p ∣ x) (hy : ¬ p ∣ y) (he : p^i*x=p^j*y) : i=j := by
  have lower_impossible : ∀ a b X Y : Nat, a < b → ¬ p ∣ X → p^a*X=p^b*Y → False := by
    intro a b X Y hab hX h
    have hsplit : b = a + (b-a) := by omega
    rw [hsplit, Nat.pow_add, Nat.mul_assoc] at h
    have hh := Nat.eq_of_mul_eq_mul_left (Nat.pow_pos hp) h
    have hk : b-a = (b-a-1)+1 := by omega
    apply hX
    rw [hh, hk, Nat.pow_succ]
    exact Nat.dvd_trans (Nat.dvd_mul_left p _) (Nat.dvd_mul_right _ _)
  by_cases hij : i<j
  · exact False.elim (lower_impossible i j x y hij hx he)
  · by_cases hji : j<i
    · exact False.elim (lower_impossible j i y x hji hy he.symm)
    · omega

theorem cross_unit (p x y v w : Nat) (hp : 1 < p)
    (hx : x%p=1) (hy : y%p=1) (hv : v%p=1) (hw : w%p=1)
    (i j : Nat) (he : p^i*x*w = p^j*y*v) : i=j := by
  have hxw : ¬ p ∣ x*w := by
    rw [Nat.dvd_iff_mod_eq_zero, Nat.mul_mod, hx, hw]
    change ¬ 1%p=0
    rw [Nat.mod_eq_of_lt hp]
    decide
  have hyv : ¬ p ∣ y*v := by
    rw [Nat.dvd_iff_mod_eq_zero, Nat.mul_mod, hy, hv]
    change ¬ 1%p=0
    rw [Nat.mod_eq_of_lt hp]
    decide
  exact power_unit_unique p i j (x*w) (y*v) (by omega) hxw hyv (by simpa only [Nat.mul_assoc] using he)

/- This is the actual finite tridiagonal eigenvector equation after
   removing the square root: its off-diagonal entries before division by
   C-H*q^j are u*(M-alpha*q^j) and q^j-1.  The boundary rows are explicit. -/
def scaledRow (q M alpha u : Rat) (d : Nat) (v : Nat → Rat) (j : Nat) : Rat :=
  (if j<d then u*(M-alpha*q^j)*v (j+1) else 0) +
  (if 0<j then (q^j-1)*v (j-1) else 0)

theorem relative_grid (q M C H alpha : Rat) (m d : Nat) (hmd : m≤d)
    (hq : 1<q) (hM : 0<M) (hC : 0<C) (hbound : alpha*q^d=M)
    (hF : 0<alpha*q^m*C-H*M) (hG : 0<(1/q)^m*C-H) :
    let X := alpha*q^m
    let Y := (1/q)^m
    let u := (Y*C-H)/(X*C-H*M)
    let mu := (M*u-1)/C
    0<u ∧ ∃ v : Nat → Rat, (∃ j≤d, v j≠0) ∧
      (∀ j≤d, scaledRow q M alpha u d v j=mu*(C-H*q^j)*v j) := by
  dsimp
  let X := alpha*q^m
  let Y := (1/q)^m
  let u := (Y*C-H)/(X*C-H*M)
  let mu := (M*u-1)/C
  change 0<u ∧ ∃ v : Nat → Rat, (∃ j≤d, v j≠0) ∧
      (∀ j≤d, scaledRow q M alpha u d v j=mu*(C-H*q^j)*v j)
  have h := rational_pencil q M C H alpha 1 m hq hM hC hF (by simpa only [Rat.one_mul] using hG)
  simp only [Rat.one_mul] at h
  change 0<u ∧ ∃ c : Nat → Rat, c 0=1 ∧
    (∀ z, res q M C H alpha 1 u mu z c m=0) ∧
    (∀ z, ∃ j≤m, ev c (z*q^j) m≠0) at h
  obtain ⟨hu,c,hc,he,hn⟩ := h
  let v : Nat → Rat := fun j => ev c (q^j) m
  refine ⟨hu,v,?_,?_⟩
  · obtain ⟨j,hj,hv⟩ := hn 1
    refine ⟨j,by omega,?_⟩
    simpa only [v,Rat.one_mul] using hv
  · intro j hj
    have hh := he (q^j)
    unfold res at hh
    simp only [Rat.one_mul] at hh
    have hplus : q*q^j=q^(j+1) := by rw [Rat.pow_succ]; grind only
    rw [hplus] at hh
    have htop : (if j<d then u*(M-alpha*q^j)*v (j+1) else 0) = u*(M-alpha*q^j)*ev c (q^(j+1)) m := by
      by_cases hlt : j<d
      · simp only [if_pos hlt,v]
      · have heq : j=d := by omega
        subst j
        rw [if_neg (by omega : ¬ d<d),hbound]
        grind only
    have hbot : (if 0<j then (q^j-1)*v (j-1) else 0) = (q^j-1)*ev c ((1/q)*q^j) m := by
      cases j with
      | zero => simp [Rat.pow_zero]; grind only
      | succ k =>
        have hqi := Rat.div_mul_cancel (a := 1) (show q≠0 by grind)
        have hp : (1/q)*q^(k+1)=q^k := by rw [Rat.pow_succ]; grind only
        rw [hp,if_pos (by omega : 0<k+1)]
        rfl
    unfold scaledRow
    rw [htop,hbot]
    change _ = mu*(C-H*q^j)*ev c (q^j) m
    grind only

#print axioms residual_telescope
#print axioms coeff_rec
#print axioms eigen_equation
#print axioms parameters
#print axioms positive_A
#print axioms geometric_nonzero
#print axioms rational_pencil
#print axioms relative_grid
#print axioms power_unit_unique
#print axioms cross_unit

end Normalized
