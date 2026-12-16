import Std

/-! Exact finite-tail majorants for Sections 3--5 of the corrected q-Kummer
candidate. Index n represents the original coefficient j=n+5. These are
rational algebra/order statements; they do not assert analytic convergence,
termwise differentiation, the LP criterion, or the complex zero count. -/
namespace KummerTailOrganizer

set_option maxHeartbeats 1000000

def pref (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => pref f n + f n

theorem weight_first (n : Nat) : n+5 ≤ 5*2^n := by
  induction n with
  | zero => decide
  | succ n ih => rw [Nat.pow_succ]; omega

theorem weight_second (n : Nat) : (n+5)*(n+4) ≤ 20*2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    have h := Nat.mul_le_mul_right (n+5) (show n+6 ≤ 2*(n+4) by omega)
    rw [Nat.pow_succ]
    calc
      (n+1+5)*(n+1+4) = (n+6)*(n+5) := by grind
      _ ≤ (2*(n+4))*(n+5) := h
      _ = 2*((n+5)*(n+4)) := by grind
      _ ≤ 20*2^n*2 := by omega
      _ = 20*(2^n*2) := Nat.mul_assoc ..

theorem weight_parameter (n : Nat) : (n+5)*(n+6) ≤ 30*2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    have h := Nat.mul_le_mul_right (n+6) (show n+7 ≤ 2*(n+5) by omega)
    rw [Nat.pow_succ]
    calc
      (n+1+5)*(n+1+6) = (n+7)*(n+6) := by grind
      _ ≤ (2*(n+5))*(n+6) := h
      _ = 2*((n+5)*(n+6)) := by grind
      _ ≤ 30*2^n*2 := by omega
      _ = 30*(2^n*2) := Nat.mul_assoc ..

theorem pref_mono (f g : Nat → Rat) (h : ∀ n, f n ≤ g n) (N : Nat) :
    pref f N ≤ pref g N := by
  induction N with
  | zero => simp [pref]
  | succ N ih => simp only [pref]; have := h N; grind

theorem pref_scale (D : Rat) (f : Nat → Rat) (N : Nat) :
    pref (fun n => D*f n) N = D*pref f N := by
  induction N with
  | zero => simp [pref]
  | succ N ih => simp only [pref, ih, Rat.mul_add]

theorem geom_identity (q : Rat) (N : Nat) :
    (1-q)*pref (fun n => q^n) N = 1-q^N := by
  induction N with
  | zero => simp [pref]; grind
  | succ N ih => simp only [pref, Rat.pow_succ, Rat.mul_add, ih]; grind

theorem pow_product (x y : Rat) (n : Nat) : (x*y)^n = x^n*y^n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Rat.pow_succ, Rat.pow_succ x, Rat.pow_succ y, ih]; grind

/-- Generic recurrence envelope. Here B represents A_5 and r the uniform
upper bound for the later ratios; this holds for every tail index. -/
theorem coeff_envelope (A : Nat → Rat) (B r : Rat)
    (hr : 0 ≤ r)
    (hbase : A 0 ≤ B) (hstep : ∀ n, A (n+1) ≤ A n*r) (n : Nat) :
    A n ≤ B*r^n := by
  induction n with
  | zero => simpa using hbase
  | succ n ih =>
    rw [Rat.pow_succ, ← Rat.mul_assoc]
    exact Rat.le_trans (hstep n) (Rat.mul_le_mul_of_nonneg_right ih hr)

