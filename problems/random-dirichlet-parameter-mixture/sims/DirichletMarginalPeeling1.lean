import Std

/-! Algebraic support for marginal-only identification of finite Dirichlet
hierarchies. `continuation` is an explicit hypothesis representing equality
of analytic continuations; `observed` is equality of finite translated
spectral sums. No assertion here formalizes analytic or measure theory. -/
namespace DirichletMarginalPeeling

variable {A : Type} [Zero A] [Add A]
set_option linter.unusedSectionVars false

def band (h : Nat → Nat → A) (D B j z : Nat) : A :=
  if j * D < z ∧ z < j * D + B then h j (z - j * D) else 0

def subtotal (h : Nat → Nat → A) (D B z : Nat) : Nat → A
  | 0 => 0
  | k + 1 => subtotal h D B z k + band h D B k z

theorem band_above (h : Nat → Nat → A) (D B k j q : Nat)
    (hj : k < j) (hq : q < D) :
    band h D B j (k * D + q) = 0 := by
  have hm : (k + 1) * D ≤ j * D := Nat.mul_le_mul_right D (by omega)
  have he : (k + 1) * D = k * D + D := by simp [Nat.add_mul]
  have hn : ¬ j * D < k * D + q := by omega
  simp [band, hn]

theorem subtotal_congr (h g : Nat → Nat → A) (D B z k : Nat)
    (prior : ∀ j, j < k → ∀ q, 0 < q → q < B → h j q = g j q) :
    subtotal h D B z k = subtotal g D B z k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have hp : ∀ j, j < k → ∀ q, 0 < q → q < B → h j q = g j q :=
      fun j hj q hq hB => prior j (by omega) q hq hB
    have ht := ih hp
    have hb : band h D B k z = band g D B k z := by
      by_cases hc : k * D < z ∧ z < k * D + B
      · have he := prior k (by omega) (z - k * D) (by omega) (by omega)
        simp [band, hc, he]
      · simp [band, hc]
    simp only [subtotal, ht, hb]

theorem peel_bands
    (cancel : ∀ a b c : A, a + b = a + c → b = c)
    (h g : Nat → Nat → A) (D B : Nat)
    (observed : ∀ k q, q < D →
      subtotal h D B (k * D + q) (k + 1) =
      subtotal g D B (k * D + q) (k + 1))
    (continuation : ∀ k,
      (∀ q, 0 < q → q < D → q < B → h k q = g k q) →
      ∀ q, 0 < q → q < B → h k q = g k q) :
    ∀ k q, 0 < q → q < B → h k q = g k q := by
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    apply continuation k
    intro q hq hD hB
    have ht := subtotal_congr h g D B (k * D + q) k ih
    have hs := observed k q hD
    simp only [subtotal] at hs
    rw [ht] at hs
    have hb := cancel _ _ _ hs
    have hc : k * D < k * D + q ∧ k * D + q < k * D + B := by omega
    simpa [band, hc] using hb

-- Multiply the degree-k basis polynomial by k! to obtain integral
-- coefficients. For real (or vector-valued) moments, a nonzero integer scalar
-- is injective; the abstract hypotheses below express exactly this fact.
def dotPrefix (scale : Int → A → A) (a : Nat → Int) (b : Nat → A) : Nat → A
  | 0 => 0
  | k + 1 => dotPrefix scale a b k + scale (a k) (b k)

theorem dotPrefix_congr (scale : Int → A → A)
    (a : Nat → Int) (b c : Nat → A) (k : Nat)
    (prior : ∀ j, j < k → b j = c j) :
    dotPrefix scale a b k = dotPrefix scale a c k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have h := ih (fun j hj => prior j (by omega))
    have hj := prior k (by omega)
    simp only [dotPrefix, h, hj]

theorem triangular_moments
    (cancel : ∀ a b c : A, a + b = a + c → b = c)
    (scale : Int → A → A)
    (injective_scale : ∀ n : Int, n ≠ 0 → ∀ a b : A, scale n a = scale n b → a = b)
    (coeff : Nat → Nat → Int) (b c : Nat → A)
    (diag : ∀ k, coeff k k ≠ 0)
    (same : ∀ k, dotPrefix scale (coeff k) b (k + 1) =
      dotPrefix scale (coeff k) c (k + 1)) :
    ∀ k, b k = c k := by
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    have ht := dotPrefix_congr scale (coeff k) b c k ih
    have hs := same k
    simp only [dotPrefix] at hs
    rw [ht] at hs
    exact injective_scale (coeff k k) (diag k) (b k) (c k) (cancel _ _ _ hs)

-- `observe` may discard the entire joint law and retain only the labeled
-- marginal laws. The peel premise returns equality of observations of the
-- preceding law, not equality of that law itself.
universe u v w z
variable {Base : Type u} {Concentration : Type v} {Law : Type w} {Obs : Type z}

def hierarchy (root : Base → Law) (K : Concentration → Law → Law)
    (a : Base) : List Concentration → Law
  | [] => root a
  | b :: bs => K b (hierarchy root K a bs)

theorem observed_hierarchy_injective
    (root : Base → Law) (K : Concentration → Law → Law) (observe : Law → Obs)
    (depth : Obs → Nat)
    (depth_ok : ∀ a bs, depth (observe (hierarchy root K a bs)) = bs.length)
    (root_inj : ∀ a a', observe (root a) = observe (root a') → a = a')
    (one : ∀ a a' b b',
      observe (K b (root a)) = observe (K b' (root a')) → a = a' ∧ b = b')
    (peel : ∀ a a' b b' c c' cs cs',
      observe (K b (hierarchy root K a (c :: cs))) =
        observe (K b' (hierarchy root K a' (c' :: cs'))) →
      b = b' ∧ observe (hierarchy root K a (c :: cs)) =
        observe (hierarchy root K a' (c' :: cs'))) :
    ∀ a a' bs bs', observe (hierarchy root K a bs) =
        observe (hierarchy root K a' bs') →
      a = a' ∧ bs = bs' := by
  intro a a' bs
  induction bs with
  | nil =>
    intro bs' h
    have hl := congrArg depth h
    rw [depth_ok, depth_ok] at hl
    cases bs' with
    | nil => exact ⟨root_inj a a' h, rfl⟩
    | cons b' cs' => simp at hl
  | cons b cs ih =>
    intro bs' h
    have hl := congrArg depth h
    rw [depth_ok, depth_ok] at hl
    cases bs' with
    | nil => simp at hl
    | cons b' cs' =>
      simp only [List.length_cons, Nat.succ.injEq] at hl
      cases cs with
      | nil =>
        cases cs' with
        | nil =>
          obtain ⟨ha, hb⟩ := one a a' b b' h
          exact ⟨ha, by rw [hb]⟩
        | cons c' ds' => simp at hl
      | cons c ds =>
        cases cs' with
        | nil => simp at hl
        | cons c' ds' =>
          obtain ⟨hb, hp⟩ := peel a a' b b' c c' ds ds' h
          obtain ⟨ha, hc⟩ := ih (c' :: ds') hp
          exact ⟨ha, by rw [hb, hc]⟩

#print axioms band_above
#print axioms subtotal_congr
#print axioms peel_bands
#print axioms triangular_moments
#print axioms observed_hierarchy_injective

end DirichletMarginalPeeling
