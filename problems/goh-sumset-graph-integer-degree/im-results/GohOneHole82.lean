import Lean

-- Scalar arithmetic only. Group and geometric bridges are in the manuscript.
theorem inverseHalfHull (p m b d s u : Int)
    (hp : p=2*m-1) (hs : s<=2*b+2*d-1) (hu : u>=2*d-1)
    (hpu : p=s+u) : s-b+1<=m := by omega

theorem oneComponentEnvelope (q H b d s hl : Int)
    (hq : q>=d+H+1) (hhl : hl>=d-H)
    (hs : s>=2*b+q+hl-2) : s>=2*b+2*d-1 := by omega

theorem fullBlockContradiction (b d H T n h v : Int)
    (hb : b>0) (hH : H>=0) (hT : T>=0)
    (hn : n=2*(b+T+H)) (hb2 : b=n-h*T)
    (hh : h=2 ∨ (h>=3 ∧ v=2*T ∧ n=h*v)) : False := by
  rcases hh with hh | ⟨hh,hv,hnv⟩
  · subst h; omega
  · subst v
    have hn2 : n = 2*(h*T) := by
      rw [hnv]
      simp [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]
    have ht0 : T=0 := by omega
    subst T
    simp at hb2 hn2
    omega

theorem extendedWitnessDifference (d j : Int)
    (hd : d>=5) (hj : j>=1) (hjd : j<=d-1) :
    2*d*d-9*d+2+2*j*(2*d-j)+3*j>0 := by
  have h1 := Int.mul_nonneg (show 0<=d by omega) (show 0<=2*d-9 by omega)
  have h2 := Int.mul_nonneg (show 0<=j by omega) (show 0<=2*d-j by omega)
  grind

theorem oneHoleMargins (q d hl : Int)
    (hq : q<=2*d-2) (hhl : hl>=d-1) : 2*hl>=q := by omega

theorem k1FullBandCap (b d q G J : Int)
    (hd : d>=4) (hq : q>=d+2) (hb : b<=4*d)
    (hj : J>=2*d-1) (hG : 2*G>=(J-1)*q) : G>=b := by
  have h1 := Int.mul_nonneg (show 0<=J-2*d+1 by omega) (show 0<=q by omega)
  have h2 := Int.mul_nonneg (show 0<=2*d-2 by omega) (show 0<=q-d-2 by omega)
  have h3 := Int.mul_nonneg (show 0<=d-4 by omega) (show 0<=d+1 by omega)
  grind

theorem k2HoleLoss (b d q G J : Int)
    (hq : q>=d+2) (hd : d>=4) (hj : J>=4)
    (hG : 2*G>=(J-2)*q) : G-J>=min b (d+1)-3 := by
  have h1 := Int.mul_nonneg (show 0<=J-4 by omega) (show 0<=q-2 by omega)
  grind

theorem k2SmallPool (b d q t s : Int)
    (hq : q=d+t) (ht : t>=2) (hm : t<=d-2) (hb : b<=3*t+1)
    (hs : s>=b+2*q-3+min b (d+1)) : s>=2*b+2*d-1 := by omega

theorem k2SmallPoolEquality (b d q t s : Int)
    (hq : q=d+t) (ht : t>=2) (hm : t<=d-2) (hb : b<=3*t+1)
    (hs : s>=b+2*q-3+min b (d+1)) (he : s=2*b+2*d-1) :
    t=d-2 ∧ b=3*t+1 := by omega

theorem k3SmallPool (b d q t s : Int)
    (hq : q=d+t) (hd : d>=4) (hb : b<=3*t+1) (hs : s>=b+3*q-3) :
    s>2*b+2*d-1 := by omega

theorem k1LargeCap (p m d b0 : Int)
    (hp : p=2*m-1) (hd : d>=35) (hpd : 3*p<=35*d) (hb : b0=m-2*d) : b0<=4*d := by omega

theorem k1LargeBothRoomy (d t r : Int)
    (hd : d>=35) (ht : t>=2) (hr : r>=d-t-2) :
    5*(t-2)+2*r>50 := by omega

theorem k1LargeOneSide (b0 d q r G : Int)
    (hd : d>=35) (hq : q>=d+2) (hb0 : 0<b0) (hbd : b0<=4*d)
    (hr : r>=1) (hG : G<=2*r+1) :
    2*G*b0 < r*q*(2*d-1) := by
  have h1 := Int.mul_nonneg (show 0<=6*r-2*G by omega) (show 0<=b0 by omega)
  have h2 := Int.mul_nonneg (show 0<=4*d-b0 by omega) (show 0<=6*r by omega)
  have h3 := Int.mul_nonneg (show 0<=q-d-2 by omega) (show 0<=2*d-1 by omega)
  have h4 := Int.mul_nonneg (show 0<=d-35 by omega) (show 0<=2*d-21 by omega)
  have h5 : q*(2*d-1)>24*d := by grind
  have h6 := Int.mul_pos hr (show 0<q*(2*d-1)-24*d by omega)
  grind

#print axioms inverseHalfHull
#print axioms oneComponentEnvelope
#print axioms fullBlockContradiction
#print axioms extendedWitnessDifference
#print axioms oneHoleMargins
#print axioms k1FullBandCap
#print axioms k2HoleLoss
#print axioms k2SmallPool
#print axioms k2SmallPoolEquality
#print axioms k3SmallPool
#print axioms k1LargeCap
#print axioms k1LargeBothRoomy
#print axioms k1LargeOneSide
