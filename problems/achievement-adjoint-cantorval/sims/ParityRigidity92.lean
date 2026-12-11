import Lean
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace ParityRigidity92

-- A discrete counting check for the largest-gap extraction.
def sums (xs : List Nat) : List Nat :=
  match xs with
  | [] => [0]
  | x :: ys => sums ys ++ (sums ys).map (x + ·)

theorem no_small_subsum (xs : List Nat) (b : Nat) (h : ∀ x ∈ xs, b ≤ x) :
    ∀ d ∈ sums xs, d = 0 ∨ b ≤ d := by
  induction xs with
  | nil => simp [sums]
  | cons x ys ih =>
    intro d hd
    simp only [sums, List.mem_append, List.mem_map] at hd
    rcases hd with hd | ⟨e, he, rfl⟩
    · exact ih (fun y hy => h y (by simp [hy])) d hd
    · have hx : b ≤ x := h x (by simp)
      exact Or.inr (by omega)

-- If the weights have been split into a large prefix and a small tail,
-- the latter cannot create a subsum in the first dominance gap.
theorem prefixTailGap (d p b r x : Nat) (hd : d=0 ∨ b≤d)
    (hp : p≤r) (hx : x=d+p) : ¬ (r<x ∧ x<b) := by omega

-- The number-of-weights lower bound plus the forced single-weight
-- chain excludes the middle ranges after clearing positive denominators.
-- Here p=A/B-1 and s=R/B, with s*p<=1.
theorem span34 (p s : Rat) (h1 : 2<p) (h2 : p<3) (h3 : p*s≤1) :
    p+2 < 6-3*s := by
  have hp : 0 < p := by grind
  have hpos : 0 < (p-1)*(3-p) := Rat.mul_pos (by grind) (by grind)
  have htarget : p*(p+2) < p*(6-3*s) := by grind
  exact Rat.lt_of_mul_lt_mul_left htarget (Rat.le_of_lt hp)

theorem span56 (p s : Rat) (h1 : 4<p) (h2 : p<5) (h3 : p*s≤1) :
    p+2 < 9-10*s := by
  have hp : 0 < p := by grind
  have hpos : 0 < (p-2)*(5-p) := Rat.mul_pos (by grind) (by grind)
  have htarget : p*(p+2) < p*(9-10*s) := by grind
  exact Rat.lt_of_mul_lt_mul_left htarget (Rat.le_of_lt hp)

