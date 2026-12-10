import Std

namespace Lossless31

def bit (b : Bool) : Nat := if b then 1 else 0

theorem merge_pair_min (a b : Bool) :
    min (bit a + bit b) (bit (!a) + bit (!b)) = bit (xor a b) := by
  cases a <;> cases b <;> decide

theorem merge_pair_lower (a b : Bool) : bit (xor a b) <= bit a + bit b := by
  cases a <;> cases b <;> decide

theorem merge_pair_attain (a b : Bool) :
    ∃ t : Bool, bit (xor a t) + bit (xor b t) = bit (xor a b) := by
  refine ⟨b, ?_⟩
  cases a <;> cases b <;> decide

theorem merge_pair_preserves_rest (a b : Bool) (rest : Nat) :
    min (rest + bit a + bit b) (rest + bit (!a) + bit (!b)) =
      rest + bit (xor a b) := by
  cases a <;> cases b <;> simp [bit, Nat.min_def] <;> omega

def oldCost : List (Bool × Bool) → Nat
  | [] => 0
  | (a,_)::xs => bit a + oldCost xs

def liftCost : List (Bool × Bool) → Nat
  | [] => 0
  | (a,u)::xs => bit (xor a u) + bit u + liftCost xs

theorem local_one_copy (a u : Bool) : bit a <= bit (xor a u) + bit u := by
  cases a <;> cases u <;> decide

theorem one_copy_lower (xs : List (Bool × Bool)) : oldCost xs <= liftCost xs := by
  induction xs with
  | nil => decide
  | cons p ps ih =>
    rcases p with ⟨a,u⟩
    simp only [oldCost,liftCost]
    have h := local_one_copy a u
    omega

theorem one_copy_attain (xs : List Bool) :
    liftCost (xs.map (fun a => (a,false))) = oldCost (xs.map (fun a => (a,false))) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases a <;> simp [List.map,oldCost,liftCost,bit,ih]

-- A repeated homogeneous constraint that is violated has support cost three.
theorem triplicate_charge (failed : Bool) : failed = true → 3 <= 3 * bit failed := by
  cases failed <;> decide

-- Rank arithmetic after deleting a pair without loss from a cosimple code.
theorem cosimple_dual_rank (p r rQ : Nat) (hp : 2 <= p)
    (hr : r <= rQ + (p-2)) : r+2 <= p+rQ := by omega

theorem coloop_free_dual_rank (p r rQ : Nat) (hp : 1 <= p)
    (hr : r <= rQ + (p-1)) : r+1 <= p+rQ := by omega

-- Both edges of a subdivided spoke lie on the small skeleton side.
theorem spoke_case (p r rQ delta : Nat)
    (h : r+1 <= p+rQ ∨ (p=0 ∧ rQ=r ∧ 1 <= delta)) :
    r+2 <= 1+p+rQ+delta := by omega

theorem lossless_threshold (d k : Nat) (hk : 3 <= k) :
    max 3 d <= k ↔ d <= k := by omega

theorem marker_basis_lower (d w t : Nat) (h₁ : d <= w) (h₂ : w <= t) : d <= t := by omega

theorem marker_basis_upper (d : Nat) (hd : 3 <= d) : max 3 d = d := by omega

#print axioms merge_pair_min
#print axioms merge_pair_lower
#print axioms merge_pair_attain
#print axioms merge_pair_preserves_rest
#print axioms local_one_copy
#print axioms one_copy_lower
#print axioms one_copy_attain
#print axioms triplicate_charge
#print axioms cosimple_dual_rank
#print axioms coloop_free_dual_rank
#print axioms spoke_case
#print axioms lossless_threshold
#print axioms marker_basis_lower
#print axioms marker_basis_upper
end Lossless31
