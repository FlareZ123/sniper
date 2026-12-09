import Std

/-! Weighted finite-sum core for the row-overlap theorem.
    Lean 4.36.0-rc2, no Mathlib or external axioms. -/
namespace MedialWeighted6

variable {α β : Type}

def ssum (xs : List α) (f : α → Rat) : Rat := (xs.map f).sum

@[simp] theorem ssum_nil (f : α → Rat) : ssum [] f = 0 := rfl
@[simp] theorem ssum_cons (a : α) (xs : List α) (f : α → Rat) :
    ssum (a :: xs) f = f a + ssum xs f := rfl

theorem ssum_congr (xs : List α) (f g : α → Rat)
    (h : ∀ a ∈ xs, f a = g a) : ssum xs f = ssum xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rw [ssum_cons, ssum_cons, h a (by simp)]
    rw [ih (fun b hb => h b (by simp [hb]))]

theorem ssum_add (xs : List α) (f g : α → Rat) :
    ssum xs (fun a => f a + g a) = ssum xs f + ssum xs g := by
  induction xs with
  | nil => simp only [ssum_nil]; grind
  | cons a xs ih => simp only [ssum_cons, ih]; grind

theorem ssum_sub (xs : List α) (f g : α → Rat) :
    ssum xs (fun a => f a - g a) = ssum xs f - ssum xs g := by
  induction xs with
  | nil => simp only [ssum_nil]; grind
  | cons a xs ih => simp only [ssum_cons, ih]; grind

theorem ssum_mul (xs : List α) (c : Rat) (f : α → Rat) :
    ssum xs (fun a => c * f a) = c * ssum xs f := by
  induction xs with
  | nil => simp only [ssum_nil]; grind
  | cons a xs ih => simp only [ssum_cons, ih]; grind

theorem ssum_nonneg (xs : List α) (f : α → Rat)
    (h : ∀ a ∈ xs, 0 ≤ f a) : 0 ≤ ssum xs f := by
  induction xs with
  | nil => simp only [ssum_nil]; grind
  | cons a xs ih =>
    rw [ssum_cons]
    exact Rat.add_nonneg (h a (by simp)) (ih (fun b hb => h b (by simp [hb])))

theorem ssum_le (xs : List α) (f g : α → Rat)
    (h : ∀ a ∈ xs, f a ≤ g a) : ssum xs f ≤ ssum xs g := by
  have hn := ssum_nonneg xs (fun a => g a - f a) (fun a ha => (Rat.le_iff_sub_nonneg _ _).mp (h a ha))
  rw [ssum_sub] at hn
  exact (Rat.le_iff_sub_nonneg _ _).mpr hn

theorem ssum_const (xs : List α) (c : Rat) : ssum xs (fun _ => c) = (xs.length : Rat) * c := by
  induction xs with
  | nil => simp only [ssum_nil, List.length_nil]; grind
  | cons a xs ih =>
    simp only [ssum_cons, ih, List.length_cons]
    rw [Rat.natCast_add]
    grind

theorem sq_nonneg (a : Rat) : 0 ≤ a^2 := by
  rcases Rat.nonneg_total a with h | h
  · exact Rat.pow_nonneg h
  · have hh := Rat.pow_nonneg (n := 2) h
    have he : (-a)^2 = a^2 := by grind
    rwa [he] at hh

