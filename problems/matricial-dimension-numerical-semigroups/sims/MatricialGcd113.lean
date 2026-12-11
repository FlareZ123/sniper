import Std

set_option warningAsError true
set_option maxHeartbeats 1000000

namespace MatricialGcd113

-- A threshold subgroup of unit powers restricts to a submonoid of Nat
-- closed under differences. Its positive exponents have a common period.
variable (H : Nat → Prop)
variable (h0 : H 0)
variable (hadd : ∀ a b, H a → H b → H (a+b))
variable (hsub : ∀ a b, H a → H b → H (a-b))

include h0 hadd in
theorem multiples (a : Nat) (ha : H a) (k : Nat) : H (a*k) := by
  induction k with
  | zero => simpa using h0
  | succ k ih => rw [Nat.mul_succ]; exact hadd _ _ ih ha

include h0 hadd hsub in
theorem mod_closed (a b : Nat) (ha : H a) (hb : H b) : H (a%b) := by
  have h := hsub a (b*(a/b)) ha (multiples H h0 hadd b hb (a/b))
  have he : a-b*(a/b) = a%b := by
    have := Nat.mod_add_div a b
    omega
  rwa [he] at h

include h0 hadd hsub in
theorem gcd_closed (a b : Nat) (ha : H a) (hb : H b) : H (Nat.gcd a b) := by
  induction a,b using Nat.gcd.induction with
  | H0 b => simpa using hb
  | H1 a b hp ih =>
    rw [Nat.gcd_rec]
    exact ih (mod_closed H h0 hadd hsub b a hb ha) ha

-- The gcd of a finite prefix is the universal common divisor.
def prefixGcd : List Nat → Nat
  | [] => 0
  | x::xs => Nat.gcd x (prefixGcd xs)

theorem prefixGcd_divides (xs : List Nat) (x : Nat) (hx : x ∈ xs) : prefixGcd xs ∣ x := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    rw [prefixGcd]
    rcases List.mem_cons.mp hx with h|h
    · rw [h]; exact Nat.gcd_dvd_left _ _
    · exact Nat.dvd_trans (Nat.gcd_dvd_right _ _) (ih h)

theorem common_divisor (xs : List Nat) (d : Nat) (hd : ∀ x ∈ xs, d ∣ x) : d ∣ prefixGcd xs := by
  induction xs with
  | nil => simp [prefixGcd]
  | cons x xs ih =>
    rw [prefixGcd]
    exact Nat.dvd_gcd (hd x (by simp)) (ih (fun y hy => hd y (List.mem_cons_of_mem _ hy)))

include h0 hadd hsub in
theorem prefix_closed (xs : List Nat) (hx : ∀ x ∈ xs, H x) : H (prefixGcd xs) := by
  induction xs with
  | nil => exact h0
  | cons x xs ih =>
    exact gcd_closed H h0 hadd hsub x (prefixGcd xs) (hx x (by simp))
      (ih (fun y hy => hx y (List.mem_cons_of_mem _ hy)))

-- If a common local threshold contains all earlier accepted exponents,
-- it contains every multiple of their gcd. This is the universal algebraic
-- step in the equal-root-valuation p-adic Lucas proof.
include h0 hadd hsub in
theorem forced_exponent (xs : List Nat) (g : Nat)
    (hx : ∀ x ∈ xs, H x) (hg : prefixGcd xs ∣ g) : H g := by
  obtain ⟨k,hk⟩ := hg
  rw [hk]
  exact multiples H h0 hadd (prefixGcd xs) (prefix_closed H h0 hadd hsub xs hx) k

-- The threshold-subgroup hypothesis holds at every valuation threshold
-- in the analytic proof; state it abstractly without p-adic library axioms.
variable (accept : Nat → Prop)
variable (threshold : Nat → Nat → Prop)
variable (th0 : ∀ g, threshold g 0)
variable (thadd : ∀ g a b, threshold g a → threshold g b → threshold g (a+b))
variable (thsub : ∀ g a b, threshold g a → threshold g b → threshold g (a-b))
variable (mon : ∀ s g, s < g → accept s → threshold g s)
variable (diag : ∀ g, threshold g g → accept g)

