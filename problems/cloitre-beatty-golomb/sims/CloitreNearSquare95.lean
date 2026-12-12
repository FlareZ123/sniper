import Std

namespace CloitreNearSquare95

-- Use independent rational parameters b and e (the real application is
-- b=|sqrt(r)-s| and e=b^2). The ordered-arithmetic proof does not
-- assume any irrational square root belongs to Rat.
def frac (x : Rat) : Rat := x - (x.floor : Rat)
def rot (a x : Rat) (k : Nat) : Rat := frac (x+(k:Rat)*a)
def firstReturn (a w x : Rat) (k : Nat) (y : Rat) : Prop :=
  0 < k ∧ rot a x k = y ∧ 0 ≤ y ∧ y < w ∧
  ∀ j : Nat, 0 < j → j < k → w ≤ rot a x j

theorem fracBounds (x : Rat) : 0 ≤ frac x ∧ frac x < 1 := by
  unfold frac
  have h := Rat.floor_le x
  have h' := Rat.lt_floor_add_one x
  rw [Rat.intCast_add, Rat.intCast_one] at h'
  grind

theorem fracOfIntShift (x y : Rat) (m : Int) (h : x = y+(m:Rat))
    (hy : 0 ≤ y) (hy' : y < 1) : frac x = y := by
  have hlow : (m:Rat) ≤ x := by grind
  have hhigh : x < ((m+1:Int):Rat) := by
    rw [Rat.intCast_add, Rat.intCast_one]
    grind
  have h1 := (Rat.le_floor_iff).mpr hlow
  have h2 := (Rat.floor_lt_iff).mpr hhigh
  have he : x.floor = m := by omega
  unfold frac
  rw [he]
  grind

theorem rotShift (a x : Rat) (n k : Nat) :
    rot a (rot a x n) k = rot a x (n+k) := by
  unfold rot frac
  have h : x+(n:Rat)*a - ((x+(n:Rat)*a).floor:Rat) + (k:Rat)*a =
      (x+((n+k:Nat):Rat)*a) + ((-(x+(n:Rat)*a).floor:Int):Rat) := by
    rw [Rat.natCast_add, Rat.intCast_neg]
    grind
  rw [h, Rat.floor_add_intCast, Rat.intCast_add, Rat.intCast_neg]
  grind

theorem rot0 (a x : Rat) (h0 : 0 ≤ x) (h1 : x < 1) : rot a x 0 = x := by
  unfold rot
  apply fracOfIntShift _ _ 0 <;> grind

theorem rotAt (a x y : Rat) (k : Nat) (m : Int)
    (h : x+(k:Rat)*a = y+(m:Rat)) (h0 : 0 ≤ y) (h1 : y < 1) :
    rot a x k = y := fracOfIntShift _ _ m h h0 h1

-- A second return to an enclosing interval is the next possible
-- return to the smaller interval, if the first one missed it.
theorem restrictReturn {a b w x y : Rat} {n : Nat}
    (h : firstReturn a b x n y) (hwb : w ≤ b) (hyw : y < w) :
    firstReturn a w x n y := by
  rcases h with ⟨hn,he,h0,_,hp⟩
  refine ⟨hn,he,h0,hyw,?_⟩
  intro j hj hjn
  exact Rat.le_trans hwb (hp j hj hjn)

theorem concatReturn {a b w x y z : Rat} {n k : Nat}
    (h1 : firstReturn a b x n y) (h2 : firstReturn a b y k z)
    (hwb : w ≤ b) (hymiss : w ≤ y) (hzhit : z < w) :
    firstReturn a w x (n+k) z := by
  rcases h1 with ⟨hn,he,_,_,hp⟩
  rcases h2 with ⟨hk,he2,hz0,_,hp2⟩
  refine ⟨by omega,?_,hz0,hzhit,?_⟩
  · rw [←rotShift,he,he2]
  intro j hj hjnk
  by_cases hjn : j < n
  · exact Rat.le_trans hwb (hp j hj hjn)
  by_cases hje : j = n
  · rw [hje,he]; exact hymiss
  have heq : j=n+(j-n) := by omega
  conv => rhs; rw [heq, ←rotShift, he]
  exact Rat.le_trans hwb (hp2 (j-n) (by omega) (by omega))

theorem concatThree {a b w x y z v : Rat} {n k l : Nat}
    (h1 : firstReturn a b x n y) (h2 : firstReturn a b y k z)
    (h3 : firstReturn a b z l v) (hwb : w ≤ b)
    (hymiss : w ≤ y) (hzmiss : w ≤ z) (hvhit : v < w) :
    firstReturn a w x (n+k+l) v := by
  rcases h1 with ⟨hn,he,_,_,hp⟩
  have h23 := concatReturn h2 h3 hwb hzmiss hvhit
  rcases h23 with ⟨hkl,he23,hv0,_,hp23⟩
  refine ⟨by omega,?_,hv0,hvhit,?_⟩
  · rw [Nat.add_assoc,←rotShift,he,he23]
  intro j hj hjnkl
  by_cases hjn : j < n
  · exact Rat.le_trans hwb (hp j hj hjn)
  by_cases hje : j = n
  · rw [hje,he]; exact hymiss
  have heq : j=n+(j-n) := by omega
  conv => rhs; rw [heq,←rotShift,he]
  exact hp23 (j-n) (by omega) (by omega)

-- Negative step, 2*s*b=1-e. No return at any smaller positive time.
theorem plusBaseBefore (s j : Nat) (b e x : Rat) (hs : 0<s)
    (hb : 0<b) (he : 0<e) (hb1 : b<1)
    (hrel : (2*(s:Rat))*b=1-e)
    (hx : 0≤x) (hxb : x<b) (hj : 0<j) (hjs : j<2*s) :
    b ≤ rot (-b) x j := by
  have hj1 : (1:Rat) ≤ (j:Rat) := Rat.natCast_le_natCast.mpr (by omega : 1≤j)
  have hj2 : (j:Rat)+1 ≤ 2*(s:Rat) := by
    have h := Rat.natCast_le_natCast.mpr (by omega : j+1≤2*s)
    rw [Rat.natCast_add, Rat.natCast_mul] at h
    exact h
  have hmul1 := Rat.mul_le_mul_of_nonneg_right hj1 (Rat.le_of_lt hb)
  have hmul2 := Rat.mul_le_mul_of_nonneg_right hj2 (Rat.le_of_lt hb)
  have hlow : b≤x+1-(j:Rat)*b := by grind
  have hhigh : x+1-(j:Rat)*b<1 := by grind
  have heq : rot (-b) x j = x+1-(j:Rat)*b := by
    apply rotAt _ _ _ _ (-1)
    · grind
    · grind
    · exact hhigh
  rw [heq]
  exact hlow

theorem plusBaseA (s : Nat) (b e x : Rat) (hs : 0<s)
    (hb : 0<b) (he : 0<e) (heb : e<b) (hb1 : b<1)
    (hrel : (2*(s:Rat))*b=1-e)
    (hx : 0≤x) (hxb : x<b-e) :
    firstReturn (-b) b x (2*s) (x+e) := by
  refine ⟨by omega,?_,by grind,by grind,?_⟩
  · apply rotAt _ _ _ _ (-1)
    · rw [Rat.natCast_mul]; grind
    · grind
    · grind
  intro j hj hjs
  exact plusBaseBefore s j b e x hs hb he hb1 hrel hx (by grind) hj hjs

theorem plusBaseB (s : Nat) (b e x : Rat) (hs : 0<s)
    (hb : 0<b) (he : 0<e) (heb : e<b) (hb1 : b+e<1)
    (hrel : (2*(s:Rat))*b=1-e)
    (hx : b-e≤x) (hxb : x<b) :
    firstReturn (-b) b x (2*s+1) (x+e-b) := by
  refine ⟨by omega,?_,by grind,by grind,?_⟩
  · apply rotAt _ _ _ _ (-1)
    · rw [Rat.natCast_add, Rat.natCast_mul]; grind
    · grind
    · grind
  intro j hj hjs
  by_cases hj2 : j=2*s
  · rw [hj2]
    have heq : rot (-b) x (2*s) = x+e := by
      apply rotAt _ _ _ _ (-1)
      · rw [Rat.natCast_mul]; grind
      · grind
      · grind
    rw [heq]; grind
  · exact plusBaseBefore s j b e x hs hb he (by grind) hrel (by grind) hxb hj (by omega)

-- Positive step, 2*s*b=1+e. All smaller positive iterates
-- (before 2*s-1) lie outside [0,b).
theorem minusBaseBefore (s j : Nat) (b e x : Rat) (hs : 1<s)
    (hb : 0<b) (he : 0<e) (heb : e<b)
    (hrel : (2*(s:Rat))*b=1+e)
    (hx : 0≤x) (hxb : x<b) (hj : 0<j) (hjs : j<2*s-1) :
    b ≤ rot b x j := by
  have hj1 : (1:Rat) ≤ (j:Rat) := Rat.natCast_le_natCast.mpr (by omega : 1≤j)
  have hj2 : (j:Rat)+2 ≤ 2*(s:Rat) := by
    have h := Rat.natCast_le_natCast.mpr (by omega : j+2≤2*s)
    rw [Rat.natCast_add, Rat.natCast_mul] at h
    exact h
  have hmul1 := Rat.mul_le_mul_of_nonneg_right hj1 (Rat.le_of_lt hb)
  have hmul2 := Rat.mul_le_mul_of_nonneg_right hj2 (Rat.le_of_lt hb)
  have heq : rot b x j = x+(j:Rat)*b := by
    apply rotAt _ _ _ _ 0 <;> grind
  rw [heq]
  grind

theorem minusBaseB (s : Nat) (b e x : Rat) (hs : 1<s)
    (hb : 0<b) (he : 0<e) (heb : e<b) (hb1 : b+e<1)
    (hrel : (2*(s:Rat))*b=1+e)
    (hx : b-e≤x) (hxb : x<b) :
    firstReturn b b x (2*s-1) (x+e-b) := by
  have hc : ((2*s-1:Nat):Rat) = 2*(s:Rat)-1 := by
    have h : (2*s-1)+1=2*s := by omega
    have h' := congrArg (fun n : Nat => (n:Rat)) h
    rw [Rat.natCast_add,Rat.natCast_mul] at h'
    grind
  refine ⟨by omega,?_,by grind,by grind,?_⟩
  · apply rotAt _ _ _ _ 1
    · rw [hc]; grind
    · grind
    · grind
  intro j hj hjs
  exact minusBaseBefore s j b e x hs hb he heb hrel (by grind) hxb hj hjs

theorem minusBaseA (s : Nat) (b e x : Rat) (hs : 1<s)
    (hb : 0<b) (he : 0<e) (heb : e<b) (hb1 : b<1)
    (hrel : (2*(s:Rat))*b=1+e)
    (hx : 0≤x) (hxb : x<b-e) :
    firstReturn b b x (2*s) (x+e) := by
  refine ⟨by omega,?_,by grind,by grind,?_⟩
  · apply rotAt _ _ _ _ 1
    · rw [Rat.natCast_mul]; grind
    · grind
    · grind
  intro j hj hjs
  by_cases hj2 : j=2*s-1
  · rw [hj2]
    have hc : ((2*s-1:Nat):Rat) = 2*(s:Rat)-1 := by
      have h : (2*s-1)+1=2*s := by omega
      have h' := congrArg (fun n : Nat => (n:Rat)) h
      rw [Rat.natCast_add,Rat.natCast_mul] at h'
      grind
    have heq : rot b x (2*s-1) = x+1+e-b := by
      apply rotAt _ _ _ _ 0
      · rw [hc]; grind
      · grind
      · grind
    rw [heq]
    have hs2 : (2:Rat) ≤ 2*(s:Rat) := by
      have h := Rat.natCast_le_natCast.mpr (by omega : 2≤2*s)
      rw [Rat.natCast_mul] at h
      exact h
    have hm := Rat.mul_le_mul_of_nonneg_right hs2 (Rat.le_of_lt hb)
    grind
  · exact minusBaseBefore s j b e x hs hb he heb hrel hx (by grind) hj (by omega)

-- The actual cluster return maps, including the first-return property
-- and all half-open boundary assignments, proved with linear relations.
theorem plusClusterReturn (s : Nat) (b e w x : Rat) (hs : 0<s)
    (hb : 0<b) (he : 0<e) (heb : e<b) (hb1 : b+e<1)
    (hrel : (2*(s:Rat))*b=1-e)
    (hw1 : b-e<w) (hw2 : w<b) (hw3 : e<w)
    (hx : 0≤x) (hxw : x<w) :
    (x<w-e ∧ firstReturn (-b) w x (2*s) (x+e)) ∨
    (b-e≤x ∧ firstReturn (-b) w x (2*s+1) (x+e-b)) ∨
    (w-e≤x ∧ x<b-e ∧ firstReturn (-b) w x (4*s+1) (x+2*e-b)) := by
  by_cases h : x<w-e
  · exact Or.inl ⟨h, restrictReturn (plusBaseA s b e x hs hb he heb (by grind) hrel hx (by grind)) (by grind) (by grind)⟩
  by_cases h' : b-e≤x
  · exact Or.inr (Or.inl ⟨h', restrictReturn (plusBaseB s b e x hs hb he heb hb1 hrel h' (by grind)) (by grind) (by grind)⟩)
  right; right
  refine ⟨by grind,by grind,?_⟩
  have h1 := plusBaseA s b e x hs hb he heb (by grind) hrel hx (by grind : x<b-e)
  have h2 := plusBaseB s b e (x+e) hs hb he heb hb1 hrel (by grind) (by grind)
  have h3 := concatReturn h1 h2 (by grind : w≤b) (by grind : w≤x+e) (by grind : (x+e)+e-b<w)
  have hk : 2*s+(2*s+1)=4*s+1 := by omega
  have hv : (x+e)+e-b=x+2*e-b := by grind
  rw [hk,hv] at h3
  exact h3

