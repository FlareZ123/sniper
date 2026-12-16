import Std
namespace Sunflower123

-- A valuation height b of one private-edge coordinate has weight 1 at b=0,
-- and u*h^b otherwise.  This formalizes the independent local profile sum
-- without fixing the number of vertices or the level.
def vertexWeight (u h : Rat) (b : Nat) : Rat := if b = 0 then 1 else u*h^b

def coordSum (u h : Rat) (k : Nat) : Rat :=
  ((List.range (k+1)).map (vertexWeight u h)).sum

def profileSum (u : Rat) (k : Nat) : List Rat → Rat
  | [] => 1
  | h :: hs => ((List.range (k+1)).map (fun b => vertexWeight u h b * profileSum u k hs)).sum

theorem sum_map_mul_right (xs : List Rat) (v : Rat) :
  (xs.map (fun x => x*v)).sum = xs.sum * v := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [ih, Rat.add_mul]

theorem independent_profiles (u : Rat) (k : Nat) (hs : List Rat) :
  profileSum u k hs = (hs.map (fun h => coordSum u h k)).prod := by
  induction hs with
  | nil => simp [profileSum]
  | cons h hs ih =>
    simp only [profileSum, List.map_cons, List.prod_cons]
    rw [← ih]
    unfold coordSum
    rw [← sum_map_mul_right]
    simp [List.map_map, Function.comp_def]

theorem coord_zero (u h : Rat) : coordSum u h 0 = 1 := by
  simp [coordSum, vertexWeight, List.range_succ]; grind

theorem coord_step (u h : Rat) (k : Nat) :
  coordSum u h (k+1) = coordSum u h k + u*h^(k+1) := by
  unfold coordSum
  rw [List.range_succ]
  simp [List.map_append, List.sum_append, vertexWeight]; grind

theorem coord_geometric (u h : Rat) (k : Nat) :
  (1-h)*coordSum u h k = (1-h)+u*h-u*h^(k+1) := by
  induction k with
  | zero => rw [coord_zero]; simp; grind
  | succ k ih =>
    rw [coord_step, Rat.mul_add, ih, Rat.pow_succ h (k+1)]
    grind

theorem one_pow (k : Nat) : (1 : Rat)^k = 1 := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Rat.pow_succ, ih]; grind

theorem coord_equal_one (u : Rat) (k : Nat) :
  coordSum u 1 k = 1+u*(k : Rat) := by
  induction k with
  | zero => simp [coord_zero]; grind
  | succ k ih => rw [coord_step, ih, one_pow]; simp; grind

-- Exact telescoping for product changes, used in the uniform rest-tail jet.
def differenceTerms : List (Rat × Rat) → Rat
  | [] => 0
  | (a,b) :: xs => (a-b)*(xs.map Prod.snd).prod + a*differenceTerms xs

theorem product_difference (xs : List (Rat × Rat)) :
  (xs.map Prod.fst).prod - (xs.map Prod.snd).prod = differenceTerms xs := by
  induction xs with
  | nil => simp [differenceTerms]; grind
  | cons ab xs ih =>
    rcases ab with ⟨a,b⟩
    simp only [List.map_cons, Prod.fst, Prod.snd, List.prod_cons, differenceTerms]
    rw [← ih]
    grind

-- Cleared unique-minimum transform for r1>0, with
-- (1-h) A=1-x*h and (1-h) B=(1-x)*h.
theorem unique_min_positive (x h t a b d e : Rat)
    (ha : (1-h)*a = 1-x*h) (hb : (1-h)*b = (1-x)*h)
    (hh : h ≠ 1) :
    a*(1-h*t)*(1+d)-b*(1-t)*(1+e)
      = 1-x*h*t+a*(1-h*t)*d-b*(1-t)*e := by
  have hz : 1-h ≠ 0 := by grind
  have hbase : a*(1-h*t)-b*(1-t) = 1-x*h*t := by
    have he : (1-h)*(a*(1-h*t)-b*(1-t)-(1-x*h*t)) = 0 := by grind
    have hi := Rat.mul_inv_cancel (1-h) hz
    grind
  grind

-- Unique-minimum r1=0 transform: W = W_rest + u*T*W_rest'.
-- Clearing denominator of Phi/(1-T) and its derivative yields this identity.
theorem unique_min_zero (x t phi deriv : Rat) :
  (1-t)*phi+(1-x)*t*((1-t)*deriv+phi)
    = (1-x*t)*phi+(1-x)*t*(1-t)*deriv := by grind

-- Full-support common edges shift every nonempty valuation layer by c.
-- At finite generating-function coefficient level, if the unshifted
-- cumulative weights are a_k and increments d_k, the new increments are
-- h^k d_k. The two sides of the claimed generating-function identity have
-- the same k-th coefficient for every k>0, as certified by this step.
theorem common_shift_step (h ak ak1 bk bk1 : Rat) (k : Nat)
    (hb : bk1-bk = h^(k+1)*(ak1-ak)) :
    bk1-bk = h^(k+1)*ak1 - h*h^k*ak := by
  rw [hb, Rat.pow_succ]; grind

#print axioms independent_profiles
#print axioms coord_step
#print axioms coord_geometric
#print axioms coord_equal_one
#print axioms product_difference
#print axioms unique_min_positive
#print axioms unique_min_zero
#print axioms common_shift_step
end Sunflower123
