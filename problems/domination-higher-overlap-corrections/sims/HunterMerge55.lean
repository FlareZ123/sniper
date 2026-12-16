import Std

namespace HunterMerge55

def bit (b : Bool) : Int := if b then 1 else 0

theorem bit_nonneg (b : Bool) : 0 <= bit b := by cases b <;> decide

theorem union_bit (a b : Bool) : bit (a || b) = bit a + bit b - bit (a && b) := by
  cases a <;> cases b <;> decide

theorem union_subadditive (a b : Bool) : bit (a || b) <= bit a + bit b := by
  rw [union_bit]
  have := bit_nonneg (a && b)
  omega

-- A forest is represented by its first root, child forest, and remaining
-- roots. Each root has the given parent hit; outside the whole tree it is false.
inductive Forest where
  | nil
  | cons (hit : Bool) (children rest : Forest)

def Forest.hasHit : Forest -> Bool
  | .nil => false
  | .cons b ch rs => b || ch.hasHit || rs.hasHit

def Forest.nodeSum : Forest -> Int
  | .nil => 0
  | .cons b ch rs => bit b + ch.nodeSum + rs.nodeSum

def Forest.edgeSum (parent : Bool) : Forest -> Int
  | .nil => 0
  | .cons b ch rs => bit (b && parent) + ch.edgeSum b + rs.edgeSum parent

def Forest.starts (parent : Bool) : Forest -> Int
  | .nil => 0
  | .cons b ch rs => bit (b && !parent) + ch.starts b + rs.starts parent

-- Every start counts one event not joined to an occurring parent.
theorem Forest.starts_nonneg (f : Forest) (parent : Bool) : 0 <= f.starts parent := by
  induction f generalizing parent with
  | nil => simp [Forest.starts]
  | cons b ch rs ihc ihr =>
    simp only [Forest.starts]
    have h := bit_nonneg (b && !parent)
    have hc := ihc b
    have hr := ihr parent
    omega

theorem bit_difference (b p : Bool) : bit (b && !p) = bit b - bit (b && p) := by
  cases b <;> cases p <;> decide

theorem Forest.starts_identity (f : Forest) (p : Bool) :
    f.starts p = f.nodeSum - f.edgeSum p := by
  induction f generalizing p with
  | nil => rfl
  | cons b ch rs ihc ihr =>
    simp only [Forest.starts, Forest.nodeSum, Forest.edgeSum,
      bit_difference, ihc, ihr]
    omega

theorem Forest.hits_bound (f : Forest) : bit f.hasHit <= f.starts false := by
  induction f with
  | nil => decide
  | cons b ch rs ihc ihr =>
    cases b with
    | false =>
      simp only [Forest.hasHit, Forest.starts, Bool.false_or, Bool.not_false,
        Bool.false_and]
      have h := union_subadditive ch.hasHit rs.hasHit
      change bit (ch.hasHit || rs.hasHit) <= bit false + ch.starts false + rs.starts false
      have hb : bit false = 0 := rfl
      omega
    | true =>
      simp only [Forest.hasHit, Forest.starts, Bool.true_or, Bool.not_false,
        Bool.true_and]
      have hc := Forest.starts_nonneg ch true
      have hr := Forest.starts_nonneg rs false
      omega

-- Pointwise Hunter inequality for arbitrary finite rooted forests, all
-- Boolean event assignments, with no numerical or size restriction.
theorem forest_hunter (f : Forest) : bit f.hasHit <= f.nodeSum - f.edgeSum false := by
  rw [<- Forest.starts_identity]
  exact Forest.hits_bound f

-- Conditioning on the common core and tags is exact for every subset.
def hits (o : Nat -> Bool) (spec : List Nat × List Nat) : Bool :=
  spec.1.all o && spec.2.all o

theorem group_condition (o : Nat -> Bool) (K : List Nat)
    (specs : List (List Nat × List Nat)) :
    specs.any (fun s => (K ++ s.1 ++ s.2).all o) =
      (K.all o && specs.any (hits o)) := by
  induction specs with
  | nil => simp
  | cons s ss ih =>
    simp only [List.any_cons]
    rw [ih]
    simp only [List.all_append, hits]
    cases K.all o <;> simp

-- Local contraction using a lower bound w on the intersection. The cross
-- edge sum cannot decrease when each edge retains at least its old weight.
theorem contraction (p q u w oldCross newCross rest : Int)
    (hu : u <= p+q-w) (hc : oldCross<=newCross) :
    rest+u-newCross <= rest+p+q-w-oldCross := by omega

-- Redundancy deletion with a parent edge and arbitrary total of redirected
-- edge weights. This is the numerical core after the spanning-tree exchange.
theorem redundancy (p e oldCross newCross rest : Int)
    (he : e<=p) (hc : oldCross<=newCross) :
    rest-newCross <= rest+p-e-oldCross := by omega

-- Replacing a tree's edge weights by certified lower bounds is safe.
theorem weight_lower (sumP trueW lowerW : Int) (h : lowerW<=trueW) :
    sumP-trueW <= sumP-lowerW := by omega

-- Four-cylinder inclusion-exclusion identity for arbitrary memberships,
-- including conflicting requirements and overlapping forbidden sets.
theorem cylinders (a b c d : Bool) :
    bit ((a && !b) && (c && !d)) =
      bit (a && c) - bit (a && c && b) - bit (a && c && d) +
      bit (a && c && b && d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

#print axioms forest_hunter
#print axioms Forest.starts_identity
#print axioms group_condition
#print axioms contraction
#print axioms redundancy
#print axioms weight_lower
#print axioms cylinders
end HunterMerge55
