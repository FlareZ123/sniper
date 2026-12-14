import Std

/-!
The modular insertion step used by the prime-residue sieve.
For a fixed old inversion residue a, inserting the new maximum in p positions
adds each of 0,...,p-1 once. This file formalizes the resulting cyclic
translation bijection in Lean core/Std. The permutation/list insertion map
itself is described combinatorially in the accompanying research note.
-/
namespace MahonianResidue

def shift (p : Nat) (hp : 0 < p) (a x : Fin p) : Fin p :=
  ⟨(a.val + x.val) % p, Nat.mod_lt _ hp⟩

def unshift (p : Nat) (hp : 0 < p) (a x : Fin p) : Fin p :=
  ⟨(x.val + p - a.val) % p, Nat.mod_lt _ hp⟩

theorem shift_unshift (p : Nat) (hp : 0 < p) (a x : Fin p) :
    shift p hp a (unshift p hp a x) = x := by
  apply Fin.ext
  simp [shift, unshift]
  rw [Nat.add_comm a.val (x.val + p - a.val)]
  have hle : a.val ≤ x.val + p := Nat.le_trans (Nat.le_of_lt a.isLt) (Nat.le_add_left p x.val)
  rw [Nat.sub_add_cancel hle]
  rw [Nat.add_mod, Nat.mod_eq_of_lt x.isLt, Nat.mod_self]
  simpa using Nat.mod_eq_of_lt x.isLt

theorem unshift_shift (p : Nat) (hp : 0 < p) (a x : Fin p) :
    unshift p hp a (shift p hp a x) = x := by
  apply Fin.ext
  simp [shift, unshift]
  have ha : a.val ≤ p := Nat.le_of_lt a.isLt
  calc
    ((a.val + x.val) % p + p - a.val) % p
        = ((a.val + x.val) % p + (p - a.val)) % p := by
          rw [Nat.add_sub_assoc ha]
    _ = (a.val + x.val + (p - a.val)) % p := by rw [Nat.mod_add_mod]
    _ = (x.val + p) % p := by
          congr 1
          calc
            a.val + x.val + (p - a.val) = x.val + (a.val + (p - a.val)) := by ac_rfl
            _ = x.val + p := by rw [Nat.add_comm a.val (p - a.val), Nat.sub_add_cancel ha]
    _ = x.val := by
          rw [Nat.add_mod, Nat.mod_eq_of_lt x.isLt, Nat.mod_self]
          simpa using Nat.mod_eq_of_lt x.isLt

def IsBijective {α β : Type} (f : α → β) : Prop :=
  Function.Injective f ∧ Function.Surjective f

theorem shift_bijective (p : Nat) (hp : 0 < p) (a : Fin p) :
    IsBijective (shift p hp a) := by
  constructor
  · intro x y h
    have h' := congrArg (unshift p hp a) h
    rw [unshift_shift, unshift_shift] at h'
    exact h'
  · intro r
    exact ⟨unshift p hp a r, shift_unshift p hp a r⟩

theorem cyclic_shift_unique (p : Nat) (hp : 0 < p) (a r : Fin p) :
    ∃ j : Fin p, shift p hp a j = r ∧ ∀ j', shift p hp a j' = r → j' = j := by
  refine ⟨unshift p hp a r, shift_unshift p hp a r, ?_⟩
  intro j' hj'
  apply (shift_bijective p hp a).1
  calc
    shift p hp a j' = r := hj'
    _ = shift p hp a (unshift p hp a r) := (shift_unshift p hp a r).symm

end MahonianResidue

#print axioms MahonianResidue.cyclic_shift_unique
