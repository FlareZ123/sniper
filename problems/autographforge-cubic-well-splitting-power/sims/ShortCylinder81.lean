import Std.Tactic.BVDecide

set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace ShortCylinder81
def count (x : BitVec 34) : BitVec 6 :=
  (if x.getLsbD 0 then 1 else 0) +
  (if x.getLsbD 1 then 1 else 0) +
  (if x.getLsbD 2 then 1 else 0) +
  (if x.getLsbD 3 then 1 else 0) +
  (if x.getLsbD 4 then 1 else 0) +
  (if x.getLsbD 5 then 1 else 0) +
  (if x.getLsbD 6 then 1 else 0) +
  (if x.getLsbD 7 then 1 else 0) +
  (if x.getLsbD 8 then 1 else 0) +
  (if x.getLsbD 9 then 1 else 0) +
  (if x.getLsbD 10 then 1 else 0) +
  (if x.getLsbD 11 then 1 else 0) +
  (if x.getLsbD 12 then 1 else 0) +
  (if x.getLsbD 13 then 1 else 0) +
  (if x.getLsbD 14 then 1 else 0) +
  (if x.getLsbD 15 then 1 else 0) +
  (if x.getLsbD 16 then 1 else 0) +
  (if x.getLsbD 17 then 1 else 0) +
  (if x.getLsbD 18 then 1 else 0) +
  (if x.getLsbD 19 then 1 else 0) +
  (if x.getLsbD 20 then 1 else 0) +
  (if x.getLsbD 21 then 1 else 0) +
  (if x.getLsbD 22 then 1 else 0) +
  (if x.getLsbD 23 then 1 else 0) +
  (if x.getLsbD 24 then 1 else 0) +
  (if x.getLsbD 25 then 1 else 0) +
  (if x.getLsbD 26 then 1 else 0) +
  (if x.getLsbD 27 then 1 else 0) +
  (if x.getLsbD 28 then 1 else 0) +
  (if x.getLsbD 29 then 1 else 0) +
  (if x.getLsbD 30 then 1 else 0) +
  (if x.getLsbD 31 then 1 else 0) +
  (if x.getLsbD 32 then 1 else 0) +
  (if x.getLsbD 33 then 1 else 0)
