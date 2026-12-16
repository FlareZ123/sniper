import Std
namespace ExceptionalCatalogue79

-- A movable source endpoint k or k+1 for an even displacement
-- must belong to a strictly larger exceptional label.
theorem endpoint_triangular (j d k a : Nat) (hd : 2 ≤ d) (ha : a ≤ 1)
    (he : j+d=k+a) : j<k := by omega

theorem debit_pair (openDrop closeDrop oddLarge : Nat)
    (ho : openDrop≤1) (hc : closeDrop≤1) (hodd : oddLarge≤1)
    (hz : oddLarge=0 → closeDrop=0) :
    openDrop+closeDrop≤1+oddLarge := by
  by_cases h : oddLarge=0
  · have hh:=hz h
    omega
  · omega

-- Integer scalar budgets, avoiding truncated natural subtraction.
def h (t a u v e : Int) : Int := (2*t+a+u+v-e+1)/2

theorem high_carry (t a u v e B : Int)
    (he : 2*B+u+v-a+1≤e) : t+B+u+v+1-e ≤ h t a u v e := by
  unfold h
  omega

theorem subcritical_even (t a u v e B : Int)
    (he : e≤2*B+u+v-a-1) : t-B+a+1 ≤ h t a u v e := by
  unfold h
  omega

theorem critical_indices (t a u v e B : Int)
    (he : e=2*B+u+v-a) :
    h t a u v e=t-B+a ∧ t+v-h t a u v e=B+v-a := by
  unfold h
  omega

theorem critical_sparse (M K e B a u v : Int)
    (hM : M≤K+B+u) (hchain : e-1≤M)
    (he : e=2*B+u+v-a) (hK : K≤B+v-a) :
    e-1≤M ∧ M≤e ∧ B+v-a-1≤K := by omega

theorem small_carry (t a u v e : Int) (he : e≤1) :
    t+v ≤ h t a u v e ∨ t+a+u ≤ h t a u v e := by
  unfold h
  omega

theorem large_type_cap (T K B v L : Nat) (hT : 2*(L+1+B+v)≤T)
    (hK : T-L≤K) (hKT : K≤T) :
    T-K≤T/2+B+v ∧ L+1≤T/2+B+v ∧ L+1≤T-(T/2+B+v) := by omega

#print axioms endpoint_triangular
#print axioms debit_pair
#print axioms high_carry
#print axioms subcritical_even
#print axioms critical_indices
#print axioms critical_sparse
#print axioms small_carry
#print axioms large_type_cap
end ExceptionalCatalogue79
