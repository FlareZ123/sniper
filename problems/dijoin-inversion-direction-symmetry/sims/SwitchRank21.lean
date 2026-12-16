import Std

namespace SwitchRank21

abbrev Vec (n : Nat) := Fin n -> Bool

def vxor {n : Nat} (a b : Vec n) : Vec n := fun i => Bool.xor (a i) (b i)

theorem vxor_cancel {n : Nat} (a b : Vec n) : vxor a (vxor b a) = b := by
  funext i
  unfold vxor
  cases a i <;> cases b i <;> rfl

theorem vxor_cancel_right {n : Nat} (a b : Vec n) : vxor a (vxor a b) = b := by
  funext i
  unfold vxor
  cases a i <;> cases b i <;> rfl

theorem vxor_comm {n : Nat} (a b : Vec n) : vxor a b = vxor b a := by
  funext i
  unfold vxor
  cases a i <;> cases b i <;> rfl

-- Graph-equation half of the kernel identity, for arbitrary dimension.
theorem graph_equivalence {n : Nat} (A Ai : Vec n -> Vec n)
    (lin : forall u v, A (vxor u v) = vxor (A u) (A v))
    (rightInv : forall u, A (Ai u) = u)
    (leftInv : forall u, Ai (A u) = u)
    (x y : Prod (Vec n) (Vec n)) :
    y = (vxor x.1 (Ai x.2), vxor (A x.1) x.2) <->
      y.2 = A y.1 /\ vxor x.2 y.2 = A x.1 := by
  constructor
  · intro h
    subst y
    constructor
    · rw [lin, rightInv]
    · exact vxor_cancel x.2 (A x.1)
  · intro h
    have h2 : y.2 = vxor (A x.1) x.2 := by
      calc
        y.2 = vxor x.2 (vxor x.2 y.2) := (vxor_cancel_right x.2 y.2).symm
        _ = vxor x.2 (A x.1) := congrArg (vxor x.2) h.2
        _ = vxor (A x.1) x.2 := vxor_comm _ _
    have h1 : A y.1 = A (vxor x.1 (Ai x.2)) := by
      rw [lin, rightInv, ← h.1, h2]
    have he := congrArg Ai h1
    rw [leftInv, leftInv] at he
    exact Prod.ext he h2

-- The self-adjoint terms cancel; the projection's two adjoints give Omega.
theorem form_symmetrization {V : Type} (add : V -> V -> V)
    (omega : V -> V -> Bool) (T E : V -> V)
    (bilin : forall u v w, omega u (add v w) = Bool.xor (omega u v) (omega u w))
    (adj : forall x z, omega (T x) z = omega (T z) x)
    (proj : forall u v, Bool.xor (omega u (E v)) (omega v (E u)) = omega u v)
    (x z : V) :
    Bool.xor (omega (T x) (add z (E (T z))))
             (omega (T z) (add x (E (T x)))) = omega (T x) (T z) := by
  rw [bilin, bilin, adj x z, ← proj (T x) (T z)]
  generalize omega (T z) x = a
  generalize omega (T x) (E (T z)) = b
  generalize omega (T z) (E (T x)) = c
  cases a <;> cases b <;> cases c <;> rfl

-- Dimension arithmetic once the rank-nullity and intersection identities
-- have been established by the ordinary linear-algebra argument.
theorem kernel_dimension (n d t rho f z : Nat)
    (hf : f + d = n + t) (hz : z + rho = f + t) :
    z + d + rho = n + 2*t := by omega

theorem rank_threshold (n d t rho z r k : Nat)
    (hz : z + d + rho = n + 2*t) (hr : z + r = 2*n)
    (hk : r < n + k) : d + rho < 2*t + k := by omega

theorem extension_threshold (n d t rho R k : Nat)
    (ht : t <= n) (h : d + rho < 2*t+k)
    (he : R <= rho + 2*(n-t)) : R + d < 2*n+k := by omega

-- Twice the exponent in the count of isotropic subspaces of degenerate W.
theorem exponent_identity (a b d n r : Int) :
  2*a*(r-a) + 2*b*(d-r-b) - b*(b-1) + 2*b*(r-a)
     - 2*n*(a+b) + (a+b)*(a+b-1) =
  2*a*(r-n) - a*(a+1) + 2*b*(d-n) - 2*b*b := by grind

end SwitchRank21

#print axioms SwitchRank21.vxor_cancel
#print axioms SwitchRank21.vxor_cancel_right
#print axioms SwitchRank21.vxor_comm
#print axioms SwitchRank21.graph_equivalence
#print axioms SwitchRank21.form_symmetrization
#print axioms SwitchRank21.kernel_dimension
#print axioms SwitchRank21.rank_threshold
#print axioms SwitchRank21.extension_threshold
#print axioms SwitchRank21.exponent_identity
