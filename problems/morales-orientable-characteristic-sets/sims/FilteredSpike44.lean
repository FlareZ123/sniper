import Std

/-! A standard-library-only verification of the filtered additive operator step
in the formal stabilizer argument. The filtration is arbitrary; no ring or
algebraic-geometric facts are asserted as kernel-checked here. -/
namespace FilteredSpike44

variable {A : Type}

-- The congruence axioms express an additive group with a descending subgroup
-- filtration. `split` is the group subtraction property, written without a
-- group typeclass; it is valid for congruence modulo any additive subgroup.
structure Filtered (A : Type) where
  zero : A
  add : A → A → A
  zero_right : ∀ x, add x zero = x
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  rel : Nat → A → A → Prop
  refl : ∀ j x, rel j x x
  symm : ∀ j x y, rel j x y → rel j y x
  trans : ∀ j x y z, rel j x y → rel j y z → rel j x z
  add_rel : ∀ j x y u v, rel j x y → rel j u v → rel j (add x u) (add y v)
  split : ∀ j x y, rel j y x → ∃ d, y = add x d ∧ rel j d zero

def smul (F : Filtered A) : Nat → A → A
  | 0, _ => F.zero
  | n+1, x => F.add (smul F n x) x

def iter (g : A → A) : Nat → A → A
  | 0, x => x
  | n+1, x => iter g n (g x)

