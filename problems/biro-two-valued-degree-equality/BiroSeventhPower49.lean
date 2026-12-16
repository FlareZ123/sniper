import Std

namespace BiroSeventhPower49

-- The old uniform gap lets the new argument stay in 0 < s=2w-e.
theorem band (e w : Int) (_old : 14*e <= 25*w+300)
    (_new : 7*w+200 < 4*e) :
    800 < w ∧ w+2 < e ∧ e < 2*w ∧ e+1 < 2*e-w ∧
    0 < 2*w-e ∧ 4*(2*w-e)+200<w ∧ 42 < 9*e-4*w+1 := by omega

theorem diagonalRanges (e w h t sig i : Int)
    (_old : 14*e<=25*w+300) (_new : 7*w+200<4*e)
    (_hh : h=2*e-w) (_ht : t=9*e-4*w) (_hs : sig=e-w)
    (_hi : 0<=i) :
    (i<e → t+1<5*h+i ∧ 5*h+i<2*t ∧
           t+1<6*h+i ∧ 6*h+i<2*t ∧
           t+1<7*h+i ∧ 7*h+i<2*t ∧
           t+1<9*h+i ∧ 9*h+i<3*t) ∧
    (i<w → 2*t+2<11*h+i ∧ 11*h+i<3*t ∧
           2*t+2<14*h+i ∧ 14*h+i<4*t) ∧
    (i<sig → t+1<5*h+3*e-7*i ∧ 5*h+3*e-7*i<2*t) ∧
    14*sig<t := by omega

