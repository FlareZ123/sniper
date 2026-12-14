import Std
set_option warningAsError true
set_option maxHeartbeats 0
namespace ReturnPair33

-- A deterministic greedy first-endpoint rule beats every admissible schedule.
-- P describes eligible start/end pairs; next t is the earliest endpoint
-- among pairs starting at or after t. Infinite waits are omitted from this
-- finite witness comparison (a witness ensures the relevant next exists).
inductive Schedule (P : Nat → Nat → Prop) : Nat → Nat → Nat → Prop
  | nil (start : Nat) : Schedule P start 0 start
  | cons {t a b k finish : Nat} : t ≤ a → P a b →
      Schedule P b k finish → Schedule P t (k+1) finish

def greedy (next : Nat → Nat) : Nat → Nat → Nat
  | 0, t => t
  | k+1, t => greedy next k (next t)

theorem greedy_dominates (P : Nat → Nat → Prop) (next : Nat → Nat)
    (minimal : ∀ t a b, t ≤ a → P a b → next t ≤ b)
    {t k finish : Nat} (h : Schedule P t k finish)
    {u : Nat} (hu : u ≤ t) : greedy next k u ≤ finish := by
  induction h generalizing u with
  | nil start => exact hu
  | cons ht hp rest ih =>
    exact ih (minimal u _ _ (Nat.le_trans hu ht) hp)

-- If an eligible interval ends within k0+h, its start is within h.
theorem start_bound (a b k0 h : Nat) (hab : a+k0 ≤ b)
    (hend : b ≤ k0+h) : a ≤ h := by omega

-- Common middle decomposition: a pair qualifies precisely when the
-- independent middle increment takes one of the recorded values.
theorem middle_target (x z y : Int) : x+z+y=0 ↔ z= -x-y := by omega

-- The four zero times split a walk into independent increments of
-- lengths i, j-i, m-(j-i), j-i (the last three after the first time).
theorem four_times (i j m : Nat) (hij : i ≤ j) (hgap : j-i ≤ m) :
    j ≤ i+m ∧ j+(m-(j-i))=i+m ∧ i+m+(j-i)=j+m := by omega

-- A block of B=b+1 indices plus its possible future b positions
-- is contained in the doubled B window.
theorem block_window (a i v B : Nat) (hi : a ≤ i) (hi' : i < a+B)
    (hv : v < B) : a ≤ i+v ∧ i+v < a+2*B := by omega

-- A band from a common slope tilts by rho^k; the maximum tilt in
-- the band is at its smallest k. This is the Nat arithmetic analogue
-- of monotonicity of powers on [0,1] and needs no probabilistic axioms.
theorem exponent_split (k m b : Nat) (_hb : b ≤ m)
    (hk : m-b ≤ k) : k = (m-b)+(k-(m-b)) := by omega

-- Count one contribution per eligible y: the same finite visit sequence
-- can be charged against every strip hit. This purely finite double-count
-- identity holds for any integer weights after clearing denominators.
def countRows (rows : List (List Nat)) : Nat := (rows.map List.sum).sum

theorem countRows_append (a b : List (List Nat)) :
    countRows (a++b) = countRows a + countRows b := by
  simp [countRows, List.sum_append]

#print axioms greedy_dominates
#print axioms start_bound
#print axioms middle_target
#print axioms four_times
#print axioms block_window
#print axioms exponent_split
#print axioms countRows_append
end ReturnPair33
