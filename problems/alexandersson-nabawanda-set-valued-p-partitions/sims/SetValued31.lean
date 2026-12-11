import Std
namespace SetValued31

-- Exactly the signed sum over all binary choices for n distinct edges.
def alt : Nat -> (List Bool -> Int) -> Int
  | 0, f => f []
  | n+1, f => alt n (fun bs => f (false :: bs)) - alt n (fun bs => f (true :: bs))

def allAlt (n : Nat) (f : Bool -> Int) : Int := alt n (fun bs => f (bs.all id))

theorem alt_const (n : Nat) (c : Int) : alt (n+1) (fun _ => c) = 0 := by
  simp [alt]

theorem allAlt_zero (f : Bool -> Int) : allAlt 0 f = f true := rfl

theorem allAlt_one (f : Bool -> Int) : allAlt 1 f = f false - f true := rfl

theorem allAlt_succ_succ (n : Nat) (f : Bool -> Int) :
    allAlt (n+2) f = - allAlt (n+1) f := by
  change alt (n+1) (fun bs => f ((false :: bs).all id)) -
    alt (n+1) (fun bs => f ((true :: bs).all id)) = - allAlt (n+1) f
  simp only [List.all_cons, id_eq, Bool.false_and, Bool.true_and]
  rw [alt_const]
  simp [allAlt]

-- A long chain of k+1 optional reversed edges contributes the same
-- signed functional as one optional edge, times (-1)^k.
theorem compress_all (k : Nat) (f : Bool -> Int) :
    allAlt (k+1) f = (-1 : Int)^k * (f false - f true) := by
  induction k with
  | zero => simp [allAlt_one]
  | succ k ih =>
    rw [allAlt_succ_succ, ih, Int.pow_succ]
    rw [Int.mul_comm ((-1 : Int)^k) (-1), Int.mul_assoc]
    simp

-- If the root can already reach the first copy, full backtracking is
-- irrelevant. If the prefix is not fully reversed, full backtracking
-- is impossible. A nonempty tail therefore cancels exactly.
theorem root_tail_cancels (n : Nat) (p : Bool) (f : Bool -> Bool -> Int)
    (h : f true true = f false true) :
    alt (n+1) (fun bs => f (p && bs.all id) p) = 0 := by
  cases p with
  | false => simpa using alt_const n (f false false)
  | true =>
    have he : (fun bs : List Bool => f (true && bs.all id) true) =
        (fun _ : List Bool => f false true) := by
      funext bs
      simp only [Bool.true_and]
      cases bs.all id <;> simp [h]
    rw [he, alt_const]

-- The exact denominator left after multiplying by the last part of the
-- coarsened composition, with blocks stored in reverse block order.
def prefFrom (a : Nat) : List Nat -> Nat
  | [] => 1
  | x :: xs => (a+x) * prefFrom (a+x) xs

def pref (xs : List Nat) := prefFrom 0 xs

def denTail (bs : List (List Nat)) : Nat := (bs.map pref).prod

def reducedDen : List (List Nat) -> Nat
  | [] => 1
  | b :: bs => pref b.dropLast * denTail bs

-- Pair coarsenings by whether the final original part begins a new block.
theorem paired_denominator (b : List Nat) (a : Nat) (bs : List (List Nat)) :
    reducedDen ((b ++ [a]) :: bs) = reducedDen ([a] :: b :: bs) := by
  simp [reducedDen, denTail, pref, prefFrom, List.dropLast_append_of_ne_nil]

theorem paired_parity (b : List Nat) (a : Nat) (bs : List (List Nat)) :
    (-1 : Int)^(((b ++ [a]) :: bs).length-1) =
       - (-1 : Int)^(([a] :: b :: bs).length-1) := by
  simp only [List.length_cons, Nat.add_sub_cancel]
  rw [Int.pow_succ]
  simp

-- Order convexity and the stronger fact: every intermediate support
-- consists of the common endpoint color. This encodes the actual
-- weak support compatibility relation, not the desired convexity.
def Compatible {V : Type} (le : V -> V -> Prop) (s : V -> Nat -> Prop) : Prop :=
  forall u v i j, le u v -> s u i -> s v j -> i <= j

theorem intermediate_color {V : Type} (le : V -> V -> Prop)
    (s : V -> Nat -> Prop) (h : Compatible le s)
    (u z v : V) (i j : Nat) (huz : le u z) (hzv : le z v)
    (hiu : s u i) (hiv : s v i) (hj : s z j) : j = i := by
  exact Nat.le_antisymm (h z v j i hzv hj hiv) (h u z i j huz hiu hj)

theorem support_convex {V : Type} (le : V -> V -> Prop)
    (s : V -> Nat -> Prop) (h : Compatible le s)
    (hne : forall v, Exists (s v))
    (u z v : V) (i : Nat) (huz : le u z) (hzv : le z v)
    (hiu : s u i) (hiv : s v i) : s z i := by
  obtain ⟨j,hj⟩ := hne z
  have he := intermediate_color le s h u z v i j huz hzv hiu hiv hj
  simpa [he] using hj

#print axioms alt_const
#print axioms allAlt_one
#print axioms compress_all
#print axioms root_tail_cancels
#print axioms paired_denominator
#print axioms paired_parity
#print axioms intermediate_color
#print axioms support_convex
end SetValued31
