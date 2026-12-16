import Std
namespace BoundaryApery15

theorem cosetBound (m q g t : Nat) (hm : m = g*q) (hm2 : m = 2*t+4) (ht : 2 ≤ t) (hq : t+1 ≤ q) (hg : 2 ≤ g) : g = 2 := by
  by_cases h : g = 2
  · exact h
  · have h3 : 3 ≤ g := by omega
    have hp := Nat.mul_le_mul h3 hq
    omega

theorem doubleJumpImpossible (a b x y z : Int) (_h0 : 0 < a) (h1 : 2*a+b ≥ 1) (h2 : y ≥ x+a) (h3 : z ≥ y+a) (h4 : z=x-b) : False := by omega

theorem shortWrapImpossible (a q d1 d2 C B : Int) (ha : a ≤ q) (hd : 0 < d1) (hC : C=a+q) (hD : d1+d2=C+B) : d2 ≠ 2*q+B := by omega

theorem shortDoubleOverlap (d1 d2 : Int) (h : 0 < d1) : d2=2*d1 → d2≠d1 := by omega

theorem oneShortCyclic (a p q d C B : Int) (hC : C=2*p) (hq : q=2*p-a) (hd : 2*d=C+B) : (d=a-p) ↔ (d=B+p+q) := by omega

theorem oneShortCyclePositive (s q B w : Int) (_hs : 0 < s) (hw : w=s*(B+2*q)) (he : B+2*q=0) : w=0 := by simp [he] at hw; exact hw

theorem descendingTail (a r p q C : Int) (hr : r<a) (_hp : p≤r) (hC : C=p+r) (hq : C=a+q) : q<p := by omega

theorem secondTailImpossible (a b c p r q C : Int) (hq : q<c) (h1 : C=a+q) (h2 : C=b+q) (h3 : C=c+q) (hp : p=c) (hr : r=c) (h4 : C=p+min b r) : False := by omega

theorem firstWrapNoOrdinary (a b p q C B : Int) (h1 : C=a+q) (h2 : C=b+p) (h3 : a=p+q+B) (h4 : C+B≥1) : p<2*a ∧ q<a+b := by omega

theorem secondWrapNoOrdinary (a b q C B : Int) (h1 : C=a+q) (h2 : b=2*q+B) (h3 : C+B≥1) : q<a+b := by omega

theorem wrapBounds (a b c r p q C B : Int) (_ha : 0 < a) (h1 : C=a+q) (h2 : C=b+p) (h3 : C=c+r) (hr : r≥2*a) (hp : p≥b+a) (_hq : q≥c+a) (hB : C+B≥1) : r+q+B>C-1-q ∧ 2*p+B>C-1-q ∧ p+q+B>C-1-p ∧ 2*q+B>C-1-r := by omega

theorem oddAtomCount (q A D t n : Nat) (hq : q=t+2) (ha : q-2≤A) (hd : D≤t) (hn : n=1+A+t-D) : n≥t+1 := by omega

theorem oddDecompAtomCount (q E O A : Nat) (hq : 4≤q) (he : q-1≤E+2) (ho : 1≤O) (ha : A=E+O) : q-2≤A := by omega

#print axioms cosetBound
#print axioms doubleJumpImpossible
#print axioms shortWrapImpossible
#print axioms shortDoubleOverlap
#print axioms oneShortCyclic
#print axioms oneShortCyclePositive
#print axioms descendingTail
#print axioms secondTailImpossible
#print axioms firstWrapNoOrdinary
#print axioms secondWrapNoOrdinary
#print axioms wrapBounds
#print axioms oddAtomCount
#print axioms oddDecompAtomCount
end BoundaryApery15
