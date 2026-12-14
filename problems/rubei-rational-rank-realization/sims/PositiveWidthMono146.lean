import PositiveWidthBounds146

namespace PositiveWidth6

def update (x : Nat → Rat) (n : Nat) (a : Rat) : Nat → Rat :=
  fun i => if i = n then a else x i

theorem inactive (e : Expr) (n : Nat) (x : Nat → Rat) (a : Rat)
    (h : occurs n e = false) :
    eval (update x n a) e = eval x e ∧ eval x (derive n e) = 0 := by
  induction e with
  | const c => simp [eval, derive] <;> grind
  | var i =>
      have hi : i ≠ n := by simpa [occurs] using h
      simp [eval, derive, update, hi]
  | add e f ihe ihf =>
      have he : occurs n e = false := by simp_all [occurs]
      have hf : occurs n f = false := by simp_all [occurs]
      obtain ⟨heq, hd⟩ := ihe he
      obtain ⟨feq, fd⟩ := ihf hf
      simp [eval, derive, heq, feq, hd, fd] <;> grind
  | sub e f ihe ihf =>
      have he : occurs n e = false := by simp_all [occurs]
      have hf : occurs n f = false := by simp_all [occurs]
      obtain ⟨heq, hd⟩ := ihe he
      obtain ⟨feq, fd⟩ := ihf hf
      simp [eval, derive, heq, feq, hd, fd] <;> grind
  | mul e f ihe ihf =>
      have he : occurs n e = false := by simp_all [occurs]
      have hf : occurs n f = false := by simp_all [occurs]
      obtain ⟨heq, hd⟩ := ihe he
      obtain ⟨feq, fd⟩ := ihf hf
      simp [eval, derive, heq, feq, hd, fd] <;> grind

theorem affine_update (e : Expr) (n : Nat) (x : Nat → Rat) (a : Rat)
    (h : affine n e = true) :
    eval (update x n a) e = eval x e + (a - x n) * eval x (derive n e) := by
  induction e with
  | const c => simp [eval, derive] <;> grind
  | var i =>
      by_cases hi : i = n
      · subst i; simp [eval, derive, update]; grind
      · simp [eval, derive, update, hi] <;> grind
  | add e f ihe ihf =>
      have he : affine n e = true := by simp_all [affine]
      have hf : affine n f = true := by simp_all [affine]
      have eh := ihe he
      have fh := ihf hf
      simp only [eval, derive]
      grind
  | sub e f ihe ihf =>
      have he : affine n e = true := by simp_all [affine]
      have hf : affine n f = true := by simp_all [affine]
      have eh := ihe he
      have fh := ihf hf
      simp only [eval, derive]
      grind
  | mul e f ihe ihf =>
      have he : affine n e = true := by simp_all [affine]
      have hf : affine n f = true := by simp_all [affine]
      have hs : occurs n e = false ∨ occurs n f = false := by simp_all [affine]
      have eh := ihe he
      have fh := ihf hf
      rcases hs with hs | hs
      · obtain ⟨heq, hd⟩ := inactive e n x a hs
        simp only [eval, derive]
        grind
      · obtain ⟨heq, hd⟩ := inactive f n x a hs
        simp only [eval, derive]
        grind

def partialEnv (x : Nat → Rat) (k : Nat) : Nat → Rat :=
  fun i => if i < k then x i else baseEnv (x 20) i

theorem partialEnv_zero (x : Nat → Rat) : partialEnv x 0 = baseEnv (x 20) := by
  funext i; simp [partialEnv]

theorem partialEnv_succ (x : Nat → Rat) (k : Nat) :
    partialEnv x (k+1) = update (partialEnv x k) k (x k) := by
  funext i
  simp only [partialEnv, update]
  by_cases hik : i = k
  · subst i; simp
  · by_cases hi : i < k <;> simp [hi, hik] <;> omega

theorem partialEnv_domain (x : Nat → Rat) (hx : InDomain x) (k : Nat) :
    InDomain (partialEnv x k) := by
  intro i
  by_cases hi : i < k
  · simpa [partialEnv, hi] using hx i
  · by_cases h20 : i = 20
    · subst i; simpa [partialEnv, hi, baseEnv] using hx 20
    · simp [partialEnv, hi, baseEnv, h20, limits, eps] <;> decide +kernel

theorem partialEnv_next_nonneg (x : Nat → Rat) (hx : InDomain x)
    (k : Nat) (hk : k < 20) : 0 ≤ x k - partialEnv x k k := by
  have h20 : k ≠ 20 := by omega
  have h := hx k
  simp [partialEnv, baseEnv, h20, limits] at h ⊢
  grind

-- Variables outside 0..20 do not occur in this exact expression. The
-- partialEnv at20 already agrees with x on every variable used by G.
theorem partialEnv_twenty_eval (x : Nat → Rat) : eval (partialEnv x 20) G = eval x G := by
  simp [G, prod5, rExpr, pExpr, dExpr, eExpr, uExpr, vExpr, tExpr,
    eval, partialEnv, baseEnv]

theorem G_base (t : Rat) :
    eval (baseEnv t) G = (4/7) * t * (8*t*t-5)^2 := by
  simp [G, prod5, rExpr, pExpr, dExpr, eExpr, uExpr, vExpr, tExpr,
    eval, baseEnv, A, dSign, eSign, vSign, uSign]
  grind

theorem G_lower_from_derivatives
    (hd : ∀ (x : Nat → Rat), InDomain x → ∀ i : Fin 20,
      0 ≤ eval x (derive i.val G))
    (x : Nat → Rat) (hx : InDomain x) :
    (4/7) * x 20 * (8*x 20*x 20-5)^2 ≤ eval x G := by
  have hmono : ∀ k : Nat, k ≤ 20 →
      eval (partialEnv x 0) G ≤ eval (partialEnv x k) G := by
    intro k
    induction k with
    | zero => intro _; exact Rat.le_refl
    | succ k ih =>
        intro hk
        have hkl : k < 20 := by omega
        have hprev := ih (by omega)
        have hder := hd (partialEnv x k) (partialEnv_domain x hx k) ⟨k,hkl⟩
        have hdiff := partialEnv_next_nonneg x hx k hkl
        have hprod := Rat.mul_nonneg hdiff hder
        have heq := affine_update G k (partialEnv x k) (x k) (G_affine ⟨k,hkl⟩)
        rw [partialEnv_succ]
        grind
  have h := hmono 20 (by omega)
  simpa [partialEnv_zero, partialEnv_twenty_eval, G_base] using h

theorem G_lower (x : Nat → Rat) (hx : InDomain x) :
    (4/7) * x 20 * (8*x 20*x 20-5)^2 ≤ eval x G :=
  G_lower_from_derivatives derivative_nonneg x hx

#print axioms inactive
#print axioms affine_update
#print axioms G_base
#print axioms G_lower_from_derivatives
#print axioms G_lower
end PositiveWidth6
