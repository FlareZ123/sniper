import Std

/-! Rational finite tensor-amplification and component cancellation.
The manuscript supplies the graphon block-sum, product and tensor identities,
and the real-variable extension. No graphon theorem is assumed here. -/
namespace ComponentFactorization1

theorem mul_pow (a b : Rat) (k : Nat) : (a*b)^k = a^k*b^k := by
  induction k with
  | zero => simp [Rat.pow_zero]
  | succ k ih => simp only [Rat.pow_succ, ih]; grind

theorem mul_mono {a b c d : Rat} (ha : 0 ≤ a) (hc : 0 ≤ c)
    (h : a ≤ b) (g : c ≤ d) : a*c ≤ b*d :=
  Rat.le_trans (Rat.mul_le_mul_of_nonneg_right h hc)
    (Rat.mul_le_mul_of_nonneg_left g (Rat.le_trans ha h))

theorem pow_mono {a b : Rat} (ha : 0 ≤ a) (h : a ≤ b) (k : Nat) : a^k ≤ b^k := by
  induction k with
  | zero => simp [Rat.pow_zero]
  | succ k ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    exact mul_mono (Rat.pow_nonneg ha) ha ih h

theorem bernoulli (d : Rat) (hd : 0 ≤ d) (k : Nat) : 1 + (k : Rat)*d ≤ (1+d)^k := by
  induction k with
  | zero => simp [Rat.pow_zero]; grind
  | succ k ih =>
    rw [Rat.pow_succ]
    have hp : 0 ≤ 1+d := by grind
    have h := Rat.mul_le_mul_of_nonneg_right ih hp
    have hx : 0 ≤ (k : Rat)*d*d := Rat.mul_nonneg (Rat.mul_nonneg Rat.natCast_nonneg hd) hd
    rw [show (k+1 : Nat) = k+1 by rfl, Rat.natCast_add]
    grind

theorem exists_nat_gt (a : Rat) : ∃ k : Nat, a < (k : Rat) := by
  let n : Nat := (a.floor+1).toNat
  have h := Rat.lt_floor_add_one a
  have hn : (a.floor+1 : Int) ≤ (n : Int) := by dsimp [n]; omega
  have hcast : ((a.floor+1 : Int) : Rat) ≤ (n : Rat) := by
    rw [← Rat.intCast_natCast]
    exact Rat.intCast_le_intCast.mpr hn
  exact ⟨n, by grind⟩

-- A uniform constant cannot mask an exponential strict violation.
theorem remove_tensor_constant {a b C : Rat} (hb : 0 < b)
    (h : ∀ k : Nat, a^k ≤ C*b^k) : a ≤ b := by
  apply Rat.not_lt.mp
  intro hab
  have hbne : b ≠ 0 := by grind
  let d := a/b-1
  have hd : 0 < d := by
    have hdiv : 1 < a/b := (Rat.lt_div_iff hb).mpr (by grind)
    dsimp [d]
    grind
  obtain ⟨k,hk⟩ := exists_nat_gt (C/d)
  have hkb : C < (k : Rat)*d := (Rat.div_lt_iff hd).mp hk
  have hr : a = (1+d)*b := by
    dsimp [d]
    have hx := Rat.div_mul_cancel (a := a) hbne
    grind
  have hkpow := h k
  rw [hr, mul_pow] at hkpow
  have hupper : (1+d)^k ≤ C := by
    exact Rat.le_of_mul_le_mul_right hkpow (Rat.pow_pos hb)
  have hlower := bernoulli d (Rat.le_of_lt hd) k
  grind

-- Component isolation, after choosing a maximizing monochromatic kernel
-- on every non-target component; B is their common positive product.
theorem isolate_component {d m B C : Rat} (hm : 0 < m) (hB : 0 < B)
    (h : ∀ k : Nat, (d*B)^k ≤ C*(m*B)^k) : d ≤ m := by
  exact Rat.le_of_mul_le_mul_right (remove_tensor_constant (Rat.mul_pos hm hB) h) hB

def sumPowers : List Rat → Nat → Rat
  | [], _ => 0
  | x::xs, k => x^k + sumPowers xs k

theorem sumPowers_nonneg (xs : List Rat) (k : Nat) (hx : ∀ x ∈ xs, 0 ≤ x) :
    0 ≤ sumPowers xs k := by
  induction xs with
  | nil => change 0 ≤ (0 : Rat); decide
  | cons x xs ih =>
    exact Rat.add_nonneg (Rat.pow_nonneg (hx x (by simp))) (ih (by intro y hy; exact hx y (by simp [hy])))