/-- Weighted Cauchy--Schwarz, from the sum of all pairwise squared differences. -/
theorem weighted_cauchy (xs : List α) (w x : α → Rat)
    (hw : ∀ a ∈ xs, 0 ≤ w a) :
    (ssum xs (fun a => w a * x a))^2 ≤
      ssum xs w * ssum xs (fun a => w a * (x a)^2) := by
  let W := ssum xs w
  let T := ssum xs (fun a => w a * x a)
  let U := ssum xs (fun a => w a * (x a)^2)
  have hn : 0 ≤ ssum xs (fun a => ssum xs (fun b => w a * w b * (x a - x b)^2)) := by
    apply ssum_nonneg
    intro a ha
    apply ssum_nonneg
    intro b hb
    exact Rat.mul_nonneg (Rat.mul_nonneg (hw a ha) (hw b hb)) (sq_nonneg _)
  have inner (a : α) :
      ssum xs (fun b => w a * w b * (x a - x b)^2) =
        w a * (x a)^2 * W + w a * U - 2 * w a * x a * T := by
    calc
      _ = ssum xs (fun b => (w a * (x a)^2) * w b +
              w a * (w b * (x b)^2) - (2 * w a * x a) * (w b * x b)) := by
                apply ssum_congr; intros; grind
      _ = _ := by
        rw [ssum_sub, ssum_add, ssum_mul, ssum_mul, ssum_mul]
  have he : ssum xs (fun a => ssum xs (fun b => w a * w b * (x a - x b)^2)) =
      2 * (W * U - T^2) := by
    calc
      _ = ssum xs (fun a => W * (w a * (x a)^2) + U * w a - (2*T) * (w a * x a)) := by
        apply ssum_congr; intro a _; rw [inner]; grind
      _ = _ := by
        rw [ssum_sub, ssum_add, ssum_mul, ssum_mul, ssum_mul]
        change W*U + U*W - (2*T)*T = _
        grind
  rw [he] at hn
  have h2 : (2 : Rat) * 0 ≤ 2 * (W * U - T^2) := by simpa using hn
  have hh : 0 ≤ W * U - T^2 := Rat.le_of_mul_le_mul_left h2 (by decide)
  exact (Rat.le_iff_sub_nonneg _ _).mpr hh

/-- Aggregate local quadratic envelopes; empty equalizers may have zero weight. -/
theorem aggregate_envelope (xs : List α) (W T : α → Rat) (A B : Rat)
    (hw : ∀ a ∈ xs, 0 ≤ W a)
    (hz : ∀ a ∈ xs, W a = 0 → T a = 0)
    (hb : 0 ≤ B)
    (he : ∀ a ∈ xs, (T a)^2 ≤ W a * (A * W a + B)) :
    (ssum xs T)^2 ≤ ssum xs W * (A * ssum xs W + (xs.length : Rat) * B) := by
  let x (a : α) := T a / W a
  have hrep (a : α) (ha : a ∈ xs) : W a * x a = T a := by
    by_cases h : W a = 0
    · rw [h, hz a ha h]; grind
    · unfold x
      rw [Rat.mul_comm (W a), Rat.div_mul_cancel h]
  have hq (a : α) (ha : a ∈ xs) : W a * (x a)^2 ≤ A * W a + B := by
    by_cases h : W a = 0
    · rw [h, Rat.zero_mul, Rat.mul_zero, Rat.zero_add]; exact hb
    · have hp : 0 < W a := Rat.lt_of_le_of_ne (hw a ha) (Ne.symm h)
      apply Rat.le_of_mul_le_mul_left (c := W a) _ hp
      have hh : W a * (W a * (x a)^2) = (W a * x a)^2 := by grind
      rw [hh, hrep a ha]
      exact he a ha
  have cs := weighted_cauchy xs W x hw
  rw [ssum_congr xs _ T hrep] at cs
  have hs := ssum_le xs (fun a => W a * (x a)^2) (fun a => A * W a + B) hq
  rw [ssum_add, ssum_mul, ssum_const] at hs
  exact Rat.le_trans cs (Rat.mul_le_mul_of_nonneg_left hs (ssum_nonneg xs W hw))

theorem ssum_mul_right (xs : List α) (c : Rat) (f : α → Rat) :
    ssum xs (fun a => f a * c) = ssum xs f * c := by
  calc
    _ = ssum xs (fun a => c * f a) := ssum_congr xs _ _ (fun a _ => Rat.mul_comm _ _)
    _ = _ := by rw [ssum_mul, Rat.mul_comm]

theorem ssum_swap (xs : List α) (ys : List β) (f : α → β → Rat) :
    ssum xs (fun a => ssum ys (f a)) = ssum ys (fun b => ssum xs (fun a => f a b)) := by
  induction xs with
  | nil => simp only [ssum_nil]; rw [ssum_const]; grind
  | cons a xs ih =>
    simp only [ssum_cons]
    rw [ssum_add, ih]