theorem iter_add_count (g : A → A) (m n : Nat) (x : A) :
    iter g (m+n) x = iter g m (iter g n x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => exact ih (g x)

theorem iter_mul_count (g : A → A) (m n : Nat) (x : A) :
    iter g (m*n) x = iter (iter g m) n x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [Nat.mul_succ, iter_add_count, ih]
    rfl

theorem iter_preserves_add (F : Filtered A) (g : A → A)
    (ha : ∀ x y, g (F.add x y) = F.add (g x) (g y))
    (n : Nat) (x y : A) :
    iter g n (F.add x y) = F.add (iter g n x) (iter g n y) := by
  induction n generalizing x y with
  | zero => rfl
  | succ n ih => simpa only [iter, ha] using ih (g x) (g y)

theorem iter_fix_deeper (F : Filtered A) (g : A → A)
    (hz : g F.zero = F.zero)
    (pres : ∀ j x y, F.rel j x y → F.rel j (g x) (g y))
    (raise : ∀ j x, F.rel j x F.zero → F.rel (j+1) (g x) x)
    (j n : Nat) (x : A) (hx : F.rel j x F.zero) :
    F.rel (j+1) (iter g n x) x := by
  induction n generalizing x with
  | zero => exact F.refl _ _
  | succ n ih =>
    have hxg := pres j x F.zero hx
    rw [hz] at hxg
    exact F.trans _ _ _ _ (ih _ hxg) (raise _ _ hx)

-- A p-fold iteration improves the congruence by one filtration level.
-- This is a direct summation proof, independent of the binomial theorem.
theorem one_step (F : Filtered A) (g : A → A) (p j : Nat)
    (char : ∀ x, smul F p x = F.zero)
    (ha : ∀ x y, g (F.add x y) = F.add (g x) (g y))
    (small : ∀ x, F.rel j x F.zero → ∀ n, F.rel (j+1) (iter g n x) x)
    (near : ∀ x, F.rel j (g x) x) (x : A) :
    F.rel (j+1) (iter g p x) x := by
  obtain ⟨d, hd, hdz⟩ := F.split j x (g x) (near x)
  have main (n : Nat) : F.rel (j+1) (iter g n x) (F.add x (smul F n d)) := by
    induction n with
    | zero =>
      simpa only [iter, smul, F.zero_right] using F.refl (j+1) x
    | succ n ih =>
      have heq : iter g (n+1) x = F.add (iter g n x) (iter g n d) := by
        change iter g n (g x) = _
        rw [hd, iter_preserves_add F g ha]
      rw [heq]
      have hh := F.add_rel (j+1) _ _ _ _ ih (small d hdz n)
      rw [F.assoc] at hh
      exact hh
  simpa only [char, F.zero_right] using main p

-- No primeness is needed for this implication: additive p-torsion suffices.
-- For a ring of characteristic p and s-adic filtration, all assumptions hold.
theorem power_near_identity (F : Filtered A) (g : A → A) (p : Nat)
    (char : ∀ x, smul F p x = F.zero)
    (hz : g F.zero = F.zero)
    (ha : ∀ x y, g (F.add x y) = F.add (g x) (g y))
    (pres : ∀ j x y, F.rel j x y → F.rel j (g x) (g y))
    (raise : ∀ j x, F.rel j x F.zero → F.rel (j+1) (g x) x)
    (base : ∀ x, F.rel 1 (g x) x) :
    ∀ k x, F.rel (k+1) (iter g (p^k) x) x := by
  intro k
  induction k with
  | zero =>
    intro x
    simpa [iter] using base x
  | succ k ih =>
    intro x
    have h := one_step F (iter g (p^k)) p (k+1) char
        (iter_preserves_add F g ha (p^k))
        (fun y hy n => by
          rw [← iter_mul_count]
          exact iter_fix_deeper F g hz pres raise (k+1) (p^k*n) y hy)
        ih x
    rw [Nat.pow_succ, iter_mul_count]
    exact h

-- Approximation to a subset in a filtration quotient. The subset need not
-- be a subgroup for this argument.
def approx (F : Filtered A) (I : A → Prop) (j : Nat) (x : A) : Prop :=
  ∃ y, I y ∧ F.rel j x y

theorem approx_congr (F : Filtered A) (I : A → Prop) (j : Nat) (x y : A)
    (h : F.rel j x y) : approx F I j x ↔ approx F I j y := by
  constructor
  · rintro ⟨z, hz, hxz⟩
    exact ⟨z, hz, F.trans _ _ _ _ (F.symm _ _ _ h) hxz⟩
  · rintro ⟨z, hz, hyz⟩
    exact ⟨z, hz, F.trans _ _ _ _ h hyz⟩

theorem iter_rel_iff (F : Filtered A) (g : A → A)
    (pres : ∀ j x y, F.rel j (g x) (g y) ↔ F.rel j x y)
    (j n : Nat) (x y : A) : F.rel j (iter g n x) (iter g n y) ↔ F.rel j x y := by
  induction n generalizing x y with
  | zero => rfl
  | succ n ih => exact (ih (g x) (g y)).trans (pres j x y)

-- The elementary gcd closure is the same arithmetic principle used in A68's
-- SpikeSaturation68.lean, here included so this file is standalone.
theorem gcd_mem (P : Nat → Prop) (z : P 0)
    (aadd : ∀ a b, P a → P b → P (a+b))
    (ssub : ∀ a b, P a → P b → P (a-b))
    (a b : Nat) (ha : P a) (hb : P b) : P (a.gcd b) := by
  by_cases h : a = 0
  · subst a
    simpa using hb
  · have mul : ∀ k, P (a*k) := by
      intro k
      induction k with
      | zero => simpa using z
      | succ k ih => simpa only [Nat.mul_succ] using aadd _ _ ih ha
    have hm : P (b%a) := by
      rw [Nat.mod_eq_sub_mul_div]
      exact ssub _ _ hb (mul (b/a))
    rw [Nat.gcd_rec]
    exact gcd_mem P z aadd ssub (b%a) a hm ha
termination_by a
decreasing_by exact Nat.mod_lt _ (Nat.pos_of_ne_zero h)

-- Full filtered stabilizer saturation: if g^d maps a closed subset onto
-- itself, then g preserves it, for d coprime to p. This includes the ideal
-- (h) in the source proof (closedness is a separate geometric fact).
theorem closed_stabilizer_coprime (F : Filtered A) (g : A → A) (p d : Nat)
    (char : ∀ x, smul F p x = F.zero)
    (hz : g F.zero = F.zero)
    (ha : ∀ x y, g (F.add x y) = F.add (g x) (g y))
    (pres : ∀ j x y, F.rel j (g x) (g y) ↔ F.rel j x y)
    (raise : ∀ j x, F.rel j x F.zero → F.rel (j+1) (g x) x)
    (base : ∀ x, F.rel 1 (g x) x)
    (cop : d.Coprime p) (I : A → Prop)
    (closed : ∀ x, (∀ k, approx F I (k+1) x) → I x)
    (into : ∀ x, I x → I (iter g d x))
    (onto : ∀ y, I y → ∃ x, I x ∧ iter g d x = y) :
    ∀ x, I (g x) ↔ I x := by
  have levels (k : Nat) : ∀ x, approx F I (k+1) (g x) ↔ approx F I (k+1) x := by
    let P (n : Nat) : Prop := ∀ x, approx F I (k+1) (iter g n x) ↔ approx F I (k+1) x
    have hzero : P 0 := fun _ => Iff.rfl
    have hadd (a b : Nat) (h1 : P a) (h2 : P b) : P (a+b) := by
      intro x
      rw [iter_add_count]
      exact (h1 (iter g b x)).trans (h2 x)
    have hsub (a b : Nat) (h1 : P a) (h2 : P b) : P (a-b) := by
      by_cases h : b ≤ a
      · intro x
        have e : b+(a-b)=a := by omega
        have hh := h1 x
        rw [← e, iter_add_count] at hh
        exact (h2 (iter g (a-b) x)).symm.trans hh
      · have e : a-b=0 := by omega
        rw [e]
        exact hzero
    have hp : P (p^k) := fun x => approx_congr F I (k+1) _ _
      (power_near_identity F g p char hz ha
        (fun j x y h => (pres j x y).mpr h) raise base k x)
    have hd : P d := by
      intro x
      constructor
      · rintro ⟨y, hy, hxy⟩
        obtain ⟨z, hzi, he⟩ := onto y hy
        rw [← he] at hxy
        exact ⟨z, hzi, (iter_rel_iff F g pres (k+1) d x z).mp hxy⟩
      · rintro ⟨y, hy, hxy⟩
        exact ⟨iter g d y, into y hy, (iter_rel_iff F g pres (k+1) d x y).mpr hxy⟩
    have h := gcd_mem P hzero hadd hsub d (p^k) hd hp
    rw [(cop.pow_right k).gcd_eq_one] at h
    intro x
    simpa [P, iter] using h x
  intro x
  constructor
  · intro hx
    apply closed
    intro k
    exact (levels k x).mp ⟨g x, hx, F.refl _ _⟩
  · intro hx
    apply closed
    intro k
    exact (levels k x).mpr ⟨x, hx, F.refl _ _⟩

end FilteredSpike44
#print axioms FilteredSpike44.one_step
#print axioms FilteredSpike44.power_near_identity
#print axioms FilteredSpike44.closed_stabilizer_coprime
