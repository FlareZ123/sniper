import Std.Tactic

namespace NearPeriodic141
abbrev V := BitVec 6

def parityAdj (f : V → Bool) (x : V) : Bool :=
  f (x ^^^ 1) ^^ (f (x ^^^ 2) ^^ (f (x ^^^ 4) ^^
  (f (x ^^^ 8) ^^ (f (x ^^^ 16) ^^ (f (x ^^^ 32) ^^ f (x ^^^ 63))))))

def xorFold (xs : List Bool) : Bool := xs.foldr Bool.xor false

theorem permFold {a b : List Bool} (h : a.Perm b) : xorFold a = xorFold b := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [xorFold] at *; rw [ih]
  | swap x y l => simp [xorFold, Bool.xor_left_comm]
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

def flat : List V := [0, 3, 5, 9, 17, 33, 62, 3, 0, 6, 10, 18, 34, 61, 5, 6, 0, 12, 20, 36, 59, 9, 10, 12, 0, 24, 40, 55, 17, 18, 20, 24, 0, 48, 47, 33, 34, 36, 40, 48, 0, 31, 62, 61, 59, 55, 47, 31, 0]
def paired : List V := [0, 0, 0, 0, 0, 0, 0, 3, 3, 5, 5, 9, 9, 17, 17, 33, 33, 62, 62, 6, 6, 10, 10, 18, 18, 34, 34, 61, 61, 12, 12, 20, 20, 36, 36, 59, 59, 24, 24, 40, 40, 55, 55, 48, 48, 47, 47, 31, 31]

theorem flat_perm : flat.Perm paired := by decide

theorem xorCancel (a b : Bool) : (a ^^ (a ^^ b)) = b := by cases a <;> cases b <;> decide

