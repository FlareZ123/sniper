import Std
namespace HighGirthTransfer99

def scales : Fin 5 → Int := fun i => #[-2,0,1,2,4][i]
def multiplicities : Fin 5 → Int := fun i => #[64,3136,104512,3500096,174951488][i]

def penalty (j i : Fin 5) : Int :=
  if i.val < j.val then (scales j - scales i + 1) * multiplicities i else 0

theorem filterExponent (j : Fin 5) :
  -multiplicities j + 16 * (penalty j 0 + penalty j 1 + penalty j 2 + penalty j 3 + penalty j 4) = -64 := by
  decide +revert

theorem degreeSum : multiplicities 0 + multiplicities 1 + multiplicities 2 + multiplicities 3 + multiplicities 4 = 178559296 := by decide

theorem truncationTail (N : Int) (hN : N ≥ 2) : 72*N - (100*N+1) ≤ -24*N := by omega

theorem minimumChain (g k : Nat) (hg : g ≤ k) : g ≤ 2*k+1 := by omega

#print axioms filterExponent
#print axioms degreeSum
#print axioms truncationTail
#print axioms minimumChain
end HighGirthTransfer99
