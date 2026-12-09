import Std

namespace RingBoundary38

def g (u v : Fin 6) : Bool :=
  let a := min u.val v.val
  let b := max u.val v.val
  (a == 0 && b == 2) || (a == 1 && b == 5) ||
    (a == 2 && b == 4) || (a == 3 && b == 4) || (a == 3 && b == 5)

def h (u v : Fin 6) : Bool :=
  let a := min u.val v.val
  let b := max u.val v.val
  g u v || (a == 0 && b == 3) || (a == 0 && b == 5) ||
    (a == 1 && b == 2) || (a == 1 && b == 4) ||
    (a == 2 && b == 3) || (a == 4 && b == 5)

def allV : List (Fin 6) := List.finRange 6

def has (s : Nat) (v : Fin 6) : Bool := s.testBit v.val

def verts (s : Nat) : List (Fin 6) := allV.filter (has s)

def bnd (s : Nat) : Nat :=
  (allV.filter (fun v => !has s v && (verts s).any (g v))).length

def connected (s : Nat) : Bool :=
  match verts s with
  | [] => false
  | a :: _ =>
    let reach := (List.range 6).foldl (fun (t : List (Fin 6)) _ =>
      (verts s).filter (fun v => t.contains v || t.any (h v))) [a]
    (verts s).all (fun v => reach.contains v)

theorem subgraph : ∀ u v : Fin 6, g u v = true → h u v = true := by decide

theorem degrees : ∀ u : Fin 6,
    (allV.filter (g u)).length + (if u.val < 2 then 1 else 0) = 2 ∧
    (allV.filter (h u)).length + (if u.val < 2 then 1 else 0) = 4 := by decide

theorem localConnected : ∀ s : Fin 64, connected s.val = true → bnd s.val ≤ 3 := by decide

theorem twoPorts : ∀ s : Fin 64,
    connected s.val = true → s.val.testBit 0 = true → s.val.testBit 1 = true → bnd s.val ≤ 2 := by decide

theorem splitPorts : ∀ s : Fin 64,
    s.val.testBit 0 = true → s.val.testBit 1 = true → bnd s.val ≤ 3 := by decide

theorem middleWitness : connected 7 = true ∧ bnd 7 = 2 := by decide

theorem endpointWitnesses : connected 6 = true ∧ bnd 6 = 3 ∧ connected 9 = true ∧ bnd 9 = 3 := by decide

/-- At most two endpoint blocks and two outgoing incidences. -/
theorem partialRingBound (m k b : Nat) (hk : k < m) (h2 : 2 ≤ k)
    (hb : b ≤ 2*(k-2)+3+3+2) : b ≤ 2*m+2 := by omega

theorem allRingPathBound (m b q : Nat) (hm : 2 ≤ m) (hq : q ≤ 1)
    (hb : b ≤ 2*(m-2)+6-q+q) : b ≤ 2*m+2 := by omega

theorem allRingCycleBound (m b : Nat) (hm : 1 ≤ m)
    (hb : b ≤ 2*(m-1)+3) : b ≤ 2*m+2 := by omega

#print axioms subgraph
#print axioms degrees
#print axioms localConnected
#print axioms twoPorts
#print axioms splitPorts
#print axioms middleWitness
#print axioms endpointWitnesses
#print axioms partialRingBound
#print axioms allRingPathBound
#print axioms allRingCycleBound

end RingBoundary38
