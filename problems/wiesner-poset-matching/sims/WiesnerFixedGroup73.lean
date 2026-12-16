import Std

namespace WiesnerFixedGroup73

/- The exact source relation: a and x have a common minimal upper bound
   with b and y. Endpoint exclusions are not needed for an upper bound. -/
variable {I V E : Type}
abbrev P (I V E : Type) := Sum (I → V) E

def ple (le : V → V → Prop) (F : E → I → V → Prop) : P I V E → P I V E → Prop
  | .inl a, .inl b => ∀ j, le (a j) (b j)
  | .inr a, .inl b => ∀ j, F a j (b j)
  | .inl _, .inr _ => False
  | .inr a, .inr b => a = b

def pred (le : V → V → Prop) (F : E → I → V → Prop) : P I V E → I → V → Prop
  | .inl a => fun j v => le (a j) v
  | .inr e => F e

theorem ordinary_iff (le : V → V → Prop) (F : E → I → V → Prop)
    (a : P I V E) (z : I → V) : ple le F a (.inl z) ↔ ∀ j, pred le F a j (z j) := by
  cases a <;> rfl

theorem below_extra (le : V → V → Prop) (F : E → I → V → Prop)
    (a : P I V E) (e : E) (h : ple le F a (.inr e)) : a = .inr e := by
  cases a with
  | inl a => exact False.elim h
  | inr f => exact congrArg Sum.inr h

theorem poset_laws (le : V → V → Prop) (F : E → I → V → Prop)
    (hr : ∀ a, le a a)
    (ht : ∀ a b c, le a b → le b c → le a c)
    (ha : ∀ a b, le a b → le b a → a = b)
    (hup : ∀ e j a b, F e j a → le a b → F e j b) :
    (∀ a, ple le F a a) ∧
    (∀ a b c, ple le F a b → ple le F b c → ple le F a c) ∧
    (∀ a b, ple le F a b → ple le F b a → a = b) := by
  refine ⟨?_, ?_, ?_⟩
  · intro a; cases a with
    | inl a => exact fun j => hr (a j)
    | inr e => rfl
  · intro a b c hab hbc
    cases c with
    | inr e =>
      have he := below_extra le F b e hbc
      subst b
      exact hab
    | inl c =>
      cases b with
      | inr e =>
        have he := below_extra le F a e hab
        subst a
        exact hbc
      | inl b =>
        cases a with
        | inl a => exact fun j => ht _ _ _ (hab j) (hbc j)
        | inr e => exact fun j => hup _ _ _ _ (hab j) (hbc j)
  · intro a b hab hba
    cases b with
    | inr e => exact below_extra le F a e hab
    | inl b =>
      cases a with
      | inr e => exact False.elim hba
      | inl a => exact congrArg Sum.inl (funext fun j => ha _ _ (hab j) (hba j))

theorem greatest (le : V → V → Prop) (F : E → I → V → Prop)
    (top : V) (ht : ∀ v, le v top) (hf : ∀ e j, F e j top) :
    ∀ a, ple le F a (.inl (fun _ => top)) := by
  intro a; cases a with
  | inl a => exact fun j => ht (a j)
  | inr e => exact fun j => hf e j

def minUB (le : V → V → Prop) (F : E → I → V → Prop)
    (a x z : P I V E) : Prop :=
  ple le F a z ∧ ple le F x z ∧
  ∀ w, ple le F w z → ple le F a w → ple le F x w → w = z

def compatible (le : V → V → Prop) (F : E → I → V → Prop)
    (a b x y : P I V E) : Prop :=
  ∃ z, minUB le F a x z ∧ minUB le F b y z

theorem replace [DecidableEq I] (le : V → V → Prop) (F : E → I → V → Prop)
    (hr : ∀ v, le v v) (a x : P I V E) (z : I → V) (j : I) (D : V)
    (hm : minUB le F a x (.inl z)) (hD : le D (z j))
    (ha : pred le F a j D) (hx : pred le F x j D) : z j = D := by
  let w : I → V := fun i => if i = j then D else z i
  have hw : ple le F (.inl w) (.inl z) := by
    intro i; by_cases h : i = j
    · subst i; simpa [w] using hD
    · simpa [w,h] using hr (z i)
  have hs : ∀ c : P I V E, ple le F c (.inl z) → pred le F c j D → ple le F c (.inl w) := by
    intro c hc hD'
    apply (ordinary_iff le F c w).mpr
    intro i; by_cases h : i = j
    · subst i; simpa [w] using hD'
    · simpa [w,h] using (ordinary_iff le F c z).mp hc i
  have he := Sum.inl.inj (hm.2.2 (.inl w) hw (hs a hm.1 ha) (hs x hm.2.1 hx))
  simpa [w] using (congrFun he j).symm

theorem principal_exclusion [DecidableEq I] (le : V → V → Prop) (F : E → I → V → Prop)
    (hr : ∀ v, le v v) (a b y : P I V E) (x : E) (j : I) (D : V)
    (hne : a ≠ b) (hprincipal : ∀ v, F x j v ↔ le D v)
    (ha : pred le F a j D) (hb : ¬ pred le F b j D) :
    ¬ compatible le F a b (.inr x) y := by
  rintro ⟨z, hax, hby⟩
  cases z with
  | inr e =>
    exact hne ((below_extra le F a e hax.1).trans (below_extra le F b e hby.1).symm)
  | inl z =>
    have he := replace le F hr a (.inr x) z j D hax
      ((hprincipal (z j)).mp (hax.2.1 j)) ha ((hprincipal D).mpr (hr D))
    exact hb (he ▸ (ordinary_iff le F b z).mp hby.1 j)

