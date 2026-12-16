import Std
set_option warningAsError true
set_option maxHeartbeats 1000000
namespace AllExceptions48

-- The numerical splitting step: one excess low-group vertex and l-1
-- higher-group vertices form the newly available label l at no extra cost.
theorem splitCost (l b x : Int) (hl : 2 ≤ l) (hb : l+1 ≤ b) (hx : 1 ≤ x) :
    (l-1)*(l-b)+(l-x) ≤ 0 := by
  have h := Int.mul_nonneg (a := l-1) (b := b-l-1) (by omega) (by omega)
  grind

theorem absentHighCapacity (p l : Int) (hl : 1 ≤ l ∧ l ≤ p+1) :
    (l-1)*l+2*(p-l+1)*(l-1) ≤ p*(p+1) := by
  have h := Int.mul_nonneg (a := p-l+1) (b := p-l+2) (by omega) (by omega)
  grind

theorem triangleGap (p r : Int) (hp : 1 ≤ p) (hr : p<r) :
    p*(p+1)+2*(r-p)<r*(r+1) := by
  have h := Int.mul_pos (a := r-p) (b := r+p-1) (by omega) (by omega)
  grind

-- Ordinary and weighted gap compression (weights 4 or 6).
theorem squareDrop (x y : Int) (h : x+3≤y) :
    (x+1)*(x+1)+(y-1)*(y-1)+4≤x*x+y*y := by grind

theorem boundaryCompression (x y d : Int) (h : x+4≤y) (hd : d≤6) :
    (x+1)*(x+1)+(y-1)*(y-1)-d*(y-1)≤x*x+y*y-d*y := by grind

-- Exact canonical deficit for one-block and two-block increments.
def delta1 (r q t d : Int) : Int :=
  let w := t+d-r
  d*(q-r+d+1) + (if w≤0 then -2*d*w else 2*w*(r+1-d)-d)

def largeA (r q t h : Int) : Int := r*q+2*t+h*(q+r-2*t-h+2)

theorem earlyNoWrap (r q t d : Int) (ht : t≤q+1) (hd : 0≤d) (hw : t+d≤r) :
    0≤delta1 r q t d := by
  simp [delta1, show t+d-r≤0 by omega]
  have h := Int.mul_nonneg (a := d) (b := q+r-d+1-2*t) hd (by omega)
  grind

theorem earlyWrap (r q t d : Int) (ht : t≤q+1) (hd : 0≤d ∧ d≤r) (hw : r<t+d) :
    0≤delta1 r q t d := by
  simp [delta1, show ¬t+d-r≤0 by omega]
  have h := Int.mul_nonneg (a := d) (b := q-r+d) (by omega) (by omega)
  have h2 := Int.mul_nonneg (a := 2*(t+d-r)) (b := r+1-d) (by omega) (by omega)
  grind

theorem largeEarly (r q t h : Int) (hr : 0≤r) (hq : 0≤q) (ht : 0≤t ∧ t≤q+2)
    (hh : 0≤h ∧ t+h≤r) : 0≤largeA r q t h := by
  unfold largeA
  have h1 := Int.mul_nonneg hr hq
  have h2 := Int.mul_nonneg (a := h) (b := q+r-2*t-h+2) (by omega) (by omega)
  grind

theorem extraWrapPositive (r q w h0 : Int) (_hr : 6≤r) (hq : 0≤q)
    (hw : 1≤w ∧ w<r) (hh : h0≤q+1) :
    1≤w*(q+r-w+3)-(r+h0) := by
  have h := Int.mul_nonneg (a := w-1) (b := q+r+2-w) (by omega) (by omega)
  grind

-- At the final residue t=r-1 only slack one can be deficient.
theorem lastResidue (r q d : Int) (_hr : 6≤r) (hq : 0≤q) (hd : 2≤d ∧ d≤r) :
    0≤delta1 r q (r-1) d := by
  simp [delta1, show ¬r-1+d-r≤0 by omega]
  have h1 := Int.mul_nonneg (a := d) (b := q) (by omega) hq
  have h2 := Int.mul_nonneg (a := d-2) (b := r-d) (by omega) (by omega)
  grind

