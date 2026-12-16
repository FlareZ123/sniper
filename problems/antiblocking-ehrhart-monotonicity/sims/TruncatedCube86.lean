import Std

set_option maxHeartbeats 2000000
set_option maxRecDepth 10000

namespace TruncatedCube86

/-- Rising product s(s+1)...(s+d-1). -/
def rise : Nat → Nat → Nat
  | 0, _ => 1
  | d+1, s => rise d s * (s+d)

theorem rise_pos (d s : Nat) (hs : 0 < s) : 0 < rise d s := by
  induction d with
  | zero => simp [rise]
  | succ d ih => exact Nat.mul_pos ih (by omega)

/-- Discrete d=4 comparison; the difference factors into a polynomial
    with positive coefficients after substituting t=u+2. -/
theorem rise4_strict (u : Nat) :
    rise 4 (u+2) * (u+2)^4 < rise 4 (u+1) * (u+3)^4 := by
  have h : rise 4 (u+1) * (u+3)^4 = rise 4 (u+2) * (u+2)^4 +
      (u+2)*(u+3)*(u+4)*(2*u^3+10*u^2+13*u+1) := by
    simp only [rise]
    grind
  have hpos : 0 < (u+2)*(u+3)*(u+4)*(2*u^3+10*u^2+13*u+1) := by
    repeat apply Nat.mul_pos
    all_goals omega
  omega

/-- The extra rising-product factor strictly decreases after division by t. -/
theorem factor_strict (d u : Nat) :
    (u+2+(d+4))*(u+2) < (u+1+(d+4))*(u+3) := by
  have h : (u+1+(d+4))*(u+3) = (u+2+(d+4))*(u+2) + (d+3) := by grind
  omega

/-- All dimensions >=4, all consecutive integers t>=2. This theorem uses
    only natural-number cross products; no real arithmetic or asymptotics. -/