/-- Any signed sequence bounded in both directions by a geometric sequence
has its entire finite prefix bounded after clearing the positive denominator.
The arbitrary prefix length avoids replacing the infinite tail by sampling. -/
theorem signed_geometric (f : Nat → Rat) (D q : Rat)
    (hD : 0 ≤ D) (hq0 : 0 ≤ q) (hq1 : q < 1)
    (h : ∀ n, -D*q^n ≤ f n ∧ f n ≤ D*q^n) (N : Nat) :
    -D ≤ (1-q)*pref f N ∧ (1-q)*pref f N ≤ D := by
  have hu := pref_mono f (fun n => D*q^n) (fun n => (h n).2) N
  have hl := pref_mono (fun n => -D*q^n) f (fun n => (h n).1) N
  rw [pref_scale] at hu hl
  have hp : 0 ≤ 1-q := by grind
  have hu2 := Rat.mul_le_mul_of_nonneg_left hu hp
  have hl2 := Rat.mul_le_mul_of_nonneg_left hl hp
  have he := geom_identity q N
  change (1-q)*pref (fun n => q^n) N = 1-q^N at he
  have eu : (1-q)*(D*pref (fun n => q^n) N) = D*(1-q^N) := by
    rw [← Rat.mul_assoc, Rat.mul_comm (1-q) D, Rat.mul_assoc, he]
  have el : (1-q)*(-D*pref (fun n => q^n) N) = -D*(1-q^N) := by
    rw [← Rat.mul_assoc, Rat.mul_comm (1-q) (-D), Rat.mul_assoc, he]
  change (1-q)*pref f N ≤ (1-q)*(D*pref (fun n => q^n) N) at hu2
  change (1-q)*(-D*pref (fun n => q^n) N) ≤ (1-q)*pref f N at hl2
  rw [eu] at hu2
  rw [el] at hl2
  have hn := Rat.pow_nonneg (n:=N) hq0
  have hd := Rat.mul_nonneg hD hn
  grind

/-- Weighted geometric envelope from exact natural-number weights. -/
theorem weighted_bound (A : Nat → Rat) (B r : Rat) (w : Nat → Nat) (M : Nat)
    (hr : 0 ≤ r) (hB : 0 ≤ B) (_ha : ∀ n, 0 ≤ A n)
    (henv : ∀ n, A n ≤ B*r^n) (hw : ∀ n, w n ≤ M*2^n) (n : Nat) :
    A n*(w n : Rat) ≤ B*(M : Rat)*(2*r)^n := by
  have hwc : (w n : Rat) ≤ (M : Rat)*(2:Rat)^n := by
    have h := Rat.natCast_le_natCast.mpr (hw n)
    have htwo : ((2:Nat):Rat) = 2 := by decide
    simpa only [Rat.natCast_mul, Rat.natCast_pow, htwo] using h
  have hwp : 0 ≤ (w n : Rat) := by exact Rat.natCast_le_natCast.mpr (Nat.zero_le _)
  have he := Rat.mul_le_mul_of_nonneg_right (henv n) hwp
  have hb := Rat.mul_nonneg hB (Rat.pow_nonneg (n:=n) hr)
  have h2 := Rat.mul_le_mul_of_nonneg_left hwc hb
  rw [pow_product]
  grind

/-- Finite prefix of a signed weighted tail, assuming the coefficient envelope
and weight bound. Specialize M=5,20,30 for the first, second, and parameter
weights. External analytic proof may then pass the uniform bound to the limit. -/
theorem weighted_tail (A f : Nat → Rat) (B r : Rat) (w : Nat → Nat) (M : Nat)
    (hr : 0 ≤ r) (hr1 : 2*r < 1) (hB : 0 ≤ B) (_ha : ∀ n, 0 ≤ A n)
    (henv : ∀ n, A n ≤ B*r^n) (hw : ∀ n, w n ≤ M*2^n)
    (hf : ∀ n, -(A n*(w n : Rat)) ≤ f n ∧ f n ≤ A n*(w n : Rat)) (N : Nat) :
    -(B*(M : Rat)) ≤ (1-2*r)*pref f N ∧ (1-2*r)*pref f N ≤ B*(M : Rat) := by
  have hm : 0 ≤ (M : Rat) := by exact Rat.natCast_le_natCast.mpr (Nat.zero_le _)
  apply signed_geometric f (B*(M : Rat)) (2*r) (Rat.mul_nonneg hB hm) (by grind) hr1 _ N
  intro n
  have h := weighted_bound A B r w M hr hB _ha henv hw n
  have hfn := hf n
  grind

