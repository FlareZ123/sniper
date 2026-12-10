import Std
set_option autoImplicit false

namespace ParityBoundary103

-- All sums of the coefficients 4,8,...,4*2^(k-1).
def fourBlock : Nat → Int → Prop
  | 0, d => d = 0
  | k+1, d => fourBlock k d ∨ fourBlock k (d - 4*(2:Int)^k)

theorem four_block_exact (k : Nat) (d : Int) :
    fourBlock k d ↔ 0 ≤ d ∧ d ≤ 4*(2:Int)^k-4 ∧ d%4=0 := by
  induction k generalizing d with
  | zero =>
    simp [fourBlock]
    omega
  | succ k ih =>
    rw [fourBlock, ih d, ih (d-4*(2:Int)^k), Int.pow_succ]
    have hp : 0 < (2:Int)^k := Int.pow_pos (by decide : (0:Int)<2)
    omega

-- Actual block: the preceding powers of two, plus 3 and m, where m=2 mod 4.
def Digit (q m d : Int) : Prop :=
  (0 ≤ d ∧ d ≤ q-4 ∧ d%4=0) ∨
  (3 ≤ d ∧ d ≤ q-1 ∧ d%4=3) ∨
  (m ≤ d ∧ d ≤ m+q-4 ∧ d%4=2) ∨
  (m+3 ≤ d ∧ d ≤ m+q-1 ∧ d%4=1)

theorem actual_block (k : Nat) (m d : Int) (hm : m%4=2) :
    (fourBlock k d ∨ fourBlock k (d-3) ∨
     fourBlock k (d-m) ∨ fourBlock k (d-m-3)) ↔
    Digit (4*(2:Int)^k) m d := by
  rw [four_block_exact k d, four_block_exact k (d-3),
      four_block_exact k (d-m), four_block_exact k (d-m-3)]
  unfold Digit
  omega

abbrev Hole (m b : Int) : Prop :=
  0 ≤ b ∧ ((b%4=1 ∧ b<m+3) ∨ (b%4=2 ∧ b<m))

theorem hole_description (q m b : Int) (hq : q%4=0)
    (hm : m%4=2 ∧ 6≤m ∧ m+3≤q) (hb : 0≤b ∧ b<q) :
    Digit q m b ↔ ¬ Hole m b := by
  unfold Digit Hole
  omega

theorem residue_lift (q m b : Int) (hq : q%4=0)
    (hm : m%4=2 ∧ 6≤m ∧ m+3≤q) (hb : 0≤b ∧ b<q) :
    Digit q m (q+b) ↔ Hole m b := by
  unfold Digit Hole
  omega

def f (m b o : Int) : Int :=
  if o=0 then (if Hole m b then 1 else 0)
  else (if b=0 ∨ Hole m (b-1) then 1 else 0)

theorem carry_relation (q m b d i o : Int) (hq : q%4=0)
    (hm : m%4=2 ∧ 6≤m ∧ m+3≤q) (hb : 0≤b ∧ b<q)
    (hi : i=0 ∨ i=1) (ho : o=0 ∨ o=1) :
    (Digit q m d ∧ q*i+b=d+o) ↔
    (i=f m b o ∧ d=q*i+b-o) := by
  rcases hi with rfl|rfl <;> rcases ho with rfl|rfl <;>
    simp [Digit, Hole, f] <;> omega

theorem carry_state (m b o : Int) : f m b o=0 ∨ f m b o=1 := by
  unfold f
  split <;> split <;> omega

def B (m x : Int) : Prop :=
  x=0 ∨ x=m ∨ (0≤x ∧ x≤m ∧ x%2=1)

theorem carry_permutation (m b : Int) (hm : m%4=2 ∧ 6≤m)
    (hb : 0≤b) : (f m b 0 ≠ f m b 1) ↔ B m b := by
  simp [f,Hole,B]
  split <;> split <;> omega

theorem carry_controls (m b : Int) (hm : m%4=2 ∧ 6≤m)
    (hb : m<b) :
    (f m 1 0=1 ∧ f m 1 1=0) ∧
    (f m b 0=0 ∧ f m b 1=0) := by
  simp [f,Hole]
  omega

def Center (X : Int → Prop) (t : Int) : Prop :=
  0≤t ∧ ∀ x, X x → X (x-t) ∨ X (x+t)

theorem centerless (m t : Int) (hm : m%2=0 ∧ 6≤m) :
    Center (B m) t ↔ t=0 := by
  constructor
  · rintro ⟨ht,hc⟩
    have h0 := hc 0 (by simp [B])
    have h1 := hc 1 (by unfold B; omega)
    have h3 := hc 3 (by unfold B; omega)
    have h5 := hc 5 (by unfold B; omega)
    simp [B] at h0 h1 h3 h5
    omega
  · rintro rfl
    simp [Center]

theorem digit_bounds (m b : Int) (hm : 0≤m) (hb : B m b) : 0≤b ∧ b≤m := by
  unfold B at hb
  omega

theorem odd_witnesses (m : Int) (hm : 6≤m) :
    B m 0 ∧ B m 1 ∧ B m 3 ∧ B m 5 ∧ B m m := by
  unfold B
  omega

#print axioms four_block_exact
#print axioms actual_block
#print axioms hole_description
#print axioms residue_lift
#print axioms carry_relation
#print axioms carry_state
#print axioms carry_permutation
#print axioms carry_controls
#print axioms centerless
#print axioms digit_bounds
#print axioms odd_witnesses

end ParityBoundary103
