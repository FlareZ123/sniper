import Std

namespace Eight53Mixed52

-- Generic rectangular propagation. In the field application C(a,b,c)=a+b-c.
theorem rectangle_zero {alpha : Type} (F : Nat -> Nat -> alpha)
    (z : alpha) (C : alpha -> alpha -> alpha -> alpha)
    (A B : Nat) (hz : C z z z = z)
    (hleft : forall j, j <= B -> F 0 j = z)
    (hbottom : forall i, i <= A -> F i 0 = z)
    (hstep : forall i j, i < A -> j < B ->
       F (i+1) (j+1) = C (F (i+1) j) (F i (j+1)) (F i j)) :
    forall i j, i <= A -> j <= B -> F i j = z := by
  intro i
  induction i with
  | zero => intro j _ hj; exact hleft j hj
  | succ i ih =>
    intro j hi hj
    induction j with
    | zero => exact hbottom (i+1) hi
    | succ j jh =>
      have ha := jh (by omega)
      have hb := ih (j+1) (by omega) hj
      have hc := ih j (by omega) (by omega)
      rw [hstep i j (by omega) (by omega), ha,hb,hc,hz]

#print axioms rectangle_zero
end Eight53Mixed52
