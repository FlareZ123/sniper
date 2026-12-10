import Std
namespace GeodesicJoint32

def bit : Bool → Nat
  | true => 1
  | false => 0

def degree (xs : List Bool) : Nat := (xs.map bit).sum

def common : Bool → Bool → Nat
  | true, true => 1
  | _, _ => 0

def exclusive : Bool → Bool → Nat
  | true, false => 1
  | false, true => 1
  | _, _ => 0

def pairsWith (f : Bool → Bool → Nat) (x : Bool) (xs : List Bool) : Nat :=
  (xs.map (f x)).sum

def pairs (f : Bool → Bool → Nat) : List Bool → Nat
  | [] => 0
  | x :: xs => pairsWith f x xs + pairs f xs

theorem pair_bit_identity (x y : Bool) : exclusive x y + 2 * common x y = bit x + bit y := by
  cases x <;> cases y <;> decide

theorem head_incidence (x : Bool) (xs : List Bool) :
    pairsWith exclusive x xs + 2 * pairsWith common x xs = xs.length * bit x + degree xs := by
  induction xs with
  | nil => simp [pairsWith, degree]
  | cons y ys ih =>
    have hp := pair_bit_identity x y
    simp only [pairsWith, degree, List.map_cons, List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul] at *
    omega

theorem column_incidence (xs : List Bool) :
    pairs exclusive xs + 2 * pairs common xs = (xs.length - 1) * degree xs := by
  induction xs with
  | nil => simp [pairs, degree]
  | cons x xs ih =>
    have h := head_incidence x xs
    cases xs with
    | nil => simp [pairs, pairsWith, degree]
    | cons y ys =>
      have hn : (y :: ys).length = ((y :: ys).length - 1) + 1 := by simp
      have hm := congrArg (fun z => z * degree (y :: ys)) hn
      simp only [Nat.add_mul, Nat.one_mul] at hm
      have hgoal : (x :: y :: ys).length - 1 = (y :: ys).length := by simp
      rw [hgoal]
      simp only [pairs, degree, List.map_cons, List.sum_cons, Nat.mul_add] at *
      omega

/-- For an a-row transition matrix, this is the exact sum over unordered
    row pairs of (exclusive incidence + twice common incidence). -/
theorem matrix_incidence (a : Nat) (columns : List (List Bool))
    (len : ∀ c ∈ columns, c.length = a) :
    (columns.map (pairs exclusive)).sum + 2 * (columns.map (pairs common)).sum =
      (a-1) * (columns.map degree).sum := by
  induction columns with
  | nil => simp
  | cons c cs ih =>
    have hc := column_incidence c
    rw [len c (by simp)] at hc
    have ht := ih (fun z hz => len z (by simp [hz]))
    simp only [List.map_cons, List.sum_cons, Nat.mul_add] at *
    omega

/-- The budget used by the max-sum convolution is additive and exact. -/
theorem joint_score_identity (us ws cs : List Nat)
    (len1 : us.length = ws.length) (len2 : us.length = cs.length) :
    ((us.zipWith (· + ·) ws).zipWith (fun e c => e+2*c) cs).sum =
      us.sum + ws.sum + 2*cs.sum := by
  induction us generalizing ws cs with
  | nil => cases ws <;> cases cs <;> simp_all
  | cons u us ih =>
    cases ws with
    | nil => simp at len1
    | cons w ws =>
      cases cs with
      | nil => simp at len2
      | cons c cs =>
        simp only [List.length_cons, Nat.add_right_cancel_iff] at len1 len2
        have h := ih ws cs len1 len2
        simp [List.zipWith, List.sum_cons]; omega

#print axioms pair_bit_identity
#print axioms head_incidence
#print axioms column_incidence
#print axioms matrix_incidence
#print axioms joint_score_identity
end GeodesicJoint32
