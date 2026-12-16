import Std

namespace PosetProductWitness14
set_option exponentiation.threshold 2000

variable {I V E : Type}

abbrev Elem (I V E : Type) := Sum (I → V) E

def ple (le : V → V → Prop) (F : E → I → V → Prop) : Elem I V E → Elem I V E → Prop
  | .inl a, .inl b => ∀ i, le (a i) (b i)
  | .inr e, .inl b => ∀ i, F e i (b i)
  | .inl _, .inr _ => False
  | .inr e, .inr f => e = f

def rowPred (le : V → V → Prop) (F : E → I → V → Prop) : Elem I V E → I → V → Prop
  | .inl a => fun i v => le (a i) v
  | .inr e => F e

theorem ordinary_iff (le : V → V → Prop) (F : E → I → V → Prop)
    (a : Elem I V E) (z : I → V) :
    ple le F a (.inl z) ↔ ∀ i, rowPred le F a i (z i) := by
  cases a <;> rfl

theorem belowExtra (le : V → V → Prop) (F : E → I → V → Prop)
    (a : Elem I V E) (e : E) (h : ple le F a (.inr e)) : a = .inr e := by
  cases a with
  | inl a => exact False.elim h
  | inr f => exact congrArg Sum.inr h

theorem ple_refl (le : V → V → Prop) (F : E → I → V → Prop)
    (hrefl : ∀ v, le v v) (a : Elem I V E) : ple le F a a := by
  cases a with
  | inl a => exact fun i => hrefl (a i)
  | inr e => rfl

theorem ple_trans (le : V → V → Prop) (F : E → I → V → Prop)
    (htrans : ∀ {u v w}, le u v → le v w → le u w)
    (hup : ∀ e i {v w}, F e i v → le v w → F e i w)
    (a b c : Elem I V E) (hab : ple le F a b) (hbc : ple le F b c) : ple le F a c := by
  cases c with
  | inr e =>
    have he := belowExtra le F b e hbc
    subst b
    exact hab
  | inl c =>
    cases b with
    | inr e =>
      have he := belowExtra le F a e hab
      subst a
      exact hbc
    | inl b =>
      cases a with
      | inl a => exact fun i => htrans (hab i) (hbc i)
      | inr e => exact fun i => hup e i (hab i) (hbc i)

theorem ple_antisymm (le : V → V → Prop) (F : E → I → V → Prop)
    (hanti : ∀ {v w}, le v w → le w v → v = w)
    (a b : Elem I V E) (hab : ple le F a b) (hba : ple le F b a) : a = b := by
  cases b with
  | inr e => exact belowExtra le F a e hab
  | inl b =>
    cases a with
    | inr e => exact False.elim hba
    | inl a => exact congrArg Sum.inl (funext fun i => hanti (hab i) (hba i))

theorem greatest (le : V → V → Prop) (F : E → I → V → Prop)
    (top : V) (hle : ∀ v, le v top) (hF : ∀ e i, F e i top)
    (a : Elem I V E) : ple le F a (.inl (fun _ => top)) := by
  cases a with
  | inl a => exact fun i => hle (a i)
  | inr e => exact hF e

def minUB (le : V → V → Prop) (F : E → I → V → Prop)
    (a b z : Elem I V E) : Prop :=
  ple le F a z ∧ ple le F b z ∧
  ∀ w : Elem I V E, ple le F w z → ple le F a w → ple le F b w → w = z

-- A single-coordinate ordinary replacement gives equality by minimality.
theorem replaceBlock [DecidableEq I] (le : V → V → Prop) (F : E → I → V → Prop)
    (hrefl : ∀ v, le v v) (a b : Elem I V E) (z : I → V) (j : I) (D : V)
    (hm : minUB le F a b (.inl z)) (hd : le D (z j))
    (ha : rowPred le F a j D) (hb : rowPred le F b j D) : z j = D := by
  let w : I → V := fun i => if i = j then D else z i
  have hw : ple le F (.inl w) (.inl z) := by
    intro i
    by_cases h : i = j
    · subst i
      simpa [w] using hd
    · simpa [w,h] using hrefl (z i)
  have haw : ple le F a (.inl w) := by
    apply (ordinary_iff le F a w).mpr
    intro i
    by_cases h : i = j
    · subst i
      simpa [w] using ha
    · simpa [w,h] using (ordinary_iff le F a z).mp hm.1 i
  have hbw : ple le F b (.inl w) := by
    apply (ordinary_iff le F b w).mpr
    intro i
    by_cases h : i = j
    · subst i
      simpa [w] using hb
    · simpa [w,h] using (ordinary_iff le F b z).mp hm.2.1 i
  have heq : w = z := Sum.inl.inj (hm.2.2 (.inl w) hw haw hbw)
  simpa [w] using (congrFun heq j).symm

