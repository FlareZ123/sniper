import Std

namespace CutIdentities
variable {V : Type}

-- A list of endpoint pairs permits parallel edges.  Loops contribute zero.
def cutBit (x y : Bool) : Nat := if x = y then 0 else 1

def cut (E : List (V × V)) (S : V → Bool) : Nat :=
  (E.map (fun e => cutBit (S e.1) (S e.2))).sum

def union (S T : V → Bool) : V → Bool := fun x => S x || T x
def inter (S T : V → Bool) : V → Bool := fun x => S x && T x
def diff (S T : V → Bool) : V → Bool := fun x => S x && !T x

def submodBit (a b c d : Bool) : Prop :=
  cutBit a b + cutBit c d ≥ cutBit (a || c) (b || d) + cutBit (a && c) (b && d)

theorem submodBit_true (a b c d : Bool) : submodBit a b c d := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp [submodBit, cutBit]

theorem cut_submodular (E : List (V × V)) (S T : V → Bool) :
    cut E (union S T) + cut E (inter S T) ≤ cut E S + cut E T := by
  induction E with
  | nil => simp [cut]
  | cons e E ih =>
    have he := submodBit_true (S e.1) (S e.2) (T e.1) (T e.2)
    simp [submodBit] at he
    simp only [cut, List.map_cons, List.sum_cons, union, inter] at ih ⊢
    omega

-- Count edges between two disjoint sets, once per undirected edge.
def betweenBit (a b c d : Bool) : Nat :=
  if (a && d) || (b && c) then 1 else 0

def between (E : List (V × V)) (S T : V → Bool) : Nat :=
  (E.map (fun e => betweenBit (S e.1) (S e.2) (T e.1) (T e.2))).sum

def outside (S T : V → Bool) : V → Bool := fun x => !(S x || T x)

theorem posmodBit (a b c d : Bool) :
    cutBit a b + cutBit c d = cutBit (a && !c) (b && !d) +
      cutBit (c && !a) (d && !b) +
      2 * betweenBit (a && c) (b && d) (!(a || c)) (!(b || d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp [cutBit, betweenBit]

theorem cut_posimodular_exact (E : List (V × V)) (S T : V → Bool) :
    cut E S + cut E T = cut E (diff S T) + cut E (diff T S) +
      2 * between E (inter S T) (outside S T) := by
  induction E with
  | nil => simp [cut, between]
  | cons e E ih =>
    have he := posmodBit (S e.1) (S e.2) (T e.1) (T e.2)
    simp only [cut, between, List.map_cons, List.sum_cons, diff, inter, outside] at ih ⊢
    omega

-- Exact arithmetic in the degree count.  h basis rows; m columns;
-- p private columns; s doubled rows; E excess shared incidence.
theorem dimensionBound (m h d p s E : Nat)
    (hrank : h+d≤m) (hinc : 3*h+p=2*m+s+E)
    (hprivate : p≤8*s+24*E) (hp : p≤h) : 95*d≤47*m := by omega

-- Derive the bound on private columns from the port cut bound.
theorem privateBudget (pClean pBad b s t H E e : Nat)
    (hclean : pClean≤4*b) (hbad : pBad+b+2*e+H=2*s+3*t)
    (ht : t≤H) (hH : H≤3*E) : pClean+pBad≤8*s+24*E := by omega

end CutIdentities
#print axioms CutIdentities.cut_submodular
#print axioms CutIdentities.cut_posimodular_exact
#print axioms CutIdentities.dimensionBound
#print axioms CutIdentities.privateBudget
