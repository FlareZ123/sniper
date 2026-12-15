import Std

namespace TwoPrimaryMixed100

variable {R : Type}

/-- Equality of an unordered pair, with multiplicity. -/
def PEq (a b c d : R) : Prop := (a = c ∧ b = d) ∨ (a = d ∧ b = c)

theorem pair_refl (a b : R) : PEq a b a b := Or.inl ⟨rfl,rfl⟩

theorem pair_symm {a b c d : R} (h : PEq a b c d) : PEq c d a b := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · exact Or.inl ⟨h1.symm,h2.symm⟩
  · exact Or.inr ⟨h2.symm,h1.symm⟩

theorem pair_trans {a b c d e g : R} (h : PEq a b c d) (k : PEq c d e g) :
    PEq a b e g := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩ <;> rcases k with ⟨k1,k2⟩ | ⟨k1,k2⟩
  · exact Or.inl ⟨h1.trans k1,h2.trans k2⟩
  · exact Or.inr ⟨h1.trans k1,h2.trans k2⟩
  · exact Or.inr ⟨h1.trans k2,h2.trans k1⟩
  · exact Or.inl ⟨h1.trans k2,h2.trans k1⟩

theorem scalar_forces_equal {a b c : R} (h : PEq a b c c) : a = b := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩ <;> exact h1.trans h2.symm

theorem shifted_overlap {a b c d e : R} (h : PEq a b c d)
    (k : PEq b c d e) : a = c ∧ b = d := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · exact ⟨h1,h2⟩
  · rcases k with ⟨k1,k2⟩ | ⟨k1,k2⟩
    · exact ⟨h1.trans k1.symm |>.trans h2, k1⟩
    · exact ⟨h1.trans k2.symm, h2.trans k2⟩

/-- The surviving unit-bearing shapes after C2 has been eliminated. -/
inductive Shape where
  | m1 | m2 | m3 | c3
  deriving DecidableEq

def grades (s : Shape) (i : Nat) : Nat × Nat :=
  match s with
  | .m1 => (i+1,i+2)
  | .m2 => (i+2,i+3)
  | .m3 => (i+3,i+4)
  | .c3 => (i+3,i+3)

def Compare (f : Nat → R) (s : Shape) (i : Nat) : Prop :=
  PEq (f (grades s i).1) (f (grades s i).2) (f (i+2)) (f (i+3))

def E (f : Nat → R) (j : Nat) : Prop := PEq (f j) (f (j+1)) (f 1) (f 2)

def Nonconstant (f : Nat → R) (arm : Shape → Prop) (k : Nat) : Prop :=
  ∃ s i, arm s ∧ i ≤ k ∧ ¬ PEq (f (grades s i).1) (f (grades s i).2) (f 1) (f 2)

theorem base_chain (f : Nat → R) (k : Nat)
    (h : ∀ i, i ≤ k → Compare f .m1 i) :
    ∀ j, 1 ≤ j → j ≤ k+2 → E f j := by
  intro j
  induction j with
  | zero => omega
  | succ j ih =>
    intro hj hjk
    by_cases hz : j = 0
    · subst j; exact pair_refl (f 1) (f 2)
    · have hp := h (j-1) (by omega)
      have h1 : j-1+1 = j := by omega
      have h2 : j-1+2 = j+1 := by omega
      have h3 : j-1+3 = j+1+1 := by omega
      simp only [Compare,grades,h1,h2,h3] at hp
      exact pair_trans (pair_symm hp) (ih (by omega) (by omega))

theorem extend_chain (f : Nat → R) (k : Nat)
    (h : ∀ j, 1 ≤ j → j ≤ k+2 → E f j)
    (h3 : Compare f .m3 k) :
    ∀ j, 1 ≤ j → j ≤ k+3 → E f j := by
  intro j hj hjk
  by_cases hh : j ≤ k+2
  · exact h j hj hh
  · have eq : j = k+3 := by omega
    subst j
    exact pair_trans h3 (h (k+2) (by omega) (by omega))

theorem collapse_of_scalar (f : Nat → R) (k : Nat) (hk : 1 ≤ k)
    (h : ∀ j, 1 ≤ j → j ≤ k+2 → E f j)
    (hc : Compare f .c3 1) : f 1 = f 2 := by
  have h3 := h 3 (by omega) (by omega)
  exact scalar_forces_equal (pair_trans (pair_symm h3) (pair_symm hc))

theorem scalar_at (f : Nat → R) (n : Nat)
    (h : ∀ j, 1 ≤ j → j ≤ n → E f j) (he : f 1 = f 2)
    (t : Nat) (ht : 1 ≤ t) (hn : t ≤ n+1) : f t = f 1 := by
  by_cases hle : t ≤ n
  · have hp := h t ht hle
    rcases hp with ⟨h1,h2⟩ | ⟨h1,h2⟩
    · exact h1
    · exact h1.trans he.symm
  · have e : t = n+1 := by omega
    subst t
    by_cases hz : n = 0
    · subst n; rfl
    · have hp := h n (by omega) (by omega)
      rcases hp with ⟨h1,h2⟩ | ⟨h1,h2⟩
      · exact h2.trans he.symm
      · exact h2

/-- Once the pair chain has collapsed, even scalar local blocks yield the same pair.
    A short chain suffices if the slab contains no mixed grade-three block. -/
