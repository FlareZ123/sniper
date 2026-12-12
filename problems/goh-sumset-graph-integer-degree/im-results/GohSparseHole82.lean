import Lean

theorem inverseBandSizes (p K b d u ell : Int)
    (hK : K>=0) (hp : p>=210*(K+2)) (hb : 70*b>3*p)
    (hd : 35*d>3*p) (hu : u>=2*d-1) (he : ell<=K) :
    b>=9*(ell+2) ∧ u>=29*(ell+2) ∧ d>K+1 := by omega

theorem sparseMajority (c q H d t : Int)
    (hc : c=q+1-H) (hband : c<2*d-30*H) (hq : q=d+t) :
    d-t>=29*H+2 := by omega

theorem greedyCoverCap (p q W n : Int)
    (hq : q>0) (hp : 3*p<35*q) (hW : W<=p)
    (hn : (n-2)*(q+2)<=2*(W-1)) : n<=25 := by
  by_cases h : n<=25
  · exact h
  · have h1 := Int.mul_nonneg (show 0<=n-26 by omega) (show 0<=q+2 by omega)
    grind

theorem greedyTwoCoverCap (p q W n : Int)
    (hq : q>0) (hp : 3*p<35*q) (hW : W<=p)
    (hn : (n-4)*(q+2)<=2*(W-2)) : n<=27 := by
  by_cases h : n<=27
  · exact h
  · have h1 := Int.mul_nonneg (show 0<=n-28 by omega) (show 0<=q+2 by omega)
    grind

theorem smallOuterTwoClusters (b d q t H s : Int)
    (hq : q=d+t) (hH : H>=1) (hb : b>300*H) (hcap : b<=3*t+1)
    (hmajor : d-t>=29*H+2) (hs : s>=b+2*q-1+min b (d+1)-27*H) :
    s>2*b+2*d-1 := by omega

theorem smallOuterThreeClusters (b d q t H s : Int)
    (hq : q=d+t) (hd : d>600*H) (hH : H>=1) (hb : b<=3*t+1)
    (hs : s>=b+3*q-3*H) : s>2*b+2*d-1 := by omega

theorem deficitOneSide (q d H G r : Int)
    (hH : H>=1) (hd : d>600*H) (hq : q>=d+H+1)
    (hG : G<=2*r+1) (hbad : 2*(G+H-1)>=q) : 2*r> 125*H := by omega

theorem deficitBothSide (d t H r : Int)
    (hH : H>=1) (hd : d>600*H) (ht : t<=25*H+1)
    (hr : r>=d-t-2) : 2*r>125*H := by omega

theorem deficitCoefficient (b0 d r H : Int)
    (hH : H>=1) (hd : d>600*H) (_hb : 0<b0) (hc : b0<=4*d)
    (hr : 2*r>125*H) : r*(2*d-1)>25*H*b0 := by
  have h1 := Int.mul_nonneg (show 0<=4*d-b0 by omega) (show 0<=25*H by omega)
  have h2 := Int.mul_pos (show 0<2*r-125*H by omega) (show 0<d by omega)
  have h3 := Int.mul_nonneg (show 0<=d-3 by omega) (show 0<=r by omega)
  have h4 := Int.mul_nonneg (show 0<=25*H by omega) (show 0<=d by omega)
  have h5 := Int.mul_nonneg (show 0<=2*d-5 by omega) (show 0<=r by omega)
  grind

theorem sparseBlockContradiction (b d H T n h v : Int)
    (hH : H>=1) (hb : b>300*H) (hd : d>600*H) (ht : T=d-1)
    (hn : n=2*(b+T)-H) (hb2 : b=n-h*T)
    (hh : h=2 ∨ (h>=3 ∧ v=2*T ∧ n=h*v)) : False := by
  rcases hh with hh | ⟨hh,hv,hnv⟩
  · subst h; omega
  · subst v
    have hn2 : n=2*(h*T) := by
      rw [hnv]
      simp [Int.mul_comm,Int.mul_left_comm,Int.mul_assoc]
    omega

#print axioms inverseBandSizes
#print axioms sparseMajority
#print axioms greedyCoverCap
#print axioms greedyTwoCoverCap
#print axioms smallOuterTwoClusters
#print axioms smallOuterThreeClusters
#print axioms deficitOneSide
#print axioms deficitBothSide
#print axioms deficitCoefficient
#print axioms sparseBlockContradiction