theorem ssum_product (xs : List α) (ys : List β) (f : α → Rat) (g : β → Rat) :
    ssum xs f * ssum ys g = ssum xs (fun a => ssum ys (fun b => f a * g b)) := by
  rw [← ssum_mul_right xs (ssum ys g) f]
  apply ssum_congr
  intro a _
  rw [ssum_mul]

/-- Diagonal Kronecker sum, for an ordinary finite set represented by a nodup list. -/
theorem ssum_delta [DecidableEq α] (xs : List α) (a : α) (c : Rat)
    (hn : xs.Nodup) : ssum xs (fun b => if a = b then c else 0) = if a ∈ xs then c else 0 := by
  induction xs with
  | nil => simp
  | cons b xs ih =>
    have hp := List.nodup_cons.mp hn
    simp only [ssum_cons, List.mem_cons]
    rw [ih hp.2]
    by_cases hab : a = b
    · subst b
      simp [hp.1, Rat.add_zero]
    · have hba : b ≠ a := Ne.symm hab
      simp [hab, Rat.zero_add]

/-- Sum of a Gram kernel with separate diagonal and off-diagonal bounds. -/
theorem gram_envelope [DecidableEq α] (xs : List α) (ys : List β)
    (hn : xs.Nodup) (w : α → Rat) (v : α → β → Rat) (D K R : Rat)
    (hw : ∀ a ∈ xs, 0 ≤ w a)
    (hR : (ys.length : Rat) ≤ R)
    (hoff : ∀ a ∈ xs, ∀ b ∈ xs, a ≠ b → ssum ys (fun z => v a z * v b z) ≤ D)
    (hdiag : ∀ a ∈ xs, w a * (ssum ys (fun z => (v a z)^2) - D) ≤ K) :
    (ssum xs (fun a => w a * ssum ys (v a)))^2 ≤
      R * (D * (ssum xs w)^2 + K * ssum xs w) := by
  let W := ssum xs w
  let u (z : β) := ssum xs (fun a => w a * v a z)
  have mass : ssum ys u = ssum xs (fun a => w a * ssum ys (v a)) := by
    unfold u
    rw [ssum_swap]
    apply ssum_congr; intro a _; rw [ssum_mul]
  have cs := weighted_cauchy ys (fun _ => 1) u (fun _ _ => by decide)
  have cs' : (ssum ys u)^2 ≤ (ys.length : Rat) * ssum ys (fun z => (u z)^2) := by
    simp [Rat.one_mul, ssum_const] at cs
    exact cs
  have hnq := ssum_nonneg ys (fun z => (u z)^2) (fun z _ => sq_nonneg _)
  have expansion : ssum ys (fun z => (u z)^2) =
      ssum xs (fun a => ssum xs (fun b => w a * w b * ssum ys (fun z => v a z * v b z))) := by
    calc
      _ = ssum ys (fun z => ssum xs (fun a => ssum xs (fun b => (w a * v a z) * (w b * v b z)))) := by
        apply ssum_congr; intro z _
        unfold u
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
  have entry (a : α) (ha : a ∈ xs) (b : α) (hb : b ∈ xs) :
      w a * w b * ssum ys (fun z => v a z * v b z) ≤
        D * w a * w b + (if a = b then K * w a else 0) := by
    by_cases hab : a = b
    · subst b
      have hd := Rat.mul_le_mul_of_nonneg_left (hdiag a ha) (hw a ha)
      have hg : ssum ys (fun z => v a z * v a z) = ssum ys (fun z => (v a z)^2) := by
        apply ssum_congr; intros; grind
      rw [hg]
      have hleft : w a * (w a * (ssum ys (fun z => v a z ^ 2) - D)) =
          w a * w a * ssum ys (fun z => v a z ^ 2) - D * w a * w a := by grind
      rw [hleft] at hd
      exact Rat.sub_right_le_iff_le_add.mp hd |> fun h => by simpa [Rat.add_comm, Rat.mul_comm] using h
    · simp only [ite_eq_right hab, Rat.add_zero]
      have hh := Rat.mul_le_mul_of_nonneg_left (hoff a ha b hb hab) (Rat.mul_nonneg (hw a ha) (hw b hb))
      have he : w a * w b * D = D * w a * w b := by grind
      rwa [he] at hh
  have hgram : ssum ys (fun z => (u z)^2) ≤ D * W^2 + K * W := by
    rw [expansion]
    calc
      _ ≤ ssum xs (fun a => ssum xs (fun b => D * w a * w b + (if a = b then K * w a else 0))) := by
        apply ssum_le; intro a ha
        exact ssum_le xs _ _ (entry a ha)
      _ = _ := by
        have hf : ssum xs (fun a => ssum xs (fun b => D * w a * w b + (if a = b then K * w a else 0))) =
            ssum xs (fun a => (D * W) * w a + K * w a) := by
          apply ssum_congr; intro a ha
          rw [ssum_add, ssum_mul, ssum_delta xs a _ hn, ite_eq_left ha]
          change D * w a * W + K*w a = _
          grind
        rw [hf, ssum_add, ssum_mul, ssum_mul]
        change D * W * W + K * W = _
        grind
  have hR0 : 0 ≤ R := Rat.le_trans Rat.natCast_nonneg hR
  rw [← mass]
  exact Rat.le_trans cs' (Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hR hnq) (Rat.mul_le_mul_of_nonneg_left hgram hR0))

