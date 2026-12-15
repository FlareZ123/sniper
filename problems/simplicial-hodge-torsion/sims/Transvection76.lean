import Std

namespace Hodge76

def trans (i j : Nat) (a : Int) (v : Nat → Int) : Nat → Int :=
  fun k => if k = i then v k + a * v j else v k

theorem trans_inverse (i j : Nat) (hij : i ≠ j) (a : Int) (v : Nat → Int) :
    trans i j (-a) (trans i j a v) = v := by
  funext k
  by_cases hk : k = i
  · subst k
    simp [trans, Ne.symm hij, Int.neg_mul, Int.add_assoc]
    omega
  · simp [trans, hk]

theorem trans_exchange (i j k : Nat) (hij : i ≠ j) (hik : i ≠ k) (_hjk : j ≠ k)
    (a b : Int) (v : Nat → Int) :
    trans i j a (trans j k b v) =
      trans j k b (trans i k (a*b) (trans i j a v)) := by
  funext l
  by_cases hli : l = i
  · subst l
    simp [trans, hij, Ne.symm hik,
      Int.mul_add, Int.mul_assoc, Int.add_assoc]
  · by_cases hlj : l = j
    · subst l
      simp [trans, Ne.symm hij, Ne.symm hik]
    · simp [trans, hli, hlj]

-- The elementary commutator [E_ij(a), E_jk(b)] = E_ik(ab).
theorem trans_commutator (i j k : Nat) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (a b : Int) (v : Nat → Int) :
    trans i j a (trans j k b (trans i j (-a) (trans j k (-b) v))) =
      trans i k (a*b) v := by
  funext l
  by_cases hli : l = i
  · subst l
    simp [trans, hij, Ne.symm hij, Ne.symm hik, Ne.symm hjk,
      Int.mul_add, Int.mul_assoc, Int.neg_mul]
    omega
  · by_cases hlj : l = j
    · subst l
      simp [trans, Ne.symm hij, Ne.symm hik, Ne.symm hjk, Int.neg_mul, Int.add_assoc]
      omega
    · simp [trans, hli, hlj]

end Hodge76

#print axioms Hodge76.trans_inverse
#print axioms Hodge76.trans_exchange
#print axioms Hodge76.trans_commutator
