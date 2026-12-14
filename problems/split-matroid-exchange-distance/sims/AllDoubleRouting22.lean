import Std
namespace AllDoubleRouting22

/- m = g+c = k/2, A and B are modified bundles, S extra skipped swaps.
   Color-class input: 3*(A+B)>=2*g (Brooks theorem on the two layers).
   M>=24 follows from the preceding incidence theorem. -/
theorem gain_budget (k g c A B S : Nat)
    (hk : k=2*(g+c)) (hm : 24<=g+c)
    (hcolor : 2*g<=3*(A+B)) (hs : S<=A+B) :
    2*k+14 < 8*c+8*A+9*B-S := by omega

theorem route_close (k g c A B S swaps W d : Nat)
    (hk : k=2*(g+c)) (hm : 24<=g+c)
    (hcolor : 2*g<=3*(A+B)) (hs : S<=A+B)
    (hcost : swaps+c+A+S<=k)
    (hW : W+B<=2*k+S)
    (hd : 8*d<=9*W-2) : swaps+d<=3*(k-1) := by omega

/- One missing OO and one eligible OC in each defective X group, and
   exactly one forward-clean vertex per group, make the extra-group map
   a bijection. This elementary finite map core is separate from the
   geometry and from Brooks' theorem. -/
theorem extraMapInjective {A B C : Type} (p : A → B) (q : B → C)
    (hp : ∀ x y, p x=p y → x=y) (hq : ∀ x y, q x=q y → x=y) :
    ∀ x y, q (p x)=q (p y) → x=y := by
  intro x y h
  exact hp x y (hq (p x) (p y) h)

theorem colorClass (g a b c : Nat) (h : a+b+c=2*g) :
    2*g<=3*a ∨ 2*g<=3*b ∨ 2*g<=3*c := by omega

theorem smallCycleColorBound (g M : Nat) (h : 2*g<=3*M) :
    (2*g+2)/3<=M := by omega

theorem route_close_zero (k swaps : Nat) (hk : 3<=k) (hs : swaps<=k) :
    swaps<=3*(k-1) := by omega

#print axioms gain_budget
#print axioms route_close
#print axioms extraMapInjective
#print axioms colorClass
#print axioms smallCycleColorBound
#print axioms route_close_zero
end AllDoubleRouting22
