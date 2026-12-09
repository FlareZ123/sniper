import Std
namespace GohSameCore11
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Exact normalized loss bounds for q >= 2000. All coordinates use D.
def M : Nat := 1024
def D : Nat := 5912192000 -- lcm(1024,2000,2,11,13,17,19)

def loss (A B C lo hi : Nat) (indices : List Nat) : Nat :=
  if A < hi then 0 else
    let e := 2*A+C-D
    let base := min ((3*lo*e-4*lo*lo)/3) ((3*hi*e-4*hi*hi)/3)
    let G := min (lo*e-lo*lo) (hi*e-hi*hi)
    indices.foldl (fun best m =>
      let H := D/m
      (List.range' 1 ((m+1)/2)).foldl (fun best r =>
        let R := r*H
        if 2*R+hi < 2*A || 2*R+lo > 2*B+H then best else
          let d := A-R
          let rho := 2*(R-B)
          if hi ≤ 2*d || H ≤ rho+lo then best else
            let pen := (hi-2*d)*(H-rho-lo)
            let core := max (G-pen) (lo*((2*r-1)*H+C-D))
            min best core) best) base

def boxSafe (a b c d : Nat) : Bool :=
  let A := a*(D/M)
  let B := b*(D/M)
  let C := c*(D/M)
  let E := d*(D/M)
  let U := D-C
  let W := E-A
  let L := max A (min (2*A-D/11) (D/2))
  E ≤ A || B=0 || 10*B ≤ D ||
  4000*W*B < 582*E*D || 4000*W*U < 582*E*D ||
  (0 < L && 4000*W*(U*L+B*B) < 1164*E*D*L) ||
  4000*W*(B*B-loss A B C (99*(D/2000)) (100*(D/2000)) [1,2,11,13,17,19]) < 582*E*B*D ||
  4000*W*(B*B-loss A B C (149*(D/2000)) (150*(D/2000)) [1,2,11,13]) < 582*E*B*D

def cover : Nat → Nat → Nat → Nat → Nat → Bool
| 0,a,b,c,d => boxSafe a b c d
| n+1,a,b,c,d =>
  if boxSafe a b c d then true else
    let x := (a+b)/2
    let y := (c+d)/2
    cover n a x c y && cover n x b c y && cover n a x y d && cover n x b y d

private theorem cover_join (n a b c d : Nat)
    (h1 : cover n a ((a+b)/2) c ((c+d)/2) = true)
    (h2 : cover n ((a+b)/2) b c ((c+d)/2) = true)
    (h3 : cover n a ((a+b)/2) ((c+d)/2) d = true)
    (h4 : cover n ((a+b)/2) b ((c+d)/2) d = true) :
    cover (n+1) a b c d = true := by
  simp [cover, h1, h2, h3, h4]

private theorem cover_safe (n a b c d : Nat) (h : boxSafe a b c d = true) :
    cover n a b c d = true := by cases n <;> simp [cover, h]

theorem dyadic_certificate : cover 10 0 M 0 M = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

theorem exact_denominator : D % M = 0 ∧ D % 2000 = 0 ∧ D % 2 = 0 ∧ D % 11 = 0 ∧ D % 13 = 0 ∧ D % 17 = 0 ∧ D % 19 = 0 := by decide

-- At an order 2p, split C and the allowed sumset by parity.
def pollardLoss (p a b u : Nat) : Nat :=
  (List.range' 1 (min a b)).foldl (fun best k => max best (k*(min p (a+b-k)-u))) 0

def parityCandidates (p c u t : Nat) : List (Nat × Nat) :=
  (List.range (c+1)).flatMap fun a =>
    (List.range (u+1)).filterMap fun v =>
      let b := c-a
      let w := u-v
      let cross := pollardLoss p a b w
      if v≤p && w≤p && pollardLoss p a a v+cross ≤ a*(c-t) && pollardLoss p b b v+cross ≤ b*(c-t)
      then some (a,v) else none

def cd (p a b : Nat) : Nat := if a=0 || b=0 then 0 else min p (a+b-1)
def sliceCandidates (p b c u t : Nat) : List (Nat × Nat × Nat) :=
  (parityCandidates p c u t).flatMap fun (a,v) =>
    (List.range (b+1)).filterMap fun d =>
      let e := b-d
      let f := c-a
      if max (cd p (a+d) d) (cd p (f+e) e) ≤ p-v &&
         max (cd p (a+d) e) (cd p (f+e) d) ≤ p-(u-v)
      then some (a,v,d) else none

theorem parity_58_62_74 : parityCandidates 29 15 22 14 = [] ∧ parityCandidates 31 15 22 14 = [] ∧ parityCandidates 37 18 27 17 = [] := by decide

theorem parity_38_46 : sliceCandidates 19 8 8 15 8 = [(4,7,4),(4,8,4)] ∧ sliceCandidates 23 9 12 17 11 = [(6,8,4),(6,8,5)] := by decide

-- A=[0,b+c-1], B=[j,j+b-1]. If j<c, x=j+b is in C,
-- and for every y in A other than its last element, x+y lies in A+B.
-- Reflection treats j=c.  Thus some C vertex has at most one allowed
-- partner within C, even if the intervals are interpreted cyclically.
theorem interval_boundary (b c j y : Nat) (hb : 0 < b) (hj : j < c)
    (hy : y+1 < b+c) :
    j+b < b+c ∧ j ≤ j+b+y ∧ j+b+y ≤ j+2*b+c-2 := by omega

-- At the two odd composite exceptions, the only stabilizer size compatible
-- with the allowed-sumset bound is the one making C+C the whole complement.
def possibleStabilizers (q c u : Nat) : List Nat :=
  (List.range' 1 q).filter fun h => q%h=0 && (2*((c+h-1)/h)-1)*h ≤ u

theorem odd_composite_stabilizers : possibleStabilizers 143 33 55 = [11] ∧ possibleStabilizers 169 39 65 = [13] := by decide

-- The proposed q58 interval has minimum self-inclusive degree 1, not 14.
def q58Degree : Nat :=
  (List.range' 11 15).foldl (fun t x =>
    min t (((List.range' 11 15).filter fun y => 36 ≤ (x+y)%58).length)) 15

theorem q58_interval_degree : q58Degree = 1 := by decide

#print axioms dyadic_certificate
#print axioms exact_denominator
#print axioms parity_58_62_74
#print axioms parity_38_46
#print axioms interval_boundary
#print axioms odd_composite_stabilizers
#print axioms q58_interval_degree
end GohSameCore11