theorem ordinary_exclusion [DecidableEq I] (le : V → V → Prop) (F : E → I → V → Prop)
    (hr : ∀ v, le v v) (a b : I → V) (x : E) (y : P I V E) (j : I)
    (hallowed : F x j (a j)) (hnot : ¬ le (b j) (a j)) :
    ¬ compatible le F (.inl a) (.inl b) (.inr x) y := by
  rintro ⟨z,hax,hby⟩
  cases z with
  | inr e => exact False.elim hax.1
  | inl z =>
    have he := replace le F hr (.inl a) (.inr x) z j (a j) hax
      (hax.1 j) (hr (a j)) hallowed
    exact hnot (he ▸ hby.1 j)

-- All matched extra endpoints must avoid every selected directed witness.
theorem matching_avoids [DecidableEq I] (le : V → V → Prop) (F : E → I → V → Prop)
    (hr : ∀ v, le v v) (a b : P I V E) (hne : a ≠ b)
    (m : Nat) (x y : Fin m → P I V E)
    (hmatch : ∀ i, compatible le F a b (x i) (y i))
    (i : Fin m) (e : E) (he : x i = .inr e) (j : I) (D : V)
    (ha : pred le F a j D) (hb : ¬ pred le F b j D) :
    ¬ (∀ v, F e j v ↔ le D v) := by
  intro hp
  apply principal_exclusion le F hr a b (y i) e j D hne hp ha hb
  simpa [he] using hmatch i

-- Fourth-order Bonferroni pointwise inequality, scaled by 24.
-- For x nonnegative, the RHS is 24 times sum_{j=0}^4 (-1)^j binom(x,j).
theorem bonferroni4 (x : Int) (hx : 0 ≤ x) :
    (if x = 0 then 24 else 0) ≤
    24 - 24*x + 12*x*(x-1) - 4*x*(x-1)*(x-2) + x*(x-1)*(x-2)*(x-3) := by
  have hid : 24 - 24*x + 12*x*(x-1) - 4*x*(x-1)*(x-2) + x*(x-1)*(x-2)*(x-3) =
      (x-1)*(x-2)*(x-3)*(x-4) := by grind
  rw [hid]
  by_cases h : x ≤ 4
  · have hs : x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 := by omega
    rcases hs with h0|h1|h2|h3|h4 <;> subst x <;> decide
  · have h1 : 0 ≤ x-1 := by omega
    have h2 : 0 ≤ x-2 := by omega
    have h3 : 0 ≤ x-3 := by omega
    have h4 : 0 ≤ x-4 := by omega
    have hn : x ≠ 0 := by omega
    simp only [ite_eq_right hn]
    exact Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg h1 h2) h3) h4

-- Exact scalar gates for the 190-digit fixed-group construction.
set_option exponentiation.threshold 2000
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def choose (n k : Nat) : Nat :=
  if k > n then 0 else ((List.range k).foldl (fun v i => v * (n-i)) 1) /
    ((List.range k).foldl (fun v i => v * (i+1)) 1)

def Q : Nat := 5^51
def G : Nat := choose 53 12
def H : Nat := G * Q^5
def N : Nat := 3126^53

def vol : Nat := (List.range 355).foldl (fun a j => a + choose 625 j * 4^j) 0

theorem inner_code_union_bound : (Q - 5) * vol < 5^625 := by decide

theorem enough_group_labels : G < Q ∧ 53 ≤ Q := by decide

theorem witness_sizes : 355 ≤ 2500 - 1 ∧ 53 - 12 - 5 = 36 := by decide

-- All probabilities use the same common denominator after clearing products.
-- denominator = choose(53,4)*3125^4 times a factor ensuring the lower j divide.
def wden : Nat := 53*52*51*50*3125^4

def wnum : Int := (wden : Int)
  - (36*12*52*51*50*355*3125^3 : Nat)
  + (choose 36 2 * 12*11*51*50*355^2*3125^2 : Nat)
  - (choose 36 3 * 12*11*10*50*355^3*3125 : Nat)
  + (choose 36 4 * 12*11*10*9*355^4 : Nat)

theorem witness_fraction : wnum * 105133056640625 = (wden : Int) * 40132573057742 := by decide

theorem ordinary_fraction : 41*625 + 12*3124 = 63113 ∧ 53*3125 = 165625 := by decide

theorem ordinary_ratio_gate : 5000*(165625*N + 63113*H) ≤ 1909*165625*(N+H) := by decide

theorem witness_ratio_gate : 5000*(105133056640625*N + 40132573057742*H) ≤
    1909*105133056640625*(N+H) := by decide

theorem order_digits : 10^189 ≤ N+H ∧ N+H < 10^190 := by decide

-- sqrt(5) < 22363/10000, so gamma > 7637/20000, i.e. >0.38185.
theorem gamma_gate : 5*10000^2 < 22363^2 ∧
    20000 < N+H ∧ 4*1909 < 7637 := by decide

#print axioms poset_laws
#print axioms greatest
#print axioms replace
#print axioms principal_exclusion
#print axioms ordinary_exclusion
#print axioms matching_avoids
#print axioms bonferroni4
#print axioms inner_code_union_bound
#print axioms enough_group_labels
#print axioms witness_sizes
#print axioms witness_fraction
#print axioms ordinary_fraction
#print axioms ordinary_ratio_gate
#print axioms witness_ratio_gate
#print axioms order_digits
#print axioms gamma_gate
end WiesnerFixedGroup73
