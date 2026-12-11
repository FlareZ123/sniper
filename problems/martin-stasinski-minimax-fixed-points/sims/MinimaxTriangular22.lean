import Std

/-! Literal formal-power-series coefficient triangularity for the canonical
midpoint classification. Convolution helper proofs adapt A103's
MinimaxRigidity103.lean. All sums are finite convolution coefficients;
this is not a finite-prefix test or an assumed inverse-coefficient formula. -/
namespace MinimaxTriangular22
abbrev Series := Nat → Rat

def sumNat : Nat → (Nat → Rat) → Rat
  | 0, f => f 0
  | n+1, f => sumNat n f + f (n+1)

theorem sum_congr (n : Nat) (f g : Nat → Rat)
    (h : ∀ i, i ≤ n → f i = g i) : sumNat n f = sumNat n g := by
  induction n with
  | zero => exact h 0 (by omega)
  | succ n ih =>
    rw [sumNat, sumNat, ih (fun i hi => h i (by omega)), h (n+1) (by omega)]

theorem sum_zero (n : Nat) (f : Nat → Rat)
    (h : ∀ i, i ≤ n → f i = 0) : sumNat n f = 0 := by
  induction n with
  | zero => exact h 0 (by omega)
  | succ n ih =>
    rw [sumNat, ih (fun i hi => h i (by omega)), h (n+1) (by omega), Rat.zero_add]

theorem sum_single (n k : Nat) (f : Nat → Rat) (hk : k ≤ n)
    (h : ∀ i, i ≤ n → i ≠ k → f i = 0) : sumNat n f = f k := by
  induction n with
  | zero =>
    have he : k = 0 := by omega
    subst k
    rfl
  | succ n ih =>
    rw [sumNat]
    by_cases hkn : k = n+1
    · rw [sum_zero n f (fun i hi => h i (by omega) (by omega)), ← hkn, Rat.zero_add]
    · rw [ih (by omega) (fun i hi hik => h i (by omega) hik), h (n+1) (by omega) (by omega), Rat.add_zero]

theorem sum_sub (n : Nat) (f g : Nat → Rat) :
    sumNat n (fun i => f i - g i) = sumNat n f - sumNat n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumNat, ih]; grind

def mul (f g : Series) (n : Nat) : Rat := sumNat n (fun i => f i * g (n-i))
def one : Series := fun n => if n = 0 then 1 else 0
def pow (f : Series) : Nat → Series
  | 0 => one
  | k+1 => mul (pow f k) f

def comp (f g : Series) (n : Nat) : Rat := sumNat n (fun k => f k * pow g k n)
def Id : Series := fun n => if n=1 then 1 else 0
def Quad : Series := fun n => if n=1 then 1 else if n=2 then -1 else 0
def Canon (c : Series) (n : Nat) : Rat := Id n + comp c Quad n

def Below (f : Series) (k : Nat) : Prop := ∀ n, n < k → f n = 0

theorem mul_below {f g : Series} {k l : Nat} (hf : Below f k) (hg : Below g l) :
    Below (mul f g) (k+l) := by
  intro n hn
  apply sum_zero
  intro i hi
  by_cases hik : i < k
  · rw [hf i hik, Rat.zero_mul]
  · rw [hg (n-i) (by omega), Rat.mul_zero]

theorem mul_at {f g : Series} {k l : Nat} (hf : Below f k) (hg : Below g l) :
    mul f g (k+l) = f k * g l := by
  unfold mul
  rw [sum_single (k+l) k _ (by omega)]
  · rw [show k+l-k = l by omega]
  · intro i hi hik
    by_cases hlt : i < k
    · rw [hf i hlt, Rat.zero_mul]
    · rw [hg (k+l-i) (by omega), Rat.mul_zero]

theorem zero_below_one (f : Series) (hf : f 0=0) : Below f 1 := by
  intro i hi
  have e : i=0 := by omega
  simpa [e] using hf