/-- Pure algebraic equalizer propagation, requiring only mediality. -/
theorem equalizer_propagation {S : Type} (op : S → S → S)
    (med : ∀ a b c d, op (op a b) (op c d) = op (op a c) (op b d))
    (a x y s z : S) (h : op a x = op a y) :
    op (op a s) (op x z) = op (op a s) (op y z) := by
  calc
    _ = op (op a x) (op s z) := med a s x z
    _ = op (op a y) (op s z) := by rw [h]
    _ = _ := (med a s y z).symm

/-- The diagonal and off-diagonal cap inequality, independent of any magma. -/
theorem capped_product (u v k : Rat) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (huc : u ≤ k) (hvc : v ≤ k) :
    u*v ≤ k * (if u ≤ v then u else v) := by
  by_cases h : u ≤ v
  · rw [ite_eq_left h]
    have hh := Rat.mul_le_mul_of_nonneg_left hvc hu
    rwa [Rat.mul_comm u k] at hh
  · rw [ite_eq_right h]
    exact Rat.mul_le_mul_of_nonneg_right huc hv

/-- Unique-heavy-owner mass calculation after the symmetric-cell injection. -/
theorem heavy_loss_bound (q R H T : Rat) (hR : 1 ≤ R) (hH : 0 ≤ H)
    (hT : T ≤ q*R + H) : T - R*H ≤ q*R := by
  have hRH := Rat.mul_le_mul_of_nonneg_right hR hH
  rw [Rat.one_mul] at hRH
  have h := Rat.le_trans hT ((Rat.add_le_add_left).mpr hRH)
  exact Rat.sub_right_le_iff_le_add.mpr h

