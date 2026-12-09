import Std

namespace SimultaneousSplitting53

-- Elementary symmetric coefficients of a list of nonnegative weights.
def elem : List Nat -> Nat -> Nat
  | _, 0 => 1
  | [], _+1 => 0
  | a::w, t+1 => elem w (t+1) + a * elem w t

def sign : Nat -> Int
  | 0 => 1
  | t+1 => -sign t

def alt : List Nat -> Nat -> Int
  | _, 0 => 1
  | w, t+1 => alt w t + sign (t+1) * (elem w (t+1) : Int)

-- A factor (1-z) telescopes every truncated alternating sum, not just
-- the complete polynomial. This is the total-degree Bonferroni identity.
theorem alt_one (w : List Nat) (t : Nat) :
    alt (1::w) t = sign t * (elem w t : Int) := by
  induction t with
  | zero => simp [alt, sign, elem]
  | succ t ih =>
    simp only [alt, ih, sign, elem, Nat.one_mul, Int.natCast_add, Int.mul_add,
      Int.neg_mul]
    omega

theorem sign_parity (t : Nat) : sign t = if t % 2 = 0 then 1 else -1 := by
  induction t with
  | zero => rfl
  | succ t ih =>
    simp only [sign, ih]
    split <;> split <;> omega

theorem alt_empty (t : Nat) : alt [] t = 1 := by
  induction t with
  | zero => rfl
  | succ t ih => simp [alt, ih, elem]

theorem lower_odd (w : List Nat) (t : Nat) (ht : t % 2 = 1) :
    alt (1::w) t <= 0 := by
  rw [alt_one, sign_parity]
  simp [ht]

theorem upper_even (w : List Nat) (t : Nat) (ht : t % 2 = 0) :
    0 <= alt (1::w) t := by
  rw [alt_one, sign_parity]
  simp [ht]

-- If a linear form sends the complete product of the coordinate spaces
-- into T, then every single coefficient sends its own coordinate space
-- into T. No assumptions about the particular field are hidden here:
-- the one-coordinate identity is the usual distributive dot product law.
theorem full_product_forces_coefficient {K : Type} {r : Nat}
    (zero : K) (mul : K -> K -> K) (a : Fin r -> K)
    (H : Fin r -> K -> Prop) (T : K -> Prop)
    (zmem : forall j, H j zero)
    (dot : (Fin r -> K) -> K)
    (onehot : forall j v, dot (fun p => if p = j then v else zero) = mul (a j) v)
    (full : forall w, (forall j, H j (w j)) -> T (dot w)) :
    forall j v, H j v -> T (mul (a j) v) := by
  intro j v hv
  rw [<-onehot]
  apply full
  intro p
  by_cases hp : p = j
  · subst p; simp [hv]
  · simp [hp, zmem]

-- Abstract exact form of the rank-loss obstruction: distinct scalar
-- classes and the stabilizer field imply a forbidden same-class relation.
-- The `scalar_class` premise is the finite equal-dimension inclusion
-- lemma, proved in the manuscript (multiplication by a nonzero scalar
-- is bijective, so inclusion is equality).
theorem full_product_contradiction {K : Type} {r N : Nat}
    (zero : K) (mul : K -> K -> K) (a : Fin r -> K)
    (typ : Fin r -> Fin N) (target : Fin N)
    (H E : Fin N -> K -> Prop)
    (zmem : forall j, H j zero)
    (dot : (Fin r -> K) -> K)
    (onehot : forall j v, dot (fun p => if p = j then v else zero) = mul (a j) v)
    (scalar_class : forall j, Ne (a j) zero ->
       (forall v, H (typ j) v -> H target (mul (a j) v)) ->
       typ j = target /\ E target (a j))
    (independent : Not (forall j, a j = zero \/ (typ j = target /\ E target (a j)))) :
    Not (forall w, (forall j, H (typ j) (w j)) -> H target (dot w)) := by
  intro full
  apply independent
  intro j
  by_cases h : a j = zero
  · exact Or.inl h
  · exact Or.inr (scalar_class j h (full_product_forces_coefficient zero mul a
       (fun p => H (typ p)) (H target) (fun p => zmem (typ p)) dot onehot full j))

-- Scalar dimension cut used after the simultaneous splitting theorem.
theorem cut_arithmetic (d b m : Nat) (h : d*b <= m) :
    d*(b-1) <= m := by
  exact Nat.le_trans (Nat.mul_le_mul_left d (Nat.sub_le b 1)) h

theorem support_gap (d e s : Nat) (he : 2 <= e) (hs : d <= s) :
    d + 2 <= s + e := by omega

theorem active_hyperplane_gap (d s : Nat) (hs : d < s) :
    d + 1 <= s := by omega

#print axioms alt_one
#print axioms sign_parity
#print axioms alt_empty
#print axioms lower_odd
#print axioms upper_even
#print axioms full_product_forces_coefficient
#print axioms full_product_contradiction
#print axioms cut_arithmetic
#print axioms support_gap
#print axioms active_hyperplane_gap

end SimultaneousSplitting53
