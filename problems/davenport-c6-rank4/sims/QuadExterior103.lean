import Std

/- Finite binary certificates only. The analytic coefficient identity and
   compression arguments are in four-exterior-mass-agent103.md. -/
namespace QuadExterior103

def dot (a b : Nat) : Bool :=
  ((List.range 4).filter (fun k => a.testBit k && b.testBit k)).length % 2 == 1

def interior (e : List Nat) : List Nat :=
  (List.range 12 |>.map (· + 4)).filter (fun g => !e.contains g)

def flipQ (e q : List Nat) (w : Nat) : List Nat :=
  (interior e).filter (fun g => q.contains g != dot w g)

def flipD (e : List Nat) (d : List Int) (w : Nat) : List Int :=
  (e.zip d).map (fun (g,t) => if dot w g then 1-t else t)

def gap (e q : List Nat) (d : List Int) (w : Nat) : Int :=
  (flipQ e q w).length + (flipD e d w).sum - 3

def zeroD : List Int := [0,0,0,0]

def maxWords (e q : List Nat) (d : List Int) : List Nat :=
  (List.range 16).filter (fun w => gap e q d w == 0 && (flipQ e q w).length == 3)

def valid (e q : List Nat) (d : List Int) : Bool :=
  q.length == 3 && q.Nodup && q.all (interior e).contains &&
  d.length == 4 && d.sum == 0 &&
  (List.range 16).all (fun w => gap e q d w >= 0 &&
    (gap e q d w != 0 || (flipQ e q w).length >= 3))

def base (e q : List Nat) : Bool :=
  valid e q zeroD && (maxWords e q zeroD).all (fun w => e.all (fun g => !dot w g))

structure Row where
  e : List Nat
  q : List Nat
  d : List Int
  deficit : Nat
  positive : List Nat

def shift (j i : Nat) : List Int :=
  (List.range 4).map (fun k => if k == j then -1 else if k == i then 1 else 0)

def check (r : Row) : Bool :=
  valid r.e r.q r.d &&
  let ws := maxWords r.e r.q r.d
  ws.length == r.positive.length &&
  (ws.zip r.positive).all (fun (w,i) =>
    flipD r.e r.d w == shift r.deficit i &&
    valid r.e (flipQ r.e r.q w) zeroD &&
    maxWords r.e (flipQ r.e r.q w) zeroD == [0])

