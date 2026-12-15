namespace LaurentFour46
-- Exact compressed coordinates. If D*(m-anchor) = B*(n+shift),
-- choosing logarithms of the nonzero amplitudes supplies torus variables
-- whose monomials differ from the original monomials by a nonzero factor.
def transformRow (D : Int) (B : List (List Int)) (anchor : Nat)
    (shift : List Int) (p q : Poly) (pairs : List (Nat × Nat)) : Bool :=
  let ed := fun m => (digits m).map Int.ofNat
  D > 0 && B.length ≤ 3 && B.all (fun b => b.length == 4) &&
  shift.length == B.length && pairs.map Prod.fst == p.map Prod.fst &&
  (pairs.all fun (m,n) =>
    m < 262144 && n < 262144 && anchor < 262144 &&
    ((digits n).drop B.length).all (· == 0) &&
    (List.range 4).all fun j =>
      D*((ed m)[j]!-(ed anchor)[j]!) ==
      ((List.range B.length).map fun i => ((ed n)[i]!+shift[i]!)*B[i]![j]!).foldl (· + ·) 0) &&
  normStrict ((p.zip pairs).map fun ((_,v),(_,n)) => (n,v)) == q
abbrev Row := Nat × List Int × List (Nat × Nat)
def transformAll (D : Int) (B : List (List Int)) (F R : List Poly)
    (rows : List Row) : Bool :=
  F.head? == some [(0,-1),(pack 1 1 1 1,1)] && R.head? == F.head? &&
  F.length == R.length && F.length == rows.length+1 &&
  (((F.drop 1).zip (R.drop 1)).zip rows).all fun ((p,q),anchor,shift,ps) =>
    transformRow D B anchor shift p q ps
-- Check that the packed exponent convolution never carries across digits.
def noCarry (F C : List Poly) : Bool :=
  (F.zip C).all fun (p,q) => p.all fun (u,_) => q.all fun (v,_) =>
    u < 64^4 && v < 64^4 && ((digits u).zip (digits v)).all fun (a,b) => a+b < 64

-- Exact independent quadratic enumeration. W=ker(u,v) has two integer
-- basis vectors obtained by a nonzero 2x2 pivot minor.
def pairs4 : List (Nat × Nat) := (List.range 4).flatMap fun i =>
  ((List.range 4).filter (i < ·)).map fun j => (i,j)
def minor (u v : List Int) (i j : Nat) : Int := u[i]!*v[j]!-u[j]!*v[i]!
def kernelVec (u v : List Int) (i j k : Nat) : List Int :=
  (List.range 4).map fun a => if a==i then minor u v j k else
    if a==j then -minor u v i k else if a==k then minor u v i j else 0
def sum4 (a : List Int) : Int := a.foldl (· + ·) 0
def bilinear (h x y : List Int) : Int := sum4 ((h.zip (x.zip y)).map fun (a,b,c) => a*b*c)
def rootsBinary (a b c : Int) : List (Int × Int) :=
  if a==0 then [(1,0)] ++ (if b==0 then [] else [(-c,b)]) else
    let disc := b*b-4*a*c
    let q := Int.ofNat (Nat.sqrt disc.natAbs)
    if disc < 0 || q*q != disc then [] else [(-b+q,2*a),(-b-q,2*a)]
def quadraticPair (u v : List Nat) : List (List Int) :=
  let ui := u.map Int.ofNat
  let vi := v.map Int.ofNat
  let h := ui.zipWith (fun a b => b-a) vi
  if h.contains 0 then [] else
  match pairs4.find? (fun (i,j) => minor ui vi i j != 0) with
  | none => []
  | some (i,j) =>
    let ks := (List.range 4).filter (fun k => k != i && k != j)
    let x := kernelVec ui vi i j ks[0]!
    let y := kernelVec ui vi i j ks[1]!
    let a := bilinear h x x
    let b := 2*bilinear h x y
    let c := bilinear h y y
    (rootsBinary a b c).filterMap fun (r,t) => canon (x.zipWith (fun xi yi => r*xi+t*yi) y)
-- Sorting then unique-neighbor removal avoids a quadratic eraseDups census.
def uniqueSorted (xs : List (List Int)) : List (List Int) :=
  ((xs.mergeSort (fun a b => !b.lex a)).foldl (fun acc x =>
    if acc.head? == some x then acc else x::acc) []).reverse
def quadraticCensus (L : Nat) : List (List Int) :=
  let r := (rows L).filter (fun m => m.all (· < L))
  ((uniqueSorted (r.flatMap (fun u => r.flatMap (quadraticPair u)))).filter fun s => noShorter s L)
def rankCensus (L : Nat) : List (List Int) :=
  let r := (rows L).filter (fun m => m.all (· < L))
  let nxt := (rows (L+1)).filter (fun m => m.all (· < L+1))
  (uniqueSorted (r.flatMap fun u => r.flatMap fun v => (r++nxt).filterMap fun w => canon (cross u v w))).filter fun s => noShorter s L
end LaurentFour46
