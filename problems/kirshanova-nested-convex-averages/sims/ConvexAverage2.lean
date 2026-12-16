import Std

/- Independent rational geometric certificate for the exact Kirshanova
   counterexample.  Real Lebesgue measure and integration are in the review. -/
namespace ConvexAverage2

abbrev Point := Rat × Rat

def K (z : Point) : Prop := -4 ≤ z.1 ∧ z.1 ≤ 4 ∧ -(1/16:Rat) ≤ z.2 ∧ z.2 ≤ 1/16

def L (z : Point) : Prop := -4 ≤ z.1 ∧ z.1 ≤ 4 ∧
  z.2 + 7*z.1/64 ≤ 1/2 ∧ z.2 - 7*z.1/64 ≤ 1/2 ∧
  -z.2 + 7*z.1/64 ≤ 1/2 ∧ -z.2 - 7*z.1/64 ≤ 1/2

def B (z : Point) : Prop := z.1*z.1 + z.2*z.2 ≤ 1

def Q (z : Point) : Prop := -(3/4:Rat) ≤ z.1 ∧ z.1 ≤ 3/4 ∧ -(2/5:Rat) ≤ z.2 ∧ z.2 ≤ 2/5

def Strip (z : Point) : Prop := -1 ≤ z.1 ∧ z.1 ≤ 1 ∧ -(1/16:Rat) ≤ z.2 ∧ z.2 ≤ 1/16

def opposite (z : Point) : Point := (-z.1,-z.2)

def mix (t : Rat) (z w : Point) : Point := (t*z.1+(1-t)*w.1,t*z.2+(1-t)*w.2)

theorem nested (z : Point) : K z → L z := by
  unfold K L
  grind

theorem symmetricK (z : Point) : K z → K (opposite z) := by
  unfold K opposite
  grind

theorem symmetricL (z : Point) : L z → L (opposite z) := by
  unfold L opposite
  grind

theorem mixUpper (t x y c : Rat) (ht : 0 ≤ t) (ht' : t ≤ 1) (hx : x ≤ c) (hy : y ≤ c) : t*x+(1-t)*y ≤ c := by
  have h1 : t*x ≤ t*c := Rat.mul_le_mul_of_nonneg_left hx ht
  have h2 : (1-t)*y ≤ (1-t)*c := Rat.mul_le_mul_of_nonneg_left hy (by grind)
  have he : t*c+(1-t)*c = c := by grind
  grind

theorem mixLower (t x y c : Rat) (ht : 0 ≤ t) (ht' : t ≤ 1) (hx : c ≤ x) (hy : c ≤ y) : c ≤ t*x+(1-t)*y := by
  have h1 : t*c ≤ t*x := Rat.mul_le_mul_of_nonneg_left hx ht
  have h2 : (1-t)*c ≤ (1-t)*y := Rat.mul_le_mul_of_nonneg_left hy (by grind)
  have he : t*c+(1-t)*c = c := by grind
  grind

theorem convexK (t : Rat) (z w : Point) (ht : 0 ≤ t) (ht' : t ≤ 1) : K z → K w → K (mix t z w) := by
  intro ⟨a,b,c,d⟩ ⟨e,f,g,h⟩
  exact ⟨mixLower t _ _ _ ht ht' a e,mixUpper t _ _ _ ht ht' b f,mixLower t _ _ _ ht ht' c g,mixUpper t _ _ _ ht ht' d h⟩

theorem convexL (t : Rat) (z w : Point) (ht : 0 ≤ t) (ht' : t ≤ 1) : L z → L w → L (mix t z w) := by
  intro ⟨a,b,c,d,e,f⟩ ⟨g,h,i,j,k,l⟩
  have h1 := mixUpper t _ _ _ ht ht' c i
  have h2 := mixUpper t _ _ _ ht ht' d j
  have h3 := mixUpper t _ _ _ ht ht' e k
  have h4 := mixUpper t _ _ _ ht ht' f l
  refine ⟨mixLower t _ _ _ ht ht' a g,mixUpper t _ _ _ ht ht' b h,?_,?_,?_,?_⟩
  all_goals unfold mix; dsimp; grind

theorem innerL (z : Point) : Q z → L z := by
  unfold Q L
  grind

theorem squareBound (x c : Rat) (hl : -c ≤ x) (hu : x ≤ c) : x*x ≤ c*c := by
  have h : 0 ≤ (c-x)*(c+x) := Rat.mul_nonneg (by grind) (by grind)
  have he : (c-x)*(c+x)=c*c-x*x := by grind
  grind

theorem innerB (z : Point) : Q z → B z := by
  intro ⟨a,b,c,d⟩
  have h1 := squareBound _ _ a b
  have h2 := squareBound _ _ c d
  unfold B
  grind

theorem squareNonneg (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total : (0:Rat) ≤ x ∨ x ≤ 0) with h|h
  · exact Rat.mul_nonneg h h
  · have h1 : 0 ≤ -x := by grind
    have h2 := Rat.mul_nonneg h1 h1
    have he : (-x)*(-x)=x*x := by grind
    grind

theorem ballCoord (x y : Rat) (h : x*x+y*y ≤ 1) : -1 ≤ x ∧ x ≤ 1 := by
  have hy := squareNonneg y
  have hx : x*x ≤ 1 := by grind
  constructor
  · by_cases hn : -1 ≤ x
    · exact hn
    · have hh : 1 < -x := by grind
      have hp : 0 < -x := by grind
      have h1 := Rat.mul_lt_mul_of_pos_left hh hp
      have he : (-x)*(-x)=x*x := by grind
      grind
  · by_cases hn : x ≤ 1
    · exact hn
    · have hh : 1 < x := by grind
      have hp : 0 < x := by grind
      have h1 := Rat.mul_lt_mul_of_pos_left hh hp
      grind

theorem stripBound (z : Point) : K z → B z → Strip z := by
  intro ⟨_,_,a,b⟩ h
  have hh := ballCoord _ _ h
  exact ⟨hh.1,hh.2,a,b⟩

theorem ballGap (a b : Rat) (ha : a ≤ 1/4) (hb : 6/5 ≤ b) : 1/60 ≤ b/(9/2) - a/1 := by
  grind

theorem gaussianGap (A D a b : Rat) (hD : D ≤ 1) (hDA : 55/2176 ≤ D-A)
    (ha : a ≤ A) (hb : (1-9/20000)*D ≤ b) : 0 < b-a := by
  grind

theorem profileGap (u v : Rat) (hu : 7/8 ≤ u) (hv : v ≤ 8/17) : (55/2176:Rat) ≤ (1/4)*(1/2)*(1/2)*(u-v) := by
  grind

#print axioms mixUpper
#print axioms mixLower
#print axioms squareBound
#print axioms squareNonneg
#print axioms ballCoord
#print axioms nested
#print axioms symmetricK
#print axioms symmetricL
#print axioms convexK
#print axioms convexL
#print axioms innerL
#print axioms innerB
#print axioms stripBound
#print axioms ballGap
#print axioms gaussianGap
#print axioms profileGap
end ConvexAverage2
