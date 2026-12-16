import Lean

-- If a nonzero sum-zero eigenvector on at most four support vertices
-- exists over F_13, pad with isolated vertices, permute a nonzero
-- coordinate first, and scale it to 1. This is the finite normalized test.
private def bit (m j : Nat) : Nat := (m / (2^j)) % 2
private def fails (m a b : Nat) : Bool :=
  let c := (26 - ((1+a+b) % 13)) % 13
  let e01 := bit m 0
  let e02 := bit m 1
  let e03 := bit m 2
  let e12 := bit m 3
  let e13 := bit m 4
  let e23 := bit m 5
  ((e01*a + e02*b + e03*c) % 13 != 6) ||
  ((e01 + e12*b + e13*c) % 13 != (6*a)%13) ||
  ((e02 + e12*a + e23*c) % 13 != (6*b)%13) ||
  ((e03 + e13*a + e23*b) % 13 != (6*c)%13)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
example : (List.range 64).all (fun m => (List.range 13).all (fun a =>
    (List.range 13).all (fun b => fails m a b))) = true := by decide
