import Std
namespace Agent76
abbrev C := Fin 3
/- In a partial 3-tree the earlier neighbors in the completion form a clique
   of at most three vertices. A new mark must avoid an all-equal earlier
   set in the actual graph, and avoid every color repeated in a pair of
   completion predecessors. The latter preserves nonmonochromatic triangles.
   These exact local theorems use an Option for an absent predecessor. -/
def sameAll (p : C) (l : List C) : Bool := !l.isEmpty && l.all (· == p)
def repeated (p : C) (l : List C) : Bool := (l.filter (· == p)).length ≥ 2

def chooseOK (p : C) (completion actual : List C) : Bool :=
  !repeated p completion && !sameAll p actual &&
  (!actual.isEmpty || actual.isEmpty)

def sub (x : List C) (m : Fin 8) : List C :=
  ((x.zipIdx).filter (fun (_,i) => m.val.testBit i)).map Prod.fst

def col : List C := [0,1,2]
def opts : List (Option C) := [none,some 0,some 1,some 2]
def predecessors (a b c : Option C) : List C := [a,b,c].filterMap id

def mono3 (xs : List C) : Bool := xs.length == 3 && col.any (fun p => sameAll p xs)

def markProperty (a b c : Option C) (m : Fin 8) : Bool :=
  let xs := predecessors a b c
  mono3 xs || col.any (fun p => chooseOK p xs (sub xs m))

theorem mark_choice : ∀ a b c : Fin 4, ∀ m : Fin 8,
    markProperty (opts[a.val]!) (opts[b.val]!) (opts[c.val]!) m = true := by decide

/- All injective color lists of length at most three. For positive-degree
   vertices a designated mark is used. Each outgoing color avoids the mark
   at its head. If the head list is constant it must differ from the mark;
   a triple of equal head marks is ruled out. -/
def assignments : List (List C) := [[],[0],[1],[2],
 [0,1],[0,2],[1,0],[1,2],[2,0],[2,1],
 [0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]]

def assignmentOK (xs ys : List C) (p : C) : Bool :=
  xs.length == ys.length && (ys.eraseDups.length == ys.length) &&
  ((xs.zip ys).all (fun (x,y) => x != y)) &&
  (xs.isEmpty || ys.contains p)

def assignmentProperty (xs : List C) (p : C) : Bool :=
  mono3 xs || sameAll p xs || assignments.any (fun ys => assignmentOK xs ys p)

theorem local_matching : ∀ a b c : Fin 4, ∀ p : C,
    assignmentProperty (predecessors (opts[a.val]!) (opts[b.val]!) (opts[c.val]!)) p = true := by decide

#print axioms mark_choice
#print axioms local_matching
end Agent76
