import Std

/-! A purely coefficient-level form of the socle test for the wedge
Jacobian. One distinguished parameter suffices; `W` indexes the remaining
monomials and `wt` is their total degree. No field or finiteness of `V,W`
is needed, only a common bound on truncations. -/
namespace WedgeSocleAgent20

universe u v w
variable {V : Type u} {W : Type v} {K : Type w} [Zero K]

abbrev Coeffs (V : Type u) (W : Type v) (K : Type w) := V → W → Nat → K

def zeroCoeffs : Coeffs V W K := fun _ _ _ => 0

def bounded (a : V → Nat) (wt : W → Nat) (x : Coeffs V W K) : Prop :=
  ∀ v w n, a v ≤ n + wt w → x v w n = 0

def topOnly (a : V → Nat) (wt : W → Nat) (x : Coeffs V W K) : Prop :=
  ∀ v w n, n + 1 + wt w < a v → x v w n = 0

def shift (a : V → Nat) (wt : W → Nat) (x : Coeffs V W K) : Coeffs V W K :=
  fun v w n => match n with
    | 0 => 0
    | m + 1 => if m + 1 + wt w < a v then x v w m else 0

def iter {X : Type _} (f : X → X) : Nat → X → X
  | 0, x => x
  | k+1, x => f (iter f k x)

theorem shift_bounded (a : V → Nat) (wt : W → Nat) (x : Coeffs V W K) :
    bounded a wt (shift a wt x) := by
  intro v w n hn
  cases n with
  | zero => rfl
  | succ m => simp [shift, Nat.not_lt_of_ge hn]

theorem shift_zero_iff_topOnly (a : V → Nat) (wt : W → Nat) (x : Coeffs V W K) :
    shift a wt x = zeroCoeffs ↔ topOnly a wt x := by
  constructor
  · intro h v w n hn
    have he := congrFun (congrFun (congrFun h v) w) (n+1)
    simpa [shift, hn, zeroCoeffs] using he
  · intro h
    funext v w n
    cases n with
    | zero => rfl
    | succ n =>
      by_cases hn : n + 1 + wt w < a v
      · simp [shift, hn, h v w n hn, zeroCoeffs]
      · simp [shift, hn, zeroCoeffs]

theorem iter_bounded (a : V → Nat) (wt : W → Nat) (x : Coeffs V W K)
    (hx : bounded a wt x) (k : Nat) : bounded a wt (iter (shift a wt) k x) := by
  cases k with
  | zero => exact hx
  | succ k => exact shift_bounded a wt _

theorem iter_low (a : V → Nat) (wt : W → Nat) (x : Coeffs V W K)
    (v : V) (w : W) (k n : Nat) (hn : n < k) :
    iter (shift a wt) k x v w n = 0 := by
  induction k generalizing n with
  | zero => omega
  | succ k ih =>
    cases n with
    | zero => rfl
    | succ n =>
      have hn' : n < k := by omega
      simp only [iter, shift]
      split
      · exact ih n hn'
      · rfl

theorem shift_nilpotent (a : V → Nat) (wt : W → Nat) (H : Nat)
    (ha : ∀ v, a v ≤ H) (x : Coeffs V W K) (hx : bounded a wt x) :
    iter (shift a wt) H x = zeroCoeffs := by
  funext v w n
  by_cases hn : n < H
  · exact iter_low a wt x v w H n hn
  · have hb : a v ≤ n + wt w := by have := ha v; omega
    exact iter_bounded a wt x hx H v w n hb

theorem iter_invariant {X : Type _} (f : X → X) (P : X → Prop)
    (stable : ∀ x, P x → P (f x)) (x : X) (hx : P x) (k : Nat) :
    P (iter f k x) := by
  induction k with
  | zero => exact hx
  | succ k ih => exact stable _ ih

theorem back_from_zero {X : Type _} (f : X → X) (z : X) (P : X → Prop)
    (stable : ∀ x, P x → P (f x))
    (trivial : ∀ x, P x → f x = z → x = z)
    (x : X) (hx : P x) (k : Nat) (h : iter f k x = z) : x = z := by
  induction k with
  | zero => exact h
  | succ k ih =>
    exact ih (trivial _ (iter_invariant f P stable x hx k) h)

/-- The nonzero kernel of a truncated module homomorphism contains a
nonzero vector supported entirely in the highest allowed degrees.  Here
`P` is any shift-stable kernel predicate on bounded coefficient families.
The theorem is independent of the number of variables and the field. -/
theorem socle_test (a : V → Nat) (wt : W → Nat) (H : Nat)
    (ha : ∀ v, a v ≤ H) (P : Coeffs V W K → Prop)
    (hb : ∀ x, P x → bounded a wt x)
    (stable : ∀ x, P x → P (shift a wt x)) :
    (∀ x, P x → x = zeroCoeffs) ↔
    (∀ x, P x → topOnly a wt x → x = zeroCoeffs) := by
  constructor
  · intro h x hx _
    exact h x hx
  · intro h x hx
    exact back_from_zero (shift a wt) zeroCoeffs P stable
      (fun y hy hs => h y hy ((shift_zero_iff_topOnly a wt y).mp hs)) x hx H
      (shift_nilpotent a wt H ha x (hb x hx))

/-- Contrapositive witness form: this is what is used to classify singular
points by only the top-degree part of their low-variable tangent kernel. -/
theorem nonzero_top_witness (a : V → Nat) (wt : W → Nat) (H : Nat)
    (ha : ∀ v, a v ≤ H) (P : Coeffs V W K → Prop)
    (hb : ∀ x, P x → bounded a wt x)
    (stable : ∀ x, P x → P (shift a wt x))
    (x : Coeffs V W K) (hx : P x) (hn : x ≠ zeroCoeffs) :
    ∃ y, P y ∧ topOnly a wt y ∧ y ≠ zeroCoeffs := by
  classical
  apply Classical.byContradiction
  intro h
  have ht : ∀ y, P y → topOnly a wt y → y = zeroCoeffs := by
    intro y hy htop
    apply Classical.byContradiction
    intro hneq
    exact h ⟨y, hy, htop, hneq⟩
  exact hn ((socle_test a wt H ha P hb stable).mpr ht x hx)

#print axioms socle_test
#print axioms nonzero_top_witness
end WedgeSocleAgent20
