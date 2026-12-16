import Lean

theorem centralLoss (h ell M B I E miss J : Int)
    (hK : E >= 2*B + 2*M-h) (hM : M >= ell)
    (hmiss : miss >= h-2*ell-2) (hJ : J = E-I+miss) :
    J >= 2*B-I-2 := by omega

theorem centralExact (h ell M B I E miss J k : Int)
    (hK : E >= 2*B+2*M-h) (hM : M>=ell)
    (hk : k<=2*ell+2) (hm : miss>=h-k)
    (hJ : J=E-I+miss) (hbad : J<2*B-I-1) :
    k=2*ell+2 ∧ M=ell ∧ E=2*B+2*M-h ∧ miss=h-2*ell-2 := by omega

theorem oddMultipleMissing (h ell miss : Int)
    (hodd : h % 2 = 1) (hceil : h >= 2*ell+2)
    (hmiss : miss >= 2*(h-2*ell-2)) :
    miss >= h-2*ell-1 := by omega

theorem oneClusterRatioInputs (p m b q d t s u : Int)
    (hp : p=2*m-1) (hq : q=d+t) (ht : t>=1)
    (hs : s>=2*b+q+d-2) (hu : u>=2*d-1) (hpu : p=s+u) :
    b+2*d<=m ∧ s>=2*b+2*d-1 := by omega

theorem exceptionalBlock (p m b q d t s u v W T w : Int)
    (hp : p=2*m-1) (hq : q=d+t) (ht : t=1)
    (hcap : b=m-2*d) (hW : W=p-q-2*d+1)
    (hn : 2*v=W+d-1) (hT : T=d-1) (hw : w=v-T) :
    w=b := by omega

#print axioms centralLoss
#print axioms centralExact
#print axioms oddMultipleMissing
#print axioms oneClusterRatioInputs
#print axioms exceptionalBlock