/- The literal positive scaled coefficient recurrence in the candidate. -/
def R (a : Rat) (j : Nat) : Rat := (a^2+1)/(a^j+1)
def A (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => A a n * R a (n+1)

theorem R_nonneg (a : Rat) (ha : 1 ≤ a) (j : Nat) : 0 ≤ R a j := by
  have ha0 : 0 ≤ a := by grind
  have h1 := Rat.pow_nonneg (n:=j) ha0
  have h2 := Rat.pow_nonneg (n:=2) ha0
  have hi : 0 < (a^j+1)⁻¹ := Rat.inv_pos.mpr (by grind)
  unfold R
  rw [Rat.div_def]
  exact Rat.mul_nonneg (by grind) (Rat.le_of_lt hi)

theorem A_nonneg (a : Rat) (ha : 1 ≤ a) (j : Nat) : 0 ≤ A a j := by
  induction j with
  | zero => simp [A]; decide +kernel
  | succ n ih => exact Rat.mul_nonneg ih (R_nonneg a ha (n+1))

theorem R_decreases (a : Rat) (ha : 1 ≤ a) (j : Nat) : R a (j+1) ≤ R a j := by
  have ha0 : 0 ≤ a := by grind
  have h1 := Rat.pow_nonneg (n:=j) ha0
  have h2 := Rat.pow_nonneg (n:=j+1) ha0
  have hp := Rat.mul_le_mul_of_nonneg_left ha h1
  rw [Rat.mul_one, ← Rat.pow_succ] at hp
  have hd : 0 < a^j+1 := by grind
  have hd2 : 0 < a^(j+1)+1 := by grind
  have hden : a^j+1 ≤ a^(j+1)+1 := by grind
  have h := Rat.mul_le_mul_of_nonneg_left hden (R_nonneg a ha (j+1))
  have he : R a j*(a^j+1) = a^2+1 := Rat.div_mul_cancel (Rat.ne_of_gt hd)
  have he2 : R a (j+1)*(a^(j+1)+1) = a^2+1 := Rat.div_mul_cancel (Rat.ne_of_gt hd2)
  rw [he2, ← he] at h
  exact Rat.le_of_mul_le_mul_right h hd

theorem R_later (a : Rat) (ha : 1 ≤ a) (j n : Nat) : R a (j+n) ≤ R a j := by
  induction n with
  | zero => simp
  | succ n ih => exact Rat.le_trans (R_decreases a ha (j+n)) ih

theorem R4_R5_small (a : Rat) (ha : 15/4 ≤ a) : R a 4 < 1/12 ∧ R a 5 < 1/40 := by
  have ha0 : 0 ≤ a := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right ha ha0
  have h2 := Rat.mul_le_mul_of_nonneg_left ha (show 0 ≤ (15:Rat)/4 by decide +kernel)
  have hsq : (225:Rat)/16 ≤ a^2 := by grind
  have hsq0 := Rat.pow_nonneg (n:=2) ha0
  have hcube1 := Rat.mul_le_mul_of_nonneg_right hsq ha0
  have hcube2 := Rat.mul_le_mul_of_nonneg_left ha (show 0 ≤ (225:Rat)/16 by decide +kernel)
  have hcube : (3375:Rat)/64 ≤ a^3 := by grind
  have hfour := Rat.mul_le_mul_of_nonneg_right hsq hsq0
  have hfive := Rat.mul_le_mul_of_nonneg_right hcube hsq0
  have hp4 : 0 < a^4+1 := by have := Rat.pow_nonneg (n:=4) ha0; grind
  have hp5 : 0 < a^5+1 := by have := Rat.pow_nonneg (n:=5) ha0; grind
  unfold R
  constructor
  · apply (Rat.div_lt_iff hp4).mpr
    grind
  · apply (Rat.div_lt_iff hp5).mpr
    grind

theorem A3_le_one (a : Rat) (ha : 1 ≤ a) : A a 3 ≤ 1 := by
  have ha0 : 0 ≤ a := by grind
  have h2 := Rat.pow_nonneg (n:=2) ha0
  have h3 := Rat.pow_nonneg (n:=3) ha0
  have hd1 : 0 < a+1 := by grind
  have hd2 : 0 < a^2+1 := by grind
  have hd3 : 0 < a^3+1 := by grind
  have hr1 : R a 1*(a+1) = a^2+1 := by
    unfold R; rw [Rat.pow_one]; exact Rat.div_mul_cancel (Rat.ne_of_gt hd1)
  have hr2 : R a 2 = 1 := by
    have h := Rat.div_mul_cancel (a:=a^2+1) (b:=a^2+1) (Rat.ne_of_gt hd2)
    unfold R
    have h' : (a^2+1)/(a^2+1)*(a^2+1) = 1*(a^2+1) := by grind
    exact Rat.le_antisymm (Rat.le_of_mul_le_mul_right (by grind) hd2) (Rat.le_of_mul_le_mul_right (by grind) hd2)
  have hr3 : R a 3*(a^3+1) = a^2+1 := Rat.div_mul_cancel (Rat.ne_of_gt hd3)
  have hsq := Rat.pow_nonneg (n:=2) (show 0 ≤ a-1 by grind)
  have hp := Rat.mul_nonneg ha0 hsq
  have hden := Rat.mul_pos hd1 hd3
  have hclear : A a 3*((a+1)*(a^3+1)) = (a^2+1)^2 := by
    simp only [A, hr2, Rat.mul_one, Rat.one_mul]
    calc
      R a 1*R a 3*((a+1)*(a^3+1)) = (R a 1*(a+1))*(R a 3*(a^3+1)) := by grind
      _ = (a^2+1)^2 := by rw [hr1, hr3]; grind
  apply Rat.le_of_mul_le_mul_right (c:=(a+1)*(a^3+1)) _ hden
  rw [hclear, Rat.one_mul]
  grind

/-- Coefficient bound with the actual manuscript's scaled recurrence. -/
theorem source_tail (a : Rat) (ha : 1 ≤ a) (n : Nat) :
    A a (n+5) ≤ (A a 3*R a 4*R a 5)*(R a 5)^n := by
  apply coeff_envelope (fun n => A a (n+5)) _ _ (R_nonneg a ha 5) _ _ n
  · simp only [Nat.zero_add, A]
    grind
  · intro j
    have hj := R_later a ha 5 (j+1)
    have he : R a (j+5+1) ≤ R a 5 := by
      have h : j+5+1 = 5+(j+1) := by omega
      rw [h]; exact hj
    exact Rat.mul_le_mul_of_nonneg_left he (A_nonneg a ha (j+5))

/-- Uniform envelope used in the two t-derivative tail bounds. -/
theorem uniform_source_tail (a : Rat) (ha : 15/4 ≤ a) (n : Nat) :
    A a (n+5) ≤ (1/480:Rat)*(1/40:Rat)^n := by
  have ha1 : 1 ≤ a := by grind
  have hb := A3_le_one a ha1
  have hr := R4_R5_small a ha
  have h4 := R_nonneg a ha1 4
  have h5 := R_nonneg a ha1 5
  have hC := A_nonneg a ha1 3
  have hC4 := Rat.mul_le_mul_of_nonneg_right hb h4
  have hC4' : A a 3*R a 4 ≤ 1/12 := by grind
  have hC45 := Rat.mul_le_mul_of_nonneg_right hC4' h5
  have h5' := Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt hr.2) (show 0 ≤ (1:Rat)/12 by decide +kernel)
  apply coeff_envelope (fun n => A a (n+5)) _ _ (by decide +kernel) _ _ n
  · simp only [Nat.zero_add, A]
    change A a 3*R a 4*R a 5 ≤ 1/480
    grind
  · intro j
    have hj := R_later a ha1 5 (j+1)
    have he : R a (j+5+1) ≤ 1/40 := by
      have h : j+5+1 = 5+(j+1) := by omega
      rw [h]; exact Rat.le_trans hj (Rat.le_of_lt hr.2)
    exact Rat.mul_le_mul_of_nonneg_left he (A_nonneg a ha1 (j+5))

/-- The upper bound is for arbitrary finite prefixes of the actual scaled
coefficient sequence, not a numerical truncation. Here f can be any signed
first or second t derivative terms whose magnitudes obey the stated bound. -/
theorem first_t_tail (a : Rat) (ha : 15/4 ≤ a) (f : Nat → Rat)
    (hf : ∀ n, -(A a (n+5)*((n+5:Nat):Rat)) ≤ f n ∧ f n ≤ A a (n+5)*((n+5:Nat):Rat))
    (N : Nat) : -(5/456:Rat) ≤ pref f N ∧ pref f N ≤ 5/456 := by
  have h := weighted_tail (fun n => A a (n+5)) f (1/480) (1/40) (fun n => n+5) 5
    (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (fun n => A_nonneg a (by grind) (n+5)) (uniform_source_tail a ha) weight_first hf N
  have h1 : (1-2*(1/40:Rat)) = 19/20 := by decide +kernel
  have h2 : (1/480:Rat)*((5:Nat):Rat) = 1/96 := by decide +kernel
  rw [h1,h2] at h
  grind

theorem second_t_tail (a : Rat) (ha : 15/4 ≤ a) (f : Nat → Rat)
    (hf : ∀ n, -(A a (n+5)*(((n+5)*(n+4):Nat):Rat)) ≤ f n ∧ f n ≤ A a (n+5)*(((n+5)*(n+4):Nat):Rat))
    (N : Nat) : -(5/114:Rat) ≤ pref f N ∧ pref f N ≤ 5/114 := by
  have h := weighted_tail (fun n => A a (n+5)) f (1/480) (1/40) (fun n => (n+5)*(n+4)) 20
    (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (fun n => A_nonneg a (by grind) (n+5)) (uniform_source_tail a ha) weight_second hf N
  have h1 : (1-2*(1/40:Rat)) = 19/20 := by decide +kernel
  have h2 : (1/480:Rat)*((20:Nat):Rat) = 1/24 := by decide +kernel
  rw [h1,h2] at h
  grind

/-- Parameter derivative tail with the manuscript's sharper variable ratio.
The per-term hypothesis is the cleared logarithmic derivative bound
2a |A'_j| ≤ A_j j(j+1), multiplied by t^5 after using t^(j-5)≤1.
No bound on the number of terms is imposed. -/
theorem parameter_tail (a t : Rat) (ha : 15/4 ≤ a) (ht : 0 ≤ t) (f : Nat → Rat)
    (hf : ∀ n, -(A a (n+5)*t^5*(((n+5)*(n+6):Nat):Rat)) ≤ (2*a)*f n ∧
      (2*a)*f n ≤ A a (n+5)*t^5*(((n+5)*(n+6):Nat):Rat))
    (N : Nat) :
    -(15*A a 3*R a 4*R a 5*t^5) ≤ a*(1-2*R a 5)*pref f N ∧
      a*(1-2*R a 5)*pref f N ≤ 15*A a 3*R a 4*R a 5*t^5 := by
  have ha1 : 1 ≤ a := by grind
  have h3 := A_nonneg a ha1 3
  have h4 := R_nonneg a ha1 4
  have h5 := R_nonneg a ha1 5
  have hsmall := (R4_R5_small a ha).2
  have htp := Rat.pow_nonneg (n:=5) ht
  have hbase := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg h3 h4) h5) htp
  have henv : ∀ n, A a (n+5)*t^5 ≤ (A a 3*R a 4*R a 5*t^5)*(R a 5)^n := by
    intro n
    have h := Rat.mul_le_mul_of_nonneg_right (source_tail a ha1 n) htp
    have he : (A a 3*R a 4*R a 5)*(R a 5)^n*t^5 = (A a 3*R a 4*R a 5*t^5)*(R a 5)^n := by grind
    rw [he] at h; exact h
  have h := weighted_tail (fun n => A a (n+5)*t^5) (fun n => (2*a)*f n)
    (A a 3*R a 4*R a 5*t^5) (R a 5) (fun n => (n+5)*(n+6)) 30 h5 (by grind)
    hbase (fun n => Rat.mul_nonneg (A_nonneg a ha1 (n+5)) htp) henv weight_parameter hf N
  rw [pref_scale] at h
  change -(A a 3*R a 4*R a 5*t^5*((30:Nat):Rat)) ≤ (1-2*R a 5)*(2*a*pref f N) ∧
    (1-2*R a 5)*(2*a*pref f N) ≤ A a 3*R a 4*R a 5*t^5*((30:Nat):Rat) at h
  have h30 : ((30:Nat):Rat) = 30 := by decide +kernel
  rw [h30] at h
  have he : (1-2*R a 5)*(2*a*pref f N) = 2*(a*(1-2*R a 5)*pref f N) := by grind
  rw [he] at h
  have he2 : A a 3*R a 4*R a 5*t^5*30 = 2*(15*A a 3*R a 4*R a 5*t^5) := by grind
  rw [he2] at h
  grind

/- All-index connection to the algebraic formula for the parameter derivative. -/
def c (a : Rat) : Nat → Rat
  | 0 => 1
  | j+1 => c a j/(a^(j+1)+1)

theorem A_literal (a : Rat) (j : Nat) : A a j = c a j*(a^2+1)^j := by
  induction j with
  | zero => simp [A,c]
  | succ j ih =>
    simp only [A,c,R,ih,Rat.pow_succ,Rat.div_def]
    grind

def logSummand (a : Rat) (i : Nat) : Rat := ((i+1:Nat):Rat)*a^i/(a^(i+1)+1)
def logHead (a : Rat) (j : Nat) : Rat := 2*(j:Rat)*a/(a^2+1)
def logSlope (a : Rat) (j : Nat) : Rat := logHead a j-pref (logSummand a) j

theorem logSummand_scaled (a : Rat) (ha : 0 < a) (i : Nat) :
    0 ≤ a*logSummand a i ∧ a*logSummand a i ≤ ((i+1:Nat):Rat) := by
  have ha0 := Rat.le_of_lt ha
  have hi := Rat.pow_nonneg (n:=i) ha0
  have hi1 := Rat.pow_nonneg (n:=i+1) ha0
  have hn : 0 ≤ ((i+1:Nat):Rat) := Rat.natCast_le_natCast.mpr (Nat.zero_le _)
  have hd : 0 < a^(i+1)+1 := by grind
  have hc : logSummand a i*(a^(i+1)+1) = ((i+1:Nat):Rat)*a^i := Rat.div_mul_cancel (Rat.ne_of_gt hd)
  constructor
  · apply Rat.le_of_mul_le_mul_right (c:=a^(i+1)+1) _ hd
    have he : a*logSummand a i*(a^(i+1)+1) = a*(logSummand a i*(a^(i+1)+1)) := Rat.mul_assoc ..
    rw [he,hc,Rat.zero_mul]
    exact Rat.mul_nonneg ha0 (Rat.mul_nonneg hn hi)
  · apply Rat.le_of_mul_le_mul_right (c:=a^(i+1)+1) _ hd
    rw [Rat.mul_assoc,hc]
    have he : a*(((i+1:Nat):Rat)*a^i) = ((i+1:Nat):Rat)*a^(i+1) := by rw [Rat.pow_succ]; grind
    rw [he]
    exact Rat.mul_le_mul_of_nonneg_left (by grind) hn

theorem logHead_scaled (a : Rat) (ha : 0 < a) (j : Nat) :
    0 ≤ a*logHead a j ∧ a*logHead a j ≤ 2*(j:Rat) := by
  have ha0 := Rat.le_of_lt ha
  have h2 := Rat.pow_nonneg (n:=2) ha0
  have hj : 0 ≤ (j:Rat) := Rat.natCast_le_natCast.mpr (Nat.zero_le _)
  have hd : 0 < a^2+1 := by grind
  have hc : logHead a j*(a^2+1) = 2*(j:Rat)*a := Rat.div_mul_cancel (Rat.ne_of_gt hd)
  constructor
  · apply Rat.le_of_mul_le_mul_right (c:=a^2+1) _ hd
    rw [Rat.zero_mul,Rat.mul_assoc,hc]
    exact Rat.mul_nonneg ha0 (Rat.mul_nonneg (by grind) ha0)
  · apply Rat.le_of_mul_le_mul_right (c:=a^2+1) _ hd
    rw [Rat.mul_assoc,hc]
    have he : a*(2*(j:Rat)*a) = (2*(j:Rat))*a^2 := by grind
    rw [he]
    exact Rat.mul_le_mul_of_nonneg_left (by grind) (by grind)

theorem pref_zero (N : Nat) : pref (fun _ => 0) N = 0 := by
  induction N with
  | zero => rfl
  | succ n ih => simp [pref,ih]; grind

theorem triangular (N : Nat) : 2*pref (fun i => ((i+1:Nat):Rat)) N = (N:Rat)*((N:Rat)+1) := by
  induction N with
  | zero => simp [pref]
  | succ n ih =>
    change 2*(pref (fun i => ((i+1:Nat):Rat)) n + ((n+1:Nat):Rat)) = ((n+1:Nat):Rat)*(((n+1:Nat):Rat)+1)
    rw [Rat.mul_add,ih,Rat.natCast_add]
    have hone : ((1:Nat):Rat)=1 := by decide
    rw [hone]
    grind

theorem logSlope_bound (a : Rat) (ha : 0 < a) (j : Nat) (hj : 5 ≤ j) :
    -((j:Rat)*((j:Rat)+1)) ≤ 2*a*logSlope a j ∧
      2*a*logSlope a j ≤ (j:Rat)*((j:Rat)+1) := by
  have hl := pref_mono (fun _ => 0) (fun n => a*logSummand a n) (fun n => (logSummand_scaled a ha n).1) j
  have hu := pref_mono (fun n => a*logSummand a n) (fun n => ((n+1:Nat):Rat)) (fun n => (logSummand_scaled a ha n).2) j
  rw [pref_zero,pref_scale] at hl
  rw [pref_scale] at hu
  have htri := triangular j
  have hh := logHead_scaled a ha j
  have hjR : (5:Rat) ≤ (j:Rat) := by
    have h := Rat.natCast_le_natCast.mpr hj
    have h5 : ((5:Nat):Rat)=5 := by decide
    rw [h5] at h; exact h
  have hj0 : 0 ≤ (j:Rat) := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_left (show 4 ≤ (j:Rat)+1 by grind) hj0
  unfold logSlope
  grind

theorem pow_le_one (t : Rat) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (n : Nat) : t^n ≤ 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ]
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right ih ht0) (by rw [Rat.one_mul]; exact ht1)

