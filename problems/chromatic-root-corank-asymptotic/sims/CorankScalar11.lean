import Std
namespace CorankScalar11
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def pget (p : List Int) (i : Nat) : Int := (p[i]?).getD 0

def primitive (p : List Int) : List Int :=
  let g := p.foldl (fun g a => Nat.gcd g a.natAbs) 0
  if g = 0 then p else p.map (fun a => a / (g : Int))

def schurAux : Nat → List Int → Int
  | 0, _ => 0
  | fuel+1, p =>
    if p.length ≤ 1 then
      if p.headD 0 = 0 then 0 else 1
    else
      let a := p.headD 0
      let b := p.getLastD 0
      if b.natAbs > a.natAbs then -1
      else if b.natAbs = a.natAbs then 0
      else schurAux fuel (primitive ((p.zipWith (fun x y => a*x-b*y) p.reverse).dropLast))

def schur (N D : Nat) (p : List Int) : Int :=
  schurAux p.length (primitive ((p.zipIdx).map fun (a,i) => a*(N:Int)^(p.length-1-i)*(D:Int)^i))

def pMul (p q : List Int) : List Int :=
  (List.range (p.length+q.length-1)).map fun i =>
    (List.range (i+1)).foldl (fun a j => a+pget p j*pget q (i-j)) 0

def pPow (p : List Int) : Nat → List Int
  | 0 => [1]
  | n+1 => pMul p (pPow p n)

def thetaRev (h : Nat) : List Int :=
  ((pPow [1,-1] h).zipIdx).map fun (a,i) => if i=1 then a+1 else a

def weight (N D M i : Nat) : Nat := D^i * N^(M-i)

def norm (N D M : Nat) (p : List Int) (skip0 : Bool) : Nat :=
  (p.zipIdx).foldl (fun s (c,j) => if skip0 && j=0 then s else s+c.natAbs*weight N D M j) 0

def inverseTrunc (p : List Int) (s : Nat) : List Int :=
  (List.range s).foldl (fun bs i =>
    let j := i+1
    let c := (List.range (min j (p.length-1))).foldl
      (fun a h => a+pget p (h+1)*pget bs (j-(h+1))) 0
    bs ++ [-c]) [1]

-- If E = ||1-pB||_r < 1 and a/b <= (1-E)/||B||_r, then |p| >= a/b.
def inverseTest (N D : Nat) (p : List Int) (s a b : Nat) : Bool :=
  let bs := inverseTrunc p s
  let prod := pMul p bs
  let M := prod.length-1
  let den := N^M
  let e := norm N D M prod true
  p.headD 0 = 1 && prod.headD 0 = 1 && e < den && b*(den-e) ≥ a*norm N D M bs false

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

-- h=b+1 parallel paths, all lengths>=2; one direct edge handled by product.
def thetaTest (N D b a den : Nat) : Bool :=
  let h := b+1
  let M := 2*h
  let raw := (List.range (h-1)).foldl (fun s i =>
    let j := i+2
    s+choose h j * (List.range (j-1)).foldl (fun t x => t+weight N D M (2*j-(x+1))) 0) 0
  raw < N^M && den*(N^M-raw) ≥ a*N^M && den*(N*N-D*D)^b ≥ a*N^(2*b)

-- All numbers here are scaled by one million. Graph margins over blocks.
def partitionTest (bs gs : List Nat) : Bool :=
  gs.headD 0 = 1000000 && bs.headD 0 = 1000000000000 &&
  (List.range (gs.length-1)).all (fun i =>
    let b := i+1
    let g := (gs[b]?).getD 0
    g ≤ (gs[i]?).getD 0 &&
    (List.range b).all (fun j =>
      (bs[j+1]?).getD 0 * (gs[b-j-1]?).getD 0 ≥ 1000000000000*g))

-- Other-block margin: shrinking a previous radius and deleting a long edge.
def otherTest (N D oldN oldD g oldAnchor other : Nat) : Bool :=
  oldN*D < N*oldD &&
  1000000000000*(N*oldD-oldN*D) ≥ other*N*oldD &&
  2000000*g ≥ 1000000*oldAnchor+2*other


theorem thetaExterior3 : schur 39 20 (thetaRev 4) = -1 := by decide
#print axioms thetaExterior3