include th0 thadd thsub mon diag in
theorem gap_prefix_obstruction (xs : List Nat) (g : Nat)
    (hx : ∀ x ∈ xs, x < g ∧ accept x) (hgap : ¬ accept g) : ¬ prefixGcd xs ∣ g := by
  intro hg
  apply hgap
  apply diag
  exact forced_exponent (threshold g) (th0 g) (thadd g) (thsub g) xs g
    (fun x hm => mon x g (hx x hm).1 (hx x hm).2) hg

-- Cyclic-tail factors: finite intersections are automatically additive.
def cyclicTail (d b n : Nat) : Prop := d ∣ n ∨ b ≤ n

theorem cyclicTail_add (d b x y : Nat)
    (hx : cyclicTail d b x) (hy : cyclicTail d b y) : cyclicTail d b (x+y) := by
  rcases hx with hx|hx <;> rcases hy with hy|hy
  · exact Or.inl (Nat.dvd_add hx hy)
  · exact Or.inr (by omega)
  · exact Or.inr (by omega)
  · exact Or.inr (by omega)

-- A gap is separated by a cyclic-tail factor exactly when its positive
-- prefix gcd does not divide it (the empty prefix has gcd zero).
theorem separation_iff (xs : List Nat) (g : Nat) (hg : 0 < g) :
    (∃ d : Nat, 2 ≤ d ∧ (∀ x ∈ xs, d ∣ x) ∧ ¬ d ∣ g) ↔ ¬ prefixGcd xs ∣ g := by
  constructor
  · rintro ⟨d,hd,hx,hnd⟩ hdg
    exact hnd (Nat.dvd_trans (common_divisor xs d hx) hdg)
  · intro hn
    by_cases hz : prefixGcd xs = 0
    · refine ⟨g+1,by omega,?_,?_⟩
      · intro x hx
        have hd := prefixGcd_divides xs x hx
        rw [hz] at hd
        simp at hd
        simp [hd]
      · intro hh
        have := Nat.le_of_dvd hg hh
        omega
    · have hnot1 : prefixGcd xs ≠ 1 := by
        intro h
        apply hn
        simp [h]
      exact ⟨prefixGcd xs,by omega,prefixGcd_divides xs,hn⟩

-- A divisibility-chain staircase is closed under addition.
def staircase (levels : List (Nat × Nat)) (n : Nat) : Prop :=
  n=0 ∨ ∃ l ∈ levels, l.1 ≤ n ∧ l.2 ∣ n

theorem staircase_add (levels : List (Nat × Nat))
    (chain : ∀ a ∈ levels, ∀ b ∈ levels, a.1 ≤ b.1 → b.2 ∣ a.2)
    (x y : Nat) (hx : staircase levels x) (hy : staircase levels y) : staircase levels (x+y) := by
  rcases hx with h|⟨a,ha,hxa,hda⟩
  · simpa [h] using hy
  rcases hy with h|⟨b,hb,hyb,hdb⟩
  · rw [h,Nat.add_zero]; exact Or.inr ⟨a,ha,hxa,hda⟩
  by_cases hab : a.1 ≤ b.1
  · exact Or.inr ⟨b,hb,by omega,Nat.dvd_add (Nat.dvd_trans (chain a ha b hb hab) hda) hdb⟩
  · exact Or.inr ⟨a,ha,by omega,Nat.dvd_add hda (Nat.dvd_trans (chain b hb a ha (by omega)) hdb)⟩

end MatricialGcd113

#print axioms MatricialGcd113.multiples
#print axioms MatricialGcd113.mod_closed
#print axioms MatricialGcd113.gcd_closed
#print axioms MatricialGcd113.prefixGcd_divides
#print axioms MatricialGcd113.common_divisor
#print axioms MatricialGcd113.prefix_closed
#print axioms MatricialGcd113.forced_exponent
#print axioms MatricialGcd113.gap_prefix_obstruction
#print axioms MatricialGcd113.cyclicTail_add
#print axioms MatricialGcd113.separation_iff
#print axioms MatricialGcd113.staircase_add
