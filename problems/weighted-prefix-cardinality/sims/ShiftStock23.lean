import Std

namespace ShiftStock23

def full : Nat → Int → Nat
  | 0, r => if r = 0 then 1 else 0
  | n+1, r => full n r + full n (r-1)

def used (d : Nat → Int → Nat) : Nat → Int → Nat
  | 0, _ => 0
  | n+1, r => used d n r + used d n (r-1) + d (n+1) r

def shifted (d : Nat → Int → Nat) (t : Int) (factor : Nat) : Nat → Int → Nat :=
  fun n r => factor * d n (r-t)

def stock (d : Nat → Int → Nat) (n : Nat) (r : Int) : Int :=
  (full n r : Int) - (used d n r : Int)

theorem shifted_used (d : Nat → Int → Nat) (t : Int) (factor : Nat) :
    ∀ n r, used (shifted d t factor) n r = factor * used d n (r-t) := by
  intro n
  induction n with
  | zero => intro r; simp [used]
  | succ n ih =>
    intro r
    simp only [used, ih, shifted, Nat.mul_add]
    have h : r - 1 - t = r - t - 1 := by omega
    rw [h]

theorem stock_step (d : Nat → Int → Nat) (n : Nat) (r : Int) :
    stock d (n+1) r + (d (n+1) r : Int) = stock d n r + stock d n (r-1) := by
  simp only [stock, full, used, Int.natCast_add]
  omega

theorem shifted_stock_iff (d : Nat → Int → Nat) (t : Int) (factor n : Nat) (r : Int) :
    0 ≤ stock (shifted d t factor) n r ↔ factor * used d n (r-t) ≤ full n r := by
  simp only [stock, shifted_used]
  omega

theorem shifted_bound (d : Nat → Int → Nat) (t : Int) (factor n : Nat) (r : Int)
    (h : factor * used d n (r-t) ≤ full n r) :
    0 ≤ stock (shifted d t factor) n r := (shifted_stock_iff d t factor n r).2 h

theorem available_ge_demand (d : Nat → Int → Nat) (n : Nat) (r : Int)
    (h : 0 ≤ stock d (n+1) r) :
    (d (n+1) r : Int) ≤ stock d n r + stock d n (r-1) := by
  have hs := stock_step d n r
  omega

theorem full_negative (n : Nat) : ∀ r : Int, r < 0 → full n r = 0 := by
  induction n with
  | zero => intro r h; simp [full]; omega
  | succ n ih =>
    intro r h
    have h' : r-1 < 0 := by omega
    simp [full, ih r h, ih (r-1) h']

theorem full_above (n : Nat) : ∀ r : Int, (n : Int) < r → full n r = 0 := by
  induction n with
  | zero => intro r h; simp [full]; omega
  | succ n ih =>
    intro r h
    have h1 : (n : Int) < r := by omega
    have h2 : (n : Int) < r-1 := by omega
    simp [full, ih r h1, ih (r-1) h2]

theorem split_weight (A t : Nat) (h : t ≤ A) :
    2^t * 2^(A-t) = 2^A := by
  rw [← Nat.pow_add, Nat.add_comm t, Nat.sub_add_cancel h]

theorem scaled_split_weight (A t count G : Nat) (h : t ≤ A) :
    (G * 2^t * count) * 2^(A-t) = G * count * 2^A := by
  calc
    (G * 2^t * count) * 2^(A-t) = (G * count) * (2^t * 2^(A-t)) := by
      ac_rfl
    _ = G * count * 2^A := by rw [split_weight A t h]

theorem subtree_weight (A a0 b0 u : Nat) (h : a0+b0+u ≤ A) :
    2^(b0+u) * (2^a0 * 2^(A-(a0+b0+u))) = 2^A := by
  rw [← Nat.pow_add, ← Nat.pow_add]
  congr 1
  omega

theorem low_q_margin : 28 < 31 := by decide
theorem low_rank_margin_cubed : 90^3 < 1024^2 := by decide
theorem geometric_halving : 2 * 7936^128 < 8001^128 := by decide

#print axioms shifted_used
#print axioms stock_step
#print axioms shifted_stock_iff
#print axioms available_ge_demand
#print axioms full_negative
#print axioms full_above
#print axioms split_weight
#print axioms scaled_split_weight
#print axioms subtree_weight
#print axioms low_q_margin
#print axioms low_rank_margin_cubed
#print axioms geometric_halving
end ShiftStock23
