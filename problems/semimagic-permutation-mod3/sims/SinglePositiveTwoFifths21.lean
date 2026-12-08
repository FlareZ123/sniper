import Std

/- Arithmetic cores of the two-fifths single-positive-template theorem.
   These do not formalize the polytope rounding lemma or entire lift. -/

theorem residualHeight21 (n h g : Int) (hh : 12 ≤ h)
    (hn : 5*h+20 ≤ 2*n) (hg : g=n-h) : h+6 ≤ g := by omega

theorem ordinaryRowScalar21 (n h p q z e zC L : Int)
    (hh : 12 ≤ h) (hp : 0 ≤ p) (hq : 0 ≤ q) (hz : 0 ≤ z)
    (hs : p+q+z=n) (hm : (q+2*z)%3=2)
    (hzC : z-1 ≤ zC) (hL : 3*L=q+2*z-2)
    (he : e=zC ∨ e=L) (heC : e≤zC) (heL : e≤L)
    (he0 : 0≤e) (hnex : ¬(q=0 ∧ z=1)) :
    2*p+h*q+h*e ≥ 2*(n-4)+2*h := by
  have hpos : 0 ≤ h := by omega
  have hA : 0 ≤ 3*h-6 := by omega
  have hB : 0 ≤ 2*h-6 := by omega
  by_cases hz0 : z=0
  · have hq2 : 2≤q := by omega
    have t := Int.mul_le_mul_of_nonneg_left hq2 (show 0≤h-2 by omega)
    have u := Int.mul_nonneg hpos he0
    grind
  · have hz1 : 1≤z := by omega
    have he2 : 2*z-2≤3*e := by omega
    have t := Int.mul_le_mul_of_nonneg_left he2 hpos
    by_cases hq0 : q=0
    · have hz4 : 4≤z := by omega
      have a := Int.mul_le_mul_of_nonneg_left hz4 hB
      grind
    · by_cases hq1 : q=1
      · have hz2 : 2≤z := by omega
        have he3 : 2*z-1≤3*e := by omega
        have a := Int.mul_le_mul_of_nonneg_left he3 hpos
        have b := Int.mul_le_mul_of_nonneg_left hz2 hB
        grind
      · have hq2 : 2≤q := by omega
        have a := Int.mul_le_mul_of_nonneg_left hq2 hA
        have b := Int.mul_le_mul_of_nonneg_left hz1 hB
        grind

theorem slack21 (n h : Int) (hn : 5*h+20 ≤ 2*n) :
    12 ≤ 2*(n-4)-5*h := by omega

theorem donorBound21 (h : Int) (hh : 12≤h) :
    h ≤ 3*(h-4)/2 := by omega

theorem lowColumnCount21 (n h L : Int) (hn : 5*h+20≤2*n)
    (hl : 2*(n-1+L)<7*h) : L<h := by omega

theorem Bquota21 (h g p q K : Int) (hh : 12≤h) (hg : h+6≤g)
    (hp : 0≤p) (hq : 0≤q) (hpq : p+q≤h)
    (hK : 3*K=g+4+p-q) : 0≤K ∧ K≤g ∧ p+2≤3*K := by omega

theorem negativeQuota21 (p q qB qC d : Int) (hp : 0≤p)
    (hb : 0≤qB ∧ qB≤1) (hc : qC=q-qB)
    (hd : 3*d=p-q+4) : 3≤qC+3*d := by omega

theorem completionC21 (h g P N R f : Int) (hh : 12≤h) (hg : h+6≤g)
    (hp : 0≤P) (hn : 0≤N) (hw : P+2*N≤2*h+2)
    (hr : R=P-N) (hu : R≤h+2) (hf : 3*f=g-4-R) : 0≤f ∧ f≤g := by omega

theorem templateMass21 (n k a f : Int) (hn : n=3*k)
    (ha : 0≤a ∧ a≤1) (hf : f-a=k-2) :
    1-a+2*f≤2*k-2 ∧ 2-n+3*(f-a)= -4 := by omega

#print axioms residualHeight21
#print axioms ordinaryRowScalar21
#print axioms slack21
#print axioms donorBound21
#print axioms lowColumnCount21
#print axioms Bquota21
#print axioms negativeQuota21
#print axioms completionC21
#print axioms templateMass21
