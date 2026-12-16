import Std

/- Finite arithmetic consequences of the adjacent-pair inequality.
   These do not assert that every feasible scalar profile is a strategy. -/
abbrev pairFeasibleExact (p r : Fin 2) (x y : Fin 8) : Prop :=
  p.val <= x.val ∧ r.val <= y.val ∧ x.val <= 6+p.val ∧ y.val <= 6+r.val ∧
  (7-x.val)*(7-y.val) <= 2*((7-x.val)+(7-y.val)) +
    min (7-x.val+p.val-1) (7-y.val+r.val-1)

theorem pair_min_four : ∀ (p r : Fin 2) (x y : Fin 8),
    pairFeasibleExact p r x y → 4 <= x.val+y.val := by decide

theorem both_miss_tight : ∀ (x y : Fin 8),
    pairFeasibleExact 0 0 x y → x.val+y.val=4 →
    (x.val=0 ∧ y.val=4) ∨ (x.val=4 ∧ y.val=0) := by decide

/- x_i and y_i are the two directed success marginals at site i.
   A sole central hit is at 0. For the other central orientations rotate. -/
theorem sole_hit_star (x0 x1 x2 x3 y0 y1 y2 y3 : Int)
    (nn : 0<=x0 ∧ 0<=x1 ∧ 0<=x2 ∧ 0<=x3 ∧
          0<=y0 ∧ 0<=y1 ∧ 0<=y2 ∧ 0<=y3)
    (e0 : 4<=x0+y1) (e1 : 4<=x1+y2)
    (e2 : 4<=x2+y3) (e3 : 4<=x3+y0)
    (t1 : x1+y2=4 → (x1=0 ∧ y2=4) ∨ (x1=4 ∧ y2=0))
    (t2 : x2+y3=4 → (x2=0 ∧ y3=4) ∨ (x2=4 ∧ y3=0))
    (u0 : 5<=y3+x1) (u1 : 5<=y0+x2) (u3 : 5<=y2+x0) :
    18<=x0+x1+x2+x3+y0+y1+y2+y3 := by
  by_cases h : 18<=x0+x1+x2+x3+y0+y1+y2+y3
  · exact h
  have b : x0+x1+x2+x3+y0+y1+y2+y3 <= 17 := by omega
  by_cases a1 : x1+y2=4
  · rcases t1 a1 with h1|h1
    · by_cases a2 : x2+y3=4
      · rcases t2 a2 with h2|h2 <;> omega
      · omega
    · by_cases a2 : x2+y3=4
      · rcases t2 a2 with h2|h2 <;> omega
      · omega
  · have a2 : x2+y3=4 := by omega
    rcases t2 a2 with h2|h2 <;> omega

theorem adjacent_double_star (x0 x1 x2 x3 y0 y1 y2 y3 : Int)
    (nn : 0<=x0 ∧ 0<=x1 ∧ 0<=x2 ∧ 0<=x3 ∧
          0<=y0 ∧ 0<=y1 ∧ 0<=y2 ∧ 0<=y3)
    (e0 : 4<=x0+y1) (e1 : 4<=x1+y2)
    (e2 : 4<=x2+y3) (e3 : 4<=x3+y0)
    (t2 : x2+y3=4 → (x2=0 ∧ y3=4) ∨ (x2=4 ∧ y3=0))
    (u0 : 5<=y3+x1) (u1 : 5<=y0+x2) :
    17<=x0+x1+x2+x3+y0+y1+y2+y3 := by
  by_cases h : 17<=x0+x1+x2+x3+y0+y1+y2+y3
  · exact h
  have a2 : x2+y3=4 := by omega
  rcases t2 a2 with h2|h2 <;> omega

#print axioms pair_min_four
#print axioms both_miss_tight
#print axioms sole_hit_star
#print axioms adjacent_double_star
