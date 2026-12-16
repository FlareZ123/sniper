import Std

/-! Multiplicative core of the independent parameter-ideal proof.
The ambient commutative monoid laws and colon/double-annihilator
properties are explicit hypotheses, not new axioms. The passage from
regular local rings to those hypotheses and the polarization identity
are supplied in the accompanying manuscript. -/
namespace Agent39

variable {R : Type}

-- If QF is an ideal, membership is stable under multiplication.
-- The double annihilator is used in the form JF = QF : C^[q].
theorem parameterBlock
    (mul : R → R → R) (pow : R → Nat → R)
    (comm : ∀ a b, mul a b = mul b a)
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (powSucc : ∀ a n, pow a (n+1) = mul (pow a n) a)
    (Q QF J JF C : R → Prop) (G h : R) (n : Nat)
    (hJ : J h)
    (colon : ∀ c, C c → ∀ x, J x → Q (mul c x))
    (block : ∀ x, Q x → QF (mul G x))
    (absorb : ∀ x y, QF x → QF (mul y x))
    (doubleAnn : ∀ x, (∀ c, C c → QF (mul (pow c (n+1)) x)) → JF x) :
    JF (mul G h) := by
  apply doubleAnn
  intro c hc
  have hq : Q (mul c h) := colon c hc h hJ
  have hqf : QF (mul G (mul c h)) := block _ hq
  have hb : QF (mul (pow c n) (mul G (mul c h))) := absorb _ _ hqf
  rw [powSucc, assoc, ← assoc c G h, comm c G, assoc] 
  exact hb

-- A finite filtration on a module with N quotients killed by I
-- implies each ordered product of N elements of I kills the module.
def actList (act : R → M → M) : List R → M → M
  | [], x => x
  | a :: as, x => actList act as (act a x)

theorem filtrationProducts {M : Type}
    (act : R → M → M) (I : R → Prop) (F : Nat → M → Prop)
    (step : ∀ n a x, I a → F (n+1) x → F n (act a x))
    (xs : List R) (x : M) (hx : F xs.length x)
    (hi : ∀ a ∈ xs, I a) : F 0 (actList act xs x) := by
  induction xs generalizing x with
  | nil => exact hx
  | cons a as ih =>
    apply ih (act a x)
    · exact step as.length a x (hi a (by simp)) hx
    · intro b hb
      exact hi b (by simp [hb])

-- All nonzero subquotients may be compressed into N filtration steps.
theorem filtrationAnnihilation {M : Type}
    (act : R → M → M) (I : R → Prop) (F : Nat → M → Prop) (zero : M)
    (step : ∀ n a x, I a → F (n+1) x → F n (act a x))
    (bottom : ∀ x, F 0 x → x = zero)
    (xs : List R) (x : M) (hx : F xs.length x)
    (hi : ∀ a ∈ xs, I a) : actList act xs x = zero :=
  bottom _ (filtrationProducts act I F step xs x hx hi)

-- Multiplicative exponent packing for a product of q repeated factors.
-- This is the numerical deficit test in the parameter proof.
theorem deficitEnough (q d b : Nat) (hd : d < q) (hb : d < b) :
    d < min q b := by omega

#print axioms parameterBlock
#print axioms filtrationProducts
#print axioms filtrationAnnihilation
#print axioms deficitEnough
end Agent39
