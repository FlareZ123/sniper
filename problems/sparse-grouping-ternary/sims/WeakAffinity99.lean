import RelativeBMO99

namespace WeakAffinity99
open RelativeBMO99
open RelativeBMO99.Tree (nn_mul sqnn square_mono abs_bounds abs_le_of_bounds abs_sq)

-- All affinity statements below are squared and therefore require no
-- irrational square-root operation in Std. Input weights are squares of
-- positive rationals. The manuscript gives the real-density bridge.
def weights (f : Nat → Rat) (i : Nat) : Rat := (f i)^2

theorem isum_pos (f : Nat → Rat) (h n : Nat) (hn : 0<n)
    (hp : ∀ i, h≤i → i<h+n → 0<f i) : 0<isum f h n := by
  have h1 := hp h (by omega) (by omega)
  have h2 := isum_subset f h n h 1 (by omega) (by omega) (fun i hi hj => Rat.le_of_lt (hp i hi hj))
  simp [isum,Rat.zero_add] at h2
  grind

private theorem div_nn (a b : Rat) (ha : 0≤a) (hb : 0<b) : 0≤a/b := by
  apply Rat.le_of_mul_le_mul_left _ hb
  rw [Rat.mul_zero,Rat.mul_comm,Rat.div_mul_cancel (Rat.ne_of_gt hb)]
  exact ha

private theorem div_eq_mul (a b : Rat) (hb : 0<b) : b*(a/b)=a := by
  rw [Rat.mul_comm,Rat.div_mul_cancel (Rat.ne_of_gt hb)]

-- Exact conversion of a relative variance estimate to a second moment.
theorem variance_to_moment (f : Nat → Rat) (h n : Nat) (C : Rat) (hn : 0<n)
    (hv : isum (fun i => (f i-intervalMean f h n)^2) h n ≤ C*(n:Rat)*(intervalMean f h n)^2) :
    (n:Rat)*isum (fun i => (f i)^2) h n ≤ (1+C)*(isum f h n)^2 := by
  let u := intervalMean f h n
  have hu := interval_mean_eq f h n hn
  change (n:Rat)*u=isum f h n at hu
  have he : isum (fun i => (f i-u)^2) h n =
      isum (fun i => (f i)^2-2*u*f i+u^2) h n := by
    apply isum_congr; intro i _ _; grind [Rat.pow_succ]
  rw [isum_plus,isum_sub,isum_mul,isum_const] at he
  change isum (fun i => (f i-u)^2) h n≤C*(n:Rat)*u^2 at hv
  rw [he,← hu] at hv
  have h1 : isum (fun i => (f i)^2) h n ≤ (1+C)*(n:Rat)*u^2 := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_left h1 (Rat.le_of_lt (Rat.natCast_lt_natCast.mpr hn))
  rw [← hu]
  grind

-- Cauchy-Schwarz, by a rational quadratic identity, including zero vectors.
theorem cauchy (x y : Nat → Rat) (h n : Nat) :
    (isum (fun i => x i*y i) h n)^2 ≤
      isum (fun i => (x i)^2) h n*isum (fun i => (y i)^2) h n := by
  let A := isum (fun i => (x i)^2) h n
  let B := isum (fun i => (y i)^2) h n
  let C := isum (fun i => x i*y i) h n
  have hA : 0≤A := isum_nn _ _ _ (fun i _ _ => sqnn _)
  have hB : 0≤B := isum_nn _ _ _ (fun i _ _ => sqnn _)
  by_cases hb : 0<B
  · have H := isum_nn (fun i => (B*x i-C*y i)^2) h n (fun i _ _ => sqnn _)
    have he : isum (fun i => (B*x i-C*y i)^2) h n =
        isum (fun i => B^2*(x i)^2-2*B*C*(x i*y i)+C^2*(y i)^2) h n := by
      apply isum_congr; intro i _ _; grind [Rat.pow_succ]
    rw [isum_plus,isum_sub,isum_mul,isum_mul,isum_mul] at he
    change _ = B^2*A-2*B*C*C+C^2*B at he
    rw [he] at H
    change C^2≤A*B
    apply Rat.le_of_mul_le_mul_left _ hb
    grind
  · have hB0 : B=0 := by grind
    have he : ∀ i, h≤i → i<h+n → y i=0 := by
      intro i hi hj
      have H := isum_subset (fun j => (y j)^2) h n i 1 hi (by omega) (fun j _ _ => sqnn _)
      simp [isum,Rat.zero_add] at H
      change (y i)^2≤B at H
      rw [hB0] at H
      by_cases hy : y i=0
      · exact hy
      · have hy' : 0<(y i).abs := Rat.abs_pos_iff.mpr hy
        have hs := Rat.mul_pos hy' hy'
        have hs' : 0<(y i).abs^2 := by simpa [Rat.pow_succ,Rat.one_mul] using hs
        rw [abs_sq] at hs'
        grind
    have hC : C=0 := by
      change isum (fun i => x i*y i) h n=0
      have hzero : isum (fun _ => (0:Rat)) h n=0 := by rw [isum_const,Rat.mul_zero]
      rw [← hzero]
      apply isum_congr; intro i hi hj; rw [he i hi hj,Rat.mul_zero]
    change C^2≤A*B
    rw [hC,hB0]
    grind [Rat.pow_succ]

