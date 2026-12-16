import Std

namespace SingularTranslate18

abbrev Vec (n : Nat) := Fin n → Bool

def zeroV {n : Nat} : Vec n := fun _ => false

def addV {n : Nat} (v w : Vec n) : Vec n := fun i => v i ^^ w i

def basis {n : Nat} (i : Fin n) : Vec n := fun j => decide (i = j)

def trunc {n : Nat} (v : Vec n) (k : Nat) : Vec n :=
  fun i => if i.val < k then v i else false

@[simp] theorem addV_zero {n} (v : Vec n) : addV v zeroV = v := by
  funext i; simp [addV, zeroV]
@[simp] theorem zeroV_add {n} (v : Vec n) : addV zeroV v = v := by
  funext i; simp [addV, zeroV]
@[simp] theorem addV_self {n} (v : Vec n) : addV v v = zeroV := by
  funext i; simp [addV, zeroV]

theorem addV_four {n} (a b c d : Vec n) :
    addV (addV a b) (addV c d) = addV (addV a c) (addV b d) := by
  funext i
  simp only [addV]
  cases a i <;> cases b i <;> cases c i <;> cases d i <;> decide

theorem trunc_zero {n} (v : Vec n) : trunc v 0 = zeroV := by
  funext i; simp [trunc, zeroV]

theorem trunc_full {n} (v : Vec n) : trunc v n = v := by
  funext i; simp [trunc, i.isLt]

theorem trunc_succ_false {n} (v : Vec n) (k : Nat) (hk : k < n)
    (hv : v ⟨k,hk⟩ = false) : trunc v (k+1) = trunc v k := by
  funext i
  by_cases h : i.val = k
  · have hi : i = ⟨k,hk⟩ := Fin.ext h
    subst i
    simp [trunc, hv]
  · have hlt : i.val < k+1 ↔ i.val < k := by omega
    simp [trunc, hlt]

theorem trunc_succ_true {n} (v : Vec n) (k : Nat) (hk : k < n)
    (hv : v ⟨k,hk⟩ = true) :
    trunc v (k+1) = addV (trunc v k) (basis ⟨k,hk⟩) := by
  funext i
  by_cases h : i.val = k
  · have hi : i = ⟨k,hk⟩ := Fin.ext h
    subst i
    simp [trunc, addV, basis, hv]
  · have hn : (⟨k,hk⟩ : Fin n) ≠ i := by
      intro he; apply h; exact congrArg Fin.val he.symm
    have hlt : i.val < k+1 ↔ i.val < k := by omega
    simp [trunc, addV, basis, hn, hlt]

structure Lin (n : Nat) where
  run : Vec n → Vec n
  map_zero : run zeroV = zeroV
  map_add : ∀ v w, run (addV v w) = addV (run v) (run w)

instance {n} : CoeFun (Lin n) (fun _ => Vec n → Vec n) := ⟨Lin.run⟩

def zeroL (n : Nat) : Lin n where
  run := fun _ => zeroV
  map_zero := rfl
  map_add := by intros; simp

def addL {n} (A B : Lin n) : Lin n where
  run := fun v => addV (A v) (B v)
  map_zero := by simp [A.map_zero, B.map_zero]
  map_add := by
    intro v w
    simp only [A.map_add, B.map_add, addV_four]