theorem collapsed_slab (f : Nat → R) (arm : Shape → Prop) (k n : Nat)
    (hn : k+2 ≤ n)
    (h : ∀ j, 1 ≤ j → j ≤ n → E f j) (he : f 1 = f 2)
    (h3 : arm .m3 → k+3 ≤ n) : ¬ Nonconstant f arm k := by
  intro hc
  rcases hc with ⟨s,i,hs,hi,hne⟩
  apply hne
  cases s with
  | m1 => exact h (i+1) (by omega) (by omega)
  | m2 => exact h (i+2) (by omega) (by omega)
  | m3 => have hh := h3 hs; exact h (i+3) (by omega) (by omega)
  | c3 =>
    have hp := scalar_at f n h he (i+3) (by omega) (by omega)
    exact Or.inl ⟨hp,hp.trans he⟩

theorem mixed_slab (f : Nat → R) (arm : Shape → Prop) (k n : Nat)
    (hn : k+2 ≤ n)
    (h : ∀ j, 1 ≤ j → j ≤ n → E f j)
    (h3 : arm .m3 → k+3 ≤ n) (hc3 : ¬ arm .c3) : ¬ Nonconstant f arm k := by
  intro hc
  rcases hc with ⟨s,i,hs,hi,hne⟩
  apply hne
  cases s with
  | m1 => exact h (i+1) (by omega) (by omega)
  | m2 => exact h (i+2) (by omega) (by omega)
  | m3 => have hh := h3 hs; exact h (i+3) (by omega) (by omega)
  | c3 => exact False.elim (hc3 hs)

/-- Scalar C3 on the opposite arm forces an M3 on this slab, which in turn
    extends the second prime's pair chain. The scalar axis-drop comparison
    at that second prime is then incompatible with its nonconstant slab. -/
theorem no_scalar_other (f g : Nat → R) (P Q : Shape → Prop) (k : Nat) (hk : 1 ≤ k)
    (hP : P .m1) (hQ : Q .m1)
    (hf : ∀ s i, Q s → i ≤ k → Compare f s i)
    (hg : ∀ s i, P s → i ≤ k → Compare g s i)
    (nf : Nonconstant f P k) (ng : Nonconstant g Q k)
    (drop : Q .c3 → ∃ j, 1 ≤ j ∧ j ≤ 3 ∧ PEq (g j) (g (j+1)) (g 4) (g 4)) :
    ¬ Q .c3 := by
  intro hc
  have bf := base_chain f k (fun i hi => hf .m1 i hQ hi)
  have bg := base_chain g k (fun i hi => hg .m1 i hP hi)
  have ef := collapse_of_scalar f k hk bf (hf .c3 1 hc hk)
  have pm3 : P .m3 := by
    by_cases hn : P .m3
    · exact hn
    · exact False.elim (collapsed_slab f P k (k+2) (by omega) bf ef (fun h => False.elim (hn h)) nf)
  have eg := extend_chain g k bg (hg .m3 k pm3 (by omega))
  have hneq : g 1 ≠ g 2 := by
    intro he
    exact collapsed_slab g Q k (k+3) (by omega) eg he (fun _ => by omega) ng
  rcases drop hc with ⟨j,hj,hj3,hd⟩
  have hp := eg j hj (by omega)
  exact hneq (scalar_forces_equal (pair_trans (pair_symm hp) hd))

/-- Abstract last-arm theorem. This checks the entire finite residue argument
    in the primitive M2 / mixed outside / no C2 case. -/
theorem two_arm_exclusion (f g : Nat → R) (P Q : Shape → Prop) (k : Nat) (hk : 1 ≤ k)
    (hP : P .m1) (hQ : Q .m1)
    (hf : ∀ s i, Q s → i ≤ k → Compare f s i)
    (hg : ∀ s i, P s → i ≤ k → Compare g s i)
    (nf : Nonconstant f P k) (ng : Nonconstant g Q k)
    (dropQ : Q .c3 → ∃ j, 1 ≤ j ∧ j ≤ 3 ∧ PEq (g j) (g (j+1)) (g 4) (g 4))
    (dropP : P .c3 → ∃ j, 1 ≤ j ∧ j ≤ 3 ∧ PEq (f j) (f (j+1)) (f 4) (f 4)) : False := by
  have nQ := no_scalar_other f g P Q k hk hP hQ hf hg nf ng dropQ
  have nP := no_scalar_other g f Q P k hk hQ hP hg hf ng nf dropP
  have bf := base_chain f k (fun i hi => hf .m1 i hQ hi)
  have bg := base_chain g k (fun i hi => hg .m1 i hP hi)
  by_cases qm3 : Q .m3
  · have ef := extend_chain f k bf (hf .m3 k qm3 (by omega))
    exact mixed_slab f P k (k+3) (by omega) ef (fun _ => by omega) nP nf
  by_cases pm3 : P .m3
  · have eg := extend_chain g k bg (hg .m3 k pm3 (by omega))
    exact mixed_slab g Q k (k+3) (by omega) eg (fun _ => by omega) nQ ng
  · exact mixed_slab f P k (k+2) (by omega) bf (fun h => False.elim (pm3 h)) nP nf

/-- The short Fourier bound cannot contain a nonzero multiple of the larger divisor. -/
theorem short_gap (u q x : Nat) (hu : 4 < u) (hq : 0 < q)
    (hx : 0 < x) (hb : x ≤ 4*q) (hd : u*q ∣ x) : False := by
  have hl := Nat.le_of_dvd hx hd
  have hh := Nat.mul_lt_mul_of_pos_right hu hq
  omega

#print axioms shifted_overlap
#print axioms base_chain
#print axioms extend_chain
#print axioms collapse_of_scalar
#print axioms scalar_at
#print axioms collapsed_slab
#print axioms mixed_slab
#print axioms no_scalar_other
#print axioms two_arm_exclusion
#print axioms short_gap

end TwoPrimaryMixed100