-- All equations are t_deficit = sum t_positive (0-based positions).
def rows : List Row := [
  -- (4, 5, 8, 10)
  ⟨[4, 5, 8, 10], [13, 14, 15], [-1, 1, 0, 0], 0, [1, 3]⟩,
  ⟨[4, 5, 8, 10], [12, 13, 15], [-1, 1, 0, 0], 0, [1, 2]⟩,
  ⟨[4, 5, 8, 10], [12, 13, 14], [1, -1, 0, 0], 1, [0, 2]⟩,
  ⟨[4, 5, 8, 10], [7, 9, 14], [0, -1, 0, 1], 1, [3, 0]⟩,
  ⟨[4, 5, 8, 10], [13, 14, 15], [0, 0, -1, 1], 2, [3, 1]⟩,
  ⟨[4, 5, 8, 10], [7, 9, 14], [1, 0, -1, 0], 2, [0, 3]⟩,
  ⟨[4, 5, 8, 10], [12, 13, 14], [0, 0, 1, -1], 3, [2, 0]⟩,
  ⟨[4, 5, 8, 10], [12, 13, 15], [0, 0, 1, -1], 3, [2, 1]⟩,
  -- (4, 5, 8, 14)
  ⟨[4, 5, 8, 14], [9, 10, 11], [-1, 0, 0, 1], 0, [3, 1, 2]⟩,
  ⟨[4, 5, 8, 14], [9, 10, 11], [-1, 0, 1, 0], 0, [2, 3]⟩,
  ⟨[4, 5, 8, 14], [9, 10, 11], [-1, 1, 0, 0], 0, [1, 3]⟩,
  ⟨[4, 5, 8, 14], [6, 11, 13], [-1, 0, 1, 0], 0, [2, 1]⟩,
  ⟨[4, 5, 8, 14], [9, 10, 11], [0, -1, 0, 1], 1, [3, 0, 2]⟩,
  ⟨[4, 5, 8, 14], [9, 10, 11], [0, -1, 1, 0], 1, [2, 3]⟩,
  ⟨[4, 5, 8, 14], [9, 10, 11], [1, -1, 0, 0], 1, [0, 3]⟩,
  ⟨[4, 5, 8, 14], [6, 10, 12], [0, -1, 1, 0], 1, [2, 0]⟩,
  ⟨[4, 5, 8, 14], [7, 10, 13], [1, 0, -1, 0], 2, [0, 1]⟩,
  ⟨[4, 5, 8, 14], [9, 10, 11], [0, 0, -1, 1], 2, [3, 1, 0]⟩,
  ⟨[4, 5, 8, 14], [7, 10, 13], [0, 1, 0, -1], 3, [1, 0]⟩,
  ⟨[4, 5, 8, 14], [6, 11, 13], [0, 1, 0, -1], 3, [1, 0, 2]⟩,
  -- (4, 5, 6, 8)
  ⟨[4, 5, 6, 8], [9, 10, 11], [-1, 0, 0, 1], 0, [3]⟩,
  ⟨[4, 5, 6, 8], [12, 13, 14], [-1, 0, 0, 1], 0, [3, 1, 2]⟩,
  ⟨[4, 5, 6, 8], [9, 10, 11], [0, -1, 0, 1], 1, [3]⟩,
  ⟨[4, 5, 6, 8], [12, 13, 14], [0, -1, 0, 1], 1, [3, 2, 0]⟩,
  ⟨[4, 5, 6, 8], [9, 10, 11], [0, 0, -1, 1], 2, [3]⟩,
  ⟨[4, 5, 6, 8], [12, 13, 14], [0, 0, -1, 1], 2, [3, 1, 0]⟩,
  ⟨[4, 5, 6, 8], [7, 9, 14], [0, 0, 1, -1], 3, [2, 1, 0]⟩,
  ⟨[4, 5, 6, 8], [7, 9, 14], [0, 1, 0, -1], 3, [1, 2]⟩,
  ⟨[4, 5, 6, 8], [7, 9, 14], [1, 0, 0, -1], 3, [0, 2]⟩,
  ⟨[4, 5, 6, 8], [7, 10, 13], [1, 0, 0, -1], 3, [0, 1]⟩,
  -- (4, 5, 8, 12)
  ⟨[4, 5, 8, 12], [9, 10, 11], [-1, 0, 0, 1], 0, [3, 2]⟩,
  ⟨[4, 5, 8, 12], [9, 10, 11], [-1, 1, 0, 0], 0, [1]⟩,
  ⟨[4, 5, 8, 12], [9, 10, 11], [0, -1, 1, 0], 1, [2, 3]⟩,
  ⟨[4, 5, 8, 12], [6, 9, 15], [0, 1, -1, 0], 2, [1]⟩,
  ⟨[4, 5, 8, 12], [7, 10, 13], [0, 1, 0, -1], 3, [1]⟩,
  -- (4, 5, 8, 9)
  ⟨[4, 5, 8, 9], [6, 10, 12], [-1, 0, 0, 1], 0, [3, 1, 2]⟩,
  ⟨[4, 5, 8, 9], [6, 10, 12], [0, -1, 1, 0], 1, [2, 3, 0]⟩,
  ⟨[4, 5, 8, 9], [6, 10, 12], [0, 1, -1, 0], 2, [1, 3, 0]⟩,
  ⟨[4, 5, 8, 9], [6, 10, 12], [1, 0, 0, -1], 3, [0, 1, 2]⟩,
]

theorem transfer_checks : rows.all check = true := by decide

theorem baseline_checks :
  base [4,5,8,10] [6,9,15] &&
  base [4,5,8,14] [6,9,15] &&
  base [4,5,6,8] [7,9,14] &&
  base [4,5,8,12] [6,7,10] &&
  base [4,5,8,9] [6,7,10] = true := by decide

-- Product identities t_i*t_j=t_k*t_3, where i,j are active row marks.
def productCheck (d : List Int) : Bool :=
  let e := [4,5,6,8]
  let q := [9,10,11]
  valid e q d && maxWords e q d == [0] &&
  valid e q zeroD && maxWords e q zeroD == [0]

theorem product_checks :
  productCheck [-1,-1,1,1] && productCheck [-1,1,-1,1] &&
  productCheck [1,-1,-1,1] = true := by decide

-- The three compressed binary types are a,b,c.
def comp (e : List Nat) (a b c z : Nat) : Bool :=
  let types := interior e ++ [a,b,c]
  let distance := fun w => ((List.range types.length).filter
    (fun i => z.testBit i != dot w types[i]!)).length
  distance 0 == 4 && (List.range 16).all (fun w => distance w >= 4)

theorem compression_checks :
  comp [4,5,8,9] 4 5 1 29 &&
  comp [4,5,8,9] 4 8 12 23 &&
  comp [4,5,8,9] 4 9 13 39 &&
  comp [4,5,8,9] 5 8 13 39 &&
  comp [4,5,8,9] 5 9 12 23 &&
  comp [4,5,8,9] 8 9 1 23 &&
  comp [4,5,8,12] 8 12 1 43 = true := by decide

#print axioms transfer_checks
#print axioms baseline_checks
#print axioms product_checks
#print axioms compression_checks

end QuadExterior103
