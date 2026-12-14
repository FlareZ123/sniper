import Std

/-!
Independent finite conditional-counting core for Agent 9's two-letter
almost-sure determinant-iteration theorem (MO511750). This file does not
claim to formalize real linear algebra, the random matrix singularity
theorem, or the infinite probability-space construction.
-/

namespace DeterminantProxy38

/-- A finite rooted revelation tree. Child labels indicate whether the
    current adapted equation holds; leaf masses are exact integer weights. -/
inductive RevealTree where
  | leaf (weight : Nat)
  | node (children : List (Bool × RevealTree))
  deriving Inhabited

-- Use mutually recursive definitions over the tree and its list of children.
mutual
  def mass : RevealTree → Nat
    | .leaf w => w
    | .node cs => masses cs
  def masses : List (Bool × RevealTree) → Nat
    | [] => 0
    | (_, t) :: cs => mass t + masses cs
end

mutual
  def goodMass : List Bool → RevealTree → Nat
    | _, .leaf w => w
    | [], .node cs => masses cs
    | p :: ps, .node cs => goodMasses p ps cs
  def goodMasses : Bool → List Bool → List (Bool × RevealTree) → Nat
    | _, _, [] => 0
    | p, ps, (ok,t) :: cs =>
      (if !p || ok then goodMass ps t else 0) + goodMasses p ps cs
end

def selectedMass : List (Bool × RevealTree) → Nat
  | [] => 0
  | (ok,t) :: cs => (if ok then mass t else 0) + selectedMass cs

def pivots : List Bool → Nat
  | [] => 0
  | p :: ps => (if p then 1 else 0) + pivots ps

mutual
  /-- All leaves at the prescribed depth, and at every pivot node the
      total selected-child mass is at most num/den times its full mass. -/
  def valid (num den : Nat) : List Bool → RevealTree → Prop
    | [], .leaf _ => True
    | p :: ps, .node cs =>
      (p = true → den * selectedMass cs ≤ num * masses cs) ∧
      validChildren num den ps cs
    | _, _ => False
  def validChildren (num den : Nat) (ps : List Bool) : List (Bool × RevealTree) → Prop
    | [] => True
    | (_, t) :: cs => valid num den ps t ∧ validChildren num den ps cs
end

/-- The selected (pivot) or unrestricted child mass. -/
def allowedMass (p : Bool) (cs : List (Bool × RevealTree)) : Nat :=
  if p then selectedMass cs else masses cs

theorem children_bound (num den : Nat) (p : Bool) (ps : List Bool)
    (ih : ∀ t, valid num den ps t →
      den ^ pivots ps * goodMass ps t ≤ num ^ pivots ps * mass t)
    (cs : List (Bool × RevealTree))
    (h : validChildren num den ps cs) :
    den ^ pivots ps * goodMasses p ps cs ≤
      num ^ pivots ps * allowedMass p cs := by
  induction cs with
  | nil => cases p <;> simp [goodMasses, allowedMass, selectedMass, masses]
  | cons c cs hcs =>
    obtain ⟨ok,t⟩ := c
    have ht := ih t h.1
    have hs := hcs h.2
    cases p <;> cases ok <;>
      simp [goodMasses, allowedMass, selectedMass, masses, Nat.mul_add] at hs ⊢ <;>
      omega

/-- Exact finite adapted conditional multiplication. The theorem covers
    heterogeneous branching and weights; it makes no independence assumption. -/