-- Weighted Cauchy, using the exact rational weighted variance identity.
theorem weighted_cauchy (p q : Nat → Rat) (h n : Nat) (hn : 0<n)
    (hp : ∀ i, h≤i → i<h+n → 0<p i) :
    (isum q h n)^2 ≤ isum p h n*isum (fun i => (q i)^2/p i) h n := by
  let P := isum p h n
  let Q := isum q h n
  let u := Q/P
  have hP : 0<P := isum_pos p h n hn hp
  have hu : P*u=Q := div_eq_mul Q P hP
  have H := isum_nn (fun i => p i*(q i/p i-u)^2) h n (fun i hi hj => nn_mul (Rat.le_of_lt (hp i hi hj)) (sqnn _))
  have he : isum (fun i => p i*(q i/p i-u)^2) h n =
      isum (fun i => (q i)^2/p i-2*u*q i+u^2*p i) h n := by
    apply isum_congr
    intro i hi hj
    have hpi := hp i hi hj
    have h1 := div_eq_mul (q i) (p i) hpi
    have h2 := div_eq_mul ((q i)^2) (p i) hpi
    have h3 : p i*(q i/p i)^2=(q i)^2/p i := by
      have E : p i*(p i*(q i/p i)^2)=p i*((q i)^2/p i) := calc
        _ = (p i*(q i/p i))^2 := by grind [Rat.pow_succ]
        _ = (q i)^2 := by rw [h1]
        _ = _ := h2.symm
      apply Rat.le_antisymm <;> apply Rat.le_of_mul_le_mul_left _ hpi <;> rw [E] <;> exact Rat.le_refl
    grind [Rat.pow_succ]
  rw [isum_plus,isum_sub,isum_mul,isum_mul] at he
  change _ = isum (fun i => (q i)^2/p i) h n-2*u*Q+u^2*P at he
  rw [he] at H
  rw [← hu] at H
  have H1 : u^2*P≤isum (fun i => (q i)^2/p i) h n := by grind only [Rat.le_trans]
  have H2 := Rat.mul_le_mul_of_nonneg_left H1 (Rat.le_of_lt hP)
  change Q^2≤P*isum (fun i => (q i)^2/p i) h n
  rw [← hu]
  grind

