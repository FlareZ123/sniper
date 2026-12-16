import Std

namespace BiroThreeWronskians49

-- The old uniform gap lets the new argument stay in 0 < s=2w-e.
theorem band (e w : Int) (_old : 5*e <= 9*w+100)
    (_new : 25*w+300 < 14*e) :
    100 < w ∧ w+2 < e ∧ e < 2*w ∧ e+1 < 2*e-w ∧
    0 < 2*w-e ∧ 4*(2*w-e)<w ∧ 42 < 9*e-4*w+1 := by omega

theorem diagonalRanges (e w h t sig i : Int)
    (_old : 5*e<=9*w+100) (_new : 25*w+300<14*e)
    (_hh : h=2*e-w) (_ht : t=9*e-4*w) (_hs : sig=e-w)
    (_hi : 0<=i) :
    (i<e → t+1<5*h+i ∧ 5*h+i<2*t ∧
           t+1<6*h+i ∧ 6*h+i<2*t ∧
           t+1<9*h+i ∧ 9*h+i<3*t) ∧
    (i<w → 2*t+2<11*h+i ∧ 11*h+i<3*t ∧
           2*t+2<14*h+i ∧ 14*h+i<4*t) ∧
    (i<sig → t+1<5*h+3*e-7*i ∧ 5*h+3*e-7*i<2*t) ∧
    14*sig<t := by omega

theorem highWrap (e w j a b d : Int)
    (_old : 5*e<=9*w+100) (_new : 25*w+300<14*e)
    (_hj : 0<=j) (_ha : 0<=a) (_hb : 0<=b)
    (_ha' : 2*a=e+w-3*j) (_hb' : 2*b=e+w-j)
    (_hd : 0<=d) (_hd' : d<=w+2) :
    a<e ∧ b<e ∧ b=a+j ∧ d<e ∧
    5*d<9*e-4*w+1 ∧ 9*a<2*(9*e-4*w+1) ∧
    6*a<9*e-4*w+1 ∧ 5*b<9*e-4*w+1 := by omega

theorem highWrapSecond (e w j a b d p : Int)
    (_old : 5*e<=9*w+100) (_new : 25*w+300<14*e)
    (_hj : 0<=j) (_ha : 2*a=e+w-3*j) (_hb : 2*b=e+w-j)
    (_hp : 9*e-4*w+1<=p) (_gap : 9*a-5*d=p) : b+d<e := by omega

theorem highCommonRoot (e w j a b d r : Int)
    (_old : 5*e<=9*w+100) (_new : 25*w+300<14*e)
    (_ha : 2*a=e+w-3*j) (_hb : 2*b=e+w-j)
    (h5 : a=5*r) (h6 : b=6*r) (h9 : d=9*r) (_hd : d<=w+2) : False := by omega

theorem highResidual (e w j a b d ell sig : Int)
    (_old : 5*e<=9*w+100) (_new : 25*w+300<14*e)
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
    (_old : 5*e<=9*w+100) (_new : 25*w+300<14*e)
    (_hk : 0<=k) (_hk' : 3*k<=2*e+w) (_hq : 2*q=2*e+w-3*k)
    (_hs : sig=e-w) (hD : D=2*w-e+3)
    (_hd : 0<=d) (_hd' : d<=w+2) (_heps : 0<=eps) (_heps' : eps<=1) :
    0<4*e+w-5*k+4*eps ∧ 0<D ∧ D<w ∧ 14*D<9*e-4*w+1 ∧
    k+D-w<sig ∧ d+D-w<sig ∧ 2<sig ∧
    (q+D<sig → 14*q<9*e-4*w+1) := by omega

theorem lowPrecision (e w k q sig D d : Int)
    (_old : 5*e<=9*w+100) (_new : 25*w+300<14*e)
    (_hk : 0<=k) (_hk' : 3*k<=2*e+w) (_hq : 2*q=2*e+w-3*k)
    (_hs : sig=e-w) (hD : D=2*w-e+3)
    (_hd : 0<=d) (_hd' : d<=w+2) (_hr : sig<=q+D) :
    3*k<=7*w-2*e+6 ∧ k+d+3*D-2*w<sig := by omega

theorem lowCharacteristic (e w k D d : Int)
    (_old : 5*e<=9*w+100) (_new : 25*w+300<14*e)
    (_hk : 0<=k) (_hk' : 3*k<=2*e+w) (hD : D=2*w-e+3)
    (_hd : 0<=d) (_hd' : d<=w+2) :
    7*(k+D-w)+2*D<9*e-4*w+1 ∧
    7*(d+D-w)+2*D<9*e-4*w+1 ∧
    k+d<9*e-4*w+1 ∧ 2*(k+2*D)<9*e-4*w+1 ∧
    2*d<9*e-4*w+1 ∧ 9*D<9*e-4*w+1 := by omega

theorem lowTail (e w k sig D r : Int)
    (_old : 5*e<=9*w+100) (_new : 25*w+300<14*e)
    (_hk : 0<=k) (_hk' : 3*k<=2*e+w) (_hs : sig=e-w)
    (hD : D=2*w-e+3) (_hr : 0<=r) (_hr' : 14*r<=D) :
    5*r<w ∧ 9*r<w ∧ 4*r+k-w<sig ∧ 2<sig ∧ w+2<e := by omega

theorem lowZero (e w m rho eps : Int)
    (_old : 5*e<=9*w+100) (_new : 25*w+300<14*e)
    (_heps : 0<=eps) (_heps' : eps<=1) (_hm : m=e-w-eps)
    (_hr : 2*rho=2*e-w) : 0<m ∧ 0<=rho-m ∧ rho-m<m := by omega

theorem ratio (e w t d : Int) (_ht : t=9*e-4*w) (_hd : d=7*e-3*w)
    (_h : 14*e<=25*w+300) : 133*t-300<=169*d := by omega

end BiroThreeWronskians49

#print axioms BiroThreeWronskians49.band
#print axioms BiroThreeWronskians49.diagonalRanges
#print axioms BiroThreeWronskians49.highWrap
#print axioms BiroThreeWronskians49.highWrapSecond
#print axioms BiroThreeWronskians49.highCommonRoot
#print axioms BiroThreeWronskians49.highResidual
#print axioms BiroThreeWronskians49.highRootCount
#print axioms BiroThreeWronskians49.highBalancedRoot
#print axioms BiroThreeWronskians49.highImpossibleConstant
#print axioms BiroThreeWronskians49.lowRanges
#print axioms BiroThreeWronskians49.lowPrecision
#print axioms BiroThreeWronskians49.lowCharacteristic
#print axioms BiroThreeWronskians49.lowTail
#print axioms BiroThreeWronskians49.lowZero
#print axioms BiroThreeWronskians49.ratio
