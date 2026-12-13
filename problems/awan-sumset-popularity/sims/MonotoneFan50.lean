import Std

namespace MonotoneFan50

def pos (a : Int) : Int := max 0 a
def j (a b : Int) : Int := max 0 (max a b)

theorem left_join_step (a b : Int) :
    j a (2*a+b) - j a (a+b) >= pos (a+b) - pos b := by
  unfold j pos
  omega

theorem right_join_step (a b : Int) :
    j (a+b) (2*a+b) - j b (a+b) >= pos (a+b) - pos b := by
  unfold j pos
  omega

theorem mediant_step (a b : Int) :
    pos (2*a+b) - pos (a+b) >= pos (a+b) - pos b := by
  unfold pos
  omega

def PrefixMask (xs : List Bool) : Prop :=
    forall i j, i < j -> j < xs.length -> xs[j]! = true -> xs[i]! = true

theorem monotone_mask_prefix {N : Nat} (w : Nat -> Int)
    (hm : forall a b, a <= b -> w a <= w b) (h : Int) :
    PrefixMask ((List.range N).map (fun i => decide (w i <= h))) := by
  intro i j hij hj ht
  have hj' : j < N := by simpa using hj
  have hi' : i < N := by omega
  have h1 : (((List.range N).map (fun i => decide (w i <= h)))[j]!) = decide (w j <= h) := by
    simp [hj']
  have h2 : (((List.range N).map (fun i => decide (w i <= h)))[i]!) = decide (w i <= h) := by
    simp [hi']
  rw [h1] at ht
  rw [h2]
  exact decide_eq_true (Int.le_trans (hm i j (by omega)) (of_decide_eq_true ht))

#print axioms left_join_step
#print axioms right_join_step
#print axioms mediant_step
#print axioms monotone_mask_prefix
end MonotoneFan50