theorem highWrap (e w j a b d : Int)
    (_old : 14*e<=25*w+300) (_new : 7*w+200<4*e)
    (_hj : 0<=j) (_ha : 0<=a) (_hb : 0<=b)
    (_ha' : 2*a=e+w-3*j) (_hb' : 2*b=e+w-j)
    (_hd : 0<=d) (_hd' : d<=w+2) :
    a<e ∧ b<e ∧ b=a+j ∧ d<e ∧
    5*d<9*e-4*w+1 ∧ 9*a<2*(9*e-4*w+1) ∧
    6*a<9*e-4*w+1 ∧ 5*b<9*e-4*w+1 := by omega

theorem highWrapSecond (e w j a b d p : Int)
    (_old : 14*e<=25*w+300) (_new : 7*w+200<4*e)
    (_hj : 0<=j) (_ha : 2*a=e+w-3*j) (_hb : 2*b=e+w-j)
    (_hp : 9*e-4*w+1<=p) (_gap : 9*a-5*d=p) : b+d<e := by omega

theorem highCommonRoot (e w j a b d r : Int)
    (_old : 14*e<=25*w+300) (_new : 7*w+200<4*e)
    (_ha : 2*a=e+w-3*j) (_hb : 2*b=e+w-j)
    (h5 : a=5*r) (h6 : b=6*r) (h9 : d=9*r) (_hd : d<=w+2) : False := by omega

theorem highResidual (e w j a b d ell sig : Int)
    (_old : 14*e<=25*w+300) (_new : 7*w+200<4*e)
    (_hj : 0<=j) (_ha : 2*a=e+w-3*j) (_hb : 2*b=e+w-j)
    (_hd : d<=w+2) (_hr : e<=a+d) (_hl : 0<=ell)
    (_hl' : 2*ell=3*w-e-j) (_hs : sig=e-w) :
    3*j<=3*w-e+4 ∧ j<sig ∧ ell<sig ∧ sig<w ∧
    11*j<9*e-4*w+1 ∧ 11*ell<9*e-4*w+1 ∧
    a+ell-w=w-2*j ∧ b+ell-w=w-j ∧
    2*(sig-j)>ell ∧ (sig<=j+ell → w-j<sig) := by omega

theorem highRootCount (j d sig wr roots ell : Int)
    (_hwr : wr<=j+d-sig) (_hroots : d-roots<=wr)
    (_hell : ell<2*(sig-j)) : ell<2*roots := by omega

theorem highBalancedRoot (m a : Int) (_hm : 0<m) (_ha : 0<=a)
    (_hlt : a<m) (_heq : 11*a=5*m) : 5<=a ∧ 11<=m := by omega

theorem highImpossibleConstant (e w h t sig : Int)
    (_hh : h=2*e-w) (_ht : t=9*e-4*w) (_hs : sig=e-w) :
    5*h+3*e-7*sig+42*h=10*t := by omega

theorem lowRanges (e w k q sig D d eps : Int)
    (_old : 14*e<=25*w+300) (_new : 7*w+200<4*e)
    (_hk : 0<=k) (_hk' : 3*k<=2*e+w) (_hq : 2*q=2*e+w-3*k)
    (_hs : sig=e-w) (hD : D=2*w-e+3)
    (_hd : 0<=d) (_hd' : d<=w+2) (_heps : 0<=eps) (_heps' : eps<=1) :
    0<4*e+w-5*k+4*eps ∧ 0<D ∧ D<w ∧ 14*D<9*e-4*w+1 ∧
    k+D-w<sig ∧ d+D-w<sig ∧ 2<sig ∧
    (q+D<sig → 14*q<9*e-4*w+1) := by omega

theorem lowPrecision (e w k q sig D d : Int)
    (_old : 14*e<=25*w+300) (_new : 7*w+200<4*e)
    (_hk : 0<=k) (_hk' : 3*k<=2*e+w) (_hq : 2*q=2*e+w-3*k)
    (_hs : sig=e-w) (hD : D=2*w-e+3)
    (_hd : 0<=d) (_hd' : d<=w+2) (_hr : sig<=q+D) :
    3*k<=7*w-2*e+6 := by omega

theorem lowCharacteristic (e w k D d : Int)
    (_old : 14*e<=25*w+300) (_new : 7*w+200<4*e)
    (_hk : 0<=k) (_hk' : 3*k<=2*e+w) (hD : D=2*w-e+3)
    (_hd : 0<=d) (_hd' : d<=w+2) :
    7*(k+D-w)+2*D<9*e-4*w+1 ∧
    7*(d+D-w)+2*D<9*e-4*w+1 ∧
    k+d<9*e-4*w+1 ∧ 2*(k+2*D)<9*e-4*w+1 ∧
    2*d<9*e-4*w+1 ∧ 9*D<9*e-4*w+1 := by omega

theorem lowTail (e w k sig D r : Int)
    (_old : 14*e<=25*w+300) (_new : 7*w+200<4*e)
    (_hk : 0<=k) (_hk' : 3*k<=2*e+w) (_hs : sig=e-w)
    (hD : D=2*w-e+3) (_hr : 0<=r) (_hr' : 14*r<=D) :
    5*r<w ∧ 9*r<w ∧ 4*r+k-w<sig ∧ 2<sig ∧ w+2<e := by omega

theorem lowZero (e w m rho eps : Int)
    (_old : 14*e<=25*w+300) (_new : 7*w+200<4*e)
    (_heps : 0<=eps) (_heps' : eps<=1) (_hm : m=e-w-eps)
    (_hr : 2*rho=2*e-w) : 0<m ∧ 0<=rho-m ∧ rho-m<m := by omega


-- Degree of the newly extracted seventh power and diagonal inversion.
theorem seventhDegree (e w k n rho h eps j7 : Int)
    (_old : 14*e<=25*w+300) (_new : 7*w+200<4*e)
    (_hk : 0<=k) (_hk' : 3*k<=2*e+w)
    (_hn : n=e+eps) (_hrho : 2*rho=2*e+k-w) (_hh : h=2*e-w)
    (_heps : 0<=eps) (_heps' : eps<=1) (_hj : j7<=n+rho-h) :
    2*j7<=k+w+2*eps ∧ j7<e := by omega

-- Three residuals give an exact rank-one symmetric 2x2 determinant.
theorem residualProgression (e w k sig D d5 d7 d9 eps a5 a7 a9 : Int)
    (_old : 14*e<=25*w+300) (_new : 7*w+200<4*e)
    (_hs : sig=e-w) (_hD : D=2*w-e+3)
    (_hk : 0<=k) (_hk' : 3*k<=7*w-2*e+6)
    (_h5 : d5=k) (_h7 : 2*d7<=k+w+2*eps) (_h9 : d9<=w+2)
    (_heps : 0<=eps) (_heps' : eps<=1)
    (_ha5 : a5<=d5+D-w) (_ha7 : a7<=d7+D-w) (_ha9 : a9<=d9+D-w) :
    a5<sig ∧ a7<sig ∧ a9<sig ∧ a5+a9<sig ∧ 2*a7<sig := by omega

-- A common factor leaves a rational ratio with half the old degree cost.
theorem ratioDegree (e w k sig D a b c v : Int)
    (_old : 14*e<=25*w+300) (_new : 7*w+200<4*e)
    (_hs : sig=e-w) (_hD : D=2*w-e+3)
    (_hk : 0<=k) (_hk' : 3*k<=7*w-2*e+6)
    (_ha : 0<=a) (_hb : 0<=b) (_hv : 0<=v) (_hc : v<=c)
    (_ha' : c+2*a<=D+2) (_hb' : c+2*b<=k+D-w) :
    D+a+b<sig-v ∧ 7*a+D<9*e-4*w+1 ∧ 7*b+D<9*e-4*w+1 := by omega

-- The exact seventh residual makes the rational seventh root a square.
theorem squareLift (e w k D d7 eps degV degW : Int)
    (_old : 14*e<=25*w+300) (_new : 7*w+200<4*e)
    (_hk : 0<=k) (_hk' : 3*k<=7*w-2*e+6)
    (_hD : D=2*w-e+3) (_hv : 0<=degV) (_hv' : 7*degV<=D)
    (_hd7 : 0<=d7) (_hd7' : 2*d7<=k+w+2*eps) (_heps : 0<=eps) (_heps' : eps<=1)
    (_hw : degW<=degV+k ∨ degW<=d7) :
    2*degW<9*e-4*w+1 ∧ 7*degV<9*e-4*w+1 := by omega

theorem ratio (e w t d : Int) (_ht : t=9*e-4*w) (_hd : d=7*e-3*w)
    (_h : 4*e<=7*w+200) : 37*t-200<=47*d := by omega

end BiroSeventhPower49

#print axioms BiroSeventhPower49.band
#print axioms BiroSeventhPower49.diagonalRanges
#print axioms BiroSeventhPower49.highWrap
#print axioms BiroSeventhPower49.highWrapSecond
#print axioms BiroSeventhPower49.highCommonRoot
#print axioms BiroSeventhPower49.highResidual
#print axioms BiroSeventhPower49.highRootCount
#print axioms BiroSeventhPower49.highBalancedRoot
#print axioms BiroSeventhPower49.highImpossibleConstant
#print axioms BiroSeventhPower49.lowRanges
#print axioms BiroSeventhPower49.lowPrecision
#print axioms BiroSeventhPower49.lowCharacteristic
#print axioms BiroSeventhPower49.lowTail
#print axioms BiroSeventhPower49.lowZero
#print axioms BiroSeventhPower49.ratio

#print axioms BiroSeventhPower49.seventhDegree
#print axioms BiroSeventhPower49.residualProgression
#print axioms BiroSeventhPower49.ratioDegree
#print axioms BiroSeventhPower49.squareLift
