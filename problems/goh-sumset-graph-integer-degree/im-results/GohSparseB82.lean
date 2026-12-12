import Lean

theorem sparseBCover (p L n : Int)
    (hp : p>0) (hL : 70*L>3*p)
    (hn : (n-2)*(L+1)<=2*p) : n<=50 := by
  by_cases h : n<=50
  · exact h
  · have h1 := Int.mul_nonneg (show 0<=n-51 by omega) (show 0<=L+1 by omega)
    grind

theorem sparseBSize (p H d u : Int)
    (hH : H>=1) (hp : p>=100000*H) (hd : 35*d>3*p) (hu : u>=d) :
    u>50*H ∧ d-51*H>=3 := by omega

theorem sparseBRobust (p H b bp d dp s sp : Int)
    (hH : H>=1) (hp : p>=100000*H) (hb : b>=0) (hbp : bp>=b)
    (hdp : dp>=0) (hd : d<=dp+51*H) (hs : 35*s>=12*p)
    (hsb : 2*b<=s) (hsp : sp>=0) (hss : sp<=s+50*H)
    (hgap : 10000*bp*dp<=(421*p+10000)*sp) : 70*b*d<3*p*s := by
  have hp0 : 0<p := by omega
  have hs0 : 0<s := by omega
  have h1 := Int.mul_nonneg (show 0<=bp-b by omega) hdp
  have h2 := Int.mul_nonneg (show 0<=p-100000 by omega) hsp
  have h3 := Int.mul_nonneg (show 0<=501*s-500*sp by omega) (show 0<=4211*p by omega)
  have h4 := Int.mul_nonneg (show 0<=dp+51*H-d by omega) hb
  have h5 := Int.mul_nonneg (show 0<=s-2*b by omega) (show 0<=H by omega)
  have h6 := Int.mul_nonneg (show 0<=p-100000*H by omega) (show 0<=s by omega)
  have h7 := Int.mul_pos hp0 hs0
  grind

#print axioms sparseBCover
#print axioms sparseBSize
#print axioms sparseBRobust
