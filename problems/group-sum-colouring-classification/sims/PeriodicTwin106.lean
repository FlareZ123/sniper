import Std

namespace PeriodicTwin106

/-- Finite undirected graph paths, with the last edge appended. -/
inductive Reach {V : Type} (E : V → V → Prop) : V → V → Prop where
  | refl (v : V) : Reach E v v
  | step {u v w : V} : Reach E u v → E v w → Reach E u w

/-- Projection preserves reachability for the literal pullback graph. -/
theorem reach_project {V W : Type} (f : V → W) (E : W → W → Prop)
    {x y : V} (h : Reach (fun a b => E (f a) (f b)) x y) :
    Reach E (f x) (f y) := by
  induction h with
  | refl => exact Reach.refl (f x)
  | step _ he ih => exact Reach.step ih he

/-- A quotient path lifts to some endpoint in its required fiber. -/
theorem reach_lift {V W : Type} (f : V → W) (E : W → W → Prop)
    (surj : Function.Surjective f) (x : V) {u v : W}
    (h : Reach E u v) (hx : f x = u) :
    ∃ y : V, f y = v ∧ Reach (fun a b => E (f a) (f b)) x y := by
  induction h with
  | refl => exact ⟨x, hx, Reach.refl x⟩
  | @step v w path he ih =>
      obtain ⟨y, hy, hxy⟩ := ih
      obtain ⟨z, hz⟩ := surj w
      refine ⟨z, hz, Reach.step hxy ?_⟩
      rw [hy, hz]
      exact he

/-- Nonisolated false-twin contraction preserves each component exactly.
    Symmetry is used only to join different representatives of one fiber. -/
theorem reach_quotient_iff {V W : Type} (f : V → W) (E : W → W → Prop)
    (surj : Function.Surjective f)
    (symm : ∀ a b, E a b → E b a)
    (nonisolated : ∀ a, ∃ b, E a b) (x y : V) :
    Reach (fun a b => E (f a) (f b)) x y ↔ Reach E (f x) (f y) := by
  constructor
  · exact reach_project f E
  · intro h
    obtain ⟨y', hy', hxy'⟩ := reach_lift f E surj x h rfl
    obtain ⟨b, hb⟩ := nonisolated (f y)
    obtain ⟨z, hz⟩ := surj b
    have h1 : E (f y') (f z) := by simpa [hy', hz] using hb
    have h2 : E (f z) (f y) := by simpa [hz] using symm _ _ hb
    exact Reach.step (Reach.step hxy' h1) h2

/-- Edge-sign exponents after merging a bundle: parity is preserved. -/
theorem edge_sign_parity (l a b : Nat) :
    (l*a*b)%2 = (((l*a)%2)*b)%2 := by
  rw [Nat.mul_mod (l*a) b 2, Nat.mul_mod ((l*a)%2) b 2]
  simp

/-- A merged bundle has the same weighted residue modulo the constraint. -/
theorem merged_residue (l w j : Nat) :
    (l*w)%j = (l*(w%j))%j := by
  rw [Nat.mul_mod l w j, Nat.mul_mod l (w%j) j]
  simp

/-- An orbit of prime-power size smaller than the full cyclic action
    has size dividing the order of the proper quotient. -/
theorem short_orbit_dvd (p a b : Nat) (hab : b < a) :
    p^b ∣ p^(a-1) := Nat.pow_dvd_pow p (by omega)

/-- Each full orbit contributes zero at the prescribed precision. -/
theorem full_orbit_zero (m w : Int) : (m*w)%m = 0 := by
  simp

/-- An abstract orbit sum: deleting terms of full size preserves every
    coefficient modulo the group order. -/
def orbitSum (xs : List (Int × Int)) : Int := (xs.map (fun x => x.1*x.2)).sum

def shortOrbits (m : Int) (xs : List (Int × Int)) : List (Int × Int) :=
  xs.filter (fun x => x.1 != m)

theorem discard_full_orbits (m : Int) (xs : List (Int × Int)) :
    orbitSum xs % m = orbitSum (shortOrbits m xs) % m := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      simp only [orbitSum, shortOrbits, List.map_cons, List.sum_cons, List.filter_cons] at *
      by_cases h : x.1 = m
      · simp [h, Int.add_emod, ih]
      · simp [h, Int.add_emod, ih]

/-- Positive residue, with zero kept distinct from a positive multiple. -/
def posRem (n M : Nat) : Nat := if n=0 then 0 else 1+(n-1)%M

theorem posRem_period (n M : Nat) (h : 0<n) :
    posRem (n+M) M = posRem n M := by
  have h' : n+M ≠ 0 := by omega
  have h'' : n ≠ 0 := by omega
  simp only [posRem, if_neg h', if_neg h'']
  have he : n+M-1 = (n-1)+M := by omega
  rw [he, Nat.add_mod]
  simp

/-- Compression normal form, encoded by low remainder, transient digits
    (as a natural number), and the positive residue of the cyclic tail. -/
def normalForm (s q B M : Nat) : Nat × Nat × Nat :=
  (s%q, (s/q)%B, posRem ((s/q)/B) M)

theorem normalForm_period (s q B M : Nat) (hq : 0<q) (hB : 0<B)
    (hs : 0 < (s/q)/B) :
    normalForm (s+q*B*M) q B M = normalForm s q B M := by
  have h0 : s+q*B*M = s+q*(B*M) := by simp [Nat.mul_assoc]
  have h1 : (s+q*B*M)/q = s/q+B*M := by
    rw [h0, Nat.add_mul_div_left s (B*M) hq]
  have h2 : ((s+q*B*M)/q)/B = (s/q)/B+M := by
    rw [h1, Nat.add_mul_div_left (s/q) M hB]
  have h3 : (s+q*B*M)%q = s%q := by
    rw [h0, Nat.add_mul_mod_self_left]
  have h4 : ((s+q*B*M)/q)%B = (s/q)%B := by
    rw [h1, Nat.add_mul_mod_self_left]
  unfold normalForm
  rw [h3, h4, h2, posRem_period _ _ hs]

/-- A cyclic carry preserves the integer represented modulo the cycle
    modulus; this is the wraparound step. -/
theorem cyclic_wrap (x p r M : Nat) (h : p^r % M = 1 % M) :
    (x+p^r)%M = (x+1)%M := by
  rw [Nat.add_mod x (p^r) M, Nat.add_mod x 1 M, h]

/-- Merging p^a vertices into p^(a-1) vertices reduces the size. -/
theorem carry_size_decreases (p q n : Nat) (hp : 1<p) (hq : 0<q)
    (hn : p*q ≤ n) : n-p*q+q < n := by
  have h : q < p*q := by
    have := Nat.mul_lt_mul_of_pos_right hp hq
    simpa using this
  omega

#print axioms reach_quotient_iff
#print axioms edge_sign_parity
#print axioms merged_residue
#print axioms short_orbit_dvd
#print axioms full_orbit_zero
#print axioms discard_full_orbits
#print axioms posRem_period
#print axioms normalForm_period
#print axioms cyclic_wrap
#print axioms carry_size_decreases
end PeriodicTwin106