theorem rise_strict (d u : Nat) :
    rise (d+4) (u+2) * (u+2)^(d+4) <
      rise (d+4) (u+1) * (u+3)^(d+4) := by
  induction d with
  | zero => exact rise4_strict u
  | succ d ih =>
    have hp : 0 < (u+2+(d+4))*(u+2) := Nat.mul_pos (by omega) (by omega)
    have hf := factor_strict d u
    have h1 := Nat.mul_lt_mul_of_pos_right ih hp
    have h2 := Nat.mul_le_mul (Nat.le_refl (rise (d+4) (u+1) * (u+3)^(d+4))) (Nat.le_of_lt hf)
    have h := Nat.lt_of_lt_of_le h1 h2
    rw [show d+1+4 = (d+4)+1 by omega]
    simpa only [rise, Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h


/-- Enumerate sums, with multiplicity, of ordered d-tuples with digits 0,...,b. -/
def gridSums (d b : Nat) : List Nat :=
  match d with
  | 0 => [0]
  | d+1 => (List.range (b+1)).flatMap fun a => (gridSums d b).map (a+·)

def below (d b s : Nat) : Nat := (gridSums d b).countP (fun n => decide (n < s))

theorem below_zero (d b : Nat) : below d b 0 = 0 := by
  simp [below]

theorem below_dim_zero (b s : Nat) : below 0 b (s+1) = 1 := by
  simp [below, gridSums]

theorem below_succ (d b s : Nat) : below (d+1) b s =
    ((List.range (b+1)).map fun a => below d b (s-a)).sum := by
  unfold below
  rw [gridSums, List.countP_flatMap]
  congr 1
  apply List.map_congr_left
  intro a ha
  rw [Function.comp_apply, List.countP_map]
  apply List.countP_congr
  intro x hx
  simp only [Function.comp_apply, decide_eq_true_eq]
  omega

theorem below_sum_range (d b s : Nat) (hs : s ≤ b+1) : below (d+1) b s =
    ((List.range s).map fun a => below d b (s-a)).sum := by
  rw [below_succ]
  have he : b+1=s+(b+1-s) := by omega
  have hr : List.range (b+1) = List.range s ++ (List.range (b+1-s)).map (s+·) := by
    calc
      List.range (b+1) = List.range (s+(b+1-s)) := congrArg List.range he
      _ = _ := List.range_add
  rw [hr, List.map_append, List.sum_append, List.map_map]
  have hz : ((List.range (b+1-s)).map (fun a => below d b (s-(s+a)))).sum = 0 := by
    simp [below_zero]
    induction (List.range (b+1-s)) with
    | nil => rfl
    | cons a l ih => simp [ih]
  simp only [Function.comp_def, hz, Nat.add_zero]

/-- Pascal recurrence directly for the bounded lattice count, when all positive
    coordinates in an admissible tuple are automatically within the bound. -/
theorem below_pascal (d b s : Nat) (hs : s ≤ b) :
    below (d+1) b (s+1) = below d b (s+1) + below (d+1) b s := by
  rw [below_sum_range d b (s+1) (by omega), below_sum_range d b s (by omega)]
  rw [List.range_succ_eq_map]
  simp only [List.map_cons, List.map_map, List.sum_cons, Nat.sub_zero]
  congr 1
  congr 1
  apply List.map_congr_left
  intro a ha
  simp only [Function.comp_apply]
  congr 1
  omega

/-- Factorials, no library choice or cardinality oracle. -/
def fact : Nat → Nat
  | 0 => 1
  | d+1 => fact d * (d+1)

theorem fact_pos (d : Nat) : 0 < fact d := by
  induction d with
  | zero => simp [fact]
  | succ d ih => exact Nat.mul_pos ih (by omega)

theorem rise_zero (d : Nat) : rise (d+1) 0 = 0 := by
  induction d with
  | zero => simp [rise]
  | succ d ih =>
    rw [rise, ih, Nat.zero_mul]

theorem rise_shift (d s : Nat) : rise (d+1) s = s * rise d (s+1) := by
  induction d with
  | zero => simp [rise]
  | succ d ih =>
    simp only [rise] at ih ⊢
    -- Use the inductive statement in unexpanded form.
    grind


/-- Exact factorial-scaled count of deficit vectors, uniformly in dimension
    and grid size. The count is obtained from the literal digit enumeration. -/
theorem below_rise (d b s : Nat) (hs : s ≤ b+1) :
    fact d * below d b s = if s=0 then 0 else rise d s := by
  induction d generalizing s with
  | zero =>
    cases s with
    | zero => simp [below_zero]
    | succ s => simp [fact, below_dim_zero, rise]
  | succ d ih =>
    induction s with
    | zero => simp [below_zero]
    | succ s ihs =>
      have hnext := ih (s+1) hs
      simp only [Nat.add_one_ne_zero, ite_false] at hnext
      have hprev := ihs (by omega)
      have hprev' : fact (d+1) * below (d+1) b s = rise (d+1) s := by
        rw [hprev]
        split
        next h => subst s; exact (rise_zero d).symm
        next => rfl
      simp only [Nat.succ_ne_zero, ite_false]
      rw [below_pascal d b s (by omega)]
      have hshift := rise_shift d s
      calc
        fact (d+1) * (below d b (s+1) + below (d+1) b s)
          = (fact d * below d b (s+1))*(d+1) + fact (d+1)*below (d+1) b s := by
            rw [Nat.mul_add, fact]
            grind
        _ = rise d (s+1)*(d+1) + rise (d+1) s := by rw [hnext,hprev']
        _ = rise (d+1) (s+1) := by
          rw [hshift, rise]
          grind


/-- The sum enumeration has exactly one entry per ordered grid tuple. -/
theorem sum_map_const (l : List Nat) (c : Nat) :
    (l.map (fun _ => c)).sum = l.length*c := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem grid_length (d b : Nat) : (gridSums d b).length = (b+1)^d := by
  induction d with
  | zero => simp [gridSums]
  | succ d ih =>
    rw [gridSums, List.length_flatMap]
    simp only [List.length_map, ih]
    rw [sum_map_const, List.length_range, Nat.pow_succ, Nat.mul_comm]

theorem grid_bound (d b x : Nat) (hx : x ∈ gridSums d b) : x ≤ d*b := by
  induction d generalizing x with
  | zero => simpa [gridSums] using hx
  | succ d ih =>
    rw [gridSums, List.mem_flatMap] at hx
    obtain ⟨a, ha, hx⟩ := hx
    rw [List.mem_map] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    have hb := List.mem_range.mp ha
    have h := ih y hy
    rw [Nat.add_mul, Nat.one_mul]
    omega

/-- The digit reflection a -> b-a is the reverse of the range list. -/
theorem range_reflect (b : Nat) :
    (List.range (b+1)).reverse = (List.range (b+1)).map (b-·) := by
  calc
    (List.range (b+1)).reverse = (List.range' 0 (b+1)).reverse := by rw [← List.range_eq_range']
    _ = (List.range (b+1)).map (b-·) := by
      simpa using (List.reverse_range' (s:=0) (n:=b+1))

theorem range_sum_reflect (b : Nat) (f : Nat → Nat) :
    ((List.range (b+1)).map f).sum =
      ((List.range (b+1)).map (fun a => f (b-a))).sum := by
  calc
    ((List.range (b+1)).map f).sum = (((List.range (b+1)).map f).reverse).sum := (List.sum_reverse _).symm
    _ = ((List.range (b+1)).reverse.map f).sum := by rw [List.map_reverse]
    _ = _ := by rw [range_reflect, List.map_map]; rfl

/-- Reflection of each coordinate preserves the multiset of grid sums. -/
theorem grid_count_reflect (d b : Nat) (p : Nat → Bool) :
    (gridSums d b).countP p = (gridSums d b).countP (fun n => p (d*b-n)) := by
  induction d generalizing p with
  | zero => simp [gridSums]
  | succ d ih =>
    simp only [gridSums, List.countP_flatMap, Function.comp_def, List.countP_map]
    rw [range_sum_reflect b (fun a => (gridSums d b).countP (fun x => p (a+x)))]
    congr 1
    apply List.map_congr_left
    intro a ha
    have hb := List.mem_range.mp ha
    rw [ih (fun x => p ((b-a)+x))]
    apply List.countP_congr
    intro x hx
    have hbound := grid_bound d b x hx
    have he : (d+1)*b-(a+x) = (b-a)+(d*b-x) := by
      rw [Nat.add_mul,Nat.one_mul]
      omega
    simp [he]

def good (d b : Nat) : Nat := (gridSums d b).countP (fun n => decide (n ≤ (d-1)*b))

/-- Literal truncated-cube lattice count plus the reflected deficit count
    equals the entire surrounding cube count. -/
theorem good_split (d b : Nat) : good (d+1) b + below (d+1) b b = (b+1)^(d+1) := by
  have h := List.length_eq_countP_add_countP (fun n => decide (n ≤ d*b)) (l:=gridSums (d+1) b)
  rw [grid_length] at h
  have hbad : (gridSums (d+1) b).countP (fun n => decide (¬decide (n≤d*b) = true)) = below (d+1) b b := by
    rw [grid_count_reflect]
    unfold below
    apply List.countP_congr
    intro n hn
    have hbound := grid_bound (d+1) b n hn
    rw [Nat.add_mul,Nat.one_mul] at hbound ⊢
    simp only [decide_eq_true_eq]
    omega
  rw [hbad] at h
  simpa [good] using h.symm

/-- End-to-end discrete theorem: literal lattice counts, not a closed-form
    surrogate, give strict increases at every d>=4 and integer t>=2. -/
theorem literal_strict (d u : Nat) :
    good (d+4) (u+1) * (u+3)^(d+4) <
      good (d+4) (u+2) * (u+2)^(d+4) := by
  have h1 := below_rise (d+4) (u+1) (u+1) (by omega)
  have h2 := below_rise (d+4) (u+2) (u+2) (by omega)
  simp only [Nat.add_one_ne_zero, ite_false] at h1
  have hne : u+2 ≠ 0 := by omega
  simp only [hne, ite_false] at h2
  have hr := rise_strict d u
  rw [← h1, ← h2] at hr
  have hr' : fact (d+4) * (below (d+4) (u+2) (u+2) * (u+2)^(d+4)) <
      fact (d+4) * (below (d+4) (u+1) (u+1) * (u+3)^(d+4)) := by
    simpa only [Nat.mul_assoc] using hr
  have hlt := Nat.lt_of_mul_lt_mul_left hr'
  have ha := good_split (d+3) (u+1)
  have hb := good_split (d+3) (u+2)
  simp only [show d+3+1=d+4 by omega, show u+1+1=u+2 by omega, show u+2+1=u+3 by omega] at ha hb
  have ha' := congrArg (fun x => x*(u+3)^(d+4)) ha
  have hb' := congrArg (fun x => x*(u+2)^(d+4)) hb
  simp only [Nat.add_mul] at ha' hb'
  have hc : (u+2)^(d+4)*(u+3)^(d+4) = (u+3)^(d+4)*(u+2)^(d+4) := Nat.mul_comm _ _
  omega

theorem literal_values : good 4 1 = 15 ∧ good 4 2 = 76 ∧ good 4 3 = 241 := by decide

theorem literal_multiple_violation : good 4 1 * 4^4 < good 4 3 * 2^4 := by decide

end TruncatedCube86
#print axioms TruncatedCube86.rise4_strict
#print axioms TruncatedCube86.factor_strict
#print axioms TruncatedCube86.rise_strict

#print axioms TruncatedCube86.below_pascal
#print axioms TruncatedCube86.below_rise
#print axioms TruncatedCube86.grid_length
#print axioms TruncatedCube86.grid_count_reflect
#print axioms TruncatedCube86.good_split
#print axioms TruncatedCube86.literal_strict
#print axioms TruncatedCube86.literal_values
#print axioms TruncatedCube86.literal_multiple_violation