theorem pow_below (f : Series) (h0 : f 0=0) (k : Nat) : Below (pow f k) k := by
  induction k with
  | zero => intro n h; omega
  | succ k ih => exact mul_below ih (zero_below_one f h0)

theorem pow_leading (f : Series) (h0 : f 0=0) (k : Nat) : pow f k k = (f 1)^k := by
  induction k with
  | zero => simp [pow,one]
  | succ k ih =>
    have h := mul_at (pow_below f h0 k) (zero_below_one f h0)
    rw [ih] at h
    rw [pow,Rat.pow_succ]
    exact h

theorem pow_one (f : Series) (n : Nat) : pow f 1 n=f n := by
  change sumNat n (fun i => one i * f (n-i)) = f n
  rw [sum_single n 0 _ (by omega)]
  · simp [one,Rat.one_mul]
  · intro i hi hn
    simp [one,hn,Rat.zero_mul]

/-- Agreement below n forces agreement of k-fold powers below n+k-1. -/
theorem pow_agree_shift (f g : Series) (hf : f 0=0) (hg : g 0=0)
    (n : Nat) (hagree : ∀ i, i<n → f i=g i) (k j : Nat)
    (hj : j+1<n+k) : pow f k j=pow g k j := by
  induction k generalizing j with
  | zero => rfl
  | succ k ih =>
    change mul (pow f k) f j = mul (pow g k) g j
    unfold mul
    apply sum_congr
    intro i hi
    by_cases hik : i<k
    · rw [pow_below f hf k i hik,pow_below g hg k i hik,Rat.zero_mul,Rat.zero_mul]
    · by_cases hz : j-i=0
      · rw [hz,hf,hg,Rat.mul_zero,Rat.mul_zero]
      · rw [ih i (by omega),hagree (j-i) (by omega)]

theorem comp_outer_agree (f g h : Series) (n : Nat)
    (hagree : ∀ i, i≤n → f i=g i) : comp f h n=comp g h n := by
  unfold comp
  apply sum_congr
  intro i hi
  rw [hagree i hi]

/-- Outer leading discrepancy at n is multiplied by the n-th power
of the inner linear coefficient. -/
theorem comp_outer_delta (f g h : Series) (hh : h 0=0) (n : Nat)
    (hagree : ∀ i, i<n → f i=g i) :
    comp f h n-comp g h n=(f n-g n)*(h 1)^n := by
  unfold comp
  rw [← sum_sub,sum_single n n _ (by omega)]
  · rw [pow_leading h hh n]
    grind
  · intro i hi hn
    rw [hagree i (by omega),Rat.sub_self]

/-- The coefficient of H^k in degree n depends only on H_j for j<n
when 2<=k<=n. This makes an inverse coefficient triangular. -/
theorem comp_inner_delta (f h k : Series) (hh : h 0=0) (hk : k 0=0)
    (n : Nat) (hn : 2≤n) (hagree : ∀ i, i<n → h i=k i) :
    comp f h n-comp f k n=f 1*(h n-k n) := by
  unfold comp
  rw [← sum_sub,sum_single n 1 _ (by omega)]
  · rw [pow_one,pow_one]
    grind
  · intro i hi hne
    by_cases hi0 : i=0
    · subst i; simp [pow,one,Rat.sub_self]
    · rw [pow_agree_shift h k hh hk n hagree i n (by omega),Rat.sub_self]

theorem canon_agree (c d : Series) (n : Nat)
    (h : ∀ i, i≤n → c i=d i) : Canon c n=Canon d n := by
  unfold Canon
  rw [comp_outer_agree c d Quad n h]