theorem minusClusterReturn (s : Nat) (b e w x : Rat) (hs : 1<s)
    (hb : 0<b) (he : 0<e) (heb : e<b) (hb1 : b+e<1)
    (hrel : (2*(s:Rat))*b=1+e)
    (hw1 : b-2*e<w) (hw2 : w<b-e) (hw3 : e<w)
    (hx : 0≤x) (hxw : x<w) :
    (x<w-e ∧ firstReturn b w x (2*s) (x+e)) ∨
    (b-2*e≤x ∧ firstReturn b w x (4*s-1) (x+2*e-b)) ∨
    (w-e≤x ∧ x<b-2*e ∧ firstReturn b w x (6*s-1) (x+3*e-b)) := by
  by_cases h : x<w-e
  · exact Or.inl ⟨h, restrictReturn (minusBaseA s b e x hs hb he heb (by grind) hrel hx (by grind)) (by grind) (by grind)⟩
  have h1 := minusBaseA s b e x hs hb he heb (by grind) hrel hx (by grind)
  by_cases h' : b-2*e≤x
  · right; left
    refine ⟨h',?_⟩
    have h2 := minusBaseB s b e (x+e) hs hb he heb hb1 hrel (by grind) (by grind)
    have h3 := concatReturn h1 h2 (by grind : w≤b) (by grind : w≤x+e) (by grind : (x+e)+e-b<w)
    have hk : 2*s+(2*s-1)=4*s-1 := by omega
    have hv : (x+e)+e-b=x+2*e-b := by grind
    rw [hk,hv] at h3
    exact h3
  · right; right
    refine ⟨by grind,by grind,?_⟩
    have h2 := minusBaseA s b e (x+e) hs hb he heb (by grind) hrel (by grind) (by grind)
    have h3 := minusBaseB s b e ((x+e)+e) hs hb he heb hb1 hrel (by grind) (by grind)
    have h4 := concatThree h1 h2 h3 (by grind : w≤b) (by grind : w≤x+e) (by grind : w≤(x+e)+e) (by grind : ((x+e)+e)+e-b<w)
    have hk : 2*s+2*s+(2*s-1)=6*s-1 := by omega
    have hv : ((x+e)+e)+e-b=x+3*e-b := by grind
    rw [hk,hv] at h4
    exact h4

#print axioms fracBounds
#print axioms rotShift
#print axioms concatReturn
#print axioms concatThree
#print axioms plusBaseA
#print axioms plusBaseB
#print axioms minusBaseA
#print axioms minusBaseB
#print axioms plusClusterReturn
#print axioms minusClusterReturn

end CloitreNearSquare95
