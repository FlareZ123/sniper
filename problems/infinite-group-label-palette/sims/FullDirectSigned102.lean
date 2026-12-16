import Std

namespace FullDirectSigned102

abbrev C := Fin 3

def sign (c : C) : Int := (c.val : Int) - 1

def minusParity (s : C) : Nat := if s = 2 then 0 else 1

def plusParity (s : C) : Nat := if s = 0 then 0 else 1

def count (c : C) (w : List C) : Nat := (w.filter (· == c)).length

def safe (s : C) (w : List C) : Prop :=
  let d := ((w.map sign).sum - sign s).natAbs
  d = 1 ∨ ((d = 2 ∨ d = 4) ∧
    (count 0 w % 2 ≠ minusParity s ∨ count 2 w % 2 ≠ plusParity s))

instance (s : C) (w : List C) : Decidable (safe s w) := by
  unfold safe
  infer_instance

/-- Any prescribed port has at least two safe inward colors. -/
theorem inward_two : ∀ s a : C, ∃ b c : C,
    b ≠ c ∧ safe s [a,b] ∧ safe s [a,c] := by decide

/-- All distinct-port L3 pieces, including returning triangles. -/
theorem length_three : ∀ s t a b : C, a ≠ b →
    ∃ c : C, safe s [a,c] ∧ safe t [c,b] := by decide

/-- Decorated L2 midpoint, with exactly one active port. This does not
    require different endpoint types, which is useful on missing direct edges. -/
theorem decorated : ∀ s t a b : C, (a = 1 ∧ b ≠ 1) ∨ (a ≠ 1 ∧ b = 1) →
    ∃ c : C, safe s [a,b,c] ∧ safe t [a,b,c] := by decide

/-- Direct leaf ports: inactive at extreme types, arbitrary active at zero. -/
theorem direct_leaf : ∀ s a : C, (s ≠ 1 ∧ a = 1) ∨ (s = 1 ∧ a ≠ 1) →
    safe s [a] := by decide

/-- Either a unit signed gap or an odd difference combined with a gap
    of two or four excludes any nontrivial common divisor. -/
