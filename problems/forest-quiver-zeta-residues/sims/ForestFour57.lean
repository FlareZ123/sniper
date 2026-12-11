import Std
namespace ForestFour57
-- Only scalar implications; polynomial-cell computation is checked by Python.
theorem baseCutBudget (S M D g a b EA E : Int)
    (hS : 0<S) (hM : M=5*S) (hD : D=a+b) (hDlt : D<S)
    (hg : g≤S) (hEA : 3*EA≤4*S) (hE : E≤2*D+g-a-b+EA) :
    3*E<2*M := by omega

theorem exceptionalShape (a b d D h S t : Int)
    (hS : S=6*t) (hleaves : S=a+b+d) (hD : D=a+b) (hh : h=b+d)
    (hh3 : h=3*t) (hDlo : 4*t<D) (hDhi : D<6*t) :
    a=3*t ∧ t<b ∧ b<3*t := by omega

theorem exceptionalCutBudget (D b t M E : Int)
    (ht : 0<t) (hM : M=30*t) (hD : D=3*t+b) (hb : b<3*t)
    (hE : E≤3*D-b+5*t) : 3*E<2*M := by omega

theorem exceptionalHighWindow (a b d D S M t Bmax : Int)
    (hS : S=a+b+d) (hh : b+d=3*t) (hD : D=a+b)
    (hM : M>D+Bmax+d+t) (ht : 0<t) :
    D+3*t<M+b-Bmax+t := by omega

theorem latticePrefixThreshold (a D S h Amin Aprev Amax : Int)
    (hD : D<S) (hh : h=S-a) (hA : a<Amin)
    (horder : Amin≤Aprev) (hord2 : Aprev<Amax)
    (hsum : Amin+Amax≤D) (hsum2 : Aprev+Amax≤D) :
    Aprev<h := by omega

#print axioms baseCutBudget
#print axioms exceptionalShape
#print axioms exceptionalCutBudget
#print axioms exceptionalHighWindow
#print axioms latticePrefixThreshold
end ForestFour57