theorem canon_delta (c d : Series) (n : Nat)
    (h : ∀ i, i<n → c i=d i) : Canon c n-Canon d n=c n-d n := by
  have hq0 : Quad 0=0 := by decide
  have hq1 : Quad 1=1 := by decide
  have e := comp_outer_delta c d Quad hq0 n h
  have hp : ∀ j : Nat, (1:Rat)^j=1 := by
    intro j
    induction j with
    | zero => rfl
    | succ n ih => rw [Rat.pow_succ,ih,Rat.mul_one]
  rw [hq1,hp n,Rat.mul_one] at e
  unfold Canon
  grind

theorem canon_linear (c : Series) (hc : c 0=0) : Canon c 1=1+c 1 := by
  unfold Canon comp
  simp [Id,sumNat,hc,pow_one,Quad,Rat.zero_mul,Rat.zero_add,Rat.mul_one]

theorem comp_linear (f h : Series) (_hh : h 0=0) : comp f h 1=f 1*h 1 := by
  unfold comp
  simp [sumNat,pow,one,Rat.mul_zero,Rat.zero_add]
  have he : mul one h 1=h 1 := pow_one h 1
  rw [he]

/-- Equal lower outer coefficients force equal lower inverse coefficients.
The hypothesis is the literal formal composition identity in every degree. -/
theorem inverse_agree (f g h k : Series) (hh : h 0=0) (hk : k 0=0)
    (hf1 : f 1≠0) (hf : ∀ i, comp f h i=Id i) (hg : ∀ i, comp g k i=Id i)
    (n : Nat) (hagree : ∀ i, i≤n → f i=g i) : ∀ i, i≤n → h i=k i := by
  intro i hi
  induction i using Nat.strongRecOn with
  | ind i ih =>
    by_cases h0 : i=0
    · simp [h0,hh,hk]
    · by_cases h1 : i=1
      · subst i
        have a := hf 1
        have b := hg 1
        rw [comp_linear f h hh] at a
        rw [comp_linear g k hk,← hagree 1 hi] at b
        grind
      · have d := comp_inner_delta f h k hh hk i (by omega) (fun j hj => ih j hj (by omega))
        have e := comp_outer_agree f g k i (fun j hj => hagree j (by omega))
        rw [hf i,e,hg i,Rat.sub_self] at d
        grind

/-- Exact all-degree affine inverse coefficient for the canonical parameter.
No Lagrange coefficient formula or truncated numerical approximation is
assumed: the conclusion follows from formal convolution composition. -/
theorem inverse_parameter_delta (c d h k : Series) (n : Nat)
    (hn : 2≤n) (hc : c 0=0) (_hd : d 0=0)
    (h0 : h 0=0) (k0 : k 0=0) (hlin : 1+c 1≠0)
    (hcInv : ∀ i, comp (Canon c) h i=Id i)
    (hdInv : ∀ i, comp (Canon d) k i=Id i)
    (hag : ∀ i, i<n → c i=d i) :
    (1+c 1)*(h n-k n)=-(c n-d n)*(h 1)^n := by
  have f1 : Canon c 1≠0 := by rw [canon_linear c hc]; exact hlin
  have hl : ∀ i, i<n → h i=k i := by
    intro i hi
    apply inverse_agree (Canon c) (Canon d) h k h0 k0 f1 hcInv hdInv (n-1)
    · intro j hj
      exact canon_agree c d j (fun l hl => hag l (by omega))
    · omega
  have d1 := comp_inner_delta (Canon c) h k h0 k0 n hn hl
  have d2 := comp_outer_delta (Canon c) (Canon d) k k0 n
    (fun j hj => canon_agree c d j (fun l hl => hag l (by omega)))
  rw [canon_delta c d n hag,← hl 1 (by omega)] at d2
  rw [hcInv n,canon_linear c hc] at d1
  rw [hdInv n] at d2
  grind

/-- The actual recursively constructed inverse coefficient. -/
def invCoeff (f : Series) (n : Nat) : Rat :=
  if n=0 then 0 else
    (Id n - comp f (fun i => if _h : i<n then invCoeff f i else 0) n) / f 1
termination_by n