theorem schurExceptions3 : ([[1, 0, -3, 0, 3, 0, -1], [1, 0, -2, 2, 3, -2, -2]] : List (List Int)).all (fun p => schur 39 20 p = 1) = true := by decide
#print axioms schurExceptions3

theorem thetaMargin3_1 : thetaTest 39 20 1 737015121630 1000000000000 = true := by decide
#print axioms thetaMargin3_1

theorem thetaMargin3_2 : thetaTest 39 20 2 490779629974 1000000000000 = true := by decide
#print axioms thetaMargin3_2

theorem anchorPartitions3 : partitionTest [1000000000000, 737015121630, 490779629974] [1000000, 737015, 490779] = true := by decide
#print axioms anchorPartitions3

theorem thetaExterior4 : schur 233 100 (thetaRev 5) = -1 := by decide
#print axioms thetaExterior4

theorem schurExceptions4 : ([[1, 0, -5, -2, 7, 4, -3, -2], [1, 0, -4, -2, 2, 2, 4, 2, -3, -2], [1, 0, -4, -2, 3, 3, 0, -4, -2, 3, 2], [1, 0, -4, 1, 9, 2, -6, -3], [1, 0, -2, 5, 7, -6, -8, 1, 2], [1, 0, 0, 9, 6, -10, -4, 9, 5]] : List (List Int)).all (fun p => schur 233 100 p = 1) = true := by decide
#print axioms schurExceptions4

theorem thetaMargin4_1 : thetaTest 233 100 1 815800622593 1000000000000 = true := by decide
#print axioms thetaMargin4_1

theorem thetaMargin4_2 : thetaTest 233 100 2 665530655824 1000000000000 = true := by decide
#print axioms thetaMargin4_2

theorem thetaMargin4_3 : thetaTest 233 100 3 308207218933 1000000000000 = true := by decide
#print axioms thetaMargin4_3

theorem otherMargin4_3 : otherTest 233 100 39 20 665530 490779 124930487771 = true := by decide
#print axioms otherMargin4_3

theorem inverseMargin4_3 : ([([1, 0, -4, -2, 3, 2], 2), ([1, 0, -3, 0, 3, 0, -1], 1), ([1, 0, -2, 2, 3, -2, -2], 1)] : List (List Int × Nat)).all (fun row => inverseTest 233 100 row.1 row.2 124930487771 1000000000000) = true := by decide
#print axioms inverseMargin4_3

theorem anchorPartitions4 : partitionTest [1000000000000, 815800622593, 665530655824, 124930487771] [1000000, 815800, 665530, 124930] = true := by decide
#print axioms anchorPartitions4

theorem thetaExterior5 : schur 68 25 (thetaRev 6) = -1 := by decide
#print axioms thetaExterior5

theorem schurExceptions5 : ([[1, 0, -7, -4, 15, 16, -5, -12, -4], [1, 0, -6, -2, 12, 6, -10, -6, 3, 2], [1, 0, -5, 1, 13, 1, -15, -5, 6, 3], [1, 0, -4, 4, 14, -4, -20, -4, 9, 4], [1, 0, -3, 6, 11, -14, -25, 2, 16, 6], [1, 0, -2, 9, 14, -11, -20, 3, 9, -1, -2]] : List (List Int)).all (fun p => schur 68 25 p = 1) = true := by decide
#print axioms schurExceptions5

theorem thetaMargin5_1 : thetaTest 68 25 1 864835640138 1000000000000 = true := by decide
#print axioms thetaMargin5_1

theorem thetaMargin5_2 : thetaTest 68 25 2 747940684453 1000000000000 = true := by decide
#print axioms thetaMargin5_2

theorem thetaMargin5_3 : thetaTest 68 25 3 591805013775 1000000000000 = true := by decide
#print axioms thetaMargin5_3

theorem otherMargin5_3 : otherTest 68 25 39 20 747940 490779 283088235294 = true := by decide
#print axioms otherMargin5_3

theorem inverseMargin5_3 : ([([1, 0, -4, -2, 3, 2], 1), ([1, 0, -3, 0, 3, 0, -1], 1), ([1, 0, -2, 2, 3, -2, -2], 1)] : List (List Int × Nat)).all (fun row => inverseTest 68 25 row.1 row.2 283088235294 1000000000000) = true := by decide
#print axioms inverseMargin5_3

