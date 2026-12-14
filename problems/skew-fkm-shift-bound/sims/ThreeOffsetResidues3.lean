import Std
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace ThreeOffsetResidues3

-- Twice the common denominator times P0 + T/(C*m) - 1/(2*n), r=x+2,s=y+2.
def cert (x y : Nat) : Nat :=
  3060000 +
  6865080 * y^1 +
  6519676 * y^2 +
  3616632 * y^3 +
  1319304 * y^4 +
  329268 * y^5 +
  56124 * y^6 +
  6288 * y^7 +
  416 * y^8 +
  12 * y^9 +
  8696280 * x^1 +
  18406330 * x^1 * y^1 +
  16453939 * x^1 * y^2 +
  8743442 * x^1 * y^3 +
  3113729 * x^1 * y^4 +
  761916 * x^1 * y^5 +
  125693 * x^1 * y^6 +
  13346 * x^1 * y^7 +
  823 * x^1 * y^8 +
  22 * x^1 * y^9 +
  10492116 * x^2 +
  20742527 * x^2 * y^1 +
  17073354 * x^2 * y^2 +
  8447576 * x^2 * y^3 +
  2843431 * x^2 * y^4 +
  657211 * x^2 * y^5 +
  100528 * x^2 * y^6 +
  9634 * x^2 * y^7 +
  523 * x^2 * y^8 +
  12 * x^2 * y^9 +
  7035372 * x^3 +
  12851510 * x^3 * y^1 +
  9482140 * x^3 * y^2 +
  4220156 * x^3 * y^3 +
  1294811 * x^3 * y^4 +
  271566 * x^3 * y^5 +
  36568 * x^3 * y^6 +
  2934 * x^3 * y^7 +
  125 * x^3 * y^8 +
  2 * x^3 * y^9 +
  2889204 * x^4 +
  4830759 * x^4 * y^1 +
  3097631 * x^4 * y^2 +
  1189129 * x^4 * y^3 +
  318586 * x^4 * y^4 +
  57846 * x^4 * y^5 +
  6390 * x^4 * y^6 +
  374 * x^4 * y^7 +
  9 * x^4 * y^8 +
  752748 * x^5 +
  1144002 * x^5 * y^1 +
  614519 * x^5 * y^2 +
  192552 * x^5 * y^3 +
  42430 * x^5 * y^4 +
  6242 * x^5 * y^5 +
  507 * x^5 * y^6 +
  16 * x^5 * y^7 +
  123804 * x^6 +
  170389 * x^6 * y^1 +
  73180 * x^6 * y^2 +
  17352 * x^6 * y^3 +
  2850 * x^6 * y^4 +
  299 * x^6 * y^5 +
  14 * x^6 * y^6 +
  12228 * x^7 +
  15234 * x^7 * y^1 +
  4874 * x^7 * y^2 +
  794 * x^7 * y^3 +
  82 * x^7 * y^4 +
  4 * x^7 * y^5 +
  636 * x^8 +
  717 * x^8 * y^1 +
  143 * x^8 * y^2 +
  15 * x^8 * y^3 +
  1 * x^8 * y^4 +
  12 * x^9 +
  12 * x^9 * y^1

def pos (x y : Nat) : Nat :=
  let r := x+2; let s := y+2; let n := x+y+4; let p := r*s
  let rm := x+1; let r1 := x+3; let r2 := x+4; let r3 := x+5
  let sm := y+1; let s1 := y+3; let s2 := y+4; let s3 := y+5
  let nm := x+y+3; let n1 := x+y+5; let n2 := x+y+6; let n3 := x+y+7
  2*r*rm*r1*sm*s1*s2*s3*n*nm*n1*n2*n3 +
  12*rm*r1*r2*r3*sm*n*nm*n1*n2*n3 +
  2*r*rm*r3*sm*s2*s3*n*nm*n1*n2*n3 +
  4*rm*r2*r3*sm*s3*n*nm*n1*n2*n3 +
  2*r1*r2*p*p*(x+y+2)*r1*r2*r3*s1*s2*s3

def neg (x y : Nat) : Nat :=
  let r := x+2; let s := y+2; let n := x+y+4; let p := r*s
  let rm := x+1; let r1 := x+3; let r2 := x+4; let r3 := x+5
  let sm := y+1; let s1 := y+3; let s2 := y+4; let s3 := y+5
  let nm := x+y+3; let n1 := x+y+5; let n2 := x+y+6; let n3 := x+y+7
  let q := 6*n^3+6*n*n*p+18*n*n+4*n*p*p+12*n*p+12*n+p^3+5*p*p+4*p
  2*q*rm*r1*r2*r3*sm*s3*nm + rm*r1*r2*r3*sm*s1*s2*s3*nm*n1*n2*n3

theorem certificateIdentity (x y : Nat) : pos x y = neg x y + cert x y := by
  unfold pos neg cert
  grind

theorem certificateNonneg (x y : Nat) : neg x y ≤ pos x y := by
  rw [certificateIdentity]
  omega