def separated (s t : BitVec 34) : Bool :=
  let c := ~~~(s ||| t)
  (!(c.getLsbD 0 && t.getLsbD 1) && !(t.getLsbD 0 && c.getLsbD 1)) &&
  (!(c.getLsbD 0 && t.getLsbD 6) && !(t.getLsbD 0 && c.getLsbD 6)) &&
  (!(c.getLsbD 0 && t.getLsbD 30) && !(t.getLsbD 0 && c.getLsbD 30)) &&
  (!(c.getLsbD 1 && t.getLsbD 7) && !(t.getLsbD 1 && c.getLsbD 7)) &&
  (!(c.getLsbD 1 && t.getLsbD 30) && !(t.getLsbD 1 && c.getLsbD 30)) &&
  (!(c.getLsbD 2 && t.getLsbD 3) && !(t.getLsbD 2 && c.getLsbD 3)) &&
  (!(c.getLsbD 2 && t.getLsbD 8) && !(t.getLsbD 2 && c.getLsbD 8)) &&
  (!(c.getLsbD 2 && t.getLsbD 30) && !(t.getLsbD 2 && c.getLsbD 30)) &&
  (!(c.getLsbD 3 && t.getLsbD 9) && !(t.getLsbD 3 && c.getLsbD 9)) &&
  (!(c.getLsbD 3 && t.getLsbD 31) && !(t.getLsbD 3 && c.getLsbD 31)) &&
  (!(c.getLsbD 4 && t.getLsbD 5) && !(t.getLsbD 4 && c.getLsbD 5)) &&
  (!(c.getLsbD 4 && t.getLsbD 10) && !(t.getLsbD 4 && c.getLsbD 10)) &&
  (!(c.getLsbD 4 && t.getLsbD 31) && !(t.getLsbD 4 && c.getLsbD 31)) &&
  (!(c.getLsbD 5 && t.getLsbD 11) && !(t.getLsbD 5 && c.getLsbD 11)) &&
  (!(c.getLsbD 5 && t.getLsbD 31) && !(t.getLsbD 5 && c.getLsbD 31)) &&
  (!(c.getLsbD 6 && t.getLsbD 11) && !(t.getLsbD 6 && c.getLsbD 11)) &&
  (!(c.getLsbD 6 && t.getLsbD 12) && !(t.getLsbD 6 && c.getLsbD 12)) &&
  (!(c.getLsbD 7 && t.getLsbD 8) && !(t.getLsbD 7 && c.getLsbD 8)) &&
  (!(c.getLsbD 7 && t.getLsbD 13) && !(t.getLsbD 7 && c.getLsbD 13)) &&
  (!(c.getLsbD 8 && t.getLsbD 14) && !(t.getLsbD 8 && c.getLsbD 14)) &&
  (!(c.getLsbD 9 && t.getLsbD 10) && !(t.getLsbD 9 && c.getLsbD 10)) &&
  (!(c.getLsbD 9 && t.getLsbD 15) && !(t.getLsbD 9 && c.getLsbD 15)) &&
  (!(c.getLsbD 10 && t.getLsbD 16) && !(t.getLsbD 10 && c.getLsbD 16)) &&
  (!(c.getLsbD 11 && t.getLsbD 17) && !(t.getLsbD 11 && c.getLsbD 17)) &&
  (!(c.getLsbD 12 && t.getLsbD 13) && !(t.getLsbD 12 && c.getLsbD 13)) &&
  (!(c.getLsbD 12 && t.getLsbD 18) && !(t.getLsbD 12 && c.getLsbD 18)) &&
  (!(c.getLsbD 13 && t.getLsbD 19) && !(t.getLsbD 13 && c.getLsbD 19)) &&
  (!(c.getLsbD 14 && t.getLsbD 15) && !(t.getLsbD 14 && c.getLsbD 15)) &&
  (!(c.getLsbD 14 && t.getLsbD 20) && !(t.getLsbD 14 && c.getLsbD 20)) &&
  (!(c.getLsbD 15 && t.getLsbD 21) && !(t.getLsbD 15 && c.getLsbD 21)) &&
  (!(c.getLsbD 16 && t.getLsbD 17) && !(t.getLsbD 16 && c.getLsbD 17)) &&
  (!(c.getLsbD 16 && t.getLsbD 22) && !(t.getLsbD 16 && c.getLsbD 22)) &&
  (!(c.getLsbD 17 && t.getLsbD 23) && !(t.getLsbD 17 && c.getLsbD 23)) &&
  (!(c.getLsbD 18 && t.getLsbD 23) && !(t.getLsbD 18 && c.getLsbD 23)) &&
  (!(c.getLsbD 18 && t.getLsbD 24) && !(t.getLsbD 18 && c.getLsbD 24)) &&
  (!(c.getLsbD 19 && t.getLsbD 20) && !(t.getLsbD 19 && c.getLsbD 20)) &&
  (!(c.getLsbD 19 && t.getLsbD 25) && !(t.getLsbD 19 && c.getLsbD 25)) &&
  (!(c.getLsbD 20 && t.getLsbD 26) && !(t.getLsbD 20 && c.getLsbD 26)) &&
  (!(c.getLsbD 21 && t.getLsbD 22) && !(t.getLsbD 21 && c.getLsbD 22)) &&
  (!(c.getLsbD 21 && t.getLsbD 27) && !(t.getLsbD 21 && c.getLsbD 27)) &&
  (!(c.getLsbD 22 && t.getLsbD 28) && !(t.getLsbD 22 && c.getLsbD 28)) &&
  (!(c.getLsbD 23 && t.getLsbD 29) && !(t.getLsbD 23 && c.getLsbD 29)) &&
  (!(c.getLsbD 24 && t.getLsbD 25) && !(t.getLsbD 24 && c.getLsbD 25)) &&
  (!(c.getLsbD 24 && t.getLsbD 33) && !(t.getLsbD 24 && c.getLsbD 33)) &&
  (!(c.getLsbD 25 && t.getLsbD 32) && !(t.getLsbD 25 && c.getLsbD 32)) &&
  (!(c.getLsbD 26 && t.getLsbD 27) && !(t.getLsbD 26 && c.getLsbD 27)) &&
  (!(c.getLsbD 26 && t.getLsbD 32) && !(t.getLsbD 26 && c.getLsbD 32)) &&
  (!(c.getLsbD 27 && t.getLsbD 32) && !(t.getLsbD 27 && c.getLsbD 32)) &&
  (!(c.getLsbD 28 && t.getLsbD 29) && !(t.getLsbD 28 && c.getLsbD 29)) &&
  (!(c.getLsbD 28 && t.getLsbD 33) && !(t.getLsbD 28 && c.getLsbD 33)) &&
  (!(c.getLsbD 29 && t.getLsbD 33) && !(t.getLsbD 29 && c.getLsbD 33))
def intact (s t : BitVec 34) : Bool :=
  (((s ||| t) &&& 17043521) == 0) ||
  (((s ||| t) &&& 34087042) == 0) ||
  (((s ||| t) &&& 68174084) == 0) ||
  (((s ||| t) &&& 136348168) == 0) ||
  (((s ||| t) &&& 272696336) == 0) ||
  (((s ||| t) &&& 545392672) == 0)
theorem separator_bound (s t : BitVec 34)
    (hd : s &&& t = 0) (hs : count s ≤ 5)
    (hc : intact s t = true) (he : separated s t = true) :
    count t ≤ 9 := by
  unfold count intact separated at *
  bv_decide (config := { timeout := 600 })

#print axioms separator_bound
end ShortCylinder81
