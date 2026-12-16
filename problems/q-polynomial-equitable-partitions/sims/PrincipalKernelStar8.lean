import Std

namespace PrincipalKernelStar8

abbrev Pair := Nat × Nat

def pairs : List Pair := [(1,1),(1,2),(1,3),(1,4),(2,2),(2,3),(2,4),(3,3),(3,4),(4,4)]

def countEdge (c l : Nat) (ab : Pair) : Nat :=
  (if ab.1 == c || ab.1 == l then 1 else 0) +
  (if ab.2 == c || ab.2 == l then 1 else 0)

def role (sigma c l : Nat) (absent : Bool) : Bool :=
  let same := fun i j : Nat => ((i == c || i == l) == (j == c || j == l))
  if absent then
    (countEdge c l (0,sigma) == countEdge c l (2,3)) &&
      (sigma == 1 || same 1 2) && (same 1 2 || same 3 sigma)
  else countEdge c l (0,sigma) == countEdge c l (1,2)

def layouts (sigma : Nat) : List (Nat × Nat) :=
  (List.range 5).flatMap fun c =>
    ((List.range 5).filter (fun i => i != 0 && i != c)).filterMap fun i =>
      let leaves := (List.range 5).filter (fun l => l != c && l != i)
      if leaves.all (fun l => role sigma c l true || role sigma c l false) &&
         leaves.any (fun l => role sigma c l false) then some (c,i) else none

theorem star_layout_one : layouts 1 = [(3,2)] := by decide

theorem star_layout_two : layouts 2 = [(3,1)] := by decide

-- The three edges are 03, sigma3 and 34. Axes p,r are absent,
-- present respectively; the q-axis is encoded by qa.
def cube (sigma : Nat) (qa : Bool) : List (Pair × Pair × Pair × Pair) :=
  let p : Pair := (2,3)
  let q : Pair := if qa then (2,3) else (1,2)
  let r : Pair := (1,2)
  let pgood := fun a : Pair => a.1 != 1 || a == (1,2)
  pairs.flatMap fun pq =>
    pairs.flatMap fun pr =>
      pairs.flatMap fun qr =>
        pairs.filterMap fun pqr =>
          if pgood pq && pgood pr && pgood pqr && (!qa || pgood qr) &&
             countEdge 0 3 pq == countEdge 0 3 q &&
             countEdge sigma 3 pq == countEdge sigma 3 p &&
             countEdge 0 3 pr == countEdge 0 3 r &&
             countEdge 3 4 pr == countEdge 3 4 p &&
             countEdge sigma 3 qr == countEdge sigma 3 r &&
             countEdge 3 4 qr == countEdge 3 4 q &&
             countEdge 0 3 pqr == countEdge 0 3 qr &&
             countEdge sigma 3 pqr == countEdge sigma 3 pr &&
             countEdge 3 4 pqr == countEdge 3 4 pq &&
             (qa || (pr.2 <= pqr.2+1 && pqr.2 <= pr.2+1)) then
            some (pq,pr,qr,pqr) else none

set_option maxHeartbeats 0 in
theorem star_cube_one_present : cube 1 false = [] := by decide
set_option maxHeartbeats 0 in
theorem star_cube_one_absent : cube 1 true = [] := by decide
set_option maxHeartbeats 0 in
theorem star_cube_two_present : cube 2 false = [] := by decide

#print axioms star_layout_one
#print axioms star_layout_two
#print axioms star_cube_one_present
#print axioms star_cube_one_absent
#print axioms star_cube_two_present

end PrincipalKernelStar8
