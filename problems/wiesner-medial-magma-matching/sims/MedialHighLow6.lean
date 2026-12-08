import MedialWeighted6

/-! Finite-sum high/low transfer and weighted multifeature Gram machinery.
    Lean 4.36.0-rc2. Build MedialWeighted6.olean first and set LEAN_PATH
    to its directory. No Mathlib. -/
namespace MedialHighLow6
open MedialWeighted6
variable {α β γ : Type}

/-- Exact transpose transfer of high cells not meeting a medium endpoint.
    No symmetry assumption on the predicates is needed: the full square is
    transposed, and a high row cell is either cross or low at the other end. -/
theorem high_low_transfer (xs : List α) (hi mid : α → α → Bool) :
    ssum xs (fun a => ssum xs (fun b => if hi a b then 1 else 0)) ≤
      ssum xs (fun a => ssum xs (fun b => if hi a b && mid b a then 1 else 0)) +
      ssum xs (fun a => ssum xs (fun b => if mid a b then 0 else 1)) := by
  have hpoint (a b : α) : (if hi a b then (1:Rat) else 0) ≤
      (if hi a b && mid b a then 1 else 0) + (if mid b a then 0 else 1) := by
    cases h₁ : hi a b <;> cases h₂ : mid b a <;> simp [h₁,h₂] <;> grind
  calc
    _ ≤ ssum xs (fun a => ssum xs (fun b =>
        (if hi a b && mid b a then 1 else 0) + (if mid b a then 0 else 1))) := by
          apply ssum_le; intro a _
          exact ssum_le xs _ _ (fun b _ => hpoint a b)
    _ = _ := by
      have he : ssum xs (fun a => ssum xs (fun b =>
          (if hi a b && mid b a then 1 else 0) + (if mid b a then 0 else 1))) =
          ssum xs (fun a => ssum xs (fun b => if hi a b && mid b a then 1 else 0) +
             ssum xs (fun b => if mid b a then 0 else 1)) := by
        apply ssum_congr; intro a _; rw [ssum_add]
      rw [he, ssum_add]
      rw [ssum_swap xs xs (fun a b => if mid b a then (0:Rat) else 1)]

/-- Partition a finite rational sum according to a Boolean predicate. -/
theorem ssum_partition (xs : List α) (p : α → Bool) (f : α → Rat) :
    ssum xs f = ssum (xs.filter p) f + ssum (xs.filter (fun a => !p a)) f := by
  induction xs with
  | nil => simp; grind
  | cons a xs ih =>
    cases hp : p a <;> simp [List.filter_cons,hp,ih] <;> grind

theorem ssum_filter_le (xs : List α) (p : α → Bool) (f : α → Rat)
    (hf : ∀ a ∈ xs, 0 ≤ f a) : ssum (xs.filter p) f ≤ ssum xs f := by
  rw [ssum_partition xs p f]
  have hn := ssum_nonneg (xs.filter (fun a => !p a)) f
    (fun a ha => hf a (List.mem_filter.mp ha).1)
  exact (Rat.le_iff_sub_nonneg _ _).mpr (by grind)

/-- A color is either small in opposite-endpoint degree, where cross cells
    are bounded by s*h, or large, where the high-degree packing bound applies.
    The packing hypothesis is used only on the filtered large-color list. -/