theorem inv_zero (f : Series) : invCoeff f 0=0 := by
  rw [invCoeff]
  simp

theorem trunc_zero (f : Series) (n : Nat) : (fun i => if i<n then invCoeff f i else 0) 0=0 := by
  simp [inv_zero]

theorem inverse_exists (f : Series) (hf0 : f 0=0) (hf1 : f 1≠0) :
    ∀ n, comp f (invCoeff f) n=Id n := by
  intro n
  by_cases hn : n=0
  · subst n
    simp [comp,sumNat,pow,one,Id,hf0]
  · let trunc : Series := fun i => if i<n then invCoeff f i else 0
    have ht0 : trunc 0=0 := trunc_zero f n
    have htn : trunc n=0 := by simp [trunc]
    have he : invCoeff f n=(Id n-comp f trunc n)/f 1 := by
      rw [invCoeff]
      simp [hn,trunc]
    have hm : f 1*invCoeff f n=Id n-comp f trunc n := by
      rw [he]
      grind
    by_cases h1 : n=1
    · subst n
      rw [comp_linear f (invCoeff f) (inv_zero f)]
      rw [comp_linear f trunc ht0,htn,Rat.mul_zero] at hm
      grind
    · have hdelta := comp_inner_delta f (invCoeff f) trunc (inv_zero f) ht0 n (by omega)
        (fun i hi => by simp [trunc,hi])
      rw [htn] at hdelta
      grind

/-- The inverse coefficient is strictly decreasing with the last input
coefficient when the linear coefficient is positive. -/
theorem canonical_inverse_strict_decrease (c d : Series) (n : Nat)
    (hn : 2≤n) (hc : c 0=0) (hd : d 0=0)
    (hlin : 0<1+c 1) (hag : ∀ i, i<n → c i=d i)
    (hcd : c n<d n) : invCoeff (Canon d) n<invCoeff (Canon c) n := by
  have hlin' : 1+c 1≠0 := by grind
  have hcf : Canon c 1≠0 := by rw [canon_linear c hc]; exact hlin'
  have hdf : Canon d 1≠0 := by rw [canon_linear d hd,← hag 1 (by omega)]; exact hlin'
  have hc0 : Canon c 0=0 := by simp [Canon,Id,comp,sumNat,pow,one,hc,Rat.zero_add]
  have hd0 : Canon d 0=0 := by simp [Canon,Id,comp,sumNat,pow,one,hd,Rat.zero_add]
  have h1 := inverse_exists (Canon c) hc0 hcf 1
  rw [comp_linear _ _ (inv_zero _),canon_linear c hc] at h1
  have hp : 0<invCoeff (Canon c) 1 := by
    change (1+c 1)*invCoeff (Canon c) 1=1 at h1
    by_cases hpos : 0<invCoeff (Canon c) 1
    · exact hpos
    · have hnon : invCoeff (Canon c) 1≤0 := by grind
      have hm := Rat.mul_le_mul_of_nonneg_left hnon (by grind : 0≤1+c 1)
      rw [Rat.mul_zero] at hm
      grind
  have ha := inverse_parameter_delta c d (invCoeff (Canon c)) (invCoeff (Canon d)) n hn hc hd
    (inv_zero _) (inv_zero _) hlin' (inverse_exists _ hc0 hcf) (inverse_exists _ hd0 hdf) hag
  have hp' : 0<(invCoeff (Canon c) 1)^n := Rat.pow_pos hp
  have hneg : 0 < -(c n-d n) := by grind
  have hprod := Rat.mul_pos hneg hp'
  rw [← ha] at hprod
  apply Classical.byContradiction
  intro h
  have hz : invCoeff (Canon c) n-invCoeff (Canon d) n≤0 := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left hz (by grind : 0≤1+c 1)
  rw [Rat.mul_zero] at hm
  grind