-- The central principal-witness gate covers arbitrary local posets.
theorem principalWitness [DecidableEq I] (le : V → V → Prop) (F : E → I → V → Prop)
    (hrefl : ∀ v, le v v) (a b y : Elem I V E) (x : E) (j : I) (D : V)
    (hne : a ≠ b) (hprincipal : ∀ v, F x j v ↔ le D v)
    (ha : rowPred le F a j D) (hb : ¬ rowPred le F b j D) :
    ¬ ∃ z, minUB le F a (.inr x) z ∧ minUB le F b y z := by
  rintro ⟨z, hax, hby⟩
  cases z with
  | inr e =>
    exact hne ((belowExtra le F a e hax.1).trans (belowExtra le F b e hby.1).symm)
  | inl z =>
    have hd : le D (z j) := (hprincipal (z j)).mp (hax.2.1 j)
    have hx : rowPred le F (.inr x) j D := (hprincipal D).mpr (hrefl D)
    have he := replaceBlock le F hrefl a (.inr x) z j D hax hd ha hx
    have hbz := (ordinary_iff le F b z).mp hby.1 j
    exact hb (he ▸ hbz)

-- If an extra predicate contains an ordinary row's block, it cannot
-- participate against another ordinary row not below that block.
theorem ordinaryWitness [DecidableEq I] (le : V → V → Prop) (F : E → I → V → Prop)
    (hrefl : ∀ v, le v v) (a b : I → V) (x : E) (y : Elem I V E) (j : I)
    (hallowed : F x j (a j)) (hnot : ¬ le (b j) (a j)) :
    ¬ ∃ z, minUB le F (.inl a) (.inr x) z ∧ minUB le F (.inl b) y z := by
  rintro ⟨z, hax, hby⟩
  cases z with
  | inr e => exact False.elim hax.1
  | inl z =>
    have he := replaceBlock le F hrefl (.inl a) (.inr x) z j (a j) hax
      (hax.1 j) (hrefl (a j)) hallowed
    exact hnot (he ▸ hby.1 j)

#print axioms ple_refl
#print axioms ple_trans
#print axioms ple_antisymm
#print axioms greatest
#print axioms replaceBlock
#print axioms principalWitness
#print axioms ordinaryWitness

-- Exact arithmetic certificate of the explicit 722-decimal-digit order.
def binom (n k : Nat) : Nat :=
  if k > n then 0 else ((List.range k).foldl (fun v i => v * (n-i)) 1) /
    ((List.range k).foldl (fun v i => v * (i+1)) 1)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem goodFraction : 100 * binom 280 33 * 13^33 < binom 98 33 * 49^33 := by decide

-- p_o = 36/343 + 13/49*(342/343), denominator 16807.
theorem ordinaryFraction : 100 * (36*49 + 13*342) < 37 * 16807 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witnessFraction : 100 * 2362^61 < 37 * 2401^61 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem smallOrdinary : 1000 * 344^280 < 7^854 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem orderDigits : 10^721 ≤ 344^280 + (99 * 7^854)/100 ∧
    344^280 + (99 * 7^854)/100 < 10^722 := by decide

-- Fractional upper bounds p≤37/100 on H pool and floor(99H/100) extras.
theorem ratioGate (N H t R : Nat) (hs : 1000*N ≤ H) (hbig : 600 ≤ H)
    (ht : 99*H ≤ 100*t+99) (hr : 100*R ≤ 100*N+37*H) : 8*R ≤ 3*(N+t) := by omega

#print axioms goodFraction
#print axioms ordinaryFraction
#print axioms witnessFraction
#print axioms smallOrdinary
#print axioms orderDigits
#print axioms ratioGate
end PosetProductWitness14
