import Std
namespace GeneratorRainbow
inductive Q8 where
  | one | negOne | i | negI | j | negJ | k | negK
  deriving DecidableEq, Repr
open Q8
def mulQ : Q8 -> Q8 -> Q8
  | one, b => b
  | negOne, one => negOne
  | negOne, negOne => one
  | negOne, i => negI
  | negOne, negI => i
  | negOne, j => negJ
  | negOne, negJ => j
  | negOne, k => negK
  | negOne, negK => k
  | i, one => i
  | i, negOne => negI
  | i, i => negOne
  | i, negI => one
  | i, j => k
  | i, negJ => negK
  | i, k => negJ
  | i, negK => j
  | negI, one => negI
  | negI, negOne => i
  | negI, i => one
  | negI, negI => negOne
  | negI, j => negK
  | negI, negJ => k
  | negI, k => j
  | negI, negK => negJ
  | j, one => j
  | j, negOne => negJ
  | j, i => negK
  | j, negI => k
  | j, j => negOne
  | j, negJ => one
  | j, k => i
  | j, negK => negI
  | negJ, one => negJ
  | negJ, negOne => j
  | negJ, i => k
  | negJ, negI => negK
  | negJ, j => one
  | negJ, negJ => negOne
  | negJ, k => negI
  | negJ, negK => i
  | k, one => k
  | k, negOne => negK
  | k, i => j
  | k, negI => negJ
  | k, j => negI
  | k, negJ => i
  | k, k => negOne
  | k, negK => one
  | negK, one => negK
  | negK, negOne => k
  | negK, i => negJ
  | negK, negI => j
  | negK, j => i
  | negK, negJ => negI
  | negK, k => one
  | negK, negK => negOne
def invQ : Q8 -> Q8
  | one => one | negOne => negOne
  | i => negI | negI => i
  | j => negJ | negJ => j
  | k => negK | negK => k
theorem mulQ_assoc (a b c : Q8) : mulQ (mulQ a b) c = mulQ a (mulQ b c) := by
  cases a <;> cases b <;> cases c <;> decide
theorem mulQ_one (a : Q8) : mulQ a one = a := by cases a <;> decide
theorem mulQ_inv (a : Q8) : mulQ a (invQ a) = one := by cases a <;> decide
theorem mulQ_inv_left (a : Q8) : mulQ (invQ a) a = one := by cases a <;> decide
theorem quaternion_obstruction (a b : Q8) :
    a ≠ negOne → b ≠ negOne → mulQ a b = negOne → a = b := by
  cases a <;> cases b <;> decide
abbrev V (ι : Type) := ι -> Bool
def zeroV {ι : Type} : V ι := fun _ => false
def mul {ι : Type} (a b : Q8 × V ι) : Q8 × V ι :=
  (mulQ a.1 b.1, fun p => xor (a.2 p) (b.2 p))
def forbidden {ι : Type} : Q8 × V ι := (negOne, zeroV)
def generator {ι : Type} (a : Q8 × V ι) : Prop :=
  a.1 ≠ negOne ∧ (a.1 ≠ one ∨ a.2 ≠ zeroV)
theorem forbidden_not_generator {ι : Type} : ¬ generator (forbidden : Q8 × V ι) := by
  intro h; exact h.1 rfl
theorem generators_to_forbidden_equal {ι : Type} (a b : Q8 × V ι)
    (ha : generator a) (hb : generator b) (h : mul a b = forbidden) : a = b := by
  have hq : mulQ a.1 b.1 = negOne := congrArg Prod.fst h
  have hv : a.2 = b.2 := by
    funext p
    have hp : xor (a.2 p) (b.2 p) = false := congrArg (fun z : Q8 × V ι => z.2 p) h
    cases h1 : a.2 p <;> cases h2 : b.2 p <;> simp_all
  exact Prod.ext (quaternion_obstruction a.1 b.1 ha.1 hb.1 hq) hv
theorem generator_inverse_closed {ι : Type} (a : Q8 × V ι) (h : generator a) :
    generator (invQ a.1, a.2) := by
  rcases a with ⟨q,v⟩
  cases q <;> simp_all [generator, invQ]
theorem strict_numeric_bound (k : Nat) (hk : k ≥ 1) : 2*k-1 < 2^k := by
  induction k with
  | zero => omega
  | succ k ih =>
    cases k with
    | zero => decide
    | succ k =>
      have hi := ih (by omega)
      have hpow : 2^(k+1) ≥ 2 := by
        rw [Nat.pow_succ]
        have hp : 0 < 2^k := Nat.pow_pos (by decide : 0 < 2)
        omega
      rw [Nat.pow_succ]
      omega
#print axioms generators_to_forbidden_equal
#print axioms mulQ_assoc
#print axioms generator_inverse_closed
#print axioms strict_numeric_bound
end GeneratorRainbow
