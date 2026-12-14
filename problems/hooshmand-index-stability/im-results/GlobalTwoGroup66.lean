import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def Good3 (a b c : BitVec 3) : Prop :=
  a ≠ 0 → b ≠ 0 → a ≠ b → c = 0 ∨ c = a ∨ c = b

instance (a b c : BitVec 3) : Decidable (Good3 a b c) := by
  unfold Good3
  infer_instance

theorem independent_triple_zero : ∀ (u v w : BitVec 3),
    Good3 1 2 u → Good3 1 4 v → Good3 2 4 w →
    Good3 u 4 (7 ^^^ u ^^^ v ^^^ w) →
    Good3 v 2 (7 ^^^ u ^^^ v ^^^ w) →
    Good3 w 1 (7 ^^^ u ^^^ v ^^^ w) →
    Good3 u v w → u = 0 ∧ v = 0 ∧ w = 0 := by
  decide

#print axioms independent_triple_zero

abbrev C := BitVec 2
abbrev Tab := Array C

def good (a b c : C) : Bool :=
  a == 0 || b == 0 || a == b || c == 0 || c == a || c == b

def atQ (q : Tab) (i : Nat) : C := q[i]?.getD 0

def lin (bs : List C) (x : Nat) : C :=
  match bs with
  | [] => 0
  | b :: rest => (if x % 2 == 1 then b else 0) ^^^ lin rest (x / 2)

def extend (q : Tab) (w : C) (bs : List C) : Tab :=
  q ++ ((List.range q.size).map fun x => w ^^^ atQ q x ^^^ lin bs x).toArray

def base (c : Fin 2) : Tab := #[0,1,2,BitVec.ofNat 2 c.val]
def u3 (c : Fin 2) (w bx b_y : C) : Tab := extend (base c) w [bx,b_y]

def selected : List (Nat × Nat) := [(9,4),(9,6),(10,4),(10,5),(10,6),(10,7),(9,5),(9,7),
  (4,2),(4,3),(5,2),(5,3),(12,2),(12,3),(13,2),(13,3),(4,1),(6,1),(12,1),(14,1)]
def validSelected (q : Tab) : Bool := selected.all fun (x,y) => good (atQ q x) (atQ q y) (atQ q (x ^^^ y))

def d (c : Fin 2) : C := 3 ^^^ BitVec.ofNat 2 c.val
def out (a b : C) : Bool := a != 0 && a != b

theorem kernel_interaction : ∀ (c : Fin 2) (w bx b_y k : C),
    k ≠ 0 → (out bx (d c) || out b_y (d c)) = true →
    validSelected (extend (u3 c w bx b_y) 0 [0,0,k]) = true →
    k = d c ∧ out bx (d c) = true ∧ out b_y (d c) = (c.val == 0) := by
  decide

#print axioms kernel_interaction
