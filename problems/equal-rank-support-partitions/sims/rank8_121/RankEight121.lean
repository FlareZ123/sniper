import Std
namespace RankEight121
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Integer determinant margins for ranks up to seven and all Cramer numerators.
theorem hadamardSevenMargin : forall k : Fin 8,
    (k.val + 1) ^ (k.val + 1) < 1089 * 4 ^ k.val := by decide

theorem nonzeroNumerator (a : Int) (lo : -32 <= a) (hi : a <= 32) :
    a % 37 = 0 <-> a = 0 := by omega

theorem binaryResidueInjective (a b : Int)
    (ha : a = 0 \/ a = 1) (hb : b = 0 \/ b = 1)
    (h : a % 37 = b % 37) : a = b := by omega

-- Pair sums of distinct unordered pairs differ in at least eight coordinates.
-- Their discrepancy supports E,E' have union size at least eight.
-- Consequently any two near-complement pairs have disjoint 4-element supports.
theorem closePairErrors (a b inter : Nat) (ha : a <= 4) (hb : b <= 4)
    (h : 8 + inter <= a+b) : a = 4 /\ b = 4 /\ inter = 0 := by omega

theorem noTwoVeryCloseErrors (r a b : Nat) (ha : 2*a < r) (hb : 2*b < r) :
    a+b < r := by omega

-- Centered Gram trace gap: l = n-y is the squared projection norm.
-- d0,d1 are lower and baseline upper distances; e is the total ordered
-- exceptional-pair allowance. The handwritten PSD bound gives trace(G^2)
-- <= N*l^2 + (a-c)*N*l + N*(N-1)*a*c + e with a=2*d1-l,c=l-2*d0.
def gap (r n N d0 d1 e y : Rat) : Rat :=
  let l := n-y
  let a := 2*d1-l
  let c := l-2*d0
  N*N*l*l-r*(N*l*l+(a-c)*N*l+N*(N-1)*a*c+e)

theorem gap17 (y : Rat) (hy : 0 <= y) : 0 < gap 8 17 18 8 12 256 y := by
  have hy2 := Rat.mul_nonneg hy hy
  unfold gap
  grind

theorem gap18 (y : Rat) (hy : 0 <= y) : 0 < gap 8 18 18 8 13 288 y := by
  have hy2 := Rat.mul_nonneg hy hy
  unfold gap
  grind

theorem gap19distance9 (y : Rat) (hy : 0 <= y) : 0 < gap 8 19 18 9 14 288 y := by
  have hy2 := Rat.mul_nonneg hy hy
  unfold gap
  grind

theorem gap20opposite18 (y : Rat) (hy : 0 <= y) : 0 < gap 8 20 19 9 15 320 y := by
  have hy2 := Rat.mul_nonneg hy hy
  unfold gap
  grind

theorem gap21 (y : Rat) (hy : 0 <= y) : 0 < gap 8 21 18 10 16 320 y := by
  have hy2 := Rat.mul_nonneg hy hy
  unfold gap
  grind

-- General even-rank extension of the r-1 lifting criterion when b=r+1.
-- r=t+6 and y>=0. The coefficient expansion is entirely nonnegative.
theorem evenGapIdentity (t y : Rat) :
  let r := t+6
  gap r (2*r+1) (2*r+2) r (3*r/2+1) (4*r*(r-2)) y =
    (12*t*t*t + 256*t*t + 1796*t + 4156) +
    (4*t*t*t*t + 88*t*t*t + 684*t*t + 2128*t + 1960)*y +
    (4*t*t*t + 84*t*t + 588*t + 1372)*y*y := by
  unfold gap
  grind

theorem evenGapPositive (t y : Rat) (ht : 0 <= t) (hy : 0 <= y) :
  let r := t+6
  0 < gap r (2*r+1) (2*r+2) r (3*r/2+1) (4*r*(r-2)) y := by
  dsimp only
  rw [evenGapIdentity t y]
  have t2 := Rat.mul_nonneg ht ht
  have t3 := Rat.mul_nonneg t2 ht
  have t4 := Rat.mul_nonneg t3 ht
  have c1 : 0 <= 4*t*t*t*t + 88*t*t*t + 684*t*t + 2128*t + 1960 := by grind
  have c2 : 0 <= 4*t*t*t + 84*t*t + 588*t + 1372 := by grind
  have p1 := Rat.mul_nonneg c1 hy
  have p2 := Rat.mul_nonneg (Rat.mul_nonneg c2 hy) hy
  grind

-- Sharpness of the 11-form bound: explicit real integral forms on a
-- noncoverable seven-cube configuration. Coordinate bits numbered low-first.
def points : List Nat := [2,4,8,35,37,38,39,41,42,48,71,73,74,75,77,78,80,111,113,114,115,117,118,120,121,122]
def dot2 (a p : Nat) : Bool :=
  ((List.range 7).filter (fun j => a.testBit j && p.testBit j)).length % 2 == 1

theorem witnessNoTwoF2Hyperplanes : forall a b : Fin 127,
    points.any (fun p => dot2 (a.val+1) p && dot2 (b.val+1) p) = true := by decide

def forms : List (List Int) := [[0,0,0,0,0,0,1],[0,0,0,0,1,0,0],[-1,0,0,0,-1,1,1],[1,0,0,0,0,0,0],[0,0,0,0,0,1,0],[0,0,0,1,0,0,0],[0,0,1,0,0,0,0],[0,0,1,1,1,0,-1],[0,1,0,0,0,0,0],[1,1,0,1,2,-1,-2],[1,1,1,1,3,-2,-2]]
def eval (f : List Int) (p : Nat) : Int :=
  ((List.range 7).map (fun j => if p.testBit j then f[j]! else 0)).sum

theorem witnessFormsValid : forms.length = 11 /\ forms.Nodup /\
  forms.all (fun f => f.any (· != 0) && points.all (fun p => eval f p == 0 || eval f p == 1)) = true := by decide

#print axioms hadamardSevenMargin
#print axioms nonzeroNumerator
#print axioms binaryResidueInjective
#print axioms closePairErrors
#print axioms noTwoVeryCloseErrors
#print axioms gap17
#print axioms gap18
#print axioms gap19distance9
#print axioms gap20opposite18
#print axioms gap21
#print axioms evenGapIdentity
#print axioms evenGapPositive
#print axioms witnessNoTwoF2Hyperplanes
#print axioms witnessFormsValid
end RankEight121
