import Std
namespace TripleSaturationAgent89
theorem unsaturated (E r d : Nat) (he : E<=24) (hr : 2<=r)
    (hd : E=20+r+d) : d<=2 := by omega
theorem foreignPair (P n e d : Nat) (hp : 21<=P) (hn : n<=17)
    (h : P=n+e) (he : e<=d) (hd : d<=2) : False := by omega
theorem extraFamily22 (a b c d : Nat) (ha : 4<=a) (hb : 4<=b)
    (hc : 4<=c) (ht : a+b+c+d<=23) : d<=11 := by omega
theorem sideFour22 (a b c : Nat)
    (ha : a=4 ∨ 8<=a) (hb : b=4 ∨ 8<=b)
    (hc : c=4 ∨ 8<=c) (h : a+b+c=23) :
    a=4 ∨ b=4 ∨ c=4 := by omega
theorem sumset22 (u v s : Nat) (h : u+v=15)
    (hs : u+v<=s+1) (hd : s+4<=17) : False := by omega
#print axioms unsaturated
#print axioms foreignPair
#print axioms extraFamily22
#print axioms sideFour22
#print axioms sumset22
end TripleSaturationAgent89