theorem thetaMargin5_4 : thetaTest 68 25 4 198907914091 1000000000000 = true := by decide
#print axioms thetaMargin5_4

theorem otherMargin5_4 : otherTest 68 25 233 100 283088 124930 60816209981 = true := by decide
#print axioms otherMargin5_4

theorem inverseMargin5_4 : ([([1, 0, -5, -2, 7, 4, -3, -2], 1), ([1, 0, -4, -2, 2, 2, 4, 2, -3, -2], 1), ([1, 0, -4, -2, 3, 3, 0, -4, -2, 3, 2], 1), ([1, 0, -4, 1, 9, 2, -6, -3], 1), ([1, 0, -2, 5, 7, -6, -8, 1, 2], 1), ([1, 0, 0, 9, 6, -10, -4, 9, 5], 1)] : List (List Int × Nat)).all (fun row => inverseTest 68 25 row.1 row.2 60816209981 1000000000000) = true := by decide
#print axioms inverseMargin5_4

theorem anchorPartitions5 : partitionTest [1000000000000, 864835640138, 747940684453, 283088235294, 60816209981] [1000000, 864835, 747940, 283088, 60816] = true := by decide
#print axioms anchorPartitions5

theorem thetaExterior6 : schur 307 100 (thetaRev 7) = -1 := by decide
#print axioms thetaExterior6

theorem schurExceptions6 : ([[1, 0, -10, -10, 24, 46, 10, -30, -25, -6], [1, 0, -8, -4, 22, 20, -20, -28, 1, 12, 4], [1, 0, -7, -4, 12, 10, 4, 18, 11, -18, -21, -6], [1, 0, -7, -4, 14, 16, 2, -8, -19, -16, 5, 12, 4], [1, 0, -7, -4, 15, 16, -8, -18, 5, 30, 15, -18, -21, -6], [1, 0, -7, -4, 15, 17, -5, -19, -8, 15, 16, -5, -12, -4], [1, 0, -7, -4, 15, 19, 1, -21, -34, -15, 18, 21, 6], [1, 0, -7, -3, 15, 9, -9, 3, 12, -5, -12, -4], [1, 0, -7, -2, 18, 8, -22, -12, 13, 8, -3, -2], [1, 0, -7, -1, 21, 7, -35, -27, 14, 21, 6], [1, 0, -6, 2, 20, -6, -50, -26, 27, 30, 8], [1, 0, -6, 3, 25, 3, -45, -31, 18, 25, 7], [1, 0, -4, 8, 22, -12, -44, -4, 33, 12, -8, -4], [1, 0, -2, 14, 25, -15, -39, 5, 24, -5, -11, 1, 2]] : List (List Int)).all (fun p => schur 307 100 p = 1) = true := by decide
#print axioms schurExceptions6

theorem thetaMargin6_1 : thetaTest 307 100 1 893898078494 1000000000000 = true := by decide
#print axioms thetaMargin6_1

theorem thetaMargin6_2 : thetaTest 307 100 2 799053774735 1000000000000 = true := by decide
#print axioms thetaMargin6_2

theorem thetaMargin6_3 : thetaTest 307 100 3 714272633849 1000000000000 = true := by decide
#print axioms thetaMargin6_3

theorem otherMargin6_3 : otherTest 307 100 39 20 799053 490779 364820846905 = true := by decide
#print axioms otherMargin6_3

theorem inverseMargin6_3 : ([([1, 0, -4, -2, 3, 2], 1), ([1, 0, -3, 0, 3, 0, -1], 1), ([1, 0, -2, 2, 3, -2, -2], 1)] : List (List Int × Nat)).all (fun row => inverseTest 307 100 row.1 row.2 364820846905 1000000000000) = true := by decide
#print axioms inverseMargin6_3

theorem thetaMargin6_4 : thetaTest 307 100 4 477141126596 1000000000000 = true := by decide
#print axioms thetaMargin6_4

theorem otherMargin6_4 : otherTest 307 100 233 100 364820 124930 241042345276 = true := by decide
#print axioms otherMargin6_4