theorem longSpan (p m : Rat) (hp : 5<p) (hm : p≤m) (hm' : m≤p+1) :
    2*p*(p+2) < 2*p*(2*m-1)-m*(m-1) := by
  have hnonneg : 0 ≤ (m-p)*(2*p+1-(m-p)) := Rat.mul_nonneg (by grind) (by grind)
  have hpos : 0 < p*(p-5) := Rat.mul_pos (by grind) (by grind)
  grind

-- The three-weight distinct case would force a >= 17/6, contrary
-- to q >= 1/8 and q*a^2 <= 1.
theorem distinctThree (a q : Rat) (ha : 2≤a) (hq : 1/8≤q)
    (hprod : q*a*a≤1) (hbudget : q*(2*a+1)≤a-2) : False := by
  have ht : (1/8:Rat)*(2*a+1)≤q*(2*a+1) :=
    Rat.mul_le_mul_of_nonneg_right hq (by grind)
  have ha' : 17/6≤a := by grind
  have hsq : (17/6:Rat)*(17/6)≤a*a := by
    have h := Rat.mul_nonneg (show 0≤a-17/6 by grind) (show 0≤a+17/6 by grind)
    grind
  have hlow : (1/8:Rat)*(a*a)≤q*(a*a) :=
    Rat.mul_le_mul_of_nonneg_right hq (Rat.mul_nonneg (by grind) (by grind))
  grind

-- Duplicated non-minimum weight would force a>=3, incompatible
-- with q>=1/6 and q*a^2<=1.
theorem equalLarger (a q : Rat) (ha : 2≤a) (hq : 1/6≤q)
    (hprod : q*a*a≤1) (hbudget : q*a≤a/2-1) : False := by
  have ht : (1/6:Rat)*a≤q*a := Rat.mul_le_mul_of_nonneg_right hq (by grind)
  have ha' : 3≤a := by grind
  have hsq : 9≤a*a := by
    have h := Rat.mul_nonneg (show 0≤a-3 by grind) (show 0≤a+3 by grind)
    grind
  have hlow : (1/6:Rat)*(a*a)≤q*(a*a) :=
    Rat.mul_le_mul_of_nonneg_right hq (Rat.mul_nonneg (by grind) (by grind))
  grind

-- If the repeated weight is the minimum, the only possible first
-- nontrivial local period is q*a. The gap exposed by its translate
-- lies inside [1+s,2], with no other digit hull able to cover it.
theorem exposedGap (a q s : Rat) (ha : 2<a) (hq : 0<q)
    (hr : s=q*(a+1+s)) (hs : s<1) (hperiod : a-2=q*a)
    (hprod : q*a*a≤1) :
    1+s < (a-1)+q*(a+s) ∧
    (a-1)+q*(a+s) < (a-1)+q*(a+1) ∧
    (a-1)+q*(a+1)≤2 := by
  have hpos1 : 0 < q*(a-1) := Rat.mul_pos hq (by grind)
  have hpos2 : 0 < q*(1-s) := Rat.mul_pos hq (by grind)
  have hqprod : q*a*a = (a-2)*a := by grind
  -- Multiply the target by a positive a and use a^2*q<=1.
  -- The factorization a*(3-a-q*(a+1)) = 2*(1-q*a*a) follows
  -- from q*a=a-2.
  have hbound : 0≤a*(2-((a-1)+q*(a+1))) := by grind
  have hbound' : 0≤2-((a-1)+q*(a+1)) := by
    have hz : a*0≤a*(2-((a-1)+q*(a+1))) := by grind
    exact Rat.le_of_mul_le_mul_left hz (by grind)
  grind

theorem tailBound (a q s : Rat) (hq : q<1)
    (hr : s=q*(a+1+s)) (hprod : q*a*a≤1) : s*(a-1)≤1 := by
  have heq : (1-q)*s = q*(a+1) := by grind
  have heq' : ((1-q)*s)*(a-1) = (q*(a+1))*(a-1) := congrArg (fun x : Rat => x*(a-1)) heq
  have h : (1-q)*(s*(a-1)) ≤ (1-q)*1 := by grind
  exact Rat.le_of_mul_le_mul_left h (by grind)

theorem spanFour (p s : Rat) (hp : p=3) (h : p*s≤1) (_hs : 0≤s) :
    p+2≤6-3*s := by subst p; grind

theorem span45 (p s : Rat) (hp : 3<p) (hp' : p≤4) (h : p*s≤1) :
    p+2<8-6*s := by
  have ht : 0 < (p-3)*(4-p+1) := Rat.mul_pos (by grind) (by grind)
  -- 6p-p^2-6 is positive on (3,4], since
  -- 6p-p^2-6 = 2+(p-2)*(4-p).
  have hh : 0 ≤ (p-2)*(4-p) := Rat.mul_nonneg (by grind) (by grind)
  have htarget : p*(p+2)<p*(8-6*s) := by grind
  exact Rat.lt_of_mul_lt_mul_left htarget (by grind)

theorem repeatedMinimumPeriod (a q : Rat) (ha : 2<a) (hq : 1/6≤q)
    (hprod : q*a*a≤1) (hperiod : a-2=q*a ∨ q*(a+1)≤a-2) : a-2=q*a := by
  have ht : (1/6:Rat)*(a*a)≤q*(a*a) :=
    Rat.mul_le_mul_of_nonneg_right hq (Rat.mul_nonneg (by grind) (by grind))
  have ha' : a<5/2 := by
    by_cases h : a<5/2
    · exact h
    have h' : 5/2≤a := by grind
    have hs : 25/4≤a*a := by
      have hh := Rat.mul_nonneg (show 0≤a-5/2 by grind) (show 0≤a+5/2 by grind)
      grind
    grind
  have hu : (1/6:Rat)*(a+1)≤q*(a+1) :=
    Rat.mul_le_mul_of_nonneg_right hq (by grind)
  grind

-- A finite subset-sum list for a repeated weight has at most
-- three pair sums, not four; for n=3 or n=4 this gives 6 or 12.
def repDigits (x : Nat) (tail : List Nat) : List Nat :=
  sums tail ++ (sums tail).map (x+·) ++ (sums tail).map (2*x+·)

theorem repeatedPair (x : Nat) (tail : List Nat) (d : Nat) :
    d ∈ sums (x::x::tail) ↔ d ∈ repDigits x tail := by
  simp only [sums, repDigits, List.map_append, List.map_map, List.mem_append, List.mem_map, Function.comp_apply]
  constructor <;> intro h
  · rcases h with (h|h)|(h|h)
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr h)
    · exact Or.inl (Or.inr h)
    · rcases h with ⟨y, hy, he⟩
      exact Or.inr ⟨y, hy, by omega⟩
  · rcases h with (h|h)|h
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr h)
    · rcases h with ⟨y, hy, he⟩
      exact Or.inr (Or.inr ⟨y, hy, by omega⟩)

theorem sums_length (xs : List Nat) : (sums xs).length=2^xs.length := by
  induction xs with
  | nil => decide
  | cons x ys ih => simp [sums, ih, Nat.pow_succ, Nat.mul_two]

theorem repeatedPair_length (x : Nat) (tail : List Nat) :
    (repDigits x tail).length=3*2^tail.length := by
  simp [repDigits, sums_length]
  omega

#print axioms tailBound
#print axioms spanFour
#print axioms span45
#print axioms repeatedMinimumPeriod
#print axioms repeatedPair
#print axioms sums_length
#print axioms repeatedPair_length
#print axioms no_small_subsum
#print axioms prefixTailGap
#print axioms span34
#print axioms span56
#print axioms longSpan
#print axioms distinctThree
#print axioms equalLarger
#print axioms exposedGap

end ParityRigidity92