theorem adapted_count (num den : Nat) (ps : List Bool) (t : RevealTree)
    (h : valid num den ps t) :
    den ^ pivots ps * goodMass ps t ≤ num ^ pivots ps * mass t := by
  induction ps generalizing t with
  | nil =>
    cases t with
    | leaf w => simp [pivots, goodMass, mass]
    | node cs => simp [valid] at h
  | cons p ps ih =>
    cases t with
    | leaf w => simp [valid] at h
    | node cs =>
      have hc := children_bound num den p ps ih cs h.2
      cases p with
      | false => simpa [pivots, goodMass, mass, allowedMass] using hc
      | true =>
        have localBound := h.1 rfl
        have a := Nat.mul_le_mul_left den hc
        have b := Nat.mul_le_mul_left (num ^ pivots ps) localBound
        calc
          den ^ pivots (true :: ps) * goodMass (true :: ps) (.node cs)
            = den * (den ^ pivots ps * goodMasses true ps cs) := by
              simp [pivots, goodMass, Nat.add_comm, Nat.pow_succ', Nat.mul_assoc]
          _ ≤ den * (num ^ pivots ps * selectedMass cs) := a
          _ = num ^ pivots ps * (den * selectedMass cs) := by ac_rfl
          _ ≤ num ^ pivots ps * (num * masses cs) := b
          _ = num ^ pivots (true :: ps) * mass (.node cs) := by
              simp [pivots, mass, Nat.add_comm, Nat.pow_succ, Nat.mul_assoc]

#print axioms adapted_count

/-- The source matrix uses one-based row-major indices. Here a sequence
    is zero-based, so size k+1 uses index r*(k+1)+s. -/
def transform {α : Type} (det : (n : Nat) → (Fin n → Fin n → α) → α)
    (x : Nat → α) (k : Nat) : α :=
  det (k+1) (fun r s => x (r.val*(k+1)+s.val))

theorem matrix_index_lt (n : Nat) (r s : Fin n) :
    r.val * n + s.val < n ^ 2 := by
  calc
    r.val*n+s.val < r.val*n+n := Nat.add_lt_add_left s.isLt _
    _ = (r.val+1)*n := by simp [Nat.add_mul]
    _ ≤ n*n := Nat.mul_le_mul_right _ (Nat.succ_le_of_lt r.isLt)
    _ = n^2 := (Nat.pow_two n).symm

theorem transform_agree {α : Type}
    (det : (n : Nat) → (Fin n → Fin n → α) → α)
    (x y : Nat → α) (k : Nat)
    (h : ∀ l, l < (k+1)^2 → x l = y l) :
    transform det x k = transform det y k := by
  unfold transform
  congr 1
  funext r s
  exact h _ (matrix_index_lt _ r s)

def iterTransform {α : Type}
    (det : (n : Nat) → (Fin n → Fin n → α) → α) :
    Nat → (Nat → α) → (Nat → α)
  | 0, x => x
  | j+1, x => transform det (iterTransform det j x)

theorem power_time (k j : Nat) :
    (k ^ 2) ^ (2 ^ j) = k ^ (2 ^ (j+1)) := by
  rw [← Nat.pow_mul, Nat.pow_succ, Nat.mul_comm 2 (2 ^ j)]

/-- Exact dependency upper bound for the literal row-major transform,
    valid for any matrix functional, hence in particular the determinant. -/
theorem iterate_agree {α : Type}
    (det : (n : Nat) → (Fin n → Fin n → α) → α)
    (x y : Nat → α) (j k : Nat)
    (h : ∀ l, l < (k+1)^(2^j) → x l = y l) :
    iterTransform det j x k = iterTransform det j y k := by
  induction j generalizing k with
  | zero =>
    exact h k (by simp)
  | succ j ih =>
    apply transform_agree
    intro l hl
    apply ih l
    intro t ht
    apply h t
    have hb : (l+1)^(2^j) ≤ ((k+1)^2)^(2^j) :=
      Nat.pow_le_pow_left (Nat.succ_le_of_lt hl) _
    rw [power_time] at hb
    exact Nat.lt_of_lt_of_le ht hb

/-- At the previous size-(k-1) endpoint the first k-2 rows and
    one more entry are fixed, for every k >= 2. -/
theorem previous_prefix (m : Nat) :
    (m+2)*m+1 = (m+1)^2 := by
  simp [Nat.pow_two, Nat.add_mul, Nat.mul_add]
  omega

theorem previous_prefix_size (k : Nat) (h : 2 ≤ k) :
    k*(k-2)+1 = (k-1)^2 := by
  have hk : k = (k-2)+2 := by omega
  have he : k-1=(k-2)+1 := by omega
  calc
    k*(k-2)+1 = ((k-2)+2)*(k-2)+1 :=
      congrArg (fun x => x*(k-2)+1) hk
    _ = ((k-2)+1)^2 := previous_prefix (k-2)
    _ = (k-1)^2 := congrArg (fun x : Nat => x^2) he.symm

/-- The first not-yet-revealed lower-level index is at least half the
    final array size, which is the exponent-doubling step. -/
theorem fresh_index_bound (k : Nat) (h : 2 ≤ k) :
    k^2 ≤ 2*(k*(k-2)+2) := by
  have hk : k = (k-2)+2 := by omega
  let m := k-2
  have he : k = m+2 := hk
  have hm : k-2=m := rfl
  rw [hm, he]
  simp [Nat.pow_two, Nat.add_mul, Nat.mul_add]
  omega

theorem small_time (k : Nat) (h : 3 ≤ k) : k ≤ (k-1)^2 := by
  have hm : 2 ≤ k-1 := by omega
  have hb : 2*(k-1) ≤ (k-1)*(k-1) := Nat.mul_le_mul_right _ hm
  rw [Nat.pow_two]
  omega

/-- A lower-depth coordinate is measurable by the previous endpoint
    of the higher-depth coordinate (same source index k >= 3). -/
theorem earlier_target_time (k i j : Nat) (hk : 3 ≤ k) (hij : i < j) :
    k^(2^i) ≤ (k-1)^(2^j) := by
  calc
    k^(2^i) ≤ ((k-1)^2)^(2^i) := Nat.pow_le_pow_left (small_time k hk) _
    _ = (k-1)^(2^(i+1)) := power_time _ _
    _ ≤ (k-1)^(2^j) := Nat.pow_le_pow_right (by omega)
      (Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.succ_le_of_lt hij))

#print axioms matrix_index_lt
#print axioms transform_agree
#print axioms power_time
#print axioms iterate_agree
#print axioms previous_prefix_size
#print axioms fresh_index_bound
#print axioms earlier_target_time

end DeterminantProxy38