-- All seven diagonal terms are f x; every off-diagonal term occurs twice.
theorem parityAdj_involutive (f : V → Bool) (x : V) :
    parityAdj (parityAdj f) x = f x := by
  have hp := permFold (flat_perm.map (fun g => f (x ^^^ g)))
  calc
    parityAdj (parityAdj f) x = xorFold (flat.map (fun g => f (x ^^^ g))) := by
      simp only [parityAdj, BitVec.xor_assoc, xorFold, flat, List.map_cons, List.map_nil, List.foldr_cons, List.foldr_nil, Bool.xor_false, Bool.xor_assoc]
      rfl
    _ = xorFold (paired.map (fun g => f (x ^^^ g))) := hp
    _ = f x := by
      simp only [xorFold, paired, List.map_cons, List.map_nil, List.foldr_cons, List.foldr_nil, Bool.xor_self, Bool.xor_false]
      change f (x ^^^ 0#6) = f x
      rw [BitVec.xor_zero]

structure Row where
  own : Nat
  cross : Nat
  defect : Nat
  excess : Nat

def valid (r : Row) : Prop :=
  r.cross ≤ 1 ∧ r.defect ≤ 1 ∧
  r.own + 2*r.cross + r.defect = 2+r.excess ∧
  (r.defect = 1 → r.own = 1 ∧ r.cross = 0 ∧ r.excess = 0)

def oddPositive (r : Row) : Nat := if r.defect = 0 ∧ r.own % 2 = 1 then 1 else 0
def oddInc (r : Row) : Nat := if r.own % 2 = 1 then r.own else 0

theorem row_bound (r : Row) (h : valid r) :
    oddInc r ≤ 2*oddPositive r + r.excess + r.defect ∧ oddPositive r ≤ r.excess := by
  rcases h with ⟨hb, hd, he, hf⟩
  unfold oddInc oddPositive
  by_cases d : r.defect = 1
  · obtain ⟨ha,hb',hc⟩ := hf d
    simp [d,ha,hc]
  · have d0 : r.defect = 0 := by omega
    by_cases o : r.own % 2 = 1
    · simp [d0,o]
      omega
    · simp [d0,o]

def sumRows (f : Row → Nat) (rs : List Row) : Nat := (rs.map f).sum

theorem sum_bounds (rs : List Row) (h : ∀ r ∈ rs, valid r) :
    sumRows oddInc rs ≤ 2*sumRows oddPositive rs + sumRows Row.excess rs + sumRows Row.defect rs ∧
    sumRows oddPositive rs ≤ sumRows Row.excess rs := by
  induction rs with
  | nil => simp [sumRows]
  | cons r rs ih =>
    have hr := row_bound r (h r (by simp))
    have hs := ih (fun s hs => h s (by simp [hs]))
    simp [sumRows] at *
    omega

-- The degree sum in each layer is 7*m, and the repaired excess is
-- 7*m + 2*(31-m) + d - 128 = 5*m - 66 + d.
theorem layer_interval (m L d : Nat) (hd : d ≤ 1)
    (h : 7*m + 2*(31-m) + d = 128+L) (hm : m ≤ 31) :
    13 ≤ m ∧ 5*m + d = 66+L := by omega

theorem no_small_ordinary (m L r T : Nat)
    (hm : m = 14) (hL : L = 4) (hr : r ≤ L)
    (hT : T ≤ 2*r+L) (hw : m ≤ T) : False := by omega

theorem no_tiny_defect (m L r T : Nat)
    (hm : m = 13) (hL : L = 0) (hr : r ≤ L)
    (hT : T ≤ 2*r+L+1) (hw : m ≤ T) : False := by omega

theorem six_odd_defect (m L r T : Nat)
    (hm : m = 14) (hL : L = 5) (hr : r ≤ L)
    (hT : T ≤ 2*r+L+1) (hw : m ≤ T)
    (hp : (r+1)%2 = m%2) : r = 5 := by omega

theorem saturated_rows (rs : List Row) (h : ∀ r ∈ rs, valid r)
    (heq : sumRows oddPositive rs = sumRows Row.excess rs) :
    ∀ r ∈ rs, r.excess = oddPositive r := by
  induction rs with
  | nil => simp
  | cons r rs ih =>
    have hr := (row_bound r (h r (by simp))).2
    have hv : ∀ s ∈ rs, valid s := fun s hs => h s (by simp [hs])
    have hs := (sum_bounds rs hv).2
    have hsplit : oddPositive r + sumRows oddPositive rs = r.excess + sumRows Row.excess rs := by
      simpa [sumRows] using heq
    have hr' : r.excess = oddPositive r := by omega
    have hs' : sumRows oddPositive rs = sumRows Row.excess rs := by omega
    intro s hmem
    simp only [List.mem_cons] at hmem
    rcases hmem with h | h
    · simpa [h] using hr'
    · exact ih hv hs' s h

-- Local inclusion-exclusion modulo four. pairCount n is binom(n,2).
def pairCount : Nat → Nat
  | 0 => 0
  | n+1 => pairCount n + n

theorem row_mod4 (n : Nat) : (n%2 + 2*pairCount n)%4 = n%4 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [pairCount]
    have hp : n % 2 = 0 ∨ n % 2 = 1 := by omega
    rcases hp with h | h <;> omega

theorem sum_mod4 (ks : List Nat) :
    ((ks.map (fun k => k%2)).sum + 2*(ks.map pairCount).sum)%4 = ks.sum%4 := by
  induction ks with
  | nil => rfl
  | cons k ks ih =>
    have hk := row_mod4 k
    simp only [List.map_cons, List.sum_cons]
    omega

theorem weight_mod4 (ks : List Nat) (r m : Nat)
    (hm : m = (ks.map (fun k => k%2)).sum) (hs : ks.sum = 7*r)
    (hp : (ks.map pairCount).sum%2 = 0) : m%4 = (7*r)%4 := by
  have h := sum_mod4 ks
  omega

def gs : List Nat := [1,2,4,8,16,32,63]
def commonCount (d : Fin 64) : Nat := (gs.filter (fun g => gs.contains (g ^^^ d.val))).length

theorem common_even : ∀ d : Fin 64, d.val ≠ 0 → commonCount d % 2 = 0 := by decide

theorem fifteen_odd_support (r : Nat) (hr : 3 ≤ r ∧ r ≤ 11)
    (h : 15%4 = (7*r)%4) : r = 5 ∨ r = 9 := by omega

#print axioms row_mod4
#print axioms sum_mod4
#print axioms weight_mod4
#print axioms common_even
#print axioms fifteen_odd_support
#print axioms parityAdj_involutive
#print axioms row_bound
#print axioms sum_bounds
#print axioms layer_interval
#print axioms no_small_ordinary
#print axioms no_tiny_defect
#print axioms six_odd_defect
#print axioms saturated_rows
end NearPeriodic141
