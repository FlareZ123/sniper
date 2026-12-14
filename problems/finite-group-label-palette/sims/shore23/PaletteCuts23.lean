import Std
namespace PaletteCuts23
def bit (m i : Nat) : Nat := m / 2^i % 2
def responseIndex (a b x : Nat) : Nat :=
  let r0 := a % 4 + bit x 0 + bit x 1
  let r1 := (a % 4 + 2 * (a / 4)) % 4 + bit x 2
  let r2 := b % 4 + bit x 0
  let r3 := b / 4 % 4 + bit x 1
  let r4 := (b % 4 + b / 4 % 4 + 2 * (b / 16)) % 4 + bit x 2
  bit r0 0 + 2 * bit r1 0 + 4 * bit r2 0 + 8 * bit r3 0 +
  16 * ((bit r0 1 + bit r2 1) % 2) +
  32 * ((bit r0 1 + bit r3 1) % 2) +
  64 * ((bit r1 1 + bit r4 1) % 2)
def coverage (a b : Nat) : Nat :=
  ((List.range 8).filter (fun i => bit a i == 1)).foldl (fun s i =>
    ((List.range 32).filter (fun j => bit b j == 1)).foldl (fun t j =>
      (List.range 8).foldl (fun u x => u ||| (2 ^ responseIndex i j x)) t) s) 0
def aMinima : List Nat := [61,109]
def bMinima : List Nat := [334318007,401165747,862808375,870934963,58097371,
  327053011,393079987,766743533,921292087,1295496937,1823709037,401435959,
  401460631,871222707,871230519,938240439,1518231259,1518238427,1518239323,1534754395]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem star_edge_all_antichain_pairs :
    aMinima.all (fun a => bMinima.all (fun b => coverage a b == 2^128-1)) = true := by
  decide
#print axioms star_edge_all_antichain_pairs
end PaletteCuts23