/-- Convert the collision lower bound into the diagonal Gram envelope. -/
theorem collision_diagonal (n R C D : Rat)
    (hn : 0 < n) (hR : 1 ≤ R) (hCn : 2*R*C ≥ n*(n-R))
    (hD : D ≤ 2*C+n) :
    n*(D-R^2) ≤ (2*n+2*R)*C := by
  have hR0 : 0 ≤ R := Rat.le_trans (by decide : (0 : Rat) ≤ 1) hR
  have hR2 := Rat.mul_le_mul_of_nonneg_right hR hR0
  have hR2' : R ≤ R^2 := by
    rw [Rat.one_mul] at hR2
    have he : R*R = R^2 := by grind
    rwa [he] at hR2
  have h1 : D - R^2 ≤ 2*C + (n-R) := by
    have h2 : D - R^2 ≤ D - R := by
      apply (Rat.sub_right_le_iff_le_add).mpr
      have h := (Rat.add_le_add_left (c := D-R)).mpr hR2'
      have he : D-R+R = D := by grind
      rw [he] at h
      exact h
    have h3 : D - R ≤ 2*C + (n-R) := by
      apply (Rat.sub_right_le_iff_le_add).mpr
      have he : 2*C+(n-R)+R = 2*C+n := by grind
      rwa [he]
    exact Rat.le_trans h2 h3
  have h4 := Rat.mul_le_mul_of_nonneg_left h1 (Rat.le_of_lt hn)
  have he : n*(2*C+(n-R)) = 2*n*C+n*(n-R) := by grind
  rw [he] at h4
  have h5 : 2*n*C+n*(n-R) ≤ 2*n*C+2*R*C := (Rat.add_le_add_left).mpr hCn
  have he2 : 2*n*C+2*R*C = (2*n+2*R)*C := by grind
  rw [he2] at h5
  exact Rat.le_trans h4 h5

/-- Squaring is monotone on the nonnegative rationals. -/
theorem square_mono (a b : Rat) (ha : 0 ≤ a) (hab : a ≤ b) : a^2 ≤ b^2 := by
  have hb := Rat.le_trans ha hab
  have h1 := Rat.mul_le_mul_of_nonneg_left hab ha
  have h2 := Rat.mul_le_mul_of_nonneg_right hab hb
  have he1 : a*a = a^2 := by grind
  have he2 : b*b = b^2 := by grind
  rw [he1] at h1
  rw [he2] at h2
  exact Rat.le_trans h1 h2

/-- The exact final algebra: q-normalized mass bound yields the cubic. -/
theorem cubic_from_normalized (n R : Rat) (_hR : R ≤ n)
    (h : (n-R)^2 ≤ R^3 + n*R + R^2) : n^2 ≤ R^3 + 3*n*R := by
  have he : (n-R)^2 + (2*n*R-R^2) = n^2 := by grind
  have h1 := (Rat.add_le_add_right (c := 2*n*R-R^2)).mpr h
  rw [he] at h1
  have he2 : R^3+n*R+R^2+(2*n*R-R^2) = R^3+3*n*R := by grind
  rwa [he2] at h1

/-- Exact cap-retention inequality at one half, abstracting the symmetric HH count. -/
theorem half_cap_mass (n R q B H L M : Rat)
    (hJ : 2*H ≤ n^2+B) (hL : L ≤ q*R)
    (hM : n^2 - L - H/2 - (n-q)*n ≤ M) :
    3*n*q/4-q*R-(B+(n-q)*n)/4 ≤ M := by
  have h1 : H/2 ≤ (n^2+B)/4 := by
    apply Rat.le_of_mul_le_mul_left (c := 4) _ (by decide)
    have he1 : (4 : Rat)*(H/2)=2*H := by grind
    have he2 : (4 : Rat)*((n^2+B)/4)=n^2+B := by grind
    rw [he1,he2]; exact hJ
  have h2 : 0 ≤ q*R-L := (Rat.le_iff_sub_nonneg _ _).mp hL
  have h3 : 0 ≤ (n^2+B)/4-H/2 := (Rat.le_iff_sub_nonneg _ _).mp h1
  have h4 := Rat.add_nonneg h2 h3
  have he : (q*R-L)+((n^2+B)/4-H/2) =
      (n^2-L-H/2-(n-q)*n)-(3*n*q/4-q*R-(B+(n-q)*n)/4) := by grind
  rw [he] at h4
  exact Rat.le_trans ((Rat.le_iff_sub_nonneg _ _).mpr h4) hM

#print axioms weighted_cauchy
#print axioms aggregate_envelope
#print axioms gram_envelope
#print axioms equalizer_propagation
#print axioms capped_product
#print axioms heavy_loss_bound
#print axioms collision_diagonal
#print axioms square_mono
#print axioms cubic_from_normalized
#print axioms half_cap_mass

end MedialWeighted6