theorem quartic (t a b c d k : Int) :
  let e1 := a+b+c+d
  let e2 := a*b+a*c+a*d+b*c+b*d+c*d
  let e3 := a*b*c+a*b*d+a*c*d+b*c*d
  (t+a)*(t+b)*(t+c)*(t+d) = (t+k)*(t^3+(e1-k)*t^2+(e2-k*e1+k^2)*t+(e3-k*e2+k^2*e1-k^3)) + (a-k)*(b-k)*(c-k)*(d-k) := by grind

-- Encoded residue/quotient checks for the four cap-three patches.
def pack (S : Nat) (k : Int) (a b c d m : Int) : List Int :=
  if k < 0 then [m*a*b*c, m*(a*b+a*c+b*c),m*(a+b+c),m] ++ List.replicate S 0
  else
    let e1 := a+b+c+d
    let e2 := a*b+a*c+a*d+b*c+b*d+c*d
    let e3 := a*b*c+a*b*d+a*c*d+b*c*d
    [m*(e3-k*e2+k^2*e1-k^3),m*(e2-k*e1+k^2),m*(e1-k),m] ++
    (List.range S).map (fun (i : Nat) => if Int.ofNat i = k then m*(a-k)*(b-k)*(c-k)*(d-k) else 0)

def sumRows (S : Nat) (rows : List (List Int)) : List Int :=
  rows.foldl (List.zipWith (· + ·)) (List.replicate (S+4) 0)

theorem patch33 : sumRows 3 [
  pack 3 (-1) 0 0 3 0 1,
  pack 3 (-1) 0 1 3 0 286,
  pack 3 (-1) 1 1 3 0 3,
  pack 3 0 1 1 1 3 2,
  pack 3 0 1 2 2 3 1,
  pack 3 0 2 3 3 3 3,
  pack 3 1 0 0 3 3 180,
  pack 3 2 0 0 0 3 47,
  pack 3 2 0 0 3 3 172,
  pack 3 2 0 1 1 3 2,
  pack 3 2 0 3 3 3 13,
  pack 3 2 1 1 1 3 1,
  pack 3 2 1 3 3 3 101
  ] = [855, 4054, 3759, 812, 180, 720, 180] := by decide

theorem patch34 : sumRows 3 [
  pack 3 (-1) 0 1 1 0 2,
  pack 3 (-1) 0 1 3 0 3,
  pack 3 0 2 2 2 3 1,
  pack 3 0 2 3 3 3 4,
  pack 3 1 0 0 3 3 188,
  pack 3 1 3 3 3 3 43,
  pack 3 2 0 0 0 3 381,
  pack 3 2 0 0 1 1 2,
  pack 3 2 0 0 3 3 205,
  pack 3 2 0 1 3 3 1453,
  pack 3 2 1 1 1 1 34
  ] = [2068, 9600, 10016, 2316, 240, 1440, 720] := by decide

theorem patch43 : sumRows 3 [
  pack 3 0 2 2 3 3 1,
  pack 3 0 2 3 3 3 6,
  pack 3 1 0 0 2 3 1,
  pack 3 1 0 0 3 3 362,
  pack 3 1 2 2 2 3 3,
  pack 3 1 3 3 3 3 44,
  pack 3 2 0 0 3 3 711,
  pack 3 2 0 1 1 1 25,
  pack 3 2 0 1 1 3 504,
  pack 3 2 0 1 3 3 2,
  pack 3 2 0 3 3 3 405
  ] = [1482, 10230, 9624, 2064, 360, 2160, 1080] := by decide

theorem patch44 : sumRows 4 [
  pack 4 (-1) 0 0 1 0 1,
  pack 4 (-1) 0 2 2 0 1,
  pack 4 (-1) 1 2 2 0 1,
  pack 4 (-1) 2 3 3 0 1,
  pack 4 0 1 1 1 1 442,
  pack 4 0 1 1 1 2 1,
  pack 4 0 1 1 2 3 3,
  pack 4 0 1 2 3 3 1,
  pack 4 1 0 0 0 0 1,
  pack 4 1 0 0 3 3 1076,
  pack 4 1 0 2 2 2 1,
  pack 4 1 2 3 3 3 2,
  pack 4 2 0 0 3 3 1027,
  pack 4 2 0 1 1 3 1850,
  pack 4 2 0 1 3 3 1851,
  pack 4 2 3 3 3 3 210,
  pack 4 3 0 0 0 0 5,
  pack 4 3 0 0 0 2 2,
  pack 4 3 0 0 1 2 1,
  pack 4 3 2 2 2 2 3
  ] = [3876, 26508, 28236, 6480, 480, 4320, 4320, 480] := by decide

#print axioms certificateIdentity
#print axioms certificateNonneg
#print axioms quartic
#print axioms patch33
#print axioms patch34
#print axioms patch43
#print axioms patch44
end ThreeOffsetResidues3
