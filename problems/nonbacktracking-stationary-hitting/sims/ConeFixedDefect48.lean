import Std

/- Positive rational interval arithmetic with exact cross multiplication.
   No rounding or native evaluation is used in the certificates. -/
structure Q48 where
  num : Nat
  den : Nat
  deriving Inhabited

def q48 (n d : Nat) : Q48 := ⟨n,d⟩
def qnat48 (n : Nat) : Q48 := q48 n 1
def qadd48 (a b : Q48) : Q48 := q48 (a.num*b.den+b.num*a.den) (a.den*b.den)
def qmul48 (a b : Q48) : Q48 := q48 (a.num*b.num) (a.den*b.den)
def qinv48 (a : Q48) : Q48 := q48 a.den a.num
def qdiv48 (a b : Q48) : Q48 := qmul48 a (qinv48 b)
def qlt48 (a b : Q48) : Bool := a.num*b.den < b.num*a.den
local infixl:65 " +q " => qadd48
local infixl:70 " *q " => qmul48
local infixl:70 " /q " => qdiv48
local infix:50 " <q " => qlt48

def qsum48 : List Q48 → Q48
  | [] => qnat48 0
  | a::as => a +q qsum48 as

def subsets48 {α : Type} : List α → List (List α)
  | [] => [[]]
  | a::as => let S := subsets48 as; S ++ S.map (a::·)

def edges348 : List (Nat × Nat) := [(0,1),(0,2),(1,2)]
def edges448 : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]

def excluded48 (lo hi : List Q48) (E : List (Nat × Nat)) : Bool :=
  let r := qnat48 lo.length
  let al := qsum48 lo
  let au := qsum48 hi
  let wl := hi.map qinv48
  let wu := lo.map qinv48
  let wh := qsum48 wu
  let hl := qsum48 (E.map (fun e => wl[e.1]! +q wl[e.2]!))
  let hu := qsum48 (E.map (fun e => wu[e.1]! +q wu[e.2]!))
  let el := qsum48 (E.map (fun e => wl[e.1]! *q wl[e.2]!))
  let bl := r *q (qnat48 3 +q al) /q (hu +q r)
  let bu := r *q (qnat48 3 +q au) /q (hl +q r)
  (qnat48 1 <q bl) || (bu <q (qnat48 2 +q al) /q (r +q qnat48 2)) ||
    ((wh +q r *q r +q r /q bl) <q qnat48 2 *q bl *q el)

def check348 (a : List Q48) : Bool := (subsets48 edges348).all (excluded48 a a)
def check448 (a : List Q48) : Bool := (subsets48 edges448).all (excluded48 a a)

theorem r3_singles : check348 [q48 1 3,q48 1 3,q48 1 3] = true := by decide
theorem r3_mixed : check348 [q48 1 3,q48 2 3,q48 2 3] = true := by decide
theorem r3_pairs : check348 [q48 2 3,q48 2 3,q48 2 3] = true := by decide
theorem r3_two_pairs : check348 [q48 1 1,q48 1 2,q48 1 2] = true := by decide

theorem r4_singles : check448 [q48 1 4,q48 1 4,q48 1 4,q48 1 4] = true := by decide
theorem r4_two_single_pair : check448 [q48 1 4,q48 1 4,q48 1 2,q48 1 2] = true := by decide
theorem r4_single_three_pairs : check448 [q48 1 4,q48 1 2,q48 1 2,q48 1 2] = true := by decide
theorem r4_single_two_pairs : check448 [q48 1 4,q48 3 4,q48 3 8,q48 3 8] = true := by decide
theorem r4_single_triple : check448 [q48 1 4,q48 3 4,q48 3 4,q48 3 4] = true := by decide
theorem r4_balanced_pairs : check448 [q48 1 2,q48 1 2,q48 1 2,q48 1 2] = true := by decide
theorem r4_pair_star : check448 [q48 1 1,q48 1 3,q48 1 3,q48 1 3] = true := by decide
theorem r4_two_triples : check448 [q48 1 1,q48 1 1,q48 1 2,q48 1 2] = true := by decide
theorem r4_three_triples : check448 [q48 1 1,q48 2 3,q48 2 3,q48 2 3] = true := by decide
theorem r4_all_triples : check448 [q48 3 4,q48 3 4,q48 3 4,q48 3 4] = true := by decide
theorem r4_triple_one_pair : check448 [q48 1 3,q48 1 1,q48 2 3,q48 2 3] = true := by decide
theorem r4_triple_two_pairs :
  (subsets48 edges448).all (excluded48 [q48 359 1000,q48 820 1000,q48 820 1000,q48 640 1000]
    [q48 360 1000,q48 821 1000,q48 821 1000,q48 641 1000]) = true := by decide
theorem r4_triple_three_pairs : check448 [q48 3 8,q48 3 4,q48 3 4,q48 3 4] = true := by decide

#print axioms r3_mixed
#print axioms r4_single_two_pairs
#print axioms r4_triple_two_pairs