theorem lastLargeA (r q : Int) (_hr : 6≤r) (hq : 0≤q) :
    0<largeA r q (r-1) 1 := by
  unfold largeA
  have h := Int.mul_nonneg (a := r+1) (b := q) (by omega) hq
  grind

-- For all q>=r-5 the large-slack variance estimate is nonnegative.
theorem varianceResidueBound (r t : Int) (hr : 7≤r) (_ht : 0≤t ∧ t<r) :
    t*(r-1-t)≤r*(r-5) := by
  have h1 : 0≤(2*t-r+1)*(2*t-r+1) := by
    by_cases h : 0≤2*t-r+1
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have h2 := Int.mul_nonneg (a := r-7) (b := 3*r+3) (by omega) (by omega)
  grind

theorem varianceResidueSix (t : Int) (ht : 0≤t ∧ t<6) : t*(5-t)≤6 := by
  have h : t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 ∨ t=5 := by omega
  rcases h with h|h|h|h|h|h <;> subst t <;> decide

theorem highNoWrap (r q t d : Int) (hq : r-5≤q) (hd : 4≤d) (hw : t+d≤r) :
    0≤delta1 r q t d := by
  simp [delta1, show t+d-r≤0 by omega]
  have h1 := Int.mul_nonneg (a := d) (b := q-r+d+1) (by omega) (by omega)
  have h2 := Int.mul_nonneg (a := 2*d) (b := r-t-d) (by omega) (by omega)
  grind

theorem highWrap (r q t d : Int) (hr : 6≤r) (hq : r-5≤q) (hd : 4≤d ∧ d≤r)
    (hw : r<t+d) : 0≤delta1 r q t d := by
  simp [delta1, show ¬t+d-r≤0 by omega]
  by_cases he : d=4
  · subst d
    have h1 := Int.mul_nonneg (a := 2*(t+4-r)-2) (b := r-3) (by omega) (by omega)
    grind
  · have h1 := Int.mul_nonneg (a := d) (b := q-r+d) (by omega) (by omega)
    have h2 := Int.mul_nonneg (a := 2*(t+d-r)) (b := r+1-d) (by omega) (by omega)
    grind

theorem highSmallClassify (r q t d : Int) (hr : 6≤r) (hq : r-5≤q)
    (ht : 0≤t ∧ t<r) (hd : 1≤d ∧ d≤3) (h : delta1 r q t d≤ -2) :
    t=r-d ∧ ((d=1 ∧ q≤r-4) ∨ (d=2 ∧ q≤r-4) ∨ (d=3 ∧ q=r-5)) := by
  have he : d=1 ∨ d=2 ∨ d=3 := by omega
  rcases he with he|he|he
  · subst d
    simp [delta1, show t+1-r≤0 by omega] at h
    omega
  · subst d
    by_cases hw : t+2-r≤0
    · simp [delta1, hw] at h
      omega
    · have htw : t=r-1 := by omega
      subst t
      simp [delta1, show ¬r-1+2-r≤0 by omega] at h
      grind
  · subst d
    by_cases hw : t+3-r≤0
    · simp [delta1, hw] at h
      omega
    · have htw : t=r-1 ∨ t=r-2 := by omega
      rcases htw with he|he <;> subst t <;> simp [delta1, show ¬(r-1+3-r≤0) by omega, show ¬(r-2+3-r≤0) by omega] at h <;> grind

theorem boundaryBefore (r q t s d : Int) (hs : s=r-t) (ht : t=q+2)
    (hd : 0≤d ∧ d≤s) : delta1 r q t d = d*(s-d-1) := by
  simp [delta1, show t+d-r≤0 by omega]
  grind