theorem power_two_odd (g z : Int) (hg : g ∣ z) (hz : z % 2 = 1)
    (h : g ∣ (2 : Int) ∨ g ∣ (4 : Int)) : g.natAbs = 1 := by
  have h4 : g ∣ (4 : Int) := by
    rcases h with h | h
    · exact Int.dvd_trans h (by decide : (2 : Int) ∣ 4)
    · exact h
  have ha : g.natAbs ∣ 4 := Int.natAbs_dvd_natAbs.mpr h4
  have hb : g.natAbs ∣ z.natAbs := Int.natAbs_dvd_natAbs.mpr hg
  have hle : g.natAbs ≤ 4 := Nat.le_of_dvd (by decide) ha
  have hn : g.natAbs ≠ 0 := by
    intro h0; rw [h0] at ha; simp at ha
  have hs : g.natAbs = 1 ∨ g.natAbs = 2 ∨ g.natAbs = 3 ∨ g.natAbs = 4 := by omega
  rcases hs with h1 | h2 | h3 | h4'
  · exact h1
  · rw [h2] at hb
    have he : (2 : Int) ∣ z := Int.natAbs_dvd_natAbs.mp hb
    have hm := Int.emod_eq_zero_of_dvd he
    omega
  · rw [h3] at ha
    exact False.elim ((by decide : ¬ (3 : Nat) ∣ 4) ha)
  · rw [h4'] at hb
    have he : (4 : Int) ∣ z := Int.natAbs_dvd_natAbs.mp hb
    have hm := Int.emod_eq_zero_of_dvd he
    omega

/-- Activity switch: head count remains one, tail count changes by two. -/
theorem switch_counts : ∀ t : Fin 2,
    t.val + (1 - t.val) = 1 ∧ t.val + t.val = 2*t.val := by decide

/-- Residue correction using at most one switch. -/
theorem residue_switch (b q : Nat) (h : b % 2 = q % 2) :
    ∃ t : Fin 2, (b + 2*t.val) % 4 = q % 4 := by
  by_cases he : b % 4 = q % 4
  · exact ⟨0, by simpa using he⟩
  · exact ⟨1, by simp; omega⟩

/-- An interval [r,2r] contains every residue mod 4 when r>=3. -/
theorem return_slack (r q : Nat) (hr : 3 ≤ r) :
    ∃ j : Nat, r ≤ j ∧ j ≤ 2*r ∧ j % 4 = q % 4 := by
  let j := r + (q + 4 - r % 4) % 4
  exact ⟨j, by dsimp [j]; omega, by dsimp [j]; omega, by dsimp [j]; omega⟩

/-- The special protected degree-two sink can always take return residue 3. -/
theorem sink_slack (r : Nat) (hr : 2 ≤ r) :
    ∃ j : Nat, r ≤ j ∧ j ≤ 2*r ∧ j % 4 = 3 := by
  by_cases h : r = 2
  · exact ⟨3, by omega, by omega, by decide⟩
  · exact return_slack r 3 (by omega)

/-- Target signed sum and active-count parity imply the prescribed parity pair. -/
theorem profile_parities (a b : Nat) (s : C)
    (hs : (b : Int) - (a : Int) = sign s)
    (hq : (a+b) % 4 = if s = 1 then 2 else 1) :
    a % 2 = minusParity s ∧ b % 2 = plusParity s := by
  have h : s = 0 ∨ s = 1 ∨ s = 2 := (by decide : ∀ u : C, u = 0 ∨ u = 1 ∨ u = 2) s
  rcases h with h | h | h <;> subst s <;>
    simp [sign, minusParity, plusParity] at * <;> omega

/-- Allocate a signed sum t among k independent signs. -/
theorem sign_slots (k : Nat) (t : Int) (hlo : -(k : Int) ≤ t)
    (hhi : t ≤ k) (hp : t % 2 = (k : Int) % 2) :
    ∃ p n : Nat, p+n=k ∧ (p : Int)-(n : Int)=t := by
  let p := ((k : Int)+t).toNat / 2
  refine ⟨p, k-p, ?_, ?_⟩ <;> dsimp [p] <;> omega

/-- Fixed outgoing sign at a non-root of the active-direct pseudoforest. -/
theorem one_fixed_sign (k : Nat) (s e : Int) (hk : 1 ≤ k)
    (hs : -1 ≤ s ∧ s ≤ 1) (he : e = -1 ∨ e = 1)
    (hp : (s-e) % 2 = (k : Int) % 2) :
    ∃ p n : Nat, p+n=k ∧ (p : Int)-(n : Int)=s-e := by
  apply sign_slots k (s-e) _ _ hp <;> omega

/-- Exceptional vertex of an odd active-direct cycle. Cycle sign is
    chosen so that an extreme target agrees with it. -/
theorem two_fixed_signs (k : Nat) (s e : Int) (hk : 1 ≤ k)
    (hs : -1 ≤ s ∧ s ≤ 1) (he : e = -1 ∨ e = 1)
    (ha : s = 0 ∨ s = e) (hp : (s-2*e) % 2 = (k : Int) % 2) :
    ∃ p n : Nat, p+n=k ∧ (p : Int)-(n : Int)=s-2*e := by
  apply sign_slots k (s-2*e) _ _ hp <;> omega

/-- At a zero-type hub, a nonleaf private branch with k active child
    edges can use signed sum 1, 2, or 4, with required parity mismatch. -/
theorem zero_branch (k : Nat) (hk : 1 ≤ k) :
    ∃ a b : Nat, a+b=k ∧
      (b = a+1 ∨ ((b = a+2 ∨ b = a+4) ∧ (a%2 ≠ 1 ∨ b%2 ≠ 1))) := by
  by_cases h : k%2=1
  · exact ⟨k/2, k/2+1, by omega, Or.inl rfl⟩
  by_cases h2 : k%4=2
  · exact ⟨(k-2)/2, (k-2)/2+2, by omega, Or.inr ⟨Or.inl rfl, by omega⟩⟩
  · exact ⟨(k-4)/2, (k-4)/2+4, by omega, Or.inr ⟨Or.inr rfl, by omega⟩⟩

/-- At a positive extreme, use sum 0, -1, or -3; the negative
    extreme follows by swapping the two active colors. -/
theorem extreme_branch (k : Nat) (hk : 1 ≤ k) :
    ∃ a b : Nat, a+b=k ∧
      (a=b ∨ ((a = b+1 ∨ a = b+3) ∧ (a%2 ≠ 0 ∨ b%2 ≠ 1))) := by
  by_cases h : k%2=0
  · exact ⟨k/2, k/2, by omega, Or.inl rfl⟩
  by_cases h1 : k%4=1
  · exact ⟨(k-1)/2+1, (k-1)/2, by omega, Or.inr ⟨Or.inl rfl, by omega⟩⟩
  · exact ⟨(k-3)/2+3, (k-3)/2, by omega, Or.inr ⟨Or.inr rfl, by omega⟩⟩

#print axioms inward_two
#print axioms length_three
#print axioms decorated
#print axioms direct_leaf
#print axioms power_two_odd
#print axioms switch_counts
#print axioms residue_switch
#print axioms return_slack
#print axioms sink_slack
#print axioms profile_parities
#print axioms sign_slots
#print axioms one_fixed_sign
#print axioms two_fixed_signs
#print axioms zero_branch
#print axioms extreme_branch
end FullDirectSigned102
