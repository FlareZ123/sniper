import Std

namespace AnchoredMetric24

-- A threshold clause excludes a whole forbidden orthant, not just its corner.
def Forward (inc : Bool) (a x : Int) : Prop :=
  if inc then a ≤ x else x ≤ a

def OrientedMonotone (inc : Bool) (f : Int → Int) : Prop :=
  ∀ a x, Forward inc a x → f a ≤ f x

theorem forward_refl (inc : Bool) (x : Int) : Forward inc x x := by
  cases inc <;> simp [Forward]

theorem bad_orthant (F G : Int → Int) (incF incG : Bool)
    (hF : OrientedMonotone incF F) (hG : OrientedMonotone incG G)
    (x y a b : Int) (h : G b < F a) :
    Forward incF a x → Forward incG y b → ¬ F x ≤ G y := by
  intro hx hy hxy
  have h1 := hF a x hx
  have h2 := hG y b hy
  omega

theorem threshold_clauses_iff (D E : Int → Prop) (F G : Int → Int)
    (incF incG : Bool) (hF : OrientedMonotone incF F)
    (hG : OrientedMonotone incG G) (x y : Int) (hx : D x) (hy : E y) :
    F x ≤ G y ↔
      ∀ a b, D a → E b → G b < F a →
        ¬ (Forward incF a x ∧ Forward incG y b) := by
  constructor
  · intro h a b ha hb hab hc
    exact bad_orthant F G incF incG hF hG x y a b hab hc.1 hc.2 h
  · intro h
    by_cases hxy : F x ≤ G y
    · exact hxy
    · have hb : G y < F x := by omega
      exact False.elim (h x y hx hy hb ⟨forward_refl incF x, forward_refl incG y⟩)

-- Negative caps are allowed: they model an absent pendant-edge exposure.
theorem depth_difference_iff (A B delta : Int) :
    (∃ i j : Int, 0 ≤ i ∧ i ≤ A ∧ 0 ≤ j ∧ j ≤ B ∧ i-j = delta) ↔
      max delta 0 ≤ A ∧ max (-delta) 0 ≤ B := by
  constructor
  · rintro ⟨i,j,hi,hA,hj,hB,hd⟩
    omega
  · rintro ⟨hA,hB⟩
    by_cases h : 0 ≤ delta
    · refine ⟨delta,0,h,?_,by omega,?_,by omega⟩ <;> omega
    · refine ⟨0,-delta,by omega,?_,by omega,?_,by omega⟩ <;> omega

-- A fixed anchor row determines y as a signed affine function of x.
theorem rank_one_sum (P Q : Int → Prop) (C : Int) :
    (∃ x y : Int, P x ∧ Q y ∧ x+y=C) ↔ ∃ x : Int, P x ∧ Q (C-x) := by
  constructor
  · rintro ⟨x,y,hx,hy,h⟩
    have he : y = C-x := by omega
    exact ⟨x,hx,he ▸ hy⟩
  · rintro ⟨x,hx,hy⟩
    exact ⟨x,C-x,hx,hy,by omega⟩

theorem rank_one_diff (P Q : Int → Prop) (C : Int) :
    (∃ x y : Int, P x ∧ Q y ∧ x-y=C) ↔ ∃ x : Int, P x ∧ Q (x-C) := by
  constructor
  · rintro ⟨x,y,hx,hy,h⟩
    have he : y = x-C := by omega
    exact ⟨x,hx,he ▸ hy⟩
  · rintro ⟨x,hx,hy⟩
    exact ⟨x,x-C,hx,hy,by omega⟩

-- With a fixed sum/difference constant, the other row fixes both coordinates
-- as affine functions of only its own right side, with the parity obstruction.
theorem rank_two_anchor (P Q : Int → Prop) (C D : Int) :
    (∃ x y : Int, P x ∧ Q y ∧ x+y=C ∧ x-y=D) ↔
      (C+D)%2=0 ∧ P ((C+D)/2) ∧ Q ((C-D)/2) := by
  constructor
  · rintro ⟨x,y,hx,hy,hs,hd⟩
    have hx' : x=(C+D)/2 := by omega
    have hy' : y=(C-D)/2 := by omega
    exact ⟨by omega,hx' ▸ hx,hy' ▸ hy⟩
  · rintro ⟨h,hx,hy⟩
    exact ⟨(C+D)/2,(C-D)/2,hx,hy,by omega,by omega⟩

-- A sentinel strictly beyond every queried upper bound models no successor.
theorem successor_interval (A : Int → Prop) (L U q sentinel : Int)
    (hU : U < sentinel)
    (hmem : q = sentinel ∨ A q ∧ L ≤ q)
    (hmin : ∀ a, A a → L ≤ a → q ≤ a) :
    (¬ ∃ a, A a ∧ L ≤ a ∧ a ≤ U) ↔ U < q := by
  constructor
  · intro h
    rcases hmem with he | ⟨ha,hL⟩
    · omega
    · by_cases hq : U < q
      · exact hq
      · exact False.elim (h ⟨q,ha,hL,by omega⟩)
  · intro h
    rintro ⟨a,ha,hLa,haU⟩
    have := hmin a ha hLa
    omega

theorem successor_monotone (A : Int → Prop) (L M q r sentinel : Int)
    (hLM : L ≤ M) (hq : q ≤ sentinel)
    (hr : r = sentinel ∨ A r ∧ M ≤ r)
    (hmin : ∀ a, A a → L ≤ a → q ≤ a) : q ≤ r := by
  rcases hr with he | ⟨ha,hrM⟩
  · omega
  · exact hmin r ha (by omega)

-- Every even-coefficient affine intercept has fixed parity when the coordinate
-- of a mark has been reduced to a fixed parity class.
theorem affine_parity (C k w : Int) : (C+2*(k*w))%2=C%2 := by omega

theorem affine_half (C k w : Int) : (C+2*(k*w))/2=C/2+k*w := by omega

-- An exterior query has a tent distance profile on a geodesic half.
-- It cannot increase away from an interior retained mark on BOTH sides.
theorem tent_no_valley (A B D l v r : Int) (hl : l < v) (hr : v < r) :
    ¬ (min (l+A) (D-l+B) = min (v+A) (D-v+B)+(v-l) ∧
       min (r+A) (D-r+B) = min (v+A) (D-v+B)+(r-v)) := by
  intro h
  omega

def zabs (x : Int) : Int := if 0 ≤ x then x else -x

-- An interior query has an absolute-value profile; the only possible valley
-- of maximal distance differences has its center at the query itself.
theorem abs_no_valley (q l v r : Int) (hl : l < v) (hr : v < r) (hq : q ≠ v) :
    ¬ (zabs (l-q) = zabs (v-q)+(v-l) ∧
       zabs (r-q) = zabs (v-q)+(r-v)) := by
  intro h
  unfold zabs at h
  omega

end AnchoredMetric24

#print axioms AnchoredMetric24.threshold_clauses_iff
#print axioms AnchoredMetric24.depth_difference_iff
#print axioms AnchoredMetric24.rank_one_sum
#print axioms AnchoredMetric24.rank_one_diff
#print axioms AnchoredMetric24.rank_two_anchor
#print axioms AnchoredMetric24.successor_interval
#print axioms AnchoredMetric24.successor_monotone
#print axioms AnchoredMetric24.affine_parity
#print axioms AnchoredMetric24.affine_half

#print axioms AnchoredMetric24.tent_no_valley
#print axioms AnchoredMetric24.abs_no_valley