theorem boundaryNext (r q t s : Int) (hs : s=r-t) (ht : t=q+2) :
    delta1 r q t (s+1)=2*t-s-1 := by
  simp [delta1, show ¬t+(s+1)-r≤0 by omega]
  grind

theorem boundaryAfter (r q t s d : Int) (hs : s=r-t) (ht : t=q+2) (hd : s+2≤d ∧ d≤r)
    (hspos : 0≤s) : 0≤delta1 r q t d := by
  simp [delta1, show ¬t+d-r≤0 by omega]
  have h1 := Int.mul_nonneg (a := d) (b := q-r+d) (by omega) (by omega)
  have h2 := Int.mul_nonneg (a := 2*(t+d-r)) (b := r+1-d) (by omega) (by omega)
  grind

-- All possible boundary incidence rows, including the isolated (7,30) case.
theorem boundaryFourRows (B : Int) (hB : 7≤B) :
    2<4*(B-4) ∧ 2<1+(2*B-7) ∧ 2<2+2 ∧ 2<2+(2*B-6) := by omega

theorem boundaryFiveRows (B : Int) (hB : 10≤B) :
    3<5*(B-5) ∧ 3<1+(3*B-14) ∧ 3<2+(B-3) ∧ 3<2+(3*B-13) ∧
      3<3+(B-8) ∧ 3<3+(B-4) ∧ 3<3+(3*B-12) := by omega

-- Witness budgets for balanced deletions. The parity condition is
-- imposed by the paper's choice of the third part's offset j.
theorem oddWitnessBudget (B m j : Int) (hm : 1≤m) (hB : 2*m+4≤B) (hj : 2≤j ∧ j≤3) :
    m≤B-1-m ∧ m≤B-j-1 ∧ B-j-1≤m*((B-m)+(B-1-m)) := by
  have h := Int.mul_nonneg (a := m-1) (b := (B-m)+(B-1-m)) (by omega) (by omega)
  grind

theorem evenWitnessBudget (B m j : Int) (hm : 3≤m) (hB : 2*m+3≤B) (hj : 2≤j ∧ j≤3)
    (hj2 : j+1≤m) :
    m≤B-m ∧ B-m≤B-j-1 ∧ B-j-1≤(2*m-1)*(B-m) := by
  have h := Int.mul_nonneg (a := 2*m-3) (b := B-m) (by omega) (by omega)
  grind

theorem oddGap (m j : Int) (hm : 1≤m) (hj : 2≤j ∧ j≤3) :
    -2*(2*m+1)+m+j≤ -2 := by omega

theorem oddFirstGap (m j : Int) (hm : 3≤m) (hj : 2≤j ∧ j≤3) :
    -(2*m+1)+m+j≤ -1 := by omega

theorem evenGap (m j : Int) (hm : 3≤m) (hj : 2≤j ∧ j≤3) :
    -(2*m)+m-1+j≤ -1 := by omega

-- Exact exception-count sum, stated as the arithmetic-progression formula.
theorem countArithmetic (r : Int) :
    2*(r-5)*(r-3)-(r-6)*(r-5)=r*(r-5) := by grind

#print axioms splitCost
#print axioms absentHighCapacity
#print axioms triangleGap
#print axioms squareDrop
#print axioms boundaryCompression
#print axioms earlyNoWrap
#print axioms earlyWrap
#print axioms largeEarly
#print axioms extraWrapPositive
#print axioms lastResidue
#print axioms lastLargeA
#print axioms varianceResidueBound
#print axioms varianceResidueSix
#print axioms highNoWrap
#print axioms highWrap
#print axioms highSmallClassify
#print axioms boundaryBefore
#print axioms boundaryNext
#print axioms boundaryAfter
#print axioms boundaryFourRows
#print axioms boundaryFiveRows
#print axioms oddWitnessBudget
#print axioms evenWitnessBudget
#print axioms oddGap
#print axioms oddFirstGap
#print axioms evenGap
#print axioms countArithmetic
end AllExceptions48
