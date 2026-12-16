import Std

namespace OrientationCube17

def endpoint (lo hi : Nat) (f : Nat → Bool) (i : Nat) : Nat :=
  i + if f i then hi else lo

theorem twoValueUnique (D : Nat → Prop) (lo hi : Nat) (hlt : lo < hi)
    (f g : Nat → Bool)
    (ifn : ∀ i j, D i → D j → endpoint lo hi f i = endpoint lo hi f j → i=j)
    (ign : ∀ i j, D i → D j → endpoint lo hi g i = endpoint lo hi g j → i=j)
    (fg : ∀ i, D i → ∃ j, D j ∧ endpoint lo hi f i = endpoint lo hi g j)
    (gf : ∀ i, D i → ∃ j, D j ∧ endpoint lo hi g i = endpoint lo hi f j) :
    ∀ i, D i → f i = g i := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro di
    cases fi : f i <;> cases gi : g i
    · rfl
    · obtain ⟨j,dj,hj⟩ := fg i di
      cases gj : g j
      · have he : i+lo=j+lo := by simpa [endpoint,fi,gj] using hj
        have eq : i=j := by omega
        subst j
        simp [gi] at gj
      · have he : i+lo=j+hi := by simpa [endpoint,fi,gj] using hj
        have lt : j<i := by omega
        have fj := ih j lt dj
        have ee : endpoint lo hi f i = endpoint lo hi f j := by
          simpa [endpoint,fj] using hj
        have eq := ifn i j di dj ee
        omega
    · obtain ⟨j,dj,hj⟩ := gf i di
      cases fj : f j
      · have he : i+lo=j+lo := by simpa [endpoint,gi,fj] using hj
        have eq : i=j := by omega
        subst j
        simp [fi] at fj
      · have he : i+lo=j+hi := by simpa [endpoint,gi,fj] using hj
        have lt : j<i := by omega
        have gj := ih j lt dj
        have ee : endpoint lo hi g i = endpoint lo hi g j := by
          simpa [endpoint,gj] using hj
        have eq := ign i j di dj ee
        omega
    · rfl

theorem swapMoment (i j x y : Int) :
    (j*x+i*y)-(i*x+j*y) = (j-i)*(x-y) := by
  simp [Int.sub_mul, Int.mul_sub]
  omega

theorem strictSwapMoment (i j x y : Int) (hij : i<j) (hyx : y<x) :
    i*x+j*y < j*x+i*y := by
  have p := Int.mul_pos (show 0<j-i by omega) (show 0<x-y by omega)
  have he := swapMoment i j x y
  omega

theorem extremes (i j x y : Nat) (hij : i<j) (hyx : y<x) :
    i+y<i+x ∧ i+y<j+y ∧ i+x<j+x ∧ j+y<j+x := by omega

theorem equalExtremes (a b c d : Nat) (hab : a<b) (hcd : c<d)
    (h1 : a=c ∨ a=d) (h2 : b=c ∨ b=d) : a=c ∧ b=d := by omega

theorem momentExpansion (i d : Int) : (i+d)*(i+d)=i*i+d*d+2*(i*d) := by
  simp [Int.mul_add, Int.mul_comm]
  omega

theorem firstDisjointPartner (i j k x y : Nat) (hkj : k<j)
    (h : i+x<k ∨ j+y<k) : i<k := by omega

theorem blockingContradiction (a b r : Nat) (hab : a<b)
    (ha : r<a) (hb : b<r) : False := by omega

theorem orientationDistanceOneSwap (i j x y : Int) (hij : i<j) (hyx : y<x)
    (hm : j*x+i*y=i*x+j*y) : False := by
  have h := strictSwapMoment i j x y hij hyx
  omega

#print axioms twoValueUnique
#print axioms swapMoment
#print axioms strictSwapMoment
#print axioms extremes
#print axioms equalExtremes
#print axioms momentExpansion
#print axioms firstDisjointPartner
#print axioms blockingContradiction
#print axioms orientationDistanceOneSwap
end OrientationCube17