theorem power_add (t : Rat) (m n : Nat) : t^(m+n)=t^m*t^n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.add_succ,Rat.pow_succ,Rat.pow_succ,ih,Rat.mul_assoc]

def signed (n : Nat) (x : Rat) := if n%2=0 then -x else x

theorem signed_preserves (n : Nat) (x d : Rat) (hl : -d ≤ x) (hu : x ≤ d) :
    -d ≤ signed n x ∧ signed n x ≤ d := by
  unfold signed
  split <;> grind

def firstTerm (a t : Rat) (n : Nat) : Rat := signed n (A a (n+5)*((n+5:Nat):Rat)*t^(n+4))
def secondTerm (a t : Rat) (n : Nat) : Rat := signed n (A a (n+5)*(((n+5)*(n+4):Nat):Rat)*t^(n+3))
def paramTerm (a t : Rat) (n : Nat) : Rat := signed n (A a (n+5)*logSlope a (n+5)*t^(n+5))

theorem first_t_literal (a t : Rat) (ha : 15/4 ≤ a) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (N : Nat) :
    -(5/456:Rat) ≤ pref (firstTerm a t) N ∧ pref (firstTerm a t) N ≤ 5/456 := by
  apply first_t_tail a ha _ _ N
  intro n
  have hA := A_nonneg a (by grind) (n+5)
  have hw : 0 ≤ ((n+5:Nat):Rat) := Rat.natCast_le_natCast.mpr (Nat.zero_le _)
  have hAw := Rat.mul_nonneg hA hw
  have hp := Rat.pow_nonneg (n:=n+4) ht0
  have hl := Rat.mul_nonneg hAw hp
  have hu := Rat.mul_le_mul_of_nonneg_left (pow_le_one t ht0 ht1 (n+4)) hAw
  rw [Rat.mul_one] at hu
  exact signed_preserves n _ _ (by grind) hu

