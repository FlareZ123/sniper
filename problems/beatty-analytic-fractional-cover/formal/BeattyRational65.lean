import Std

-- Degree-six example: the cubic has the required three real-root sign intervals.
def cub65 (s t : Rat) : Rat := 2*t^3+s*t^2+2*t-s

theorem six_cubic_signs (s : Rat) (hs : 7 <= s) :
    0 < cub65 s (-2) ∧ cub65 s (-1) < 0 ∧ cub65 s 0 < 0 ∧ 0 < cub65 s 1 := by
  simp [cub65]
  grind

theorem six_scale (u : Rat) (h : 49 <= u) :
    49*(1+u) <= 50*u ∧ 50*u < 50*(1+u) := by grind

-- Finite valuation obstruction for {a,b,a+b,a-b}.
def order65 (m a : Int) : Prop := a=0 ∨ a=m ∨ a= -m

theorem b2_disjoint (m a b : Int) (hm : 0 < m)
    (_ha : order65 m a) (hb : order65 m b)
    (hp : order65 m (a+b)) (hn : order65 m (a-b)) : a=0 ∨ b=0 := by
  unfold order65 at *
  omega

-- A binary pair swap sends the difference of pair coefficients to both slots.
theorem pair_swap_difference (a b : Bool) :
    ((a != b), (b != a)) = if a != b then (true,true) else (false,false) := by
  cases a <;> cases b <;> decide

theorem pair_constant_killed (a b : Bool) (h : a=b) :
    (a != b) = false := by simp [h]

-- Four nonzero valuations distributed as two entries per pair have just two sign types.
theorem four_sign_types (a b c d : Int)
    (ha : a=1 ∨ a= -1) (hb : b=1 ∨ b= -1)
    (hc : c=1 ∨ c= -1) (hd : d=1 ∨ d= -1)
    (hs : a+b+c+d=0) :
    (a= -b ∧ c= -d) ∨ (a=b ∧ c=d ∧ a= -c) := by omega

-- The complement-of-edge argument on an odd cycle.
theorem complement_cycle_odd (k deg : Nat) (h : deg <= k)
    (hk : k%2=1) (hd : deg%2=0) : (k-deg)%2=1 := by omega

-- Deformed-cosine inverse relation with zero slope has even total exponent.
theorem zero_slope_even (p n : Int) (h : p-n=0) : (p+n)%2=0 := by omega

#print axioms six_cubic_signs
#print axioms six_scale
#print axioms b2_disjoint
#print axioms pair_swap_difference
#print axioms pair_constant_killed
#print axioms four_sign_types
#print axioms complement_cycle_odd
#print axioms zero_slope_even
