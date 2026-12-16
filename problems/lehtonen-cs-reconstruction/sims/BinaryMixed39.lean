import Std

namespace BinaryMixed39

/-- A directed finite walk ending at a distinguished vertex. -/
def walk {A : Type} (step : A → A) : Nat → A → A
  | 0, x => x
  | n+1, x => walk step n (step x)

/-- If every outgoing edge except at z preserves a label, every walk
    that reaches z has that label.  No injectivity of step is assumed. -/
theorem walk_to_missing {A X : Type} (step : A → A) (f : A → X) (z : A)
    (h : ∀ x, x ≠ z → f x = f (step x)) :
    ∀ n y, walk step n y = z → f y = f z := by
  intro n
  induction n with
  | zero =>
    intro y hy
    change y = z at hy
    simpa [hy]
  | succ n ih =>
    intro y hy
    by_cases hz : y = z
    · simpa [hz]
    · exact (h y hz).trans (ih (step y) hy)

/-- One omitted edge of a cyclic translation does not split any orbit. -/
theorem missing_cycle_edge {A X : Type} (step : A → A) (f : A → X) (z : A)
    (h : ∀ x, x ≠ z → f x = f (step x))
    (n : Nat) (hret : walk step n (step z) = z) :
    f z = f (step z) :=
  (walk_to_missing step f z h n (step z) hret).symm

/-- Translation on residues returns after modulus-many steps. -/
theorem walk_mod (s d n x : Nat) (hs : 0 < s) (hx : x < s) :
    walk (fun y => (y+d)%s) n x = (x+n*d)%s := by
  induction n generalizing x with
  | zero => simp [walk, Nat.mod_eq_of_lt hx]
  | succ n ih =>
    change walk (fun y => (y+d)%s) n ((x+d)%s) = _
    rw [ih _ (Nat.mod_lt _ hs)]
    rw [Nat.mod_add_mod]
    simp [Nat.succ_mul, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]

/-- The arithmetic square for the mixed/mixed residue graph. -/
theorem rectangle_step (a c p q : Int) :
    c*(p+1)+q = c*p+(q+c) ∧
    (p+a*(q+c))-(p+1+a*q) = a*c-1 := by
  constructor <;> grind

/-- One source-unit comparison, at a pure opposite cross class. -/
theorem direct_period (a c p : Int) :
    (p+a*c)-(p+1)=a*c-1 := by omega

/-- Complementary reference slot supplies the missing maximum bundle. -/
theorem reference_period (a B u v : Int) :
    (u+a*(B-v)-1)-(u-a*v)=a*B-1 := by grind

/-- At binary visibility the fixed central swap interval is long enough
    for any two cross-weight differences. -/
theorem central_room (B m a N : Nat)
    (hB : 3 ≤ B) (hm : B-1 ≤ m) (ha : 2 ≤ a) (haB : a < B)
    (hN : m*(a+1) ≤ N) : 2*(B-a)+2*a ≤ N := by
  have h1 : 3 ≤ a+1 := by omega
  have h2 : m*3 ≤ m*(a+1) := Nat.mul_le_mul_left m h1
  omega

/-- Enough choices of padding unit count to cover each small residue. -/
theorem padding_room (B m a s : Nat)
    (hB : 3 ≤ B) (hm : B-1 ≤ m) (ha : 2 ≤ a) (haB : a < B)
    (hs : 1 ≤ s) (hsB : s ≤ B-a) :
    s ≤ m-a+1 ∧ s ≤ m-1 := by omega

/-- A mixed opposite-unit class opposite a pure class forces auxiliary
    mass at least the minimum cross weight. -/
theorem auxiliary_room (m a c W : Nat) (hm : a ≤ m) (hc : 2 ≤ c)
    (h : (a ≤ c ∧ c ≤ W) ∨ (c < a ∧ m*c ≤ W)) : a ≤ W := by
  rcases h with h | h
  · omega
  · have h1 : m*1 ≤ m*c := Nat.mul_le_mul_left m (by omega)
    omega

#print axioms walk_to_missing
#print axioms missing_cycle_edge
#print axioms walk_mod
#print axioms rectangle_step
#print axioms direct_period
#print axioms reference_period
#print axioms central_room
#print axioms padding_room
#print axioms auxiliary_room
end BinaryMixed39