theorem inverseMargin6_4 : ([([1, 0, -5, -2, 7, 4, -3, -2], 1), ([1, 0, -4, -2, 2, 2, 4, 2, -3, -2], 1), ([1, 0, -4, -2, 3, 3, 0, -4, -2, 3, 2], 1), ([1, 0, -4, 1, 9, 2, -6, -3], 1), ([1, 0, -2, 5, 7, -6, -8, 1, 2], 1), ([1, 0, 0, 9, 6, -10, -4, 9, 5], 1)] : List (List Int × Nat)).all (fun row => inverseTest 307 100 row.1 row.2 241042345276 1000000000000) = true := by decide
#print axioms inverseMargin6_4

theorem thetaMargin6_5 : thetaTest 307 100 5 93253073289 1000000000000 = true := by decide
#print axioms thetaMargin6_5

theorem otherMargin6_5 : otherTest 307 100 68 25 241042 60816 114006514657 = true := by decide
#print axioms otherMargin6_5

theorem inverseMargin6_5 : ([([1, 0, -7, -4, 15, 16, -5, -12, -4], 2), ([1, 0, -6, -2, 12, 6, -10, -6, 3, 2], 1), ([1, 0, -5, 1, 13, 1, -15, -5, 6, 3], 1), ([1, 0, -4, 4, 14, -4, -20, -4, 9, 4], 1), ([1, 0, -3, 6, 11, -14, -25, 2, 16, 6], 1), ([1, 0, -2, 9, 14, -11, -20, 3, 9, -1, -2], 1)] : List (List Int × Nat)).all (fun row => inverseTest 307 100 row.1 row.2 114006514657 1000000000000) = true := by decide
#print axioms inverseMargin6_5

theorem anchorPartitions6 : partitionTest [1000000000000, 893898078494, 799053774735, 364820846905, 241042345276, 93253073289] [1000000, 893898, 799053, 364820, 241042, 93253] = true := by decide
#print axioms anchorPartitions6

theorem thetaExterior7 : schur 341 100 (thetaRev 8) = -1 := by decide
#print axioms thetaExterior7

