import Std

namespace LocalGadget14

-- A truth table is a Nat with the bit at each subset mask equal to membership.
def monotones : Nat → List Nat
  | 0 => [0,1]
  | n+1 =>
    let L := monotones n
    L.flatMap (fun a => (L.filter (fun b => a &&& b == a)).map (fun b => a ||| (b <<< (1 <<< n))))

def allowed (f z : Nat) : Bool := f.testBit z

def essential (n f z : Nat) : Nat :=
  ((List.range n).filter (fun i => z.testBit i && !allowed f (z ^^^ (1 <<< i)))).length

def subset (a z : Nat) : Bool := a &&& z == a

def minimal (n f z : Nat) : Bool := allowed f z && essential n f z == ((List.range n).filter z.testBit).length

def allowedCount (n f : Nat) : Nat := ((List.range (1 <<< n)).filter (allowed f)).length

def sizeFor (n f a : Nat) : Nat :=
  ((List.range (1 <<< n)).filter (fun z => allowed f z && subset a z)).foldl (fun s z => s + (1 <<< essential n f z)) 0

def easy (n f : Nat) : Bool :=
  let h := 1 <<< (n-1)
  allowedCount n f > h || (List.range (1 <<< n)).any (fun a => minimal n f a && sizeFor n f a > h)

def minima (n f : Nat) : List Nat := (List.range (1 <<< n)).filter (minimal n f)

#eval (monotones 5).length
#eval ((monotones 5).filter (fun f => f != 0 && !easy 5 f)).length

-- Literal matching checker, not a matching solver.
def pred (n f z y : Nat) : Bool :=
  allowed f z && subset y z && (List.range n).all (fun i => !z.testBit i || y.testBit i || !allowed f (z ^^^ (1 <<< i)))

def goodWitness (n f a : Nat) (W : List (Nat × Nat)) : Bool :=
  W.length > (1 <<< (n-1)) &&
  (W.map Prod.fst).eraseDups.length == W.length &&
  (W.map Prod.snd).eraseDups.length == W.length &&
  W.all (fun (x,y) => x < (1 <<< n) && y < (1 <<< n) && pred n f (a ||| x) y)

def tableOf (n : Nat) (M : List Nat) : Nat :=
  ((List.range (1 <<< n)).filter (fun z => M.any (fun m => subset m z))).foldl (fun t z => t ||| (1 <<< z)) 0

end LocalGadget14
namespace LocalGadget14
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem easy4 : ((monotones 4).all (fun f => f == 0 || easy 4 f)) = true := by decide
#print axioms easy4
end LocalGadget14

namespace LocalGadget14
def hardCases : List (List Nat × Nat × List (Nat × Nat)) := [
  ([7, 11, 13, 19, 21], 1, [(6, 4), (7, 5), (10, 11), (11, 10), (12, 9), (13, 8), (14, 15), (15, 14), (18, 3), (19, 2), (20, 1), (21, 0), (22, 23), (23, 22), (26, 27), (27, 26), (28, 25)]),
  ([7, 11, 13, 19, 21, 25], 1, [(6, 3), (7, 2), (10, 11), (11, 10), (12, 9), (13, 8), (14, 15), (15, 14), (18, 17), (19, 16), (20, 5), (21, 4), (22, 23), (23, 22), (24, 1), (25, 0), (26, 27)]),
  ([7, 11, 13, 22, 26, 28], 3, [(4, 7), (5, 6), (6, 5), (7, 4), (8, 3), (9, 2), (10, 1), (11, 0), (12, 15), (13, 14), (20, 23), (21, 21), (22, 19), (23, 17), (24, 27), (25, 25), (28, 31)]),
  ([7, 11, 13, 14, 19, 21, 22], 1, [(6, 4), (7, 5), (10, 11), (11, 10), (12, 9), (13, 8), (14, 15), (18, 3), (19, 2), (20, 1), (21, 0), (22, 23), (26, 27), (27, 26), (28, 25), (29, 24), (30, 31)]),
  ([7, 11, 13, 14, 19, 21, 26], 1, [(6, 4), (7, 5), (10, 11), (11, 10), (12, 9), (13, 8), (14, 15), (18, 3), (19, 2), (20, 1), (21, 0), (22, 23), (23, 22), (26, 27), (27, 25), (28, 28), (29, 24)]),
  ([7, 11, 13, 19, 21, 26, 28], 1, [(6, 4), (7, 5), (10, 11), (11, 10), (12, 9), (13, 8), (14, 15), (15, 14), (18, 3), (19, 2), (20, 1), (21, 0), (22, 23), (23, 22), (26, 27), (27, 25), (28, 29)]),
  ([7, 11, 13, 14, 19, 21, 22, 25], 1, [(6, 3), (7, 2), (10, 11), (11, 10), (12, 9), (13, 8), (14, 15), (18, 17), (19, 16), (20, 5), (21, 4), (22, 23), (24, 1), (25, 0), (26, 27), (27, 26), (28, 29)]),
  ([7, 11, 13, 14, 19, 21, 26, 28], 1, [(6, 4), (7, 5), (10, 11), (11, 10), (12, 9), (13, 8), (14, 15), (18, 3), (19, 2), (20, 1), (21, 0), (22, 23), (23, 22), (26, 27), (27, 25), (28, 29), (30, 31)]),
  ([7, 11, 13, 14, 19, 21, 22, 25, 26], 1, [(6, 3), (7, 2), (10, 11), (11, 10), (12, 9), (13, 8), (14, 15), (18, 17), (19, 16), (20, 5), (21, 4), (22, 23), (24, 1), (25, 0), (26, 27), (28, 29), (29, 28)]),
  ([7, 11, 13, 14, 19, 21, 22, 25, 26, 28], 1, [(6, 3), (7, 2), (10, 11), (11, 10), (12, 9), (13, 8), (14, 15), (18, 17), (19, 16), (20, 5), (21, 4), (22, 23), (24, 1), (25, 0), (26, 27), (28, 29), (30, 31)])
]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literalCases : hardCases.all (fun (M,a,W) => goodWitness 5 (tableOf 5 M) a W) = true := by decide
#print axioms literalCases

theorem hallArithmetic : ∀ q : Fin 8, q.val + q.val*(q.val-1)/2 ≤ 4*q.val := by decide
#print axioms hallArithmetic
end LocalGadget14
