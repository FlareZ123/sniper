import Lean

namespace FourActiveCoefficient12

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

abbrev Quad := Nat × Nat × Nat × Nat

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

def get (q : Quad) (i : Nat) : Nat :=
  match i with
  | 0 => q.1
  | 1 => q.2.1
  | 2 => q.2.2.1
  | _ => q.2.2.2

def dec (q : Quad) (i : Nat) : Quad :=
  match i with
  | 0 => (q.1 - 1, q.2.1, q.2.2.1, q.2.2.2)
  | 1 => (q.1, q.2.1 - 1, q.2.2.1, q.2.2.2)
  | 2 => (q.1, q.2.1, q.2.2.1 - 1, q.2.2.2)
  | _ => (q.1, q.2.1, q.2.2.1, q.2.2.2 - 1)

def le (a b : Quad) : Bool :=
  get a 0 <= get b 0 && get a 1 <= get b 1 &&
  get a 2 <= get b 2 && get a 3 <= get b 3

def sub (a b : Quad) : Quad :=
  (a.1 - b.1, a.2.1 - b.2.1, a.2.2.1 - b.2.2.1, a.2.2.2 - b.2.2.2)

def factProd (q : Quad) : Nat :=
  fact q.1 * fact q.2.1 * fact q.2.2.1 * fact q.2.2.2

def compositions (n : Nat) : List Quad :=
  (List.range (n + 1)).flatMap fun a =>
    (List.range (n - a + 1)).flatMap fun b =>
      (List.range (n - a - b + 1)).map fun c =>
        (a, b, c, n - a - b - c)

def topTwoSum (r : Nat) (q : Quad) : Nat :=
  let step := fun (best : Nat × Nat) (x : Nat) =>
    if x >= best.1 then (x, best.1)
    else if x > best.2 then (best.1, x)
    else best
  let best := ([r, q.1, q.2.1, q.2.2.1, q.2.2.2] : List Nat).foldl step (0, 0)
  best.1 + best.2

def delta (r : Nat) (z : Quad) (i : Nat) : Int :=
  Int.ofNat (topTwoSum r z) - Int.ofNat (topTwoSum (r + 1) (dec z i))

def markedCount (r : Nat) (z : Quad) (sign : Int) : Nat :=
  (List.range 4).foldl (fun acc i =>
    if get z i > 0 && delta r z i == sign then acc + get z i else acc) 0

def coefficient (s r : Nat) (sign : Int) (z : Quad) : Nat :=
  let multinomial := fact (s + 1) / factProd z
  (multinomial * markedCount r z sign) / (s + 1)

def convAB (s r : Nat) (target : Quad) : Nat :=
  (compositions (s + 2)).foldl (fun acc z =>
    if le z target then
      acc + coefficient (s + 1) r 1 z * coefficient s r (-1) (sub target z)
    else acc) 0

def convBA (s r : Nat) (target : Quad) : Nat :=
  (compositions (s + 1)).foldl (fun acc z =>
    if le z target then
      acc + coefficient s r 1 z * coefficient (s + 1) r (-1) (sub target z)
    else acc) 0

def determinantCoefficient (s r : Nat) (target : Quad) : Int :=
  Int.ofNat (convAB s r target) - Int.ofNat (convBA s r target)

def target : Quad := (1, 8, 4, 4)

theorem negative_coefficient_8441 :
    determinantCoefficient 7 1 target = -13440 := by
  decide

theorem negative_coefficient_9440 :
    determinantCoefficient 7 1 (9, 4, 4, 0) = -5250 := by
  decide

theorem positive_majorizer_coefficient_8540 :
    determinantCoefficient 7 1 (8, 5, 4, 0) = 10682 := by
  decide

theorem positive_majorizer_coefficient_9530 :
    determinantCoefficient 7 1 (9, 5, 3, 0) = 11410 := by
  decide

end FourActiveCoefficient12
