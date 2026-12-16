import Std

namespace Agent107.DeficitFive

theorem cut_gap_large (x y : Int) (hx : 9<=x) (hy : 9<=y) :
    9*(x+y-11)<x*y := by
  have h : 0 <= (x-9)*(y-9) := Int.mul_nonneg (by omega) (by omega)
  have he : (x-9)*(y-9)=x*y-9*(x+y)+81 := by grind
  omega

theorem cut_gap_small (x y : Int) (hx : 7<=x) (hy : 7<=y)
    (hq : x+y<=24) : 9*(x+y-11)<x*y := by
  have h : 0 <= (x-7)*(y-7) := Int.mul_nonneg (by omega) (by omega)
  have he : (x-7)*(y-7)=x*y-7*(x+y)+49 := by grind
  omega

-- A tight block of size 5+c, c<=7, covers at most 15c unordered pairs.
theorem block_pair_cap : (List.range 8).all (fun c => c==0 || (5+c)*(4+c)<=30*c) = true := by decide

-- Finite small-order obstruction to all components being too small.
theorem small_q_gap : (List.range 7).all (fun i =>
    let q := i+12
    q*(q-min 6 (q-7))>30*(q-11)) = true := by decide

theorem large_component_greedy (q a b : Nat)
    (hq : 25<=q) (ha : a<9) (hb : b<=8) :
    a+b<=16 ∧ 9<=q-(a+b) := by omega

theorem small_component_greedy (q a b : Nat)
    (hq : 19<=q) (ha : a<7) (hb : b<=6) :
    a+b<=12 ∧ 7<=q-(a+b) := by omega

-- At most s vertices of X can be used to repair Y-Hall deficiency.
theorem deficiency (p d nx ny : Nat)
    (h : p+d<=nx+ny) (hx : nx<=d+3) : p<=ny+3 := by omega

theorem forced_active (d x n : Nat) (hx : x=d+3) (hn : d+1<=n) :
    x-n<=2 := by omega

-- All fields: the symbolic 2-switch and 3-switch alternating forms are
-- represented here by their coefficient-level integer identities.
theorem pair_delta (a b c d : Int) : (a+b)-(a+c)-(d+b)+(d+c)=0 := by omega

theorem triple_delta (a b c d e f g : Int) :
    (a+c+e+g)-(a+c+f+g)-(a+d+e+g)+(a+d+f+g)
    -(b+c+e+g)+(b+c+f+g)+(b+d+e+g)-(b+d+f+g)=0 := by omega

#print axioms cut_gap_large
#print axioms cut_gap_small
#print axioms block_pair_cap
#print axioms small_q_gap
#print axioms large_component_greedy
#print axioms small_component_greedy
#print axioms deficiency
#print axioms forced_active
#print axioms pair_delta
#print axioms triple_delta
end Agent107.DeficitFive