theorem sumPowers_bound (xs : List Rat) (m : Rat) (k : Nat)
    (hx : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ m) : sumPowers xs k ≤ (xs.length : Rat)*m^k := by
  induction xs with
  | nil => simp [sumPowers]
  | cons x xs ih =>
    have h0 := hx x (by simp)
    have h1 := pow_mono h0.1 h0.2 k
    have h2 := ih (by intro y hy; exact hx y (by simp [hy]))
    have h3 := (Rat.add_le_add_right (c := sumPowers xs k)).mpr h1
    have h4 := (Rat.add_le_add_left (c := m^k)).mpr h2
    simp only [sumPowers, List.length_cons, Rat.natCast_add]
    grind

-- A table consists of one finite list of monochromatic densities and its
-- chosen maximum for each connected component.
abbrev Table := List (List Rat × Rat)

def maxProduct : Table → Rat
  | [] => 1
  | (_,m)::cs => m*maxProduct cs

def countProduct : Table → Rat
  | [] => 1
  | (xs,_)::cs => (xs.length : Rat)*countProduct cs

def powerSumProduct (k : Nat) : Table → Rat
  | [] => 1
  | (xs,_)::cs => sumPowers xs k*powerSumProduct k cs

def Valid (cs : Table) : Prop := ∀ p ∈ cs, 0 < p.2 ∧ (∀ x ∈ p.1, 0 ≤ x ∧ x ≤ p.2)

theorem maxProduct_pos (cs : Table) (h : Valid cs) : 0 < maxProduct cs := by
  induction cs with
  | nil => decide
  | cons p cs ih =>
    rcases p with ⟨xs,m⟩
    exact Rat.mul_pos (h (xs,m) (by simp)).1 (ih (by intro q hq; exact h q (by simp [hq])))

theorem powerSumProduct_nonneg (k : Nat) (cs : Table) (h : Valid cs) : 0 ≤ powerSumProduct k cs := by
  induction cs with
  | nil => change 0 ≤ (1 : Rat); decide
  | cons p cs ih =>
    rcases p with ⟨xs,m⟩
    exact Rat.mul_nonneg (sumPowers_nonneg xs k (by intro x hx; exact ((h (xs,m) (by simp)).2 x hx).1))
      (ih (by intro q hq; exact h q (by simp [hq])))

theorem one_pow (k : Nat) : (1 : Rat)^k = 1 := by
  induction k with
  | zero => simp [Rat.pow_zero]
  | succ k ih => simp [Rat.pow_succ, ih]

theorem table_bound (k : Nat) (cs : Table) (h : Valid cs) :
    powerSumProduct k cs ≤ countProduct cs*(maxProduct cs)^k := by
  induction cs with
  | nil => simp [powerSumProduct,countProduct,maxProduct,one_pow]
  | cons p cs ih =>
    rcases p with ⟨xs,m⟩
    have hp := h (xs,m) (by simp)
    have hcs : Valid cs := by intro q hq; exact h q (by simp [hq])
    have h1 := sumPowers_bound xs m k hp.2
    have h2 := ih hcs
    have hn1 := sumPowers_nonneg xs k (by intro x hx; exact (hp.2 x hx).1)
    have hn2 := powerSumProduct_nonneg k cs hcs
    have ht := mul_mono hn1 hn2 h1 h2
    simp only [powerSumProduct,countProduct,maxProduct,mul_pow]
    grind

-- Abstract consequence of the graphon block-sum inequality for all tensor powers.
-- d is the product of decorated component densities. The same constant L
-- is independent of k. The formal theorem includes arbitrary table size.
theorem tropical_product_bound (cs : Table) (h : Valid cs) (d L : Rat)
    (hL : 0 ≤ L) (hpower : ∀ k : Nat, d^k ≤ L*powerSumProduct k cs) :
    d ≤ maxProduct cs := by
  apply remove_tensor_constant (maxProduct_pos cs h) (C := L*countProduct cs)
  intro k
  have hk := Rat.mul_le_mul_of_nonneg_left (table_bound k cs h) hL
  exact Rat.le_trans (hpower k) (by simpa [Rat.mul_assoc] using hk)

-- Exactly the form used for the target connected component. The tail maximum
-- product is chosen by constant decorations on all other components.
theorem target_component (xs : List Rat) (m d L : Rat) (cs : Table)
    (h : Valid ((xs,m)::cs)) (hL : 0 ≤ L)
    (hpower : ∀ k : Nat, (d*maxProduct cs)^k ≤ L*powerSumProduct k ((xs,m)::cs)) :
    d ≤ m := by
  have ht := tropical_product_bound ((xs,m)::cs) h (d*maxProduct cs) L hL hpower
  have hcs : Valid cs := by intro q hq; exact h q (by simp [hq])
  exact Rat.le_of_mul_le_mul_right ht (maxProduct_pos cs hcs)

#print axioms remove_tensor_constant
#print axioms table_bound
#print axioms tropical_product_bound
#print axioms target_component
end ComponentFactorization1