theorem second_t_literal (a t : Rat) (ha : 15/4 ≤ a) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (N : Nat) :
    -(5/114:Rat) ≤ pref (secondTerm a t) N ∧ pref (secondTerm a t) N ≤ 5/114 := by
  apply second_t_tail a ha _ _ N
  intro n
  have hA := A_nonneg a (by grind) (n+5)
  have hw : 0 ≤ (((n+5)*(n+4):Nat):Rat) := Rat.natCast_le_natCast.mpr (Nat.zero_le _)
  have hAw := Rat.mul_nonneg hA hw
  have hp := Rat.pow_nonneg (n:=n+3) ht0
  have hl := Rat.mul_nonneg hAw hp
  have hu := Rat.mul_le_mul_of_nonneg_left (pow_le_one t ht0 ht1 (n+3)) hAw
  rw [Rat.mul_one] at hu
  exact signed_preserves n _ _ (by grind) hu

theorem parameter_literal (a t : Rat) (ha : 15/4 ≤ a) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (N : Nat) :
    -(15*A a 3*R a 4*R a 5*t^5) ≤ a*(1-2*R a 5)*pref (paramTerm a t) N ∧
      a*(1-2*R a 5)*pref (paramTerm a t) N ≤ 15*A a 3*R a 4*R a 5*t^5 := by
  apply parameter_tail a t ha ht0 _ _ N
  intro n
  have hlog := logSlope_bound a (by grind) (n+5) (by omega)
  have hweight : (((n+5)*(n+6):Nat):Rat) = ((n+5:Nat):Rat)*(((n+5:Nat):Rat)+1) := by
    rw [Rat.natCast_mul]
    have he : n+6=n+5+1 := by omega
    rw [he]
    simp only [Rat.natCast_add]
    have hone : ((1:Nat):Rat)=1 := by decide
    rw [hone]
  rw [← hweight] at hlog
  have hA := A_nonneg a (by grind) (n+5)
  have hw : 0 ≤ (((n+5)*(n+6):Nat):Rat) := Rat.natCast_le_natCast.mpr (Nat.zero_le _)
  have htp := Rat.pow_nonneg (n:=n+5) ht0
  have htp5 := Rat.pow_nonneg (n:=5) ht0
  have hp : t^(n+5) ≤ t^5 := by
    have he : n+5=5+n := by omega
    rw [he,power_add]
    have h := Rat.mul_le_mul_of_nonneg_left (pow_le_one t ht0 ht1 n) htp5
    rw [Rat.mul_one] at h; exact h
  have hl := Rat.mul_le_mul_of_nonneg_left hlog.1 (Rat.mul_nonneg hA htp)
  have hu := Rat.mul_le_mul_of_nonneg_left hlog.2 (Rat.mul_nonneg hA htp)
  have hmajor := Rat.mul_le_mul_of_nonneg_left hp (Rat.mul_nonneg hA hw)
  unfold paramTerm signed
  split <;> grind

#print axioms A_literal
#print axioms logSlope_bound
#print axioms first_t_literal
#print axioms second_t_literal
#print axioms parameter_literal
#print axioms first_t_tail
#print axioms second_t_tail
#print axioms parameter_tail
#print axioms R4_R5_small
#print axioms A3_le_one
#print axioms source_tail
#print axioms uniform_source_tail
#print axioms weight_first
#print axioms weight_second
#print axioms weight_parameter
#print axioms coeff_envelope
#print axioms geom_identity
#print axioms signed_geometric
#print axioms weighted_bound
#print axioms weighted_tail
end KummerTailOrganizer