theorem schurExceptions7 : ([[1, 0, -11, -10, 34, 56, -14, -76, -35, 24, 25, 6], [1, 0, -10, -10, 23, 46, 20, -20, -49, -52, -10, 30, 25, 6], [1, 0, -10, -10, 24, 46, 9, -30, -15, 4, -24, -46, -10, 30, 25, 6], [1, 0, -10, -10, 24, 47, 10, -40, -35, 18, 46, 10, -30, -25, -6], [1, 0, -10, -9, 24, 36, 0, -6, 21, 4, -30, -25, -6], [1, 0, -10, -6, 36, 42, -42, -90, -21, 46, 36, 8], [1, 0, -9, -4, 30, 24, -42, -48, 21, 40, 3, -12, -4], [1, 0, -9, -2, 38, 28, -70, -104, -7, 68, 47, 10], [1, 0, -8, -4, 21, 20, -12, -24, -21, -8, 24, 28, -1, -12, -4], [1, 0, -8, -4, 21, 22, -4, -20, -49, -64, -4, 56, 43, 10], [1, 0, -8, -4, 22, 20, -23, -34, 13, 48, 10, -48, -36, 12, 21, 6], [1, 0, -8, -4, 22, 20, -22, -30, 15, 34, -18, -62, -22, 34, 32, 8], [1, 0, -8, -4, 22, 20, -21, -28, 9, 16, -18, -20, 20, 28, -1, -12, -4], [1, 0, -8, -4, 22, 20, -21, -26, 17, 20, -46, -76, -8, 56, 43, 10], [1, 0, -8, -4, 22, 20, -20, -28, -2, 6, 16, 36, 6, -48, -36, 12, 21, 6], [1, 0, -8, -4, 22, 20, -20, -28, 0, 12, 12, 4, -22, -20, 20, 28, -1, -12, -4], [1, 0, -8, -4, 22, 20, -20, -28, 1, 12, 1, -6, 12, 36, 6, -48, -36, 12, 21, 6], [1, 0, -8, -4, 22, 20, -20, -28, 1, 12, 3, 0, 8, 4, -22, -20, 20, 28, -1, -12, -4], [1, 0, -8, -4, 22, 20, -20, -28, 1, 12, 4, 0, -3, -6, 12, 36, 6, -48, -36, 12, 21, 6], [1, 0, -8, -4, 22, 20, -20, -28, 1, 12, 4, 0, -1, 0, 8, 4, -22, -20, 20, 28, -1, -12, -4], [1, 0, -8, -4, 22, 20, -20, -28, 1, 12, 4, 0, 0, 0, -3, -6, 12, 36, 6, -48, -36, 12, 21, 6], [1, 0, -8, -4, 22, 20, -20, -28, 1, 12, 4, 0, 0, 1, 0, -8, -4, 22, 20, -20, -28, 1, 12, 4], [1, 0, -8, -4, 22, 20, -20, -28, 1, 12, 4, 0, 0, 3, 6, -12, -36, -6, 48, 36, -12, -21, -6], [1, 0, -8, -4, 22, 20, -20, -28, 1, 12, 4, 1, 0, -8, -4, 22, 20, -20, -28, 1, 12, 4], [1, 0, -8, -4, 22, 20, -20, -28, 1, 12, 4, 3, 6, -12, -36, -6, 48, 36, -12, -21, -6], [1, 0, -8, -4, 22, 20, -20, -28, 1, 13, 4, -8, -4, 22, 20, -20, -28, 1, 12, 4], [1, 0, -8, -4, 22, 20, -20, -28, 1, 15, 10, -12, -36, -6, 48, 36, -12, -21, -6], [1, 0, -8, -4, 22, 20, -20, -27, -1, -4, -4, 50, 76, 8, -56, -43, -10], [1, 0, -8, -4, 22, 20, -20, -27, 1, 4, 0, 22, 20, -20, -28, 1, 12, 4], [1, 0, -8, -4, 22, 20, -20, -26, 3, -2, -18, 22, 62, 22, -34, -32, -8], [1, 0, -8, -4, 22, 20, -20, -25, 7, 0, -32, -6, 48, 36, -12, -21, -6], [1, 0, -8, -4, 22, 21, -22, -44, -7, 62, 80, 8, -56, -43, -10], [1, 0, -8, -4, 22, 21, -20, -36, -3, 34, 24, -20, -28, 1, 12, 4], [1, 0, -8, -4, 22, 22, -18, -42, -21, 34, 66, 22, -34, -32, -8], [1, 0, -8, -4, 22, 23, -14, -40, -35, 6, 52, 36, -12, -21, -6], [1, 0, -8, 3, 46, 28, -84, -118, -7, 76, 52, 11], [1, 0, -6, 7, 34, -8, -84, -34, 77, 64, -14, -29, -8], [1, 0, -4, 12, 26, -42, -98, 22, 147, 66, -58, -58, -14], [1, 0, -4, 13, 34, -20, -80, -6, 77, 24, -36, -15, 8, 4], [1, 0, -3, 15, 26, -46, -84, 64, 175, 46, -97, -79, -18], [1, 0, -2, 20, 41, -15, -64, 6, 49, -16, -36, 6, 13, -1, -2]] : List (List Int)).all (fun p => schur 341 100 p = 1) = true := by decide
#print axioms schurExceptions7

theorem thetaMargin7_1 : thetaTest 341 100 1 914001427576 1000000000000 = true := by decide
#print axioms thetaMargin7_1

theorem thetaMargin7_2 : thetaTest 341 100 2 835398609611 1000000000000 = true := by decide
#print axioms thetaMargin7_2

theorem thetaMargin7_3 : thetaTest 341 100 3 763555521780 1000000000000 = true := by decide
#print axioms thetaMargin7_3

theorem otherMargin7_3 : otherTest 341 100 39 20 835398 490779 428152492668 = true := by decide
#print axioms otherMargin7_3

theorem inverseMargin7_3 : ([([1, 0, -4, -2, 3, 2], 1), ([1, 0, -3, 0, 3, 0, -1], 1), ([1, 0, -2, 2, 3, -2, -2], 1)] : List (List Int × Nat)).all (fun row => inverseTest 341 100 row.1 row.2 428152492668 1000000000000) = true := by decide
#print axioms inverseMargin7_3