theorem cross_split (zs : List β) (h d b l : β → Rat) (R s n u : Rat)
    (hR : 0 ≤ R) (hs : 0 < s) (hu : 0 ≤ u)
    (hh : ∀ z ∈ zs, 0 ≤ h z) (hd : ∀ z ∈ zs, 0 ≤ d z)
    (hl : ∀ z ∈ zs, 0 ≤ l z)
    (hprod : ∀ z ∈ zs, b z ≤ h z * d z)
    (hcap : ∀ z ∈ zs, b z ≤ R*h z + l z)
    (hpack : ssum (zs.filter (fun z => decide (s ≤ d z))) h ≤
      n + u * ((zs.filter (fun z => decide (s ≤ d z))).length : Rat)) :
    ssum zs b ≤ s * ssum zs h + R*(n + u*(ssum zs d / s)) + ssum zs l := by
  let p (z : β) : Bool := decide (s ≤ d z)
  let large := zs.filter p
  let small := zs.filter (fun z => !p z)
  have hlarge (z : β) (hz : z ∈ large) : z ∈ zs ∧ s ≤ d z := by
    have hm := List.mem_filter.mp hz
    exact ⟨hm.1, of_decide_eq_true hm.2⟩
  have hsmall (z : β) (hz : z ∈ small) : z ∈ zs ∧ d z ≤ s := by
    have hm := List.mem_filter.mp hz
    have hp : ¬ s ≤ d z := by
      simpa [p] using hm.2
    exact ⟨hm.1, by grind⟩
  have hlen : (large.length : Rat) ≤ ssum zs d / s := by
    have he := ssum_le large (fun _ => s) d (fun z hz => (hlarge z hz).2)
    rw [ssum_const] at he
    have ht := Rat.le_trans he (ssum_filter_le zs p d hd)
    apply Rat.le_of_mul_le_mul_left (c := s) _ hs
    rw [Rat.mul_comm s (large.length : Rat), Rat.mul_comm s (ssum zs d / s),
        Rat.div_mul_cancel (Rat.ne_of_gt hs)]
    exact ht
  have hp : ssum large h ≤ n + u*(ssum zs d / s) := by
    exact Rat.le_trans hpack ((Rat.add_le_add_left).mpr (Rat.mul_le_mul_of_nonneg_left hlen hu))
  have hS : ssum small b ≤ s * ssum zs h := by
    calc
      _ ≤ ssum small (fun z => s*h z) := by
        apply ssum_le; intro z hz
        have hm := hsmall z hz
        have hh' := Rat.mul_le_mul_of_nonneg_left hm.2 (hh z hm.1)
        rw [Rat.mul_comm (h z) s] at hh'
        exact Rat.le_trans (hprod z hm.1) hh'
      _ = s * ssum small h := ssum_mul small s h
      _ ≤ _ := Rat.mul_le_mul_of_nonneg_left (ssum_filter_le zs _ h hh) (Rat.le_of_lt hs)
  have hL : ssum large b ≤ R*(n+u*(ssum zs d/s)) + ssum zs l := by
    calc
      _ ≤ ssum large (fun z => R*h z + l z) :=
        ssum_le large _ _ (fun z hz => hcap z (hlarge z hz).1)
      _ = R*ssum large h + ssum large l := by rw [ssum_add, ssum_mul]
      _ ≤ _ := by
        have h1 := Rat.mul_le_mul_of_nonneg_left hp hR
        have h2 := ssum_filter_le zs p l hl
        grind
  rw [ssum_partition zs p b]
  change ssum large b + ssum small b ≤ _
  have ht : ssum large b+ssum small b ≤ R*(n+u*(ssum zs d/s))+ssum zs l+s*ssum zs h := by grind
  have he : R*(n+u*(ssum zs d/s))+ssum zs l+s*ssum zs h =
      s*ssum zs h+R*(n+u*(ssum zs d/s))+ssum zs l := by grind
  rwa [he] at ht

/-- Squared sums expand exactly to the weighted Gram kernel. -/
theorem gram_expansion (xs : List α) (ys : List β) (w : α → Rat) (v : α → β → Rat) :
    ssum ys (fun z => (ssum xs (fun a => w a * v a z))^2) =
      ssum xs (fun a => ssum xs (fun b => w a * w b * ssum ys (fun z => v a z * v b z))) := by
  calc
    _ = ssum ys (fun z => ssum xs (fun a => ssum xs (fun b => (w a * v a z) * (w b * v b z)))) := by
      apply ssum_congr; intro z _
      have he : (ssum xs (fun a => w a * v a z))^2 =
          ssum xs (fun a => w a * v a z) * ssum xs (fun a => w a * v a z) := by grind
      rw [he, ssum_product]
    _ = ssum xs (fun a => ssum ys (fun z => ssum xs (fun b => (w a * v a z) * (w b * v b z)))) := by
      rw [ssum_swap]
    _ = _ := by
      apply ssum_congr; intro a _
      rw [ssum_swap]
      apply ssum_congr; intro b _
      calc
        _ = ssum ys (fun z => (w a * w b) * (v a z * v b z)) := by
          apply ssum_congr; intros; grind
        _ = _ := ssum_mul ys _ _

