import Std
open Lean.Grind

namespace MedialTwoCubic115

-- Algebra of the 0/1 singular and missing events and the centered root count.
theorem root_formula (a : Int) (s b : Bool)
    (hb : b = true -> s = true)
    (ha : a = if s then (if b then 0 else 3) else 1) :
    3 * (if b then 1 else 0) = 2 * (if s then 1 else 0) - (a-1) := by
  cases s <;> cases b <;> simp_all <;> omega

theorem joint_expansion (b0 b1 u0 u1 t0 t1 e0 e1 : Rat)
    (h0 : 3*b0 = 2*u0-t0+e0) (h1 : 3*b1 = 2*u1-t1+e1) :
    9*b0*b1 = 4*u0*u1 - 2*u0*t1 - 2*u1*t0 + t0*t1 +
      e0*(2*u1-t1) + e1*(2*u0-t0) + e0*e1 := by
  grind

-- Two forced-neighbor sets in one pool must have large common membership.
theorem twin_forced_overlap (n a b pool inter err : Nat)
    (ha : n ≤ 3*a+err) (hb : n ≤ 3*b+err)
    (hp : 2*pool ≤ n+err) (hi : a+b ≤ pool+inter) :
    n ≤ 6*inter+7*err := by
  omega

theorem twin_impossible (n a b pool inter err r : Nat)
    (ha : n ≤ 3*a+err) (hb : n ≤ 3*b+err)
    (hp : 2*pool ≤ n+err) (hi : a+b ≤ pool+inter)
    (hr : inter ≤ r) (hn : 6*r+7*err < n) : False := by
  have := twin_forced_overlap n a b pool inter err ha hb hp hi
  omega

-- Singularity counts with negligible joint mass imply complementarity.
theorem complementary_count (both only0 only1 neither n err : Nat)
    (h : both+only0+only1+neither=n)
    (h0 : n ≤ 2*(both+only0)+err)
    (h1 : n ≤ 2*(both+only1)+err)
    (hb : both ≤ err) : both+neither ≤ 3*err := by omega

-- A doubly stochastic row with maximum entry >1/2 has a unique such entry.
theorem unique_majority (x y : Rat) (hx : x>1/2) (hy : y>1/2)
    (h : x+y≤1) : False := by grind

-- Two opposite corners determine the remaining corners uniquely.
def Adj {K : Type} (a b : K × K) : Prop := a.1=b.1 ∨ a.2=b.2

theorem diagonal_rectangle_unique {K : Type} (a b c d : K × K)
    (h1 : a.1 ≠ b.1) (h2 : a.2 ≠ b.2)
    (hc1 : Adj a c) (hc2 : Adj b c)
    (hd1 : Adj a d) (hd2 : Adj b d) (hcd : c ≠ d) :
    (c=(a.1,b.2) ∧ d=(b.1,a.2)) ∨
    (c=(b.1,a.2) ∧ d=(a.1,b.2)) := by
  unfold Adj at *
  rcases hc1 with h | h <;> rcases hc2 with i | i <;>
    rcases hd1 with j | j <;> rcases hd2 with k | k <;> grind

-- A clique through two distinct points on a horizontal line stays on it.
theorem horizontal_clique {K : Type} (a b c : K × K)
    (h : a.1=b.1) (hne : a.2≠b.2)
    (ha : Adj a c) (hb : Adj b c) : c.1=a.1 := by
  unfold Adj at *
  grind

theorem vertical_clique {K : Type} (a b c : K × K)
    (h : a.2=b.2) (hne : a.1≠b.1)
    (ha : Adj a c) (hb : Adj b c) : c.2=a.2 := by
  unfold Adj at *
  grind

-- Adjacency across perpendicular target lines uses their intersection.
theorem perpendicular_adjacency {K : Type} (a b : K × K) (x y : K)
    (ha : a.1=x) (hb : b.2=y) (h : Adj a b) :
    a=(x,y) ∨ b=(x,y) := by
  unfold Adj at *
  grind

#print axioms root_formula
#print axioms joint_expansion
#print axioms twin_forced_overlap
#print axioms twin_impossible
#print axioms complementary_count
#print axioms unique_majority
#print axioms diagonal_rectangle_unique
#print axioms horizontal_clique
#print axioms vertical_clique
#print axioms perpendicular_adjacency
end MedialTwoCubic115
