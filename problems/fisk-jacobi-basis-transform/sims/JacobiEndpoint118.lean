import Std

namespace JacobiEndpoint118

def rise (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => rise a n * (a+(n:Rat))

def fall (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => fall a n * (a-(n:Rat))

def diff (f : Nat → Rat) : Nat → Nat → Rat
  | 0, n => f n
  | k+1, n => diff f k (n+1)-diff f k n

theorem rise_pos (b : Rat) (hb : 0 < b) (n : Nat) : 0 < rise b n := by
  induction n with
  | zero => simp [rise]; grind
  | succ n ih =>
    rw [rise]
    have h : 0 < b+(n:Rat) := by have hn : 0 <= (n:Rat) := Rat.natCast_nonneg; grind
    exact Rat.mul_pos ih h

-- All orders, all starting indices, with no numerical sampling.
theorem difference_ratio (a b : Rat) (hb : 0 < b) (k n : Nat) :
    diff (fun m => rise a m / rise b m) k n =
      fall (a-b) k * rise a n / rise b (n+k) := by
  induction k generalizing n with
  | zero => simp [diff,fall]
  | succ k ih =>
    rw [diff, ih (n+1), ih n, fall]
    have h1 : n+1+k=n+k+1 := by omega
    have h2 : n+(k+1)=n+k+1 := by omega
    have ha1 : rise a (n+1)=rise a n*(a+(n:Rat)) := rfl
    have hb1 : rise b (n+k+1)=rise b (n+k)*(b+((n+k:Nat):Rat)) := rfl
    rw [h1,h2,ha1,hb1]
    have hp := rise_pos b hb (n+k)
    have hn : 0 <= ((n+k:Nat):Rat) := Rat.natCast_nonneg
    have hq : 0 < b+((n+k:Nat):Rat) := by grind
    have hprod := Rat.mul_pos hp hq
    have hnp : rise b (n+k) != 0 := by grind
    have hnq : b+((n+k:Nat):Rat) != 0 := by grind
    have hnd : rise b (n+k)*(b+((n+k:Nat):Rat)) != 0 := by grind
    push_cast
    grind

-- At n=0: Delta^k (a)_n/(b)_n = falling(a-b,k)/(b)_k.
theorem difference_zero (a b : Rat) (hb : 0 < b) (k : Nat) :
    diff (fun m => rise a m / rise b m) k 0 = fall (a-b) k / rise b k := by
  rw [difference_ratio a b hb]
  simp [rise]

-- All factors through the indicated index are positive.
theorem fall_pos (s : Rat) (k : Nat) (h : ∀ i : Nat, i<k → (i:Rat)<s) :
    0 < fall s k := by
  induction k with
  | zero => simp [fall]; grind
  | succ k ih =>
    rw [fall]
    have hh := ih (fun i hi => h i (by omega))
    have hk := h k (by omega)
    exact Rat.mul_pos hh (by grind)

-- s strictly between m and m+1 forces the first negative difference
-- exactly at m+2 (and s<0 fails already at k=1).
theorem fall_noninteger_negative (s : Rat) (m : Nat) (hlo : (m:Rat)<s)
    (hhi : s<(m:Rat)+1) : fall s (m+2) < 0 := by
  have hpos : 0 < fall s (m+1) := by
    apply fall_pos
    intro i hi
    have hm : i <= m := by omega
    have hc : (i:Rat) <= (m:Rat) := by exact_mod_cast hm
    grind
  rw [show m+2=(m+1)+1 by omega, fall]
  push_cast
  have hneg : 0 < (m:Rat)+1-s := by grind
  have hprod := Rat.mul_pos hpos hneg
  grind

theorem fall_negative_first (s : Rat) (hs : s < 0) : fall s 1 < 0 := by
  simp [fall]
  grind

#print axioms rise_pos
#print axioms difference_ratio
#print axioms difference_zero
#print axioms fall_pos
#print axioms fall_noninteger_negative
#print axioms fall_negative_first
end JacobiEndpoint118
