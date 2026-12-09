import Lean

namespace Period108

-- j=k-2. The odd-order poles are present exactly in the latter half
-- of their residue block. The following characterizes the lcm without
-- constructing or factoring any polynomial.
def Active (j d : Nat) : Prop := 0 < d ∧ d % 2 = 1 ∧ d / 2 ≤ j % d

def UpperOdd (j d : Nat) : Prop := j + 1 ≤ d ∧ d ≤ 2*j+1 ∧ d % 2 = 1

theorem upperOdd_active {j d : Nat} (h : UpperOdd j d) : Active j d := by
  rcases h with ⟨hl,hu,ho⟩
  refine ⟨by omega, ho, ?_⟩
  rw [Nat.mod_eq_of_lt (by omega : j < d)]
  omega

theorem active_has_upper_multiple {j d : Nat} (h : Active j d) :
    ∃ e, UpperOdd j e ∧ d ∣ e := by
  rcases h with ⟨hp,ho,hr⟩
  have heq : j % d + d * (j / d) = j := Nat.mod_add_div j d
  have hlt : j % d < d := Nat.mod_lt _ hp
  let e := d * (2*(j/d)+1)
  have hex : e = 2*(d*(j/d))+d := by
    dsimp [e]
    rw [Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc, Nat.mul_comm d 2, Nat.mul_assoc]
  refine ⟨e, ⟨?_, ?_, ?_⟩, ⟨2*(j/d)+1,rfl⟩⟩
  · rw [hex]; omega
  · rw [hex]; omega
  · dsimp [e]
    rw [Nat.mul_mod, ho]
    omega

theorem same_common_multiples (j M : Nat) :
    (∀ d, Active j d → d ∣ M) ↔ (∀ d, UpperOdd j d → d ∣ M) := by
  constructor
  · intro h d hd; exact h d (upperOdd_active hd)
  · intro h d hd
    obtain ⟨e, he, hde⟩ := active_has_upper_multiple hd
    exact Nat.dvd_trans hde (h e he)

-- Positive rational multipliers after successive pole creation, represented
-- by numerator and denominator (not necessarily reduced).
def residues : Nat → Nat × Nat
  | 0 => (1,1)
  | n+1 => let (p,q) := residues n
           ((2*n+1)*q+(n+1)*p, (2*n+1)*q)

theorem residues_positive (n : Nat) : 0 < (residues n).1 ∧ 0 < (residues n).2 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rcases h : residues n with ⟨p,q⟩
    rw [h] at ih
    simp [residues, h]
    have hp : 0 < p := ih.1
    have hq : 0 < q := ih.2
    have hx : 0 < (2*n+1)*q := Nat.mul_pos (by omega) hq
    omega

-- At x=1 the analogous multiplier follows (j*r_j+1)/(2*j+1).
def oneResidues : Nat → Nat × Nat
  | 0 => (1,1)
  | n+1 => let (p,q) := oneResidues n
           ((n+1)*p+q, (2*n+3)*q)

theorem oneResidues_positive (n : Nat) :
    0 < (oneResidues n).1 ∧ 0 < (oneResidues n).2 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rcases h : oneResidues n with ⟨p,q⟩
    rw [h] at ih
    simp [oneResidues, h]
    have hp : 0 < p := ih.1
    have hq : 0 < q := ih.2
    exact ⟨by omega, hq⟩

#print axioms upperOdd_active
#print axioms active_has_upper_multiple
#print axioms same_common_multiples
#print axioms residues_positive
#print axioms oneResidues_positive
end Period108
