import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SixCofactor152

def mod3 (n : Nat) : Nat := n % 3

def qvec (a : Fin 9) : Nat × Nat := (a.val % 3, (a.val / 3) % 3)

def pairQ1 (a b : Nat × Nat) : Nat := mod3 (a.1 * b.1)
def pairQ2 (a b : Nat × Nat) : Nat := mod3 (a.2 * b.2)
def pairQ3 (a b : Nat × Nat) : Nat := mod3 (a.1 * b.2 + a.2 * b.1)

def pairPhi4 (a b c d : Nat × Nat) : Nat :=
  mod3 (pairQ1 a b * pairQ2 c d + pairQ2 a b * pairQ1 c d + pairQ3 a b * pairQ3 c d)

def z (r i : Nat) : Nat × Nat :=
  match r, i with
  | 0, 0 => (0,1) | 0, 1 => (0,1) | 0, 2 => (0,1)
  | 0, 3 => (1,0) | 0, 4 => (1,0) | 0, 5 => (1,0)
  | 1, 0 => (0,1) | 1, 1 => (0,1) | 1, 2 => (0,1)
  | 1, 3 => (1,0) | 1, 4 => (1,1) | 1, 5 => (1,2)
  | 2, 0 => (0,1) | 2, 1 => (0,1) | 2, 2 => (0,2)
  | 2, 3 => (1,0) | 2, 4 => (1,0) | 2, 5 => (1,2)
  | 3, 0 => (0,1) | 3, 1 => (0,1) | 3, 2 => (1,0)
  | 3, 3 => (1,0) | 3, 4 => (2,2) | 3, 5 => (2,2)
  | 4, 0 => (0,1) | 4, 1 => (0,1) | 4, 2 => (1,0)
  | 4, 3 => (1,1) | 4, 4 => (2,1) | 4, 5 => (2,2)
  | 5, 0 => (0,1) | 5, 1 => (0,2) | 5, 2 => (1,0)
  | 5, 3 => (1,1) | 5, 4 => (2,0) | 5, 5 => (2,2)
  | _, _ => (0,0)

def phi4 (a b c d : Nat × Nat) : Nat :=
  mod3 (a.1*b.1*c.2*d.2 + a.1*b.2*c.1*d.2 + a.1*b.2*c.2*d.1 +
        a.2*b.1*c.1*d.2 + a.2*b.1*c.2*d.1 + a.2*b.2*c.1*d.1)

def qvecNat (n : Nat) : Nat × Nat := (n % 3, (n / 3) % 3)

def addQ (a b : Nat × Nat) : Nat × Nat := (mod3 (a.1+b.1), mod3 (a.2+b.2))

def bit5 (m i : Nat) : Bool := ((m / (2^i)) % 2) == 1

def fiveVec (a : Fin 59049) (i : Nat) : Nat × Nat := qvecNat ((a.val / (9^i)) % 9)

def fiveMaskSum (a : Fin 59049) (mask : Nat) : Nat × Nat :=
  (List.range 5).foldl (fun s i => if bit5 mask i then addQ s (fiveVec a i) else s) (0,0)

def isFiveAtom (a : Fin 59049) : Bool :=
  fiveMaskSum a 31 == (0,0) &&
  (List.range 30).all fun m => fiveMaskSum a (m+1) != (0,0)

def fiveDeletionPhi (a : Fin 59049) (i : Nat) : Nat :=
  match (List.range 5).filterMap (fun j => if j != i then some (fiveVec a j) else none) with
  | [u,v,w,x] => phi4 u v w x
  | _ => 0

def allFiveDeletionPhiOne (a : Fin 59049) : Bool :=
  (List.range 5).all fun i => fiveDeletionPhi a i == 1

theorem five_atom_four_deletion_phi_one :
    ∀ a : Fin 59049, isFiveAtom a = true → allFiveDeletionPhiOne a = true := by
  decide

def others (r i j : Nat) : List (Nat × Nat) :=
  (List.range 6).filterMap fun k =>
    if k != i && k != j then some (z r k) else none

def mEntry (r i j : Nat) : Nat :=
  if i == j then 0 else
    match others r i j with
    | [a,b,c,d] => phi4 a b c d
    | _ => 0

def aval (a : Fin 729) (i : Nat) : Nat := (a.val / (3^i)) % 3

def rowValue (r : Nat) (a : Fin 729) (i : Nat) : Nat :=
  mod3 ((List.range 6).foldl (fun s j => s + mEntry r i j * aval a j) 0)

def isSolution (r : Nat) (a : Fin 729) : Bool :=
  (List.range 6).all fun i => rowValue r a i == 2

def bit (m i : Nat) : Bool := ((m / (2^i)) % 2) == 1

def card6 (m : Nat) : Nat :=
  (List.range 6).foldl (fun s i => if bit m i then s+1 else s) 0

def zsum (r m : Nat) : Nat × Nat :=
  (List.range 6).foldl (fun s i =>
    if bit m i then (mod3 (s.1 + (z r i).1), mod3 (s.2 + (z r i).2)) else s) (0,0)

def asum (a : Fin 729) (m : Nat) : Nat :=
  mod3 ((List.range 6).foldl (fun s i => if bit m i then s + aval a i else s) 0)

def disjoint (m n : Nat) : Bool :=
  !(List.range 6).any fun i => bit m i && bit n i

def masks : List Nat := (List.range 62).map (fun n => n+1)

def hasPart (r : Nat) (a : Fin 729) : Bool :=
  let s := asum a 63
  if s == 1 then
    masks.any fun m =>
      ((card6 m == 2) || (card6 m == 3)) && zsum r m == (0,0) &&
      asum a m == 2 && asum a (63-m) == 2
  else if s == 0 then
    masks.any fun m =>
      card6 m == 2 && zsum r m == (0,0) && asum a m == 1 &&
      masks.any fun n => disjoint m n && card6 n == 2 && zsum r n == (0,0) &&
        asum a n == 1 && asum a (63-m-n) == 1
  else false

theorem canonical_projections_valid :
    ∀ r : Fin 6,
      (List.range 6).foldl (fun s i =>
        (mod3 (s.1 + (z r.val i).1), mod3 (s.2 + (z r.val i).2))) (0,0) = (0,0) := by
  decide

theorem four_form_pairing_identity :
    ∀ a b c d : Fin 9,
      phi4 (qvec a) (qvec b) (qvec c) (qvec d) =
        pairPhi4 (qvec a) (qvec b) (qvec c) (qvec d) := by
  decide

theorem canonical_six_projection_partition :
    ∀ r : Fin 6, ∀ a : Fin 729,
      isSolution r.val a = true → hasPart r.val a = true := by
  decide

end SixCofactor152
