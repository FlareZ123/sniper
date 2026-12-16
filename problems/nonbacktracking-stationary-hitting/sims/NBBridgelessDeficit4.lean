import Lean

/-! Finite rational/integer inequalities for the bridgeless sharp-deficit theorem.
The weighted matrix-tree formula, graph reductions, and resistance projection
are established analytically in the accompanying manuscript. -/
namespace NBBridgelessDeficit4

/-- Integer signed mass on a component of a two-forest. -/
theorem int_square (k : Int) : k ≤ k*k := by
  by_cases hk : 1 ≤ k
  · have hm := Int.mul_nonneg (show 0 ≤ k by omega) (show 0 ≤ k-1 by omega)
    grind
  · have hm := Int.mul_nonneg (show 0 ≤ -k by omega) (show 0 ≤ 1-k by omega)
    grind

theorem rat_int_square (k : Int) : (k : Rat) ≤ (k : Rat)*(k : Rat) := by
  have h := int_square k
  exact_mod_cast h

/-- One forest cut's contribution to the integer-divergence inequality. -/
theorem forest_atom (w : Rat) (k : Int) (hw : 0 ≤ w) :
    w*(k : Rat) ≤ w*(k : Rat)*(k : Rat) := by
  have hk := rat_int_square k
  have hm := Rat.mul_le_mul_of_nonneg_left hk hw
  grind

/-- Any finite nonnegative weighted family of integer cut masses. -/
theorem forest_sum (xs : List (Rat × Int))
    (hw : ∀ x ∈ xs, 0 ≤ x.1) :
    (xs.map (fun x => x.1*(x.2 : Rat))).sum ≤
      (xs.map (fun x => x.1*(x.2 : Rat)*(x.2 : Rat))).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := forest_atom a.1 a.2 (hw a (by simp))
    have hb := ih (fun x hx => hw x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons]
    grind

/-- The circulation norm bound for an oriented near-unit edge set. -/
theorem residual_bound (W E moment loss : Rat)
    (hE : moment ≤ E) (hm : W-moment ≤ loss) : W-E ≤ loss := by grind

/-- If a selected oriented set is tested against one circulation, the
Cauchy bound and the energy bound give its cycle-resistance packing bound. -/
theorem cycle_pack (S C Q d : Rat) (hS : 0 ≤ S) (hC : 0 ≤ C)
    (hd : 0 ≤ d) (hcs : S*S ≤ Q*C) (hq : Q ≤ 2*d*S) : S ≤ 2*d*C := by
  by_cases hs : S=0
  · have hm := Rat.mul_nonneg (show 0 ≤ 2*d by grind) hC
    grind
  · have hp : 0 < S := by grind
    have hm := Rat.mul_le_mul_of_nonneg_right hq hC
    by_cases h : S ≤ 2*d*C
    · exact h
    · have hlt : 2*d*C < S := by grind
      have hh := Rat.mul_lt_mul_of_pos_right hlt hp
      grind

/-- A path's two port masses give the exact min-based local lower bound. -/
theorem local_mass (a b e f : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hs : a+b=1-e) (he : 0 ≤ e)
    (hf : (1-(a-b)*(a-b))/2 ≤ f) :
    e/2+min a b ≤ f := by
  by_cases hab : a ≤ b
  · simp only [Rat.min_def, ite_eq_left hab]
    have hd : 0 ≤ b-a := by grind
    have hs' : b-a ≤ 1 := by grind
    have hh := Rat.mul_le_mul_of_nonneg_left hs' hd
    grind
  · have hba : b ≤ a := by grind
    simp only [Rat.min_def, ite_eq_right hab]
    have hd : 0 ≤ a-b := by grind
    have hs' : a-b ≤ 1 := by grind
    have hh := Rat.mul_le_mul_of_nonneg_left hs' hd
    grind

/-- A low-deficit path endpoint port produces a near-unit kernel parent. -/
theorem kernel_parent (a k p q w z eps : Rat)
    (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (hq : q ≤ 4*eps)
    (hw : w ≤ 4*eps) (hz : z ≤ w)
    (ha : a=k+p*(q-w)+z) (ha1 : 1-2*eps ≤ a) :
    1-6*eps ≤ k := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hq hp0
  have h2 := Rat.mul_le_mul_of_nonneg_left hw (show 0 ≤ 1-p by grind)
  grind

/-- The small-loss alternate-resistance bound, denominator-cleared. -/
theorem cycle_resistance (r eps : Rat) (_hr : 0 ≤ r)
    (_he : 0 < eps) (he4 : eps ≤ 1/4) (h : 1 ≤ 2*eps*(1+r)) :
    1 ≤ 4*eps*r := by grind

/-! Literal finite sum of the nearer-end index along a path. -/
def triSum (n : Nat) : Nat := ((List.range n).map (fun i => min i (n-1-i))).sum

theorem sum_succ_map (xs : List Nat) : (xs.map (fun x => x+1)).sum = xs.sum + xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [ih]; omega

theorem tri_step (n : Nat) : triSum (n+2) = triSum n+n := by
  unfold triSum
  rw [show List.range (n+2) = (0 :: (List.range n).map Nat.succ) ++ [n+1] by
    rw [show n+2 = (n+1).succ by omega, List.range_succ, List.range_succ_eq_map]]
  simp only [List.map_append, List.map_cons, List.map_nil, List.sum_append, List.sum_cons, Nat.zero_min, Nat.add_zero, List.sum_nil]
  rw [show n+2-1-(n+1)=0 by omega, Nat.min_zero, Nat.zero_add, Nat.add_zero]
  rw [List.map_map]
  have he : List.map ((fun i => min i (n+2-1-i)) ∘ Nat.succ) (List.range n) =
      (List.map (fun i => min i (n-1-i)) (List.range n)).map (fun x => x+1) := by
    rw [List.map_map]
    apply List.map_congr_left
    intro i hi
    have hin : i<n := List.mem_range.mp hi
    simp only [Function.comp_apply]
    have h : n+2-1-i.succ = 1+(n-1-i) := by omega
    rw [h, show i.succ=1+i by omega, Nat.add_min_add_left]
    omega
  rw [he,sum_succ_map,List.length_map,List.length_range]

theorem tri_lower_pair (n : Nat) : n*n ≤ 4*triSum n + 2*n ∧ (n+1)*(n+1) ≤ 4*triSum (n+1) + 2*(n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    constructor
    · exact ih.2
    · rw [show n.succ+1=n+2 by omega, tri_step]
      have h := ih.1
      grind

theorem tri_lower (n : Nat) : n*n ≤ 4*triSum n + 2*n := (tri_lower_pair n).1

/-- Constant in the conversion from the path count to the n^3 inequality. -/
theorem constants : (12096000 : Nat)*14004^2*(1+24524000) ≤ 100000000^3 := by decide

#print axioms int_square
#print axioms rat_int_square
#print axioms forest_atom
#print axioms forest_sum
#print axioms residual_bound
#print axioms cycle_pack
#print axioms local_mass
#print axioms kernel_parent
#print axioms cycle_resistance
#print axioms sum_succ_map
#print axioms tri_step
#print axioms tri_lower_pair
#print axioms tri_lower
#print axioms constants
end NBBridgelessDeficit4