theorem thetaMargin7_4 : thetaTest 341 100 4 636308596362 1000000000000 = true := by decide
#print axioms thetaMargin7_4

theorem otherMargin7_4 : otherTest 341 100 233 100 428152 124930 316715542521 = true := by decide
#print axioms otherMargin7_4

theorem inverseMargin7_4 : ([([1, 0, -5, -2, 7, 4, -3, -2], 1), ([1, 0, -4, -2, 2, 2, 4, 2, -3, -2], 1), ([1, 0, -4, -2, 3, 3, 0, -4, -2, 3, 2], 1), ([1, 0, -4, 1, 9, 2, -6, -3], 1), ([1, 0, -2, 5, 7, -6, -8, 1, 2], 1), ([1, 0, 0, 9, 6, -10, -4, 9, 5], 1)] : List (List Int × Nat)).all (fun row => inverseTest 341 100 row.1 row.2 316715542521 1000000000000) = true := by decide
#print axioms inverseMargin7_4

theorem thetaMargin7_5 : thetaTest 341 100 5 379921428210 1000000000000 = true := by decide
#print axioms thetaMargin7_5

theorem otherMargin7_5 : otherTest 341 100 68 25 316715 60816 145856979000 = true := by decide
#print axioms otherMargin7_5

theorem inverseMargin7_5 : ([([1, 0, -7, -4, 15, 16, -5, -12, -4], 1), ([1, 0, -6, -2, 12, 6, -10, -6, 3, 2], 1), ([1, 0, -5, 1, 13, 1, -15, -5, 6, 3], 1), ([1, 0, -4, 4, 14, -4, -20, -4, 9, 4], 1), ([1, 0, -3, 6, 11, -14, -25, 2, 16, 6], 1), ([1, 0, -2, 9, 14, -11, -20, 3, 9, -1, -2], 1)] : List (List Int × Nat)).all (fun row => inverseTest 341 100 row.1 row.2 145856979000 1000000000000) = true := by decide
#print axioms inverseMargin7_5

theorem thetaMargin7_6 : thetaTest 341 100 6 10251077685 1000000000000 = true := by decide
#print axioms thetaMargin7_6

theorem otherMargin7_6 : otherTest 341 100 307 100 145856 93253 27681037398 = true := by decide
#print axioms otherMargin7_6

theorem inverseMargin7_6 : ([([1, 0, -10, -10, 24, 46, 10, -30, -25, -6], 4), ([1, 0, -8, -4, 22, 20, -20, -28, 1, 12, 4], 2), ([1, 0, -7, -4, 12, 10, 4, 18, 11, -18, -21, -6], 1), ([1, 0, -7, -4, 14, 16, 2, -8, -19, -16, 5, 12, 4], 1), ([1, 0, -7, -4, 15, 16, -8, -18, 5, 30, 15, -18, -21, -6], 1), ([1, 0, -7, -4, 15, 17, -5, -19, -8, 15, 16, -5, -12, -4], 1), ([1, 0, -7, -4, 15, 19, 1, -21, -34, -15, 18, 21, 6], 1), ([1, 0, -7, -3, 15, 9, -9, 3, 12, -5, -12, -4], 1), ([1, 0, -7, -2, 18, 8, -22, -12, 13, 8, -3, -2], 1), ([1, 0, -7, -1, 21, 7, -35, -27, 14, 21, 6], 1), ([1, 0, -6, 2, 20, -6, -50, -26, 27, 30, 8], 1), ([1, 0, -6, 3, 25, 3, -45, -31, 18, 25, 7], 1), ([1, 0, -4, 8, 22, -12, -44, -4, 33, 12, -8, -4], 1), ([1, 0, -2, 14, 25, -15, -39, 5, 24, -5, -11, 1, 2], 1)] : List (List Int × Nat)).all (fun row => inverseTest 341 100 row.1 row.2 27681037398 1000000000000) = true := by decide
#print axioms inverseMargin7_6

theorem anchorPartitions7 : partitionTest [1000000000000, 914001427576, 835398609611, 428152492668, 316715542521, 145856979000, 10251077685] [1000000, 914001, 835398, 428152, 316715, 145856, 10251] = true := by decide
#print axioms anchorPartitions7

end CorankScalar11
