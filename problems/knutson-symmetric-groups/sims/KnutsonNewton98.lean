import Std

/-! Independent algebraic core of the symmetric-group Knutson proof.
Newton recurrence specialization, support cutoff, and colored degree bookkeeping.
The symmetric-function/character identification is analytic. -/
namespace KnutsonNewton98

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (Nat.succ_pos n) ih

def invFac (n : Nat) : Rat := Rat.divInt 1 (fac n : Int)

def ratNat (n : Nat) : Rat := Rat.divInt (n : Int) 1

theorem ratNat_mul_invFac (n : Nat) : ratNat (n+1)*invFac (n+1) = invFac n := by
  unfold ratNat invFac
  rw [Rat.divInt_mul_divInt]
  have hp : (fac n : Int) ≠ 0 := by have := fac_pos n; omega
  have hps : (fac (n+1) : Int) ≠ 0 := by have := fac_pos (n+1); omega
  apply (Rat.divInt_eq_divInt_iff (by simpa using hps) hp).2
  simp [fac]

-- Newton's recurrence after specialization h_j -> 1/j!.
def Newton (f : Nat → Rat) : Prop :=
  ∀ n : Nat, f (n+1) = ratNat (n+1)*invFac (n+1) -
     ((List.range n).map fun i => f (i+1)*invFac (n-i)).sum

theorem newton_first {f : Nat → Rat} (h : Newton f) : f 1 = 1 := by
  rw [show (1:Nat)=0+1 by rfl, h 0, ratNat_mul_invFac]
  simp [invFac,fac]
  rw [Rat.sub_eq_add_neg, Rat.neg_zero, Rat.add_zero]
  rfl

theorem sum_map_zero (l : List Nat) (g : Nat → Rat)
    (h : ∀ i ∈ l, g i = 0) : (l.map g).sum = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [List.map_cons, List.sum_cons, h a (by simp), ih (fun i hi => h i (by simp [hi]))]
    exact Rat.zero_add 0

theorem newton_vanish {f : Nat → Rat} (h : Newton f) (n : Nat) :
    f (n+2) = 0 := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    rw [show n+2=n+1+1 by omega, h (n+1), ratNat_mul_invFac, List.range_succ_eq_map]
    simp only [List.map_cons, List.map_map, List.sum_cons, Nat.sub_zero, Nat.zero_add]
    rw [newton_first h, Rat.one_mul]
    have hz : ((List.range n).map ((fun i => f (i+1)*invFac (n+1-i)) ∘ Nat.succ)).sum = 0 := by
      apply sum_map_zero
      intro i hi
      have hil : i<n := List.mem_range.mp hi
      change f (i+2)*invFac (n+1-(i+1))=0
      rw [ih i hil, Rat.zero_mul]
    rw [hz]
    rw [Rat.add_zero, Rat.sub_self]

-- A product of specialized power sums vanishes if one index is >1.
theorem product_vanish {f : Nat → Rat} (h : Newton f) (parts : List Nat)
    (hn : ∃ k ∈ parts, k ≥ 2) : (parts.map f).prod = 0 := by
  induction parts with
  | nil => simp at hn
  | cons a rest ih =>
    obtain ⟨k,hk,hk2⟩ := hn
    simp only [List.mem_cons] at hk
    simp only [List.map_cons,List.prod_cons]
    rcases hk with he | hm
    · subst k
      have hv : a = (a-2)+2 := by omega
      rw [hv, newton_vanish h, Rat.zero_mul]
    · rw [ih ⟨k,hm,hk2⟩, Rat.mul_zero]

theorem product_identity {f : Nat → Rat} (h : Newton f) (parts : List Nat)
    (hn : ∀ k ∈ parts, k = 1) : (parts.map f).prod = 1 := by
  induction parts with
  | nil => rfl
  | cons a rest ih =>
    simp only [List.map_cons,List.prod_cons]
    rw [hn a (by simp), newton_first h, ih (fun k hk => hn k (by simp [hk])), Rat.one_mul]

-- Integer multiplication by colored hook-product and base regular degree.
-- This is the numerical identity in the companion wreath-product argument.
theorem wreath_degree (d H fact base : Nat) (h : d*H=fact) :
    d*(H*base)=fact*base := by rw [← Nat.mul_assoc,h]

#print axioms ratNat_mul_invFac
#print axioms newton_first
#print axioms newton_vanish
#print axioms product_vanish
#print axioms product_identity
#print axioms wreath_degree
end KnutsonNewton98