-- Given each child affinity T_i^2≥g*S_i and a second moment bound
-- for child masses, combine them using weighted Cauchy twice. This is
-- the square-root-free form of the Hellinger propagation step.
theorem affinity_step (S T : Nat → Rat) (t : Nat) (g C : Rat) (ht : 0<t)
    (hg : 0≤g) (hS : ∀ i, i<t → 0<S i) (hT : ∀ i, i<t → 0<T i)
    (hchild : ∀ i, i<t → g*S i≤(T i)^2)
    (hvar : (t:Rat)*isum (fun i => (S i)^2) 0 t≤(1+C)*(isum S 0 t)^2) :
    g*(t:Rat)*isum S 0 t≤(1+C)*(isum T 0 t)^2 := by
  let s := isum S 0 t
  let z := isum T 0 t
  let R := fun i => (S i)^2/T i
  let U := fun i => (R i)^2/S i
  let r := isum R 0 t
  let u := isum U 0 t
  let s2 := isum (fun i => (S i)^2) 0 t
  have hs : 0<s := isum_pos S 0 t ht (fun i _ hi => hS i (by omega))
  have hz : 0<z := isum_pos T 0 t ht (fun i _ hi => hT i (by omega))
  have hR : ∀ i, i<t → 0≤R i := fun i hi => div_nn _ _ (sqnn _) (hT i hi)
  have hU : ∀ i, i<t → 0≤U i := fun i hi => div_nn _ _ (sqnn _) (hS i hi)
  have hr : 0≤r := isum_nn R 0 t (fun i _ hi => hR i (by omega))
  have h1 : s^2≤z*r := weighted_cauchy T S 0 t ht (fun i _ hi => hT i (by omega))
  have h2 : r^2≤s*u := weighted_cauchy S R 0 t ht (fun i _ hi => hS i (by omega))
  have hp : ∀ i, i<t → g*U i≤(S i)^2 := by
    intro i hi
    have hS' := hS i hi
    have hT' := hT i hi
    have hR' : T i*R i=(S i)^2 := div_eq_mul _ _ hT'
    have hU' : S i*U i=(R i)^2 := div_eq_mul _ _ hS'
    have h3 : (T i)^2*U i=(S i)^3 := by
      have E : S i*((T i)^2*U i)=S i*(S i)^3 := calc
        _ = (T i)^2*(S i*U i) := by grind
        _ = (T i)^2*(R i)^2 := by rw [hU']
        _ = (T i*R i)^2 := by grind [Rat.pow_succ]
        _ = ((S i)^2)^2 := by rw [hR']
        _ = _ := by grind [Rat.pow_succ]
      apply Rat.le_antisymm <;> apply Rat.le_of_mul_le_mul_left _ hS' <;> rw [E] <;> exact Rat.le_refl
    have h4 := Rat.mul_le_mul_of_nonneg_right (hchild i hi) (hU i hi)
    apply Rat.le_of_mul_le_mul_left _ hS'
    grind only [Rat.le_trans]
  have h3 := isum_mono (fun i => g*U i) (fun i => (S i)^2) 0 t (fun i _ hi => hp i (by omega))
  rw [isum_mul] at h3
  change g*u≤s2 at h3
  have h4 := square_mono (sqnn s) h1
  have h5 := Rat.mul_le_mul_of_nonneg_left h2 (sqnn z)
  have h6 : s^4≤z^2*s*u := by grind
  have h7 := Rat.mul_le_mul_of_nonneg_left h6 hg
  have h8 := Rat.mul_le_mul_of_nonneg_left h3 (nn_mul (sqnn z) (Rat.le_of_lt hs))
  have h9 : g*s^3≤z^2*s2 := by
    apply Rat.le_of_mul_le_mul_left _ hs
    grind
  have htR : 0≤(t:Rat) := Rat.le_of_lt (Rat.natCast_lt_natCast.mpr ht)
  have h10 := Rat.mul_le_mul_of_nonneg_left h9 htR
  change (t:Rat)*s2≤(1+C)*s^2 at hvar
  have h11 := Rat.mul_le_mul_of_nonneg_left hvar (sqnn z)
  change g*(t:Rat)*s≤(1+C)*z^2
  apply Rat.le_of_mul_le_mul_left _ (Rat.pow_pos hs (n:=2))
  grind


/-- Heavy entries are exactly those at least delta times the window mean. -/
abbrev isHeavy (a : Nat → Rat) (h n : Nat) (delta : Rat) (i : Nat) : Prop :=
  delta*intervalMean a h n≤a i

def indicator (a : Nat → Rat) (h n : Nat) (delta : Rat) (i : Nat) : Rat :=
  if isHeavy a h n delta i then 1 else 0

def Sparse (a : Nat → Rat) (h n : Nat) (delta : Rat) : Prop :=
  isum (indicator a h n delta) h n≤delta*(n:Rat)

def heavyPart (f a : Nat → Rat) (h n : Nat) (delta : Rat) (i : Nat) : Rat :=
  if isHeavy a h n delta i then f i else 0

def lightPart (f a : Nat → Rat) (h n : Nat) (delta : Rat) (i : Nat) : Rat :=
  if isHeavy a h n delta i then 0 else f i

private theorem weight_pos (f : Nat → Rat) (i : Nat) (hp : 0<f i) : 0<weights f i := by
  exact Rat.pow_pos hp

private theorem mean_nn (f : Nat → Rat) (h n : Nat) (hn : 0<n)
    (hp : ∀ i, h≤i → i<h+n → 0≤f i) : 0≤intervalMean f h n :=
  div_nn _ _ (isum_nn f h n hp) (Rat.natCast_lt_natCast.mpr hn)

theorem weak_unit_heavy_count (a : Nat → Rat) (N m h : Nat) (eta : Rat)
    (hfit : h+m≤N) (ha : WeakAvoid a N m eta) :
    (1-eta)*(m:Rat)≤isum (indicator a h m (1-eta)) h m := by
  let b := fun j => a (h+j)
  have he : (fun j => isum a (h+j*1) 1)=b := by
    funext j
    simp [b,isum,Rat.zero_add]
  have H := ha h 1 (by omega) (by omega)
  rw [he] at H
  have hm : intervalMean b 0 m=intervalMean a h m := by
    unfold intervalMean b
    rw [isum_shift,Nat.add_zero]
  have hL : light b 0 m eta=(fun j => light a h m eta (h+j)) := by
    funext j
    unfold light
    rw [hm]
  rw [hL,isum_shift,Nat.add_zero] at H
  have hsum : isum (indicator a h m (1-eta)) h m+isum (light a h m eta) h m=(m:Rat) := by
    rw [← isum_plus]
    have he : isum (fun i => indicator a h m (1-eta) i+light a h m eta i) h m = isum (fun _ => (1:Rat)) h m := by
      apply isum_congr
      intro i _ _
      unfold indicator light isHeavy
      by_cases hh : (1-eta)*intervalMean a h m≤a i
      · rw [ite_eq_left hh,ite_eq_right (by grind : ¬a i<(1-eta)*intervalMean a h m)]
        exact Rat.add_zero 1
      · rw [ite_eq_right hh,ite_eq_left (by grind : a i<(1-eta)*intervalMean a h m)]
        exact Rat.zero_add 1
    rw [he,isum_const,Rat.mul_one]
  grind

-- Weak avoidance at width 1 gives the bottom-level squared affinity.
theorem base_affinity (f : Nat → Rat) (N m h : Nat) (eta : Rat)
    (hm : 0<m) (_he : 0≤eta) (he' : eta≤1) (hfit : h+m≤N)
    (hp : ∀ i, i<N → 0<f i) (ha : WeakAvoid (weights f) N m eta) :
    (1-eta)^3*(m:Rat)*isum (weights f) h m≤(isum f h m)^2 := by
  let a := weights f
  let ep := 1-eta
  let u := intervalMean a h m
  let c := ep*u
  let I := indicator a h m ep
  let r := heavyPart f a h m ep
  let H := isum I h m
  let R := isum r h m
  let T := isum f h m
  have hep : 0≤ep := by grind
  have hu : 0≤u := mean_nn a h m hm (fun i _ hi => Rat.le_of_lt (weight_pos f i (hp i (by omega))))
  have hc : 0≤c := nn_mul hep hu
  have hH : ep*(m:Rat)≤H := weak_unit_heavy_count a N m h eta hfit ha
  have hR : 0≤R := isum_nn r h m (by
    intro i _ hi
    have hfi := hp i (by omega)
    change 0≤heavyPart f a h m ep i
    unfold heavyPart; split <;> grind)
  have hRT : R≤T := isum_mono r f h m (by
    intro i _ hi
    have hfi := hp i (by omega)
    change heavyPart f a h m ep i≤f i
    unfold heavyPart; split <;> grind)
  have hpair : ∀ i j, h≤i → i<h+m → h≤j → j<h+m → c*I i*I j≤r i*r j := by
    intro i j _ hi _ hj
    have hfi := hp i (by omega)
    have hfj := hp j (by omega)
    change c*indicator a h m ep i*indicator a h m ep j≤heavyPart f a h m ep i*heavyPart f a h m ep j
    by_cases hI : isHeavy a h m ep i <;> by_cases hJ : isHeavy a h m ep j
    · simp [indicator,heavyPart,hI,hJ,Rat.mul_one]
      change c≤(f i)^2 at hI
      change c≤(f j)^2 at hJ
      by_cases hle : f i≤f j
      · have hmul := Rat.mul_le_mul_of_nonneg_left hle (Rat.le_of_lt hfi)
        grind [Rat.pow_succ]
      · have hmul := Rat.mul_le_mul_of_nonneg_right (by grind : f j≤f i) (Rat.le_of_lt hfj)
        grind [Rat.pow_succ]
    · simp [indicator,heavyPart,hI,hJ,Rat.mul_zero]
    · simp [indicator,heavyPart,hI,hJ,Rat.zero_mul]
    · simp [indicator,heavyPart,hI,hJ,Rat.zero_mul,Rat.mul_zero]
  have hrow : ∀ i, h≤i → i<h+m → c*H*I i≤R*r i := by
    intro i hi hj
    have H' := isum_mono (fun j => c*I i*I j) (fun j => r i*r j) h m (fun j h1 h2 => hpair i j hi hj h1 h2)
    rw [isum_mul,isum_mul] at H'
    change c*I i*H≤r i*R at H'
    grind
  have hh := isum_mono (fun i => c*H*I i) (fun i => R*r i) h m hrow
  rw [isum_mul,isum_mul] at hh
  change c*H*H≤R*R at hh
  have h1 := square_mono (nn_mul hep (Rat.le_of_lt (Rat.natCast_lt_natCast.mpr hm))) hH
  have h2 := Rat.mul_le_mul_of_nonneg_left h1 hc
  have h3 := square_mono hR hRT
  have hmean := interval_mean_eq a h m hm
  change (m:Rat)*u=isum a h m at hmean
  change ep^3*(m:Rat)*isum a h m≤T^2
  rw [← hmean]
  grind [Rat.pow_succ]

-- Delta-sparsity forces a small squared affinity, with the exact original
-- heavy-count convention (threshold inclusive; count upper bound inclusive).
theorem sparse_affinity_upper (f : Nat → Rat) (n : Nat) (delta : Rat)
    (hn : 0<n) (hd : 0≤delta) (_hp : ∀ i, i<n → 0<f i)
    (hs : Sparse (weights f) 0 n delta) :
    (isum f 0 n)^2≤4*delta*(n:Rat)*isum (weights f) 0 n := by
  let a := weights f
  let I := indicator a 0 n delta
  let r := heavyPart f a 0 n delta
  let l := lightPart f a 0 n delta
  let H := isum I 0 n
  let R := isum r 0 n
  let L := isum l 0 n
  let T := isum f 0 n
  let S := isum a 0 n
  let u := intervalMean a 0 n
  have hH : H≤delta*(n:Rat) := hs
  have hS : 0≤S := isum_nn a 0 n (fun i _ hi => sqnn _)
  have hH0 : 0≤H := isum_nn I 0 n (by
    intro i _ _; change 0≤indicator a 0 n delta i; unfold indicator; split <;> decide)
  have hu : 0≤u := mean_nn a 0 n hn (fun i _ _ => sqnn _)
  have hδu := nn_mul hd hu
  have he1 : isum (fun i => r i*I i) 0 n=R := by
    apply isum_congr; intro i _ _
    change heavyPart f a 0 n delta i*indicator a 0 n delta i=heavyPart f a 0 n delta i
    unfold heavyPart indicator; split <;> grind
  have he2 : isum (fun i => (I i)^2) 0 n=H := by
    apply isum_congr; intro i _ _
    change (indicator a 0 n delta i)^2=indicator a 0 n delta i
    unfold indicator; split <;> decide
  have h3 : isum (fun i => (r i)^2) 0 n≤S := by
    apply isum_mono; intro i _ _
    change (heavyPart f a 0 n delta i)^2≤(f i)^2
    unfold heavyPart; split <;> grind [sqnn, Rat.pow_succ]
  have h4 := cauchy r I 0 n
  rw [he1,he2] at h4
  have h5 := Rat.mul_le_mul_of_nonneg_right h3 hH0
  have h6 := Rat.mul_le_mul_of_nonneg_left hH hS
  have hr : R^2≤delta*(n:Rat)*S := by grind
  have hl2 : isum (fun i => (l i)^2) 0 n≤(n:Rat)*(delta*u) := by
    rw [← isum_const (delta*u) 0 n]
    apply isum_mono
    intro i _ _
    change (lightPart f a 0 n delta i)^2≤delta*u
    by_cases h : isHeavy a 0 n delta i
    · simp [lightPart,h]
      grind [Rat.pow_succ]
    · simp [lightPart,h]
      change ¬delta*u≤(f i)^2 at h
      grind
  have hlc := cauchy l (fun _ => (1:Rat)) 0 n
  have hlc1 : isum (fun i => l i*1) 0 n=L := by simp [Rat.mul_one,L]
  have hlc2 : isum (fun _ => (1:Rat)^2) 0 n=(n:Rat) := by
    have he : (1:Rat)^2=1 := by decide
    rw [he,isum_const,Rat.mul_one]
  rw [hlc1,hlc2] at hlc
  have hmul := Rat.mul_le_mul_of_nonneg_right hl2 (Rat.le_of_lt (Rat.natCast_lt_natCast.mpr hn))
  have hmean := interval_mean_eq a 0 n hn
  change (n:Rat)*u=S at hmean
  have hlight : L^2≤delta*(n:Rat)*S := by
    rw [← hmean]
    grind
  have hsum : T=R+L := by
    change isum f 0 n=isum r 0 n+isum l 0 n
    rw [← isum_plus]
    apply isum_congr
    intro i _ _
    change f i=heavyPart f a 0 n delta i+lightPart f a 0 n delta i
    unfold heavyPart lightPart; split <;> grind
  have hsq := sqnn (R-L)
  change T^2≤4*delta*(n:Rat)*S
  rw [hsum]
  grind [Rat.pow_succ]


def factor (eta : Rat) : Rat := 1+64*(10*eta)^2

theorem factor_ge_one (eta : Rat) : 1≤factor eta := by
  have h := sqnn (10*eta)
  unfold factor
  grind

theorem factor_pos (eta : Rat) : 0<factor eta := by
  have h := factor_ge_one eta
  grind

-- Scale the affinity step without introducing an irrational root.
theorem scaled_affinity_step (S T : Nat → Rat) (t : Nat) (g F C : Rat) (ht : 0<t)
    (hg : 0≤g) (hF : 0<F) (hS : ∀ i, i<t → 0<S i) (hT : ∀ i, i<t → 0<T i)
    (hchild : ∀ i, i<t → g*S i≤F*(T i)^2)
    (hvar : (t:Rat)*isum (fun i => (S i)^2) 0 t≤(1+C)*(isum S 0 t)^2) :
    g*(t:Rat)*isum S 0 t≤F*(1+C)*(isum T 0 t)^2 := by
  have hEq := div_eq_mul g F hF
  have h := affinity_step S T t (g/F) C ht (div_nn _ _ hg hF) hS hT
    (fun i hi => by
      apply Rat.le_of_mul_le_mul_left _ hF
      have H := hchild i hi
      grind only [Rat.le_trans]) hvar
  have H := Rat.mul_le_mul_of_nonneg_left h (Rat.le_of_lt hF)
  grind only [Rat.le_trans]

-- Combine equal-width windows of width L=m*ell. The weak grouping
-- assumption gives the required mass moment estimate for the actual grid.
theorem combine_windows (f : Nat → Rat) (N m h ell t : Nat) (eta g F : Rat)
    (hm : 0<m) (he : 0≤eta) (he' : eta≤1/320)
    (ht : 0<t) (hell : 0<ell) (hsmall : (t:Rat)≤eta*(m:Rat))
    (hfit : h+t*(m*ell)≤N) (hp : ∀ i, i<N → 0<f i)
    (ha : WeakAvoid (weights f) N m eta) (hg : 0≤g) (hF : 0<F)
    (hchild : ∀ j, j<t → g*isum (weights f) (h+j*(m*ell)) (m*ell) ≤
       F*(isum f (h+j*(m*ell)) (m*ell))^2) :
    g*(t:Rat)*isum (weights f) h (t*(m*ell)) ≤
       F*factor eta*(isum f h (t*(m*ell)))^2 := by
  let L := m*ell
  let S := fun j => isum (weights f) (h+j*L) L
  let T := fun j => isum f (h+j*L) L
  have hL : 0<L := Nat.mul_pos hm hell
  have hp' : ∀ i, i<N → 0<weights f i := fun i hi => weight_pos f i (hp i hi)
  have hf : ∀ j, j<t → h+j*L+L≤N := by
    intro j hj
    have H := Nat.mul_le_mul_right L (show j+1≤t by omega)
    rw [Nat.add_mul,Nat.one_mul] at H
    change h+t*L≤N at hfit
    omega
  have hS : ∀ j, j<t → 0<S j := fun j hj => isum_pos _ _ _ hL (fun i _ hi => hp' i (by have := hf j hj; omega))
  have hT : ∀ j, j<t → 0<T j := fun j hj => isum_pos _ _ _ hL (fun i _ hi => hp i (by have := hf j hj; omega))
  have H := weak_coarse_variance (weights f) N m h ell t eta hm he he' ht hell hsmall hfit hp' ha
  change isum (fun j => (S j-intervalMean S 0 t)^2) 0 t≤64*(10*eta)^2*(t:Rat)*(intervalMean S 0 t)^2 at H
  have hv := variance_to_moment S 0 t (64*(10*eta)^2) ht H
  have Hstep := scaled_affinity_step S T t g F (64*(10*eta)^2) ht hg hF hS hT hchild hv
  change g*(t:Rat)*isum (weights f) h (t*L)≤F*factor eta*(isum f h (t*L))^2
  rw [isum_grid,isum_grid]
  exact Hstep

-- Main b-adic induction, with the original m retained at the bottom.
theorem interval_affinity (f : Nat → Rat) (N m b : Nat) (eta : Rat)
    (hm : 0<m) (hb : 2≤b) (hsmall : (b:Rat)≤eta*(m:Rat))
    (he : 0≤eta) (he' : eta≤1/320) (hp : ∀ i, i<N → 0<f i)
    (ha : WeakAvoid (weights f) N m eta) (d h : Nat) (hfit : h+m*b^d≤N) :
    (1-eta)^3*((m*b^d:Nat):Rat)*isum (weights f) h (m*b^d) ≤
      (factor eta)^d*(isum f h (m*b^d))^2 := by
  induction d generalizing h with
  | zero =>
    simp only [Nat.pow_zero,Nat.mul_one] at hfit ⊢
    simpa [Rat.pow_zero,Rat.one_mul] using base_affinity f N m h eta hm he (by grind) hfit hp ha
  | succ d ih =>
    let L := m*b^d
    have hell : 0<b^d := Nat.pow_pos (by omega)
    have heq : m*b^(d+1)=b*L := by simp [L,Nat.pow_succ,Nat.mul_comm,Nat.mul_left_comm]
    rw [heq] at hfit ⊢
    have hg : 0≤(1-eta)^3*(L:Rat) := nn_mul (Rat.le_of_lt (Rat.pow_pos (by grind))) (by exact Rat.natCast_nonneg)
    have H := combine_windows f N m h (b^d) b eta ((1-eta)^3*(L:Rat)) ((factor eta)^d)
      hm he he' (by omega) hell hsmall hfit hp ha hg (Rat.pow_pos (factor_pos eta)) (by
        intro j hj
        apply ih
        change h+j*L+L≤N
        have H := Nat.mul_le_mul_right L (show j+1≤b by omega)
        rw [Nat.add_mul,Nat.one_mul] at H
        omega)
    change (1-eta)^3*(L:Rat)*(b:Rat)*isum (weights f) h (b*L)≤(factor eta)^d*factor eta*(isum f h (b*L))^2 at H
    rw [Rat.natCast_mul,Rat.pow_succ]
    grind only [Rat.le_trans]

-- The top layer may contain fewer than b full windows.
theorem window_affinity (f : Nat → Rat) (N m b t d h : Nat) (eta : Rat)
    (hm : 0<m) (hb : 2≤b) (ht : 0<t) (htb : t≤b)
    (hsmall : (b:Rat)≤eta*(m:Rat)) (he : 0≤eta) (he' : eta≤1/320)
    (hp : ∀ i, i<N → 0<f i) (ha : WeakAvoid (weights f) N m eta)
    (hfit : h+t*(m*b^d)≤N) :
    (1-eta)^3*((t*(m*b^d):Nat):Rat)*isum (weights f) h (t*(m*b^d)) ≤
      (factor eta)^(d+1)*(isum f h (t*(m*b^d)))^2 := by
  let L := m*b^d
  have hell : 0<b^d := Nat.pow_pos (by omega)
  have hg : 0≤(1-eta)^3*(L:Rat) := nn_mul (Rat.le_of_lt (Rat.pow_pos (by grind))) (Rat.natCast_nonneg)
  have H := combine_windows f N m h (b^d) t eta ((1-eta)^3*(L:Rat)) ((factor eta)^d)
    hm he he' ht hell (Rat.le_trans (Rat.natCast_le_natCast.mpr htb) hsmall) hfit hp ha hg (Rat.pow_pos (factor_pos eta)) (by
      intro j hj
      apply interval_affinity f N m b eta hm hb hsmall he he' hp ha d
      change h+j*L+L≤N
      have H := Nat.mul_le_mul_right L (show j+1≤t by omega)
      rw [Nat.add_mul,Nat.one_mul] at H
      change h+t*L≤N at hfit
      omega)
  change (1-eta)^3*(L:Rat)*(t:Rat)*isum (weights f) h (t*L)≤(factor eta)^d*factor eta*(isum f h (t*L))^2 at H
  rw [Rat.natCast_mul,Rat.pow_succ]
  grind only [Rat.le_trans]


-- A tail window has no more than twice the mass of its adjacent preceding
-- window. Only two coarse blocks are used, not m-way comparability.
theorem weak_pair_ratio (f : Nat → Rat) (N m h ell : Nat) (eta : Rat)
    (hm : 0<m) (he : 0≤eta) (he' : eta≤1/320)
    (hell : 0<ell) (hsmall : 2≤eta*(m:Rat))
    (hfit : h+2*(m*ell)≤N) (hp : ∀ i, i<N → 0<f i)
    (ha : WeakAvoid f N m eta) :
    isum f (h+m*ell) (m*ell)≤2*isum f h (m*ell) := by
  let L := m*ell
  let b := fun j => isum f (h+j*L) L
  obtain ⟨hb,ho⟩ := weak_coarse_oscillation f N m h ell 2 eta hm he (by grind) (by omega) hell (by simpa using hsmall) hfit hp ha
  change (∀ j, j<2 → 0<b j) at hb
  let u := intervalMean b 0 2
  have hu := interval_mean_eq b 0 2 (by omega)
  change (↑(2:Nat):Rat)*u=isum b 0 2 at hu
  simp [isum,Rat.zero_add] at hu
  have H := ho 0 2 (by omega) (by omega)
  change isum (fun j => (b j-u).abs) 0 2≤10*eta*(↑(2:Nat):Rat)*u at H
  simp [isum,Rat.zero_add] at H
  have h0 := hb 0 (by omega)
  have h1 := hb 1 (by omega)
  have h2 := abs_bounds (b 0-u)
  have h3 := abs_bounds (b 1-u)
  have hl : b 1-b 0≤(b 0-u).abs+(b 1-u).abs := by
    have H0 := h2.1
    have H1 := h3.2
    grind (ematch := 0)
  have h4 : b 1-b 0≤10*eta*(b 0+b 1) := by
    apply Rat.le_trans hl
    calc
      _ ≤ 10*eta*2*u := H
      _ = _ := by grind (ematch := 0)
  have h5 := Rat.mul_le_mul_of_nonneg_right (show 10*eta≤1/3 by grind (ematch := 0)) (show 0≤b 0+b 1 by grind (ematch := 0))
  have h6 : b 1≤2*b 0 := by grind (ematch := 0)
  simpa [b,L] using h6

-- The exact finite lower affinity bound for arbitrary lengths, including
-- a nondivisible final tail. No assumption on n modulo m or b is needed.
theorem global_affinity (f : Nat → Rat) (n m b d : Nat) (eta : Rat)
    (hm : 0<m) (hb : 2≤b) (hsmall : (b:Rat)≤eta*(m:Rat))
    (he : 0≤eta) (he' : eta≤1/320) (hp : ∀ i, i<n → 0<f i)
    (ha : WeakAvoid (weights f) n m eta)
    (hL : m*b^d≤n) (hnL : n<b*(m*b^d)) :
    (1-eta)^3*(n:Rat)*isum (weights f) 0 n ≤
      6*(factor eta)^(d+1)*(isum f 0 n)^2 := by
  let L := m*b^d
  let t := n/L
  let S := isum (weights f) 0 n
  let T := isum f 0 n
  let e := (1-eta)^3
  let D := factor eta
  have hLp : 0<L := Nat.mul_pos hm (Nat.pow_pos (by omega))
  change L≤n at hL
  change n<b*L at hnL
  have htp : 0<t := Nat.div_pos hL hLp
  have htn : t*L≤n := Nat.div_mul_le_self n L
  have hnt : n<(t+1)*L := by
    have H := Nat.mod_add_div n L
    have H' := Nat.mod_lt n hLp
    change n%L+L*t=n at H
    rw [Nat.add_mul,Nat.one_mul,Nat.mul_comm t L]
    omega
  have htb : t≤b := by
    by_cases H : t≤b
    · exact H
    ·
      have H' := Nat.mul_le_mul_right L (show b≤t by omega)
      omega
  have hp' : ∀ i, i<n → 0<weights f i := fun i hi => weight_pos f i (hp i hi)
  have hS0 : 0≤S := isum_nn _ _ _ (fun i _ _ => sqnn _)
  have he0 : 0≤e := Rat.le_of_lt (Rat.pow_pos (by grind : 0<1-eta))
  have hD : 1≤D := factor_ge_one eta
  have hDp : 0<D := factor_pos eta
  have hDpow : 0≤D^d := Rat.le_of_lt (Rat.pow_pos hDp)
  have hDpow' : 0≤D^(d+1) := Rat.le_of_lt (Rat.pow_pos hDp)
  have hDpmono : D^d≤D^(d+1) := by
    rw [Rat.pow_succ]
    have H := Rat.mul_le_mul_of_nonneg_left hD hDpow
    rwa [Rat.mul_one] at H
  have hTsub : ∀ x k, x+k≤n → (isum f x k)^2≤T^2 := by
    intro x k hfit
    apply square_mono (isum_nn _ _ _ (fun i _ hi => Rat.le_of_lt (hp i (by omega))))
    exact isum_subset f 0 n x k (by omega) (by omega) (fun i _ hi => Rat.le_of_lt (hp i (by omega)))
  change e*(n:Rat)*S≤6*D^(d+1)*T^2
  by_cases ht : t=1
  · have hn2 : n≤2*L := by rw [ht] at hnt; omega
    have htail : isum (weights f) L (n-L)≤isum (weights f) (n-L) L :=
      isum_subset _ _ _ _ _ (by omega) (by omega) (fun i _ _ => sqnn _)
    have hSsplit : S=isum (weights f) 0 L+isum (weights f) L (n-L) := by
      change isum (weights f) 0 n=_
      have E := isum_add (weights f) 0 L (n-L)
      rw [Nat.zero_add,show L+(n-L)=n by omega] at E
      exact E
    let x := if S≤2*isum (weights f) 0 L then 0 else n-L
    have hx : x+L≤n := by dsimp [x]; split <;> omega
    let s := isum (weights f) x L
    have hs : S≤2*s := by dsimp [s,x]; split <;> grind
    have hs0 : 0≤s := isum_nn _ _ _ (fun i _ _ => sqnn _)
    have hh := interval_affinity f n m b eta hm hb hsmall he he' hp ha d x hx
    change e*(L:Rat)*s≤D^d*(isum f x L)^2 at hh
    have hnr : (n:Rat)≤2*(L:Rat) := by
      have H := Rat.natCast_le_natCast.mpr hn2
      simpa [Rat.natCast_mul] using H
    have hn0 : 0≤(n:Rat) := Rat.natCast_nonneg
    have h1 := Rat.mul_le_mul_of_nonneg_right hnr hS0
    have h2 := Rat.mul_le_mul_of_nonneg_left hs (show 0≤2*(L:Rat) by grind [Rat.natCast_nonneg])
    have h3 := Rat.mul_le_mul_of_nonneg_left (show (n:Rat)*S≤4*(L:Rat)*s by grind only [Rat.le_trans]) he0
    have h4 := Rat.mul_le_mul_of_nonneg_left (hTsub x L hx) hDpow
    have h5 := Rat.mul_le_mul_of_nonneg_right hDpmono (sqnn T)
    have h6 := nn_mul hDpow' (sqnn T)
    grind only [Rat.le_trans]
  · have ht2 : 2≤t := by omega
    have hn2 : 2*L≤n := by have H := Nat.mul_le_mul_right L ht2; omega
    let P := t*L
    let A := isum (weights f) 0 P
    let B := isum (weights f) (n-L) L
    let C := isum (weights f) (n-2*L) L
    have hP : P≤n := htn
    have hnP : n≤2*P := by
      have H := Nat.mul_le_mul_right L (show t+1≤2*t by omega)
      rw [Nat.mul_assoc] at H
      omega
    have htail : isum (weights f) P (n-P)≤B :=
      isum_subset _ _ _ _ _ (by dsimp [P]; rw [Nat.add_mul,Nat.one_mul] at hnt; omega) (by omega) (fun i _ _ => sqnn _)
    have hC : C≤A := isum_subset _ _ _ _ _ (by omega) (by
      rw [Nat.zero_add]
      dsimp [P]
      rw [Nat.add_mul,Nat.one_mul] at hnt
      omega) (fun i _ _ => sqnn _)
    have hB := weak_pair_ratio (weights f) n m (n-2*L) (b^d) eta hm he he' (Nat.pow_pos (by omega))
      (Rat.le_trans (by exact Rat.natCast_le_natCast.mpr hb) hsmall) (by change n-2*L+2*L≤n; omega) hp' ha
    change isum (weights f) (n-2*L+L) L≤2*C at hB
    rw [show n-2*L+L=n-L by omega] at hB
    change B≤2*C at hB
    have hSsplit : S=A+isum (weights f) P (n-P) := by
      change isum (weights f) 0 n=_
      dsimp [A]
      have E := isum_add (weights f) 0 P (n-P)
      rw [Nat.zero_add,show P+(n-P)=n by omega] at E
      exact E
    have hs : S≤3*A := by grind
    have hh := window_affinity f n m b t d 0 eta hm hb htp htb hsmall he he' hp ha (by simpa using htn)
    change e*(P:Rat)*A≤D^(d+1)*(isum f 0 P)^2 at hh
    have hnr : (n:Rat)≤2*(P:Rat) := by
      have H := Rat.natCast_le_natCast.mpr hnP
      simpa [Rat.natCast_mul] using H
    have h1 := Rat.mul_le_mul_of_nonneg_right hnr hS0
    have h2 := Rat.mul_le_mul_of_nonneg_left hs (show 0≤2*(P:Rat) by grind [Rat.natCast_nonneg])
    have h3 := Rat.mul_le_mul_of_nonneg_left (show (n:Rat)*S≤6*(P:Rat)*A by grind only [Rat.le_trans]) he0
    have h4 := Rat.mul_le_mul_of_nonneg_left (hTsub 0 P (by omega)) hDpow'
    grind only [Rat.le_trans]

-- Exact obstruction: sparse inputs and weak avoidance at every grouping
-- force this inequality, which gives the sharp joint logarithmic bound.
theorem sharp_weak_obstruction (f : Nat → Rat) (n m b d : Nat) (eta delta : Rat)
    (hm : 0<m) (hb : 2≤b) (hsmall : (b:Rat)≤eta*(m:Rat))
    (he : 0≤eta) (he' : eta≤1/320) (hd : 0≤delta)
    (hp : ∀ i, i<n → 0<f i) (ha : WeakAvoid (weights f) n m eta)
    (hs : Sparse (weights f) 0 n delta)
    (hL : m*b^d≤n) (hnL : n<b*(m*b^d)) :
    (1-eta)^3≤24*delta*(factor eta)^(d+1) := by
  have hn : 0<n := Nat.lt_of_lt_of_le (Nat.mul_pos hm (Nat.pow_pos (by omega))) hL
  have H1 := global_affinity f n m b d eta hm hb hsmall he he' hp ha hL hnL
  have H2 := sparse_affinity_upper f n delta hn hd hp hs
  have hD : 0≤6*(factor eta)^(d+1) := nn_mul (by decide) (Rat.le_of_lt (Rat.pow_pos (factor_pos eta)))
  have H3 := Rat.mul_le_mul_of_nonneg_left H2 hD
  let S := isum (weights f) 0 n
  have hS : 0<S := isum_pos _ _ _ hn (fun i _ hi => weight_pos f i (hp i (by omega)))
  have hNS : 0<(n:Rat)*S := Rat.mul_pos (Rat.natCast_lt_natCast.mpr hn) hS
  apply Rat.le_of_mul_le_mul_left _ hNS
  change _ ≤ _
  change (1-eta)^3*(n:Rat)*S≤6*(factor eta)^(d+1)*(isum f 0 n)^2 at H1
  change 6*(factor eta)^(d+1)*(isum f 0 n)^2≤6*(factor eta)^(d+1)*(4*delta*(n:Rat)*S) at H3
  grind only [Rat.le_trans]

#print axioms variance_to_moment
#print axioms cauchy
#print axioms weighted_cauchy
#print axioms affinity_step
#print axioms base_affinity
#print axioms sparse_affinity_upper
#print axioms combine_windows
#print axioms interval_affinity
#print axioms window_affinity
#print axioms weak_pair_ratio
#print axioms global_affinity
#print axioms sharp_weak_obstruction
end WeakAffinity99
