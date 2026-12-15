import Std
namespace RankPattern62

/-- A rank-splitting proof is a binary decision tree whose nonempty leaves
    have positive rank, and whose two child ranks strictly decrease. -/
inductive RankSplit : Nat → Nat → Prop where
  | leaf (r : Nat) (hr : 0 < r) : RankSplit r 1
  | fork {r a b n m : Nat} (ha : a < r) (hb : b < r)
      (left : RankSplit a n) (right : RankSplit b m) : RankSplit r (n + m)

theorem rank_positive {r n : Nat} (p : RankSplit r n) : 0 < r := by
  cases p with
  | leaf r hr => exact hr
  | fork ha hb _ _ => omega

theorem rank_pattern_bound {r n : Nat} (p : RankSplit r n) : n ≤ 2 ^ (r - 1) := by
  induction p with
  | leaf r hr => exact Nat.one_le_pow _ _ (by decide)
  | @fork r a b n m ha hb l rr ihl ihr =>
    have hp : 0 < a := rank_positive l
    have hq : 0 < b := rank_positive rr
    have hr : 2 ≤ r := by omega
    have h1 : a-1 ≤ r-2 := by omega
    have h2 : b-1 ≤ r-2 := by omega
    have h3 := Nat.pow_le_pow_right (show 0 < 2 by decide) h1
    have h4 := Nat.pow_le_pow_right (show 0 < 2 by decide) h2
    have h5 : r-1 = r-2+1 := by omega
    rw [h5, Nat.pow_succ]
    omega

/-- A family with more than half of 2^d distinct complementary patterns
    cannot have a rank-splitting certificate at rank at most d. -/
theorem robust_rank {d r n : Nat} (hd : 0 < d)
    (p : RankSplit r n) (hn : 2^(d-1) < n) : d+1 ≤ r := by
  by_cases h : d+1 ≤ r
  · exact h
  · have hr : r-1 ≤ d-1 := by omega
    have hb := rank_pattern_bound p
    have hm := Nat.pow_le_pow_right (show 0 < 2 by decide) hr
    omega

/-- The explicit five-character difference cover on one four-bit block. -/
def S : List Nat := [3,7,11,12,13,14]
def T : List Nat := [0,1,2,7,12]
def pairs : List (Nat × Nat) := [(1,2),(0,7),(7,12),(0,12),(1,12),(2,12)]
theorem difference_cover : pairs.map (fun p => p.1 ^^^ p.2) = S ∧
    pairs.all (fun p => T.contains p.1 && T.contains p.2) = true := by decide

/-- Four independent tests, explicitly producing four coordinate units. -/
theorem spans_block : (12 ^^^ 13 : Nat)=1 ∧ (12 ^^^ 14 : Nat)=2 ∧
    (3 ^^^ 7 : Nat)=4 ∧ (3 ^^^ 11 : Nat)=8 := by decide

/-- The common-zero and nonzero character cases: for signs in a field of
    characteristic not two, the two expressions have complementary zeros.
    Here the rational identity is the exact scalar check. -/
theorem sign_complement (x y : Rat) (hx : x=1 ∨ x= -1) (hy : y=1 ∨ y= -1) :
    (x+y=0 ∧ x-y≠0) ∨ (x+y≠0 ∧ x-y=0) := by
  rcases hx with h|h <;> rcases hy with k|k <;> subst x <;> subst y <;> grind

/-- Exact Walsh sum over the binary cube, recursively separating one bit. -/
def walshSum : List Bool → Int
  | [] => 1
  | b::bs => walshSum bs + (if b then -walshSum bs else walshSum bs)

theorem walsh_identity (mask : List Bool) :
    walshSum mask = if mask.all (fun b => !b) then (2:Int)^mask.length else 0 := by
  induction mask with
  | nil => decide
  | cons b bs ih =>
    cases b <;> simp [walshSum, ih, Int.pow_succ] <;> split <;> grind

/-- The disjoint-frequency greedy capacity for all t>=3. -/
theorem frequency_capacity (k : Nat) : 144*(k+3) < 2^(4*(k+3)) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have he : 4*(k+1+3) = 4*(k+3)+4 := by omega
    change 144*(k+1+3) < 2^(4*(k+1+3))
    rw [he, Nat.pow_add]
    change 144*(k+1+3) < 2^(4*(k+3))*16
    omega

/-- Prime field five: three sign terms never vanish, and their
    normalized squared norm is one. -/
theorem five_three_signs : ∀ a b c : Fin 5,
    (a=1 ∨ a=4) → (b=1 ∨ b=4) → (c=1 ∨ c=4) → a+b+c≠0 := by decide

theorem five_norm : (2:Fin 5)*(1+1+1)=1 := by decide

theorem three_residual : (2:Fin 3)+2=1 ∧ (1:Fin 3)+2=0 := by decide

/-- Exponential room for the character-sum construction, uniformly t>=5. -/
theorem fourier_capacity (k : Nat) : 2304*(k+5)^2 < 2^(4*(k+5)) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have he : 4*(k+1+5) = 4*(k+5)+4 := by omega
    change 2304*(k+1+5)^2 < 2^(4*(k+1+5))
    rw [he, Nat.pow_add]
    have ha : (k+1+5)^2 ≤ 4*(k+5)^2 := by
      have hb : k+1+5 ≤ 2*(k+5) := by omega
      have hc := Nat.pow_le_pow_left hb 2
      grind
    change 2304*(k+1+5)^2 < 2^(4*(k+5))*16
    have hb := Nat.mul_le_mul_left 2304 ha
    omega

/-- Five exceptional rows, 0 and four coordinate units, have weight two
    or three on every nonzero mask from the distinguished block. -/
def fiveRows : List Nat := [0,1,2,4,8]
def popParity : Nat → Nat → Bool := fun x s =>
  (([1,2,4,8].filter fun b => (x &&& s &&& b) != 0).length % 2) != 0

theorem five_row_counts : S.all (fun s =>
    let c := (fiveRows.filter fun x => popParity x s).length
    c==2 || c==3) = true := by decide

theorem ternary_weight_nonzero : ∀ c : Fin 6,
    (c=0 ∨ c=2 ∨ c=3 ∨ c=5) → (2:Fin 3) + Fin.ofNat 3 c.val ≠ 0 := by decide

/-- The nonconstant three-root phase bound for four equally likely signs:
    squared unnormalized modulus is at most seven. -/
theorem phase_counts : ∀ a b c : Fin 5,
    a.val+b.val+c.val=4 → a.val<4 → b.val<4 → c.val<4 →
    a.val^2+b.val^2+c.val^2 ≤ 7+a.val*b.val+a.val*c.val+b.val*c.val := by decide

theorem phase_cross_difference : ∀ a b c : Fin 3,
    a ≠ 0 → ¬ ((a+b+c)=(-a+b-c) ∧
      (a+b+c)=(-a-b+c) ∧ (a+b+c)=(a-b-c)) := by decide

#print axioms fourier_capacity
#print axioms five_row_counts
#print axioms ternary_weight_nonzero
#print axioms phase_counts
#print axioms phase_cross_difference
#print axioms rank_positive
#print axioms rank_pattern_bound
#print axioms robust_rank
#print axioms difference_cover
#print axioms spans_block
#print axioms sign_complement
#print axioms walsh_identity
#print axioms frequency_capacity
#print axioms five_three_signs
#print axioms five_norm
#print axioms three_residual
end RankPattern62