theorem lin_eq_of_columns {n} (A B : Lin n)
    (h : ∀ i, A (basis i) = B (basis i)) : A.run = B.run := by
  funext v
  have step : ∀ k, k ≤ n → A (trunc v k) = B (trunc v k) := by
    intro k
    induction k with
    | zero => intro _; rw [trunc_zero, A.map_zero, B.map_zero]
    | succ k ih =>
      intro hk
      have hk' : k < n := by omega
      have hp := ih (by omega)
      cases hv : v ⟨k,hk'⟩ with
      | false => rw [trunc_succ_false v k hk' hv]; exact hp
      | true => rw [trunc_succ_true v k hk' hv, A.map_add, B.map_add, hp, h]
  simpa only [trunc_full] using step n (by omega)

def colMap {n} (i : Fin n) (c : Vec n) : Lin n where
  run := fun v => if v i then c else zeroV
  map_zero := by rfl
  map_add := by
    intro v w
    cases hv : v i <;> cases hw : w i <;> simp [addV, hv, hw, zeroV]

-- A column matrix is explicitly a list of n binary column vectors.
abbrev Matrix (n : Nat) := Fin n → Vec n

def ofColumnsAux {n} (M : Matrix n) (k : Nat) : Lin n :=
  match k with
  | 0 => zeroL n
  | k+1 => if h : k < n then addL (ofColumnsAux M k) (colMap ⟨k,h⟩ (M ⟨k,h⟩))
           else ofColumnsAux M k

def ofColumns {n} (M : Matrix n) : Lin n := ofColumnsAux M n

theorem ofColumnsAux_basis {n} (M : Matrix n) (k : Nat) (i : Fin n) :
    (ofColumnsAux M k) (basis i) = if i.val < k then M i else zeroV := by
  induction k with
  | zero => simp [ofColumnsAux, zeroL, Lin.run]
  | succ k ih =>
    by_cases hk : k < n
    · simp only [ofColumnsAux, dif_pos hk, addL, colMap]
      change addV ((ofColumnsAux M k) (basis i))
        (if basis i ⟨k,hk⟩ then M ⟨k,hk⟩ else zeroV) = _
      rw [ih]
      by_cases hi : i.val = k
      · have he : i = ⟨k,hk⟩ := Fin.ext hi
        subst i
        simp [basis]
      · have hne : i ≠ (⟨k,hk⟩ : Fin n) := by
          intro he; apply hi; exact congrArg Fin.val he
        have he : i.val < k+1 ↔ i.val < k := by omega
        simp [basis, hne, he]
    · have hlt : i.val < k := by omega
      have hlt' : i.val < k+1 := by omega
      simpa only [ofColumnsAux, dif_neg hk, if_pos hlt, if_pos hlt'] using ih

theorem ofColumns_basis {n} (M : Matrix n) (i : Fin n) :
    ofColumns M (basis i) = M i := by
  simpa [ofColumns, i.isLt] using ofColumnsAux_basis M n i

def columns {n} (A : Lin n) : Matrix n := fun i => A (basis i)

theorem columns_ofColumns {n} (M : Matrix n) : columns (ofColumns M) = M := by
  funext i; exact ofColumns_basis M i

theorem ofColumns_columns {n} (A : Lin n) : (ofColumns (columns A)).run = A.run := by
  apply lin_eq_of_columns
  intro i; exact ofColumns_basis (columns A) i

def Invertible {n} (A : Lin n) : Prop :=
  ∃ B : Lin n, (∀ v, A (B v) = v) ∧ (∀ v, B (A v) = v)

def Common {n m} (A : Fin m → Lin n) : Prop :=
  ∃ X : Lin n, ∀ i, Invertible (addL X (A i))

def Covers {n m} (A : Fin m → Lin n) : Prop :=
  ∀ X : Lin n, ∃ i, ¬ Invertible (addL X (A i))

theorem noCover_iff_common {n m} (A : Fin m → Lin n) : ¬ Covers A ↔ Common A := by
  classical
  simp [Covers, Common]

theorem singular_of_kernel {n} (A : Lin n) (v : Vec n)
    (hv : v ≠ zeroV) (hz : A v = zeroV) : ¬ Invertible A := by
  rintro ⟨B,_,hB⟩
  apply hv
  rw [← hB v, hz, B.map_zero]

-- If an additive binary scalar function is zero on each coordinate vector,
-- it is zero on the whole vector space. Proved via the explicit coordinate truncations.
theorem scalar_zero_of_basis {n} (f : Vec n → Bool)
    (hz : f zeroV = false)
    (ha : ∀ v w, f (addV v w) = (f v ^^ f w))
    (hb : ∀ i, f (basis i) = false) : ∀ v, f v = false := by
  intro v
  have step : ∀ k, k ≤ n → f (trunc v k) = false := by
    intro k
    induction k with
    | zero => intro _; rw [trunc_zero, hz]
    | succ k ih =>
      intro hk
      have hk' : k < n := by omega
      have hp := ih (by omega)
      cases hv : v ⟨k,hk'⟩ with
      | false => rw [trunc_succ_false v k hk' hv]; exact hp
      | true => rw [trunc_succ_true v k hk' hv, ha, hp, hb]; decide
  simpa only [trunc_full] using step n (by omega)

def elementary {n} (i : Fin (n+1)) : Lin (n+1) := colMap 0 (basis i)

theorem rankOneCover {n} (X : Lin (n+1)) :
    ¬ Invertible X ∨ ∃ i : Fin (n+1), ¬ Invertible (addL X (elementary i)) := by
  classical
  by_cases hX : Invertible X
  · right
    obtain ⟨Y,hXY,hYX⟩ := hX
    let f : Vec (n+1) → Bool := fun v => (Y v) 0
    have hz : f zeroV = false := by simp [f, Y.map_zero, zeroV]
    have ha : ∀ v w, f (addV v w) = (f v ^^ f w) := by
      intro v w; simp [f, Y.map_add, addV]
    have hex : ∃ i : Fin (n+1), f (basis i) = true := by
      apply Classical.byContradiction
      intro hn
      have hb : ∀ i, f (basis i) = false := by
        intro i
        cases hi : f (basis i) with
        | false => rfl
        | true => exact False.elim (hn ⟨i,hi⟩)
      have hf := scalar_zero_of_basis f hz ha hb (X (basis 0))
      simp [f, hYX, basis] at hf
    obtain ⟨i,hi⟩ := hex
    refine ⟨i, singular_of_kernel _ (Y (basis i)) ?_ ?_⟩
    · intro he
      change (Y (basis i)) 0 = true at hi
      rw [he] at hi
      simp [zeroV] at hi
    · change addV (X (Y (basis i))) ((elementary i) (Y (basis i))) = zeroV
      rw [hXY]
      change (Y (basis i)) 0 = true at hi
      simp [elementary, colMap, hi, addV_self]
  · exact Or.inl hX

-- The precise universal lower-bound statement in the MathOverflow problem.
def Conjecture : Prop := ∀ n : Nat, 0 < n → ∀ A : Fin n → Lin n, Common A

-- Arithmetic of the improved cycle-collapse budget.  The linear-algebraic
-- rank-sum inequality is a separately proved premise, not asserted as an axiom.
theorem cycleBudget (l H K row col : Nat) (hl : 3 ≤ l)
    (hHK : 3*H ≤ 4*K) (hr : row+col ≤ l*H) :
    min row col ≤ K*(l-1) := by
  have h1 : 3*(l*H) ≤ 4*(l*K) := by
    have h := Nat.mul_le_mul_left l hHK
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
  have h2 : 3*K ≤ l*K := Nat.mul_le_mul_right K hl
  have h3 : l*K = K*(l-1)+K := by
    have h : l = (l-1)+1 := by omega
    calc
      l*K = ((l-1)+1)*K := congrArg (fun z => z*K) h
      _ = K*(l-1)+K := by simp [Nat.add_mul, Nat.mul_add, Nat.mul_comm]
  have hm1 := Nat.min_le_left row col
  have hm2 := Nat.min_le_right row col
  omega

theorem collapseSlack (s h K r : Nat) (hh : 2 ≤ h) (hs : h ≤ s)
    (hr : r ≤ K*(h-1)) :
    1+(K+1)*(s-1) ≥ r + (1+(K+1)*(s-h)) + (h-1) := by
  have he : s-1 = (s-h)+(h-1) := by omega
  have h1 : (K+1)*(s-1) = (K+1)*(s-h)+(K+1)*(h-1) := by
    calc
      (K+1)*(s-1) = (K+1)*((s-h)+(h-1)) := congrArg (fun z => (K+1)*z) he
      _ = _ := Nat.mul_add _ _ _
  have h2 : (K+1)*(h-1) = K*(h-1)+(h-1) := by simp [Nat.add_mul]
  omega

#print axioms lin_eq_of_columns
#print axioms ofColumns_basis
#print axioms columns_ofColumns
#print axioms ofColumns_columns
#print axioms noCover_iff_common
#print axioms rankOneCover
#print axioms cycleBudget
#print axioms collapseSlack

end SingularTranslate18
