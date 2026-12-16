import Std
namespace GeodesicThird32

def missing : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 0 else 1) + missing bs

def paths : List Nat → List Bool → Nat
  | x::xs,b::bs => (if b then x else 0)+paths xs bs
  | _,_ => 0

theorem weighted_deficit (xs : List Nat) (bs : List Bool) (h : Nat)
    (len : xs.length = bs.length) (low : ∀ x ∈ xs, h ≤ x) :
    paths xs bs + h * missing bs ≤ xs.sum := by
  induction xs generalizing bs with
  | nil => cases bs <;> simp_all [paths,missing]
  | cons x xs ih =>
    cases bs with
    | nil => simp at len
    | cons b bs =>
      have l : xs.length = bs.length := by simpa using len
      have hh := ih bs l (fun y hy => low y (by simp [hy]))
      have hx := low x (by simp)
      cases b <;> simp [paths,missing,Nat.mul_add] <;> omega

theorem matrix_weighted_deficit (xs : List Nat) (cols : List (List Bool)) (h : Nat)
    (len : ∀ b ∈ cols, xs.length = b.length) (low : ∀ x ∈ xs, h ≤ x) :
    (cols.map (paths xs)).sum + h * (cols.map missing).sum ≤ cols.length * xs.sum := by
  induction cols with
  | nil => simp
  | cons b bs ih =>
    have hb := weighted_deficit xs b h (len b (by simp)) low
    have hr := ih (fun c hc => len c (by simp [hc]))
    simp [Nat.mul_add,Nat.add_mul] at *
    omega

/-- For an arm through x, every L2 neighbor of y must be absent in its L3 column. -/
def omits (forbidden : List Bool) (col : List Bool) : Prop :=
  match forbidden,col with
  | [],[] => True
  | f::fs,b::bs => (f = true → b = false) ∧ omits fs bs
  | _,_ => False

def ones : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0) + ones bs

theorem forbidden_missing (fs bs : List Bool) (H : omits fs bs) : ones fs ≤ missing bs := by
  induction fs generalizing bs with
  | nil => simp [ones]
  | cons f fs ih =>
    cases bs with
    | nil => simp [omits] at H
    | cons b bs =>
      have hh := ih bs H.2
      cases f <;> cases b <;> simp [ones,missing,omits] at * <;> omega

/-- Each column is assigned to at most one arm. The two forbidden lists are
    the two L1 neighbors' actual L2 incidence lists. -/
def tagCost (lx ly : List Bool) (tag : Option Bool) : Nat :=
  match tag with
  | none => 0
  | some true => ones ly
  | some false => ones lx

def validTag (lx ly : List Bool) (z : Option Bool × List Bool) : Prop :=
  match z.1 with
  | none => True
  | some true => omits ly z.2
  | some false => omits lx z.2

theorem tag_missing (lx ly : List Bool) (z : Option Bool × List Bool)
    (valid : validTag lx ly z) : tagCost lx ly z.1 ≤ missing z.2 := by
  rcases z with ⟨tag,bs⟩
  cases tag with
  | none => simp [tagCost]
  | some b => cases b <;> exact forbidden_missing _ _ valid

def leftCount : List (Option Bool × List Bool) → Nat
  | [] => 0
  | z::zs => (if z.1 = some true then 1 else 0)+leftCount zs

def rightCount : List (Option Bool × List Bool) → Nat
  | [] => 0
  | z::zs => (if z.1 = some false then 1 else 0)+rightCount zs

theorem tag_counts (zs : List (Option Bool × List Bool)) :
    leftCount zs + rightCount zs ≤ zs.length := by
  induction zs with
  | nil => simp [leftCount,rightCount]
  | cons z zs ih =>
    rcases z with ⟨tag,bs⟩
    cases tag with
    | none => simp [leftCount,rightCount]; omega
    | some b => cases b <;> simp [leftCount,rightCount] <;> omega

theorem joint_missing_budget (lx ly : List Bool) (zs : List (Option Bool × List Bool))
    (valid : ∀ z ∈ zs, validTag lx ly z) :
    ones ly * leftCount zs + ones lx * rightCount zs ≤ (zs.map (missing ∘ Prod.snd)).sum := by
  induction zs with
  | nil => simp [leftCount,rightCount]
  | cons z zs ih =>
    have hz := tag_missing lx ly z (valid z (by simp))
    have hr := ih (fun u hu => valid u (by simp [hu]))
    rcases z with ⟨tag,bs⟩
    cases tag with
    | none => simp [leftCount,rightCount,tagCost] at *; omega
    | some b => cases b <;> simp [leftCount,rightCount,tagCost,Nat.mul_add] at * <;> omega

#print axioms weighted_deficit
#print axioms matrix_weighted_deficit
#print axioms forbidden_missing
#print axioms tag_missing
#print axioms tag_counts
#print axioms joint_missing_budget
end GeodesicThird32
