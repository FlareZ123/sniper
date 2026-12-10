import Std
set_option warningAsError true
namespace SharedSelector3

-- A shared input is enabled iff the selected leaf demands it. The list of
-- active leaf labels is empty at zero root and singleton at nonzero root.
inductive Tree (alpha : Type) where
  | leaf : alpha -> Tree alpha
  | fork : Tree alpha -> Tree alpha -> Tree alpha

def labels : Tree alpha -> List alpha
  | .leaf x => [x]
  | .fork l r => labels l ++ labels r

def branch (t : Tree alpha) (on : Bool) : List (List alpha) :=
  match t, on with
  | _, false => [[]]
  | .leaf x, true => [[x]]
  | .fork l r, true => branch l true ++ branch r true

theorem branch_zero (t : Tree alpha) : branch t false = [[]] := by
  cases t <;> rfl

theorem branch_one (t : Tree alpha) :
    branch t true = (labels t).map (fun x => [x]) := by
  induction t with
  | leaf x => rfl
  | fork l r hl hr => simp [branch, labels, hl, hr]

def selected (wanted : alpha -> Bool) (active : List alpha) : Bool :=
  active.any wanted

theorem shared_zero (wanted : alpha -> Bool) : selected wanted [] = false := rfl

theorem shared_one (wanted : alpha -> Bool) (x : alpha) :
    selected wanted [x] = wanted x := by simp [selected]

-- If the root is selected, every path carries exactly one active branch.
-- At a fork the inactive subtree contributes a normalized unit, allowing
-- one physical input to be shared via the union of its requesting leaves.
theorem branch_sum (t : Tree alpha) (w : List alpha -> Rat) :
    ((branch t true).map w).sum = ((labels t).map (fun x => w [x])).sum := by
  rw [branch_one, List.map_map]
  rfl

-- Tailored chart can use different monomial and selector profiles.
def chart (x y cx cy q : Rat) : Nat -> Rat
  | 0 => 1
  | d+1 => chart x y cx cy q d * (cx*x*(1+cy*q^(2^d)*y))

theorem chart_step (x y cx cy q : Rat) (hx : cx*x=1) (hy : cy*y=1) :
    cx*x*(1+cy*q*y)=1+q := by grind

theorem rat_pow_add (x : Rat) (a b : Nat) : x^(a+b)=x^a*x^b := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [show a+(b+1)=a+b+1 by omega,Rat.pow_succ,Rat.pow_succ,ih]
    grind

theorem carry (x y cx cy q : Rat) (d : Nat) (hx : cx*x=1) (hy : cy*y=1) :
    1+(q-1)*chart x y cx cy q d=q^(2^d) := by
  induction d with
  | zero => simp [chart]; grind
  | succ d ih =>
    simp only [chart,Nat.pow_succ 2,Nat.mul_two,rat_pow_add]
    rw [chart_step x y cx cy _ hx hy]
    grind

-- The one-copy sign trick: a positive affine polynomial in Z gives the
-- negative reciprocal, rather than multiplying two expensive carry circuits.
theorem one_copy_sign (M x Z Pplus Pminus : Rat) (t : Nat)
    (hm : M != 0) (hi : x^t*(Pplus-Pminus)=1) :
    x^t*(Pminus+Z*(Pplus+(M-1)*Pminus))+1/M =
      x^t*(Z+1/M)*(Pplus+(M-1)*Pminus) := by
  have h : M * (1/M) = 1 := by grind
  grind

-- Negative first difference persists inside a constant source-height window.
theorem decreasing_on_window (D : Nat -> Int) (k n : Nat)
    (h : D k < 0)
    (hs : forall j, k <= j -> j < k+n -> D (j+1) <= D j) : D (k+n) < 0 := by
  induction n with
  | zero => simpa using h
  | succ n ih =>
    have h0 := ih (fun j hj hj' => hs j hj (by omega))
    have h1 := hs (k+n) (by omega) (by omega)
    rw [Nat.add_succ, Nat.succ_eq_add_one]
    omega

theorem endpoint_negative (D : Nat -> Int) (k n : Nat)
    (hk : D k < 0) (hprev : D (k-1)=0)
    (hsl : forall j, k <= j -> j < k+n ->
       D (j+1)-D j <= D k-D (k-1)) : D (k+n) < 0 := by
  apply decreasing_on_window D k n hk
  intro j hj hj'
  have h := hsl j hj hj'
  omega

-- Explicit positive affine coefficient identity, without rational division.
theorem sign_numerator (M A B : Int) :
    M*B - (A+(M-1)*B) = -(A-B) := by grind

#print axioms branch_zero
#print axioms branch_one
#print axioms shared_zero
#print axioms shared_one
#print axioms branch_sum
#print axioms chart_step
#print axioms rat_pow_add
#print axioms carry
#print axioms one_copy_sign
#print axioms decreasing_on_window
#print axioms endpoint_negative
#print axioms sign_numerator
end SharedSelector3
