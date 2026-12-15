import XorCount
import XorDeficit23

namespace XorDirect23

-- Bound the literal list count, not a surrogate recurrence.
theorem cnt_bound (xs ys : List Nat) (p : Nat → Nat → Bool) :
    XorCount.Cnt xs ys p ≤ xs.length*ys.length := by
  induction xs with
  | nil => simp [XorCount.Cnt]
  | cons x xs ih =>
    simp only [XorCount.Cnt,List.map_cons,List.sum_cons,List.length_cons,Nat.add_mul] at *
    have h : ys.countP (p x) ≤ ys.length := List.countP_le_length
    omega

theorem count_bound (s h : Nat) : XorCount.count s s h ≤ s*s := by
  unfold XorCount.count
  simpa only [List.length_range] using
    cnt_bound (List.range s) (List.range s) (fun x y => decide (x ^^^ y < h))

-- Direct additive identity avoids any ambiguity from truncated Nat subtraction.
-- h=N-t, B is its highest power-of-two bit; d is distance to 2B*Z.
theorem source_formula_distance (n s t : Nat) (hs : s ≤ 2^n) (ht : t < 2^n) :
    let h := 2^n-t
    let B := 2^h.log2
    let u := s%(2*B)
    XorCount.r n s t+s*h = s*s+XorDeficit23.loss h (XorDeficit23.distance B u) := by
  dsimp
  let h := 2^n-t
  let B := 2^h.log2
  let u := s%(2*B)
  have hh : h ≠ 0 := by dsimp [h]; omega
  have hb : B ≤ h := Nat.log2_self_le hh
  have hu : u ≤ 2*B := Nat.le_of_lt (Nat.mod_lt _ (Nat.mul_pos (by decide) (Nat.pow_pos (by decide))))
  have hus : u ≤ s := Nat.mod_le _ _
  have hC := XorCount.closed_count s h h.log2 (Nat.log2_self_le hh) (Nat.lt_log2_self)
  have hr := XorCount.r_complement n s t hs (Nat.le_of_lt ht)
  have hc := count_bound s h
  change XorCount.r n s t = s*s-XorCount.count s h at hr
  have hp : XorCount.r n s t+XorCount.count s h=s*s := by omega
  exact XorDeficit23.direct_deficit _ _ s h B u hb hu hus hp hC

#print axioms source_formula_distance
end XorDirect23
