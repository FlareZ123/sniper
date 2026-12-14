import PositiveWidthFiveBounds146

namespace PositiveWidth5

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
  fun i => if i < k then x i else baseEnv (x 17) i

theorem partialEnv_zero (x : Nat → Rat) : partialEnv x 0 = baseEnv (x 17) := by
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
  · by_cases h17 : i = 17
    · subst i; simpa [partialEnv, hi, baseEnv] using hx 17
    · simp [partialEnv, hi, baseEnv, h17, limits, eps] <;> decide +kernel

theorem partialEnv_next_nonneg (x : Nat → Rat) (hx : InDomain x)
    (k : Nat) (hk : k < 17) : 0 ≤ x k - partialEnv x k k := by
  have h17 : k ≠ 17 := by omega
  have h := hx k
  simp [partialEnv, baseEnv, h17, limits] at h ⊢
  grind

theorem partialEnv_seventeen_eval (x : Nat → Rat) :
    eval (partialEnv x 17) G = eval x G := by
  simp [G, H, sumExpr, termExpr, wExpr, pExpr, qExpr, dExpr, paramExpr, tExpr,
    eval, partialEnv, baseEnv]

theorem G_base (t : Rat) : eval (baseEnv t) G = 0 := by
  simp [G, H, sumExpr, termExpr, wExpr, pExpr, qExpr, dExpr, paramExpr, tExpr,
    eval, baseEnv, paramBase, paramSign, lam]
  grind

theorem G_lower (x : Nat → Rat) (hx : InDomain x) : 0 ≤ eval x G := by
  have hmono : ∀ k : Nat, k ≤ 17 →
      eval (partialEnv x 0) G ≤ eval (partialEnv x k) G := by
    intro k
    induction k with
    | zero => intro _; exact Rat.le_refl
    | succ k ih =>
        intro hk
        have hkl : k < 17 := by omega
        have hprev := ih (by omega)
        have hder := derivative_nonneg (partialEnv x k) (partialEnv_domain x hx k) ⟨k,hkl⟩
        have hdiff := partialEnv_next_nonneg x hx k hkl
        have hprod := Rat.mul_nonneg hdiff hder
        have heq := affine_update G k (partialEnv x k) (x k) (G_affine ⟨k,hkl⟩)
        rw [partialEnv_succ]
        grind
  have h := hmono 17 (by omega)
  simpa [partialEnv_zero, partialEnv_seventeen_eval, G_base] using h

theorem displacement_nonneg (x : Nat → Rat) (hx : InDomain x) (i : Fin 17) :
    0 ≤ x i.val := by
  have hi : i.val ≠ 17 := by omega
  have h := hx i.val
  simpa [limits, hi] using h.1

theorem zero_H_forces_base (x : Nat → Rat) (hx : InDomain x)
    (hz : eval x H = 0) : ∀ i : Fin 17, x i.val = 0 := by
  have hG := G_lower x hx
  simp only [G, eval, hz, sumExpr] at hG
  have h0 := displacement_nonneg x hx ⟨0,by decide⟩
  have h1 := displacement_nonneg x hx ⟨1,by decide⟩
  have h2 := displacement_nonneg x hx ⟨2,by decide⟩
  have h3 := displacement_nonneg x hx ⟨3,by decide⟩
  have h4 := displacement_nonneg x hx ⟨4,by decide⟩
  have h5 := displacement_nonneg x hx ⟨5,by decide⟩
  have h6 := displacement_nonneg x hx ⟨6,by decide⟩
  have h7 := displacement_nonneg x hx ⟨7,by decide⟩
  have h8 := displacement_nonneg x hx ⟨8,by decide⟩
  have h9 := displacement_nonneg x hx ⟨9,by decide⟩
  have h10 := displacement_nonneg x hx ⟨10,by decide⟩
  have h11 := displacement_nonneg x hx ⟨11,by decide⟩
  have h12 := displacement_nonneg x hx ⟨12,by decide⟩
  have h13 := displacement_nonneg x hx ⟨13,by decide⟩
  have h14 := displacement_nonneg x hx ⟨14,by decide⟩
  have h15 := displacement_nonneg x hx ⟨15,by decide⟩
  have h16 := displacement_nonneg x hx ⟨16,by decide⟩
  intro i
  rcases i with ⟨i,hi⟩
  have hc : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 ∨ i=9 ∨ i=10 ∨ i=11 ∨ i=12 ∨ i=13 ∨ i=14 ∨ i=15 ∨ i=16 := by omega
  rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> grind

#print axioms affine_update
#print axioms G_base
#print axioms G_lower
#print axioms zero_H_forces_base
end PositiveWidth5
