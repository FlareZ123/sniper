import Std
namespace C4CostSplit55
theorem not_moderate_ge (e o : Nat) (he : e ≥ 30) (ho : o ≥ 30)
    (h : ¬ (e + o ≤ 64 ∧ e ≤ 33 ∧ o ≤ 33)) : e + o ≥ 64 := by omega
theorem equal_extreme (e o : Nat) (he : e ≥ 30) (ho : o ≥ 30)
    (hs : e + o = 64) (h : ¬ (e + o ≤ 64 ∧ e ≤ 33 ∧ o ≤ 33)) :
    (e = 30 ∧ o = 34) ∨ (e = 34 ∧ o = 30) := by omega
theorem seven_large_impossible (a b c d e f g h : Nat)
    (ha : a ≥ 60) (hb : b ≥ 65) (hc : c ≥ 65) (hd : d ≥ 65)
    (he : e ≥ 65) (hf : f ≥ 65) (hg : g ≥ 65) (hh : h ≥ 65)
    (hs : a+b+c+d+e+f+g+h = 512) : False := by omega
theorem all_equal (a b c d e f g h : Nat)
    (ha : a ≥ 64) (hb : b ≥ 64) (hc : c ≥ 64) (hd : d ≥ 64)
    (he : e ≥ 64) (hf : f ≥ 64) (hg : g ≥ 64) (hh : h ≥ 64)
    (hs : a+b+c+d+e+f+g+h = 512) :
    a=64 ∧ b=64 ∧ c=64 ∧ d=64 ∧ e=64 ∧ f=64 ∧ g=64 ∧ h=64 := by omega
theorem four_each (k : Nat) (h : 8*30 + 4*k = 256) : k = 4 := by omega
#print axioms not_moderate_ge
#print axioms equal_extreme
#print axioms seven_large_impossible
#print axioms all_equal
#print axioms four_each
end C4CostSplit55