/-- Multi-feature Gram inequality with an arbitrary finite feature list and
    nonnegative feature weights. Each feature uses the SAME color support,
    so the support-size factor is R, not R times the feature count. -/
theorem gram_features [DecidableEq α] (xs : List α) (ys : List β) (fs : List γ)
    (hn : xs.Nodup) (w : α → Rat) (lf : γ → Rat) (v : γ → α → β → Rat)
    (D K R : Rat)
    (hw : ∀ a ∈ xs, 0 ≤ w a) (hf : ∀ i ∈ fs, 0 ≤ lf i)
    (hR : (ys.length : Rat) ≤ R)
    (hoff : ∀ a ∈ xs, ∀ b ∈ xs, a ≠ b →
      ssum fs (fun i => lf i * ssum ys (fun z => v i a z * v i b z)) ≤ D)
    (hdiag : ∀ a ∈ xs, w a * (ssum fs (fun i => lf i * ssum ys (fun z => (v i a z)^2)) - D) ≤ K) :
    ssum fs (fun i => lf i * (ssum xs (fun a => w a * ssum ys (v i a)))^2) ≤
      R * (D * (ssum xs w)^2 + K * ssum xs w) := by
  let W := ssum xs w
  let u (i : γ) (z : β) := ssum xs (fun a => w a * v i a z)
  let G (a b : α) := ssum fs (fun i => lf i * ssum ys (fun z => v i a z * v i b z))
  let E := ssum fs (fun i => lf i * ssum ys (fun z => (u i z)^2))
  have hR0 : 0 ≤ R := Rat.le_trans Rat.natCast_nonneg hR
  have cs (i : γ) : (ssum xs (fun a => w a * ssum ys (v i a)))^2 ≤
      R * ssum ys (fun z => (u i z)^2) := by
    have hm : ssum ys (u i) = ssum xs (fun a => w a * ssum ys (v i a)) := by
      unfold u
      rw [ssum_swap]
      apply ssum_congr; intro a _; rw [ssum_mul]
    have hc := weighted_cauchy ys (fun _ => 1) (u i) (fun _ _ => by decide)
    simp [Rat.one_mul, ssum_const] at hc
    rw [hm] at hc
    exact Rat.le_trans hc (Rat.mul_le_mul_of_nonneg_right hR
      (ssum_nonneg ys _ (fun z _ => sq_nonneg _)))
  have hmass : ssum fs (fun i => lf i * (ssum xs (fun a => w a * ssum ys (v i a)))^2) ≤ R*E := by
    calc
      _ ≤ ssum fs (fun i => lf i * (R * ssum ys (fun z => (u i z)^2))) :=
        ssum_le fs _ _ (fun i hi => Rat.mul_le_mul_of_nonneg_left (cs i) (hf i hi))
      _ = _ := by
        unfold E
        rw [← ssum_mul]
        apply ssum_congr; intros; grind
  have he : E = ssum xs (fun a => ssum xs (fun b => w a*w b*G a b)) := by
    unfold E u G
    calc
      _ = ssum fs (fun i => lf i * ssum xs (fun a => ssum xs (fun b => w a*w b*ssum ys (fun z => v i a z*v i b z)))) := by
        apply ssum_congr; intro i _; rw [gram_expansion]
      _ = ssum fs (fun i => ssum xs (fun a => ssum xs (fun b => lf i*(w a*w b*ssum ys (fun z => v i a z*v i b z))))) := by
        apply ssum_congr; intro i _; rw [← ssum_mul]
        apply ssum_congr; intro a _; rw [← ssum_mul]
      _ = ssum xs (fun a => ssum fs (fun i => ssum xs (fun b => lf i*(w a*w b*ssum ys (fun z => v i a z*v i b z))))) := by
        rw [ssum_swap]
      _ = _ := by
        apply ssum_congr; intro a _; rw [ssum_swap]
        apply ssum_congr; intro b _; rw [← ssum_mul]
        apply ssum_congr; intros; grind
  have entry (a : α) (ha : a ∈ xs) (b : α) (hb : b ∈ xs) :
      w a*w b*G a b ≤ D*w a*w b + (if a=b then K*w a else 0) := by
    by_cases hab : a=b
    · subst b
      have hg : G a a = ssum fs (fun i => lf i*ssum ys (fun z => (v i a z)^2)) := by
        unfold G; apply ssum_congr; intro i _
        apply congrArg; apply ssum_congr; intros; grind
      have hd := Rat.mul_le_mul_of_nonneg_left (hdiag a ha) (hw a ha)
      rw [← hg] at hd
      have hh : w a*(w a*(G a a-D)) = w a*w a*G a a-D*w a*w a := by grind
      rw [hh] at hd
      exact Rat.sub_right_le_iff_le_add.mp hd |> fun h => by simpa [Rat.add_comm, Rat.mul_comm] using h
    · simp only [ite_eq_right hab, Rat.add_zero]
      have hh := Rat.mul_le_mul_of_nonneg_left (hoff a ha b hb hab) (Rat.mul_nonneg (hw a ha) (hw b hb))
      change w a*w b*G a b ≤ w a*w b*D at hh
      have hh' : w a*w b*D = D*w a*w b := by grind
      rwa [hh'] at hh
  have hE : E ≤ D*W^2+K*W := by
    rw [he]
    calc
      _ ≤ ssum xs (fun a => ssum xs (fun b => D*w a*w b + (if a=b then K*w a else 0))) := by
        apply ssum_le; intro a ha; exact ssum_le xs _ _ (entry a ha)
      _ = _ := by
        have hh : ssum xs (fun a => ssum xs (fun b => D*w a*w b+(if a=b then K*w a else 0))) =
            ssum xs (fun a => (D*W)*w a+K*w a) := by
          apply ssum_congr; intro a ha
          rw [ssum_add, ssum_mul, ssum_delta xs a _ hn, ite_eq_left ha]
          change D*w a*W+K*w a = _; grind
        rw [hh, ssum_add, ssum_mul, ssum_mul]
        change D*W*W+K*W = _; grind
  exact Rat.le_trans hmass (Rat.mul_le_mul_of_nonneg_left hE hR0)

/-- Aggregate the local feature energies with the SAME positive weights. -/
theorem aggregate_features (xs : List α) (fs : List γ) (W : α → Rat)
    (T : γ → α → Rat) (lf : γ → Rat) (A B : Rat)
    (hw : ∀ a ∈ xs, 0 ≤ W a) (hf : ∀ i ∈ fs, 0 ≤ lf i)
    (hz : ∀ a ∈ xs, W a=0 → ∀ i ∈ fs, T i a=0)
    (hb : 0 ≤ B)
    (he : ∀ a ∈ xs, ssum fs (fun i => lf i*(T i a)^2) ≤ W a*(A*W a+B)) :
    ssum fs (fun i => lf i*(ssum xs (T i))^2) ≤
      ssum xs W * (A*ssum xs W+(xs.length:Rat)*B) := by
  let x (i : γ) (a : α) := T i a / W a
  let WT := ssum xs W
  have hrep (i : γ) (hi : i ∈ fs) (a : α) (ha : a ∈ xs) : W a*x i a=T i a := by
    by_cases h : W a=0
    · rw [h,hz a ha h i hi]; grind
    · unfold x; rw [Rat.mul_comm (W a), Rat.div_mul_cancel h]
  have hc (i : γ) (hi : i ∈ fs) : (ssum xs (T i))^2 ≤ WT*ssum xs (fun a => W a*(x i a)^2) := by
    have h := weighted_cauchy xs W (x i) hw
    rw [ssum_congr xs _ (T i) (hrep i hi)] at h
    exact h
  have hlocal (a : α) (ha : a ∈ xs) :
      ssum fs (fun i => lf i*(W a*(x i a)^2)) ≤ A*W a+B := by
    by_cases h : W a=0
    · rw [h]
      have heq : ssum fs (fun i => lf i*(0*(x i a)^2))=0 := by
        have h0 := ssum_const fs 0
        simpa [Rat.zero_mul,Rat.mul_zero] using h0
      rw [heq,Rat.mul_zero,Rat.zero_add]; exact hb
    · have hp : 0 < W a := Rat.lt_of_le_of_ne (hw a ha) (Ne.symm h)
      apply Rat.le_of_mul_le_mul_left (c := W a) _ hp
      rw [← ssum_mul]
      have hh : ssum fs (fun i => W a*(lf i*(W a*(x i a)^2))) = ssum fs (fun i => lf i*(T i a)^2) := by
        apply ssum_congr; intro i hi
        have h1 : W a*(lf i*(W a*(x i a)^2))=lf i*(W a*x i a)^2 := by grind
        rw [h1,hrep i hi a ha]
      rw [hh]; exact he a ha
  have hs : ssum fs (fun i => lf i*ssum xs (fun a => W a*(x i a)^2)) ≤ A*WT+(xs.length:Rat)*B := by
    calc
      _ = ssum fs (fun i => ssum xs (fun a => lf i*(W a*(x i a)^2))) := by
        apply ssum_congr; intro i _; rw [ssum_mul]
      _ = ssum xs (fun a => ssum fs (fun i => lf i*(W a*(x i a)^2))) := by rw [ssum_swap]
      _ ≤ ssum xs (fun a => A*W a+B) := ssum_le xs _ _ hlocal
      _ = _ := by rw [ssum_add, ssum_mul, ssum_const]
  calc
    _ ≤ ssum fs (fun i => lf i*(WT*ssum xs (fun a => W a*(x i a)^2))) :=
      ssum_le fs _ _ (fun i hi => Rat.mul_le_mul_of_nonneg_left (hc i hi) (hf i hi))
    _ = WT*ssum fs (fun i => lf i*ssum xs (fun a => W a*(x i a)^2)) := by
      rw [← ssum_mul]; apply ssum_congr; intros; grind
    _ ≤ _ := Rat.mul_le_mul_of_nonneg_left hs (ssum_nonneg xs W hw)

/-- The first two triangular companion coordinates for c in [0,R]. -/
def f1 (R c : Rat) : Rat := if 2*c ≤ R then c else R-c
def f2 (R c : Rat) : Rat := if 3*c ≤ R then c else if 2*c ≤ R then R-2*c else 0

theorem f1_bounds (R c : Rat) (hc : 0 ≤ c) (hR : c ≤ R) :
    0 ≤ f1 R c ∧ f1 R c ≤ c ∧ f1 R c ≤ R-c := by
  unfold f1
  split <;> grind

theorem f2_bounds (R c : Rat) (hc : 0 ≤ c) : 0 ≤ f2 R c ∧ f2 R c ≤ c := by
  unfold f2
  split
  · grind
  · first | (split <;> grind) | grind

theorem f2_low (R c : Rat) (h : 2*c ≤ R) : f2 R c ≤ R-2*c := by
  unfold f2
  split
  · grind
  · first | (split <;> grind) | grind

theorem f2_high (R c : Rat) (hc : 0 ≤ c) (h : ¬ 2*c ≤ R) : f2 R c=0 := by
  unfold f2
  split
  · grind
  · first | (split <;> grind) | grind

/-- The three-coordinate Gram kernel is dominated by R*min(u,v). -/
theorem three_feature_kernel (R u v : Rat) (hu : 0 ≤ u) (huv : u ≤ v) (hvR : v ≤ R) :
    u*v+f1 R u*f1 R v+f2 R u*f2 R v ≤ R*u := by
  have hv := Rat.le_trans hu huv
  have huR := Rat.le_trans huv hvR
  have h1u := f1_bounds R u hu huR
  have h1v := f1_bounds R v hv hvR
  have h2u := f2_bounds R u hu
  have h2v := f2_bounds R v hv
  by_cases h : 2*v ≤ R
  · have hh : 2*u ≤ R := by grind
    have he1 : f1 R u=u := ite_eq_left hh
    have he2 : f1 R v=v := ite_eq_left h
    rw [he1,he2]
    have hp1 := Rat.mul_le_mul_of_nonneg_right h2u.2 h2v.1
    have hp2 := Rat.mul_le_mul_of_nonneg_left (f2_low R v h) hu
    have hp := Rat.le_trans hp1 hp2
    grind
  · have he2 : f2 R v=0 := f2_high R v hv h
    have he1 : f1 R v=R-v := ite_eq_right h
    rw [he2,he1,Rat.mul_zero,Rat.add_zero]
    have hp := Rat.mul_le_mul_of_nonneg_right h1u.2.1 (by grind : 0 ≤ R-v)
    grind

theorem three_feature_diagonal (R c : Rat) (hc : 0 ≤ c) (hR : c ≤ R) :
    c^2+(f1 R c)^2+(f2 R c)^2 ≤ 3*c^2 := by
  have h1 := f1_bounds R c hc hR
  have h2 := f2_bounds R c hc
  have hs1 := square_mono _ _ h1.1 h1.2.1
  have hs2 := square_mono _ _ h2.1 h2.2
  grind

/-- Cubic power-mean inequality, proved by two weighted Cauchy applications. -/
theorem cubic_mean (xs : List α) (f : α → Rat) (hf : ∀ a ∈ xs, 0 ≤ f a) :
    (ssum xs f)^3 ≤ (xs.length : Rat)^2 * ssum xs (fun a => (f a)^3) := by
  let S1 := ssum xs f
  let S2 := ssum xs (fun a => (f a)^2)
  let S3 := ssum xs (fun a => (f a)^3)
  let k : Rat := xs.length
  have hS1 : 0 ≤ S1 := ssum_nonneg xs f hf
  have hS2 : 0 ≤ S2 := ssum_nonneg xs _ (fun a _ => sq_nonneg _)
  have hk : 0 ≤ k := Rat.natCast_nonneg
  have h1 : S1^2 ≤ k*S2 := by
    have h := weighted_cauchy xs (fun _ => 1) f (fun _ _ => by decide)
    simpa [Rat.one_mul, ssum_const, S1,S2,k] using h
  have h2 : S2^2 ≤ S1*S3 := by
    have h := weighted_cauchy xs f f hf
    have he2 : ssum xs (fun a => f a*f a)=S2 := by
      apply ssum_congr; intros; grind
    have he3 : ssum xs (fun a => f a*(f a)^2)=S3 := by
      apply ssum_congr; intros; grind
    rw [he2,he3] at h; exact h
  change S1^3 ≤ k^2*S3
  by_cases hz : S1=0
  · have hS3 : 0 ≤ S3 := ssum_nonneg xs _ (fun a ha => Rat.pow_nonneg (hf a ha))
    rw [hz]
    have hh : 0 ≤ k^2*S3 := Rat.mul_nonneg (sq_nonneg _) hS3
    have he : (0:Rat)^3=0 := by grind
    rwa [he]
  · have hp : 0 < S1 := Rat.lt_of_le_of_ne hS1 (Ne.symm hz)
    have hh1 := square_mono _ _ (sq_nonneg S1) h1
    have hh2 := Rat.mul_le_mul_of_nonneg_left h2 (sq_nonneg k)
    have e1 : (k*S2)^2=k^2*S2^2 := by grind
    rw [e1] at hh1
    have hh := Rat.le_trans hh1 hh2
    apply Rat.le_of_mul_le_mul_left (c := S1) _ hp
    have e2 : (S1^2)^2=S1*S1^3 := by grind
    have e3 : k^2*(S1*S3)=S1*(k^2*S3) := by grind
    rwa [e2,e3] at hh

/-- At most one occurrence of an ordered triple gives the shifted cube bound. -/
theorem shifted_cube (k : Nat) : (k-2)^3 ≤ k*(k-1)*(k-2) := by
  have h1 : k-2 ≤ k := Nat.sub_le _ _
  have h2 : k-2 ≤ k-1 := by omega
  have h3 := Nat.mul_le_mul h1 h2
  have h4 := Nat.mul_le_mul_right (k-2) h3
  simpa [Nat.pow_succ, Nat.pow_zero, Nat.one_mul] using h4

/-- Exact factorization defining the improved collapse coefficient. -/
theorem collapse_factor (c : Rat) :
    c^4-4*c^3-4*c^2+12=(c^2-6*c+6)*(c^2+2*c+2) := by grind

/-- The collapse second-moment scalar minimization, without division by a
    variable in the first case. Here y is the square root of the cubic ratio
    and v is the integrated upper-third layer mass. -/
theorem moment_min_small (y v : Rat) (hy : y ≤ 2) (hv : 6*v ≤ y) :
    3*(1-v)^2+6*v^2 ≥ 3-y+y^2/4 := by
  have h1 : 0 ≤ y/6-v := by grind
  have h2 : 0 ≤ 2/3-v-y/6 := by grind
  have h3 := Rat.mul_nonneg h1 h2
  have h4 := Rat.mul_nonneg (by decide : (0:Rat) ≤ 9) h3
  have he : 9*((y/6-v)*(2/3-v-y/6)) =
      (3*(1-v)^2+6*v^2)-(3-y+y^2/4) := by grind
  rw [he] at h4
  exact (Rat.le_iff_sub_nonneg _ _).mpr h4

/-- The quartic branch is increasing beyond v=y/6 for y>=6/5.
    Denominator y^2 is cleared. -/
theorem moment_min_large (y v : Rat) (hy : 6/5 ≤ y) (hv : y ≤ 6*v) :
    y^2*(3*(1-v)^2)+216*v^4 ≥ y^2*(3-y+y^2/4) := by
  let t := y/6
  have ht : 0 ≤ t := by unfold t; grind
  have htv : t ≤ v := by unfold t; grind
  have hd : 0 ≤ v-t := (Rat.le_iff_sub_nonneg _ _).mp htv
  have hlin : 0 ≤ 5*y-6 := by grind
  have hbase := Rat.mul_nonneg (sq_nonneg y) (Rat.mul_nonneg hd hlin)
  have hsq := sq_nonneg (v-t)
  have hp := Rat.mul_nonneg (sq_nonneg y) (Rat.mul_nonneg (by decide : (0:Rat) ≤ 3) hsq)
  have hpoly : 0 ≤ v^2+2*v*t+3*t^2 := by
    have hv0 := Rat.le_trans ht htv
    have h1 := sq_nonneg v
    have h2 := Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0:Rat) ≤ 2) hv0) ht
    have h3 := Rat.mul_nonneg (by decide : (0:Rat) ≤ 3) (sq_nonneg t)
    grind
  have hquart := Rat.mul_nonneg (by decide : (0:Rat) ≤ 216) (Rat.mul_nonneg hsq hpoly)
  have hsum : 0 ≤ y^2*((v-t)*(5*y-6))+y^2*(3*(v-t)^2)+216*((v-t)^2*(v^2+2*v*t+3*t^2)) := by grind
  have he : y^2*((v-t)*(5*y-6))+y^2*(3*(v-t)^2)+216*((v-t)^2*(v^2+2*v*t+3*t^2)) =
      (y^2*(3*(1-v)^2)+216*v^4)-y^2*(3-y+y^2/4) := by unfold t; grind
  rw [he] at hsum
  exact (Rat.le_iff_sub_nonneg _ _).mpr hsum

#print axioms moment_min_small
#print axioms moment_min_large

#print axioms three_feature_kernel
#print axioms three_feature_diagonal
#print axioms cubic_mean
#print axioms shifted_cube
#print axioms collapse_factor

#print axioms high_low_transfer
#print axioms cross_split
#print axioms gram_features
#print axioms aggregate_features

end MedialHighLow6
