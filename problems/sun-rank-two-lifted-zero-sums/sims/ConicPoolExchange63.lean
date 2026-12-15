import Std

/-! Abstract field-coefficient core of cubic/quadratic pool exchange.
The operations need only the explicit zero/cancellation hypotheses used here.
This formalizes coefficient isolation and the downward induction conditional
on the polynomial product and Euler coefficient identities established in
the prose. The geometry and group-algebra bridge are external. -/
namespace ConicPoolExchange63

variable {K : Type} [Zero K] [Add K] [Mul K]
variable (zeroAdd : ∀ a : K, 0 + a = a)
variable (addZero : ∀ a : K, a + 0 = a)
variable (mulZero : ∀ a : K, a * 0 = 0)
variable (cancel : ∀ a b : K, a ≠ 0 → a * b = 0 → b = 0)

def sumK : List K → K
  | [] => 0
  | a :: xs => a + sumK xs

include zeroAdd in
private theorem sumK_map_zero {J : Type} (xs : List J) (f : J → K)
    (hf : ∀ j, f j = 0) : sumK (xs.map f) = 0 := by
  induction xs with
  | nil => rfl
  | cons j xs ih => simp only [List.map_cons, sumK, hf j, ih, zeroAdd]

include zeroAdd addZero mulZero cancel in
private theorem two_term_zero (A B u v : K)
    (hA : A ≠ 0) (hB : B ≠ 0)
    (hs : B*u + A*v = 0) (huv : u = 0 ∨ v = 0) : u = 0 ∧ v = 0 := by
  rcases huv with hu | hv
  · have hAv : A*v = 0 := by simpa only [hu, mulZero, zeroAdd] using hs
    exact ⟨hu, cancel A v hA hAv⟩
  · have hBu : B*u = 0 := by simpa only [hv, mulZero, addZero] using hs
    exact ⟨cancel B u hB hBu, hv⟩

include zeroAdd addZero mulZero cancel in
theorem isolate_one_mod_three (A B u v c0 c1 c2 : K)
    (hA : A ≠ 0) (hB : B ≠ 0)
    (hs : B*u + A*v = 0)
    (hc : c0 ≠ 0 ∨ c1 ≠ 0 ∨ c2 ≠ 0)
    (e0 : c0*u = 0) (e1 : c1*v = 0) (e2 : c2*v = 0) :
    u = 0 ∧ v = 0 := by
  apply two_term_zero zeroAdd addZero mulZero cancel A B u v hA hB hs
  rcases hc with h0 | h1 | h2
  · exact Or.inl (cancel c0 u h0 e0)
  · exact Or.inr (cancel c1 v h1 e1)
  · exact Or.inr (cancel c2 v h2 e2)

include zeroAdd addZero mulZero cancel in
theorem isolate_two_mod_three (A B u v c0 c1 c2 : K)
    (hA : A ≠ 0) (hB : B ≠ 0)
    (hs : B*u + A*v = 0)
    (hc : c0 ≠ 0 ∨ c1 ≠ 0 ∨ c2 ≠ 0)
    (e0 : c0*u = 0) (e1 : c1*u = 0) (e2 : c2*v = 0) :
    u = 0 ∧ v = 0 := by
  apply two_term_zero zeroAdd addZero mulZero cancel A B u v hA hB hs
  rcases hc with h0 | h1 | h2
  · exact Or.inl (cancel c0 u h0 e0)
  · exact Or.inl (cancel c1 u h1 e1)
  · exact Or.inr (cancel c2 v h2 e2)

include zeroAdd mulZero cancel in
theorem descent (p M : Nat) (P : Nat → K) (Q : Fin M → Nat → K)
    (A B : Fin M → K) (scalar : Nat → K)
    (hMp : M < p) (hA : ∀ j, A j ≠ 0)
    (charNonzero : ∀ n, 0 < n → n < p → scalar n ≠ 0)
    (euler : ∀ k, k < M → scalar (M-k) * P k =
      sumK ((List.finRange M).map (fun j => B j * Q j k)))
    (prodCoeff : ∀ j k, P (k+1) = B j * Q j (k+1) + A j * Q j k)
    (k : Nat) (hk : k < M) (hq : ∀ j, Q j k = 0) : P 0 = 0 := by
  induction k with
  | zero =>
    have hz : sumK ((List.finRange M).map (fun j => B j * Q j 0)) = 0 :=
      sumK_map_zero zeroAdd _ _ (fun j => by rw [hq j, mulZero])
    have e := euler 0 hk
    rw [hz] at e
    exact cancel _ _ (charNonzero _ (by omega) (by omega)) e
  | succ k ih =>
    have hz : sumK ((List.finRange M).map (fun j => B j * Q j (k+1))) = 0 :=
      sumK_map_zero zeroAdd _ _ (fun j => by rw [hq j, mulZero])
    have e := euler (k+1) hk
    rw [hz] at e
    have hp : P (k+1) = 0 := cancel _ _ (charNonzero _ (by omega) (by omega)) e
    have hprev : ∀ j, Q j k = 0 := by
      intro j
      have hc := prodCoeff j k
      rw [hp, hq j, mulZero, zeroAdd] at hc
      exact cancel _ _ (hA j) hc.symm
    exact ih (by omega) hprev

theorem linear_index_one (h k i : Nat) (hi : i ≤ 1) (he : 3*k+i = 3*h) :
    k=h ∧ i=0 := by omega
theorem linear_index_two (h k i : Nat) (hi : i ≤ 1) (he : 3*k+i = 3*h+1) :
    k=h ∧ i=1 := by omega
theorem quartic_index_one (h k i : Nat) (hi : i ≤ 4) (he : 3*k+i = 3*h) :
    (k=h ∧ i=0) ∨ (k+1=h ∧ i=3) := by omega
theorem quartic_index_two (h k i : Nat) (hi : i ≤ 4) (he : 3*k+i = 3*h+1) :
    (k=h ∧ i=1) ∨ (k+1=h ∧ i=4) := by omega

end ConicPoolExchange63

#print axioms ConicPoolExchange63.isolate_one_mod_three
#print axioms ConicPoolExchange63.isolate_two_mod_three
#print axioms ConicPoolExchange63.descent
#print axioms ConicPoolExchange63.linear_index_one
#print axioms ConicPoolExchange63.linear_index_two
#print axioms ConicPoolExchange63.quartic_index_one
#print axioms ConicPoolExchange63.quartic_index_two