/-- The nonnegative-inverse-coefficient region in each new canonical
coefficient is exactly a closed half-line, with an explicit finite cutoff. -/
def zeroAt (c : Series) (n : Nat) : Series := fun i => if i=n then 0 else c i

def upper (c : Series) (n : Nat) : Rat :=
    ((1+c 1)*invCoeff (Canon (zeroAt c n)) n) / (invCoeff (Canon c) 1)^n

theorem canonical_inverse_nonnegative_iff (c : Series) (n : Nat)
    (hn : 2≤n) (hc : c 0=0) (hlin : 0<1+c 1) :
    0≤invCoeff (Canon c) n ↔ c n≤upper c n := by
  let d := zeroAt c n
  have hd : d 0=0 := by simp [d,zeroAt,show 0≠n by omega,hc]
  have hd1 : d 1=c 1 := by simp [d,zeroAt,show 1≠n by omega]
  have hdn : d n=0 := by simp [d,zeroAt]
  have hag : ∀ i, i<n → c i=d i := by
    intro i hi
    simp [d,zeroAt,show i≠n by omega]
  have hlin' : 1+c 1≠0 := by grind
  have hcf : Canon c 1≠0 := by rw [canon_linear c hc]; exact hlin'
  have hdf : Canon d 1≠0 := by rw [canon_linear d hd,hd1]; exact hlin'
  have hc0 : Canon c 0=0 := by simp [Canon,Id,comp,sumNat,pow,one,hc,Rat.zero_add]
  have hd0 : Canon d 0=0 := by simp [Canon,Id,comp,sumNat,pow,one,hd,Rat.zero_add]
  have h1 := inverse_exists (Canon c) hc0 hcf 1
  rw [comp_linear _ _ (inv_zero _),canon_linear c hc] at h1
  change (1+c 1)*invCoeff (Canon c) 1=1 at h1
  have hp : 0<invCoeff (Canon c) 1 := by
    have hi := Rat.inv_pos.mpr hlin
    have e : invCoeff (Canon c) 1=(1+c 1)⁻¹ := by grind
    rw [e]
    exact hi
  have hp' : 0<(invCoeff (Canon c) 1)^n := Rat.pow_pos hp
  have hpn : (invCoeff (Canon c) 1)^n≠0 := by grind
  have ha := inverse_parameter_delta c d (invCoeff (Canon c)) (invCoeff (Canon d)) n hn hc hd
    (inv_zero _) (inv_zero _) hlin' (inverse_exists _ hc0 hcf) (inverse_exists _ hd0 hdf) hag
  rw [hdn] at ha
  have eu : upper c n * (invCoeff (Canon c) 1)^n = (1+c 1)*invCoeff (Canon d) n := by
    unfold upper
    change ((1+c 1)*invCoeff (Canon d) n)/(invCoeff (Canon c) 1)^n * _ = _
    grind
  have er : (1+c 1)*invCoeff (Canon c) n=(upper c n-c n)*(invCoeff (Canon c) 1)^n := by grind
  constructor
  · intro hm
    apply Classical.byContradiction
    intro h
    have hz : 0<c n-upper c n := by grind
    have hpos := Rat.mul_pos hz hp'
    have hnon := Rat.mul_nonneg (Rat.le_of_lt hlin) hm
    grind
  · intro hm
    apply Classical.byContradiction
    intro h
    have hn' : 0 < -invCoeff (Canon c) n := by grind
    have hp2 := Rat.mul_pos hlin hn'
    have hnon := Rat.mul_nonneg (by grind : 0≤upper c n-c n) (Rat.le_of_lt hp')
    grind

#print axioms pow_agree_shift
#print axioms comp_outer_delta
#print axioms comp_inner_delta
#print axioms inverse_agree
#print axioms inverse_parameter_delta
#print axioms inverse_exists
#print axioms canonical_inverse_strict_decrease
#print axioms canonical_inverse_nonnegative_iff
end MinimaxTriangular22
