import Std
namespace WeakDoubleSaving

def f (s : Nat) : Nat := 3 * (s-1) / 2

theorem doubled_leaf : f 4 = 4 := by decide

theorem cross_saving (s t u : Nat) (ht : 2 ≤ t) (hu : 2 ≤ u)
    (h : t+u=s) : f t + f u + 1 ≤ f s := by unfold f; omega

theorem chord_saving (s t u a b : Nat) (ht : 2 ≤ t) (hu : 2 ≤ u)
    (h : t+u=s+1) (ha : a+1 ≤ f t) (hb : b ≤ f u) : a+b+1 ≤ f s := by
  unfold f at *; omega

theorem sharp_ordinary (w c k l : Nat) (hk : 1 ≤ k) (_hc : 1 ≤ c)
    (h : w-c ≤ 2*k-2) (hl : l ≤ 3*(w-c)/2) : l ≤ 3*(k-1) := by omega

theorem sharp_saved (w c k l : Nat) (hk : 1 ≤ k) (_hc : 1 ≤ c)
    (h : w-c ≤ 2*k-1) (hl : l+1 ≤ 3*(w-c)/2) : l ≤ 3*(k-1) := by omega

theorem improved_regime (w c k l : Nat) (hk : 1 ≤ k) (hc : 1 ≤ c) (hcw : c ≤ w)
    (hw : w ≤ 2*k+1) (hcap : w ≤ 2*k*c)
    (hl : l ≤ 3*(w-c)/2)
    (hs : w > k*c → l+1 ≤ 3*(w-c)/2) : l ≤ 3*(k-1) := by
  by_cases h : w-c ≤ 2*k-2
  · exact sharp_ordinary w c k l hk hc h hl
  · have hc2 : c ≤ 2 := by omega
    have hprod : w > k*c := by
      have hc12 : c = 1 ∨ c = 2 := by omega
      rcases hc12 with h1 | h2 <;> subst c <;> simp_all <;> omega
    have hsmall : w-c ≤ 2*k-1 := by
      have hc12 : c = 1 ∨ c = 2 := by omega
      rcases hc12 with h1 | h2 <;> subst c <;> simp_all <;> omega
    exact sharp_saved w c k l hk hc hsmall (hs hprod)

end WeakDoubleSaving
#print axioms WeakDoubleSaving.doubled_leaf
#print axioms WeakDoubleSaving.cross_saving
#print axioms WeakDoubleSaving.chord_saving
#print axioms WeakDoubleSaving.sharp_ordinary
#print axioms WeakDoubleSaving.sharp_saved
#print axioms WeakDoubleSaving.improved_regime
