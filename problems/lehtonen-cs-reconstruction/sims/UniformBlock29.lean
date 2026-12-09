import Std

namespace UniformBlock29

-- All natural-number statements use b = block size, t = mark count,
-- s = support size, l = singleton count, h = exact-b labels,
-- c = total capacity of labels of count >= b+1.
def visibility (b t s : Nat) : Nat := b*t + (b-1)*(s-1)

-- Residue upper bound written without subtraction in the hypotheses.
theorem capacity_visible (b t s n c r : Nat)
    (hb : 2 ≤ b) (ht : 1 ≤ t) (hs : 1 ≤ s)
    (hn : visibility b t s ≤ n)
    (hcount : n = b*c + r) (hr : r ≤ (b-1)*s) : t ≤ c := by
  by_cases h : t ≤ c
  · exact h
  · have hc : c+1 ≤ t := by omega
    have hm := Nat.mul_le_mul_left b hc
    have hss : (b-1)*s = (b-1)*(s-1)+(b-1) := by
      calc
        (b-1)*s = (b-1)*((s-1)+1) := congrArg (fun x => (b-1)*x) (by omega)
        _ = _ := by rw [Nat.mul_add, Nat.mul_one]
    rw [Nat.mul_add, Nat.mul_one] at hm
    unfold visibility at hn
    omega

-- Exact-b labels required when safe mark capacity is deficient.
-- The inequality n+(b-2)*l <= (b-1)*s+b*c+h is the sum of
-- the per-label bounds, with singleton and exact-b corrections.
theorem unsafe_bound (b t s n c h l : Nat)
    (hb : 3 ≤ b) (ht : 1 ≤ t) (hs : 1 ≤ s)
    (hc : c < t) (hn : visibility b t s ≤ n)
    (hsum : n+(b-2)*l ≤ (b-1)*s+b*c+h) :
    b*(t-c-1)+1+(b-2)*l ≤ h := by
  have hs' : (b-1)*s = (b-1)*(s-1)+(b-1) := by
    calc
      (b-1)*s = (b-1)*((s-1)+1) := congrArg (fun x => (b-1)*x) (by omega)
      _ = _ := by rw [Nat.mul_add, Nat.mul_one]
  have ht' : b*t = b*c+b*(t-c-1)+b := by
    calc
      b*t = b*(c+(t-c-1)+1) := congrArg (fun x => b*x) (by omega)
      _ = _ := by rw [Nat.mul_add, Nat.mul_add, Nat.mul_one]
  unfold visibility at hn
  omega

-- In the low-safe, many-singleton case, at least t+2 exact-b labels.
theorem many_unsafe (b t h l : Nat) (hb : 3 ≤ b) (hl : t < l)
    (hh : 1+(b-2)*l ≤ h) : t+2 ≤ h := by
  have hm : l ≤ (b-2)*l := by
    simpa using Nat.mul_le_mul_right l (show 1 ≤ b-2 by omega)
  omega

-- With no safe donors, the exact-b reserve survives a move of all t marks.
theorem no_safe_reserve (b t h l h' j : Nat)
    (hb : 3 ≤ b) (ht : 2 ≤ t) (hl : t < l)
    (hh : b*(t-1)+1+(b-2)*l ≤ h)
    (hmove : h+2*j ≤ h'+2*t) : t+1 ≤ h' := by
  have hm1 : 3*(t-1) ≤ b*(t-1) := Nat.mul_le_mul_right _ hb
  have hm2 : l ≤ (b-2)*l := by
    simpa using Nat.mul_le_mul_right l (show 1 ≤ b-2 by omega)
  omega

-- The visibility bound loses exactly 2b-1 on deleting one mark and
-- one support label. This is the sharp medium-heavy reduction.
theorem medium_reduction (b t s n : Nat)
    (hb : 3 ≤ b) (ht : 2 ≤ t) (hs : 2 ≤ s)
    (hn : visibility b t s ≤ n) :
    visibility b (t-1) (s-1) ≤ n-(2*b-1) := by
  have h1 : b*t = b*(t-1)+b := by
    calc
      b*t = b*((t-1)+1) := congrArg (fun x => b*x) (by omega)
      _ = _ := by rw [Nat.mul_add, Nat.mul_one]
  have h2 : (b-1)*(s-1) = (b-1)*(s-1-1)+(b-1) := by
    calc
      (b-1)*(s-1) = (b-1)*((s-1-1)+1) := congrArg (fun x => (b-1)*x) (by omega)
      _ = _ := by rw [Nat.mul_add, Nat.mul_one]
  unfold visibility at *
  omega

-- If the profile has more than t singleton labels, at least one ordinary
-- spare W slot remains when all singleton labels are assigned to W.
theorem safe_spare (b t s l n : Nat)
    (hb : 3 ≤ b) (hl : t < l) (hs : l+1 ≤ s)
    (hn : visibility b t s ≤ n) :
    (b+1)*t+l+1 ≤ n := by
  have hm : 2*(s-1) ≤ (b-1)*(s-1) := Nat.mul_le_mul_right _ (by omega)
  have hbt : (b+1)*t = b*t+t := by rw [Nat.add_mul, Nat.one_mul]
  unfold visibility at hn
  omega

-- If the unsafe and singleton reserves are both large, W can hold
-- b-1 copies of the chosen receiver while reserving all old singleton slots.
theorem medium_spare (b t s l h j n : Nat)
    (hb : 3 ≤ b) (ht : 1 ≤ t) (hl : t < l)
    (hh : t+2 ≤ h) (hs : l+h ≤ s) (hj : j ≤ l)
    (hn : visibility b t s ≤ n) :
    (b+1)*t+(l-j)+(b-1) ≤ n := by
  have hs' : s-1 ≥ 2*t+2 := by omega
  have hm1 : (b-1)*(s-1) = (s-1)+(b-2)*(s-1) := by
    calc
      (b-1)*(s-1) = (1+(b-2))*(s-1) := congrArg (fun x => x*(s-1)) (by omega)
      _ = _ := by rw [Nat.add_mul, Nat.one_mul]
  have hm2 : (b-2)*(s-1) ≥ (b-2)+(s-2) := by
    have hmul : 1*(s-2) ≤ (b-2)*(s-2) := Nat.mul_le_mul_right _ (by omega)
    have heq : (b-2)*(s-1) = (b-2)*(s-2)+(b-2) := by
      calc
        (b-2)*(s-1) = (b-2)*((s-2)+1) := congrArg (fun x => (b-2)*x) (by omega)
        _ = _ := by rw [Nat.mul_add, Nat.mul_one]
    rw [Nat.one_mul] at hmul
    omega
  have hbt : (b+1)*t = b*t+t := by rw [Nat.add_mul, Nat.one_mul]
  unfold visibility at hn
  omega

-- The ordinary complement has enough slots for the two-deletion lemma.
theorem orientation_slots (b t k n : Nat)
    (hb : 3 ≤ b) (hk : 3 ≤ k) (hn : visibility b t k ≤ n) :
    b*t+k+1 ≤ n := by
  have hm : 2*(k-1) ≤ (b-1)*(k-1) := Nat.mul_le_mul_right _ (by omega)
  unfold visibility at hn
  omega

end UniformBlock29

#print axioms UniformBlock29.capacity_visible
#print axioms UniformBlock29.unsafe_bound
#print axioms UniformBlock29.many_unsafe
#print axioms UniformBlock29.no_safe_reserve
#print axioms UniformBlock29.medium_reduction
#print axioms UniformBlock29.safe_spare
#print axioms UniformBlock29.medium_spare
#print axioms UniformBlock29.orientation_slots
