import Std

/-! Agent 7, 2026-12-05. Kernel-checkable exact adjacent-grid bracket
certificate for the all-even opposite-sign cyclic equation. The external
analytic reduction (b<6000000, u<v<=22, and log-enclosure lemma) and real
monotonicity are proved in the companion manuscript, not asserted as Lean
facts here. This checks every arithmetic bracket without trusting the
Python binary search or floating-point computation. -/
namespace CyclicEvenCertificate
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def Q : Nat := 2^56
def E : Nat := 3600

def atanhLower (num den : Nat) : Nat :=
  let z := Q*num/den
  let z2 := z*z/Q
  2 * ((List.range 20).foldl (fun (p,s) j => (p*z2/Q, s+p/(2*j+1))) (z,0)).2

def logLower (n : Nat) : Nat :=
  let k := Nat.log2 n
  let h := 2^k
  k*atanhLower 1 3 + atanhLower (n-h) (n+h)

def v2small (n : Nat) : Nat :=
  (List.range 6).foldl (fun v i => if n % 2^i == 0 then i else v) 0

def check (u v k : Nat) : Bool :=
  let r := v2small u
  let s := v2small v
  let u0 := u/2^r
  let v0 := v/2^s
  let g := Nat.gcd u0 v0
  let w := v-s+r
  let b := 2^v*(v0/g)
  let c := 2^w*(u0/g)
  if !(decide (1<c ∧ c<b ∧ b<6000000)) then k == 0 else
  let cap := if b<7 then 2*b*b else 2*b*(Nat.log2 b+2)
  let step := 2^(u+1)
  let residue := 2^u
  let m := max (max (b+1) (b*u/w+1)) (if c==2 then 2*b+1 else 0)
  let lo := m+(residue+step-m%step)%step
  if lo>cap then k==0 else
  let n := (cap-lo)/step+1
  let den := b^(min (b-c) 3)
  let T := (2*Q+den-1)/den
  let z := fun a => (Int.ofNat (a*logLower c)) - Int.ofNat (b*logLower a)
  let lower := fun a => z a - Int.ofNat (b*E)
  let upper := fun a => z a + Int.ofNat (a*E)
  decide (k<=n) && (k==0 || decide (upper (lo+(k-1)*step) <= -(Int.ofNat T))) &&
    (k==n || decide (lower (lo+k*step)>=0))

def allUV : List (Nat × Nat) :=
  (List.range 21).flatMap (fun j => (List.range (j+1)).map (fun i => (i+1,j+2)))

def brackets : List (Nat × Nat × Nat) := [
  (1,2,2), (1,3,5), (2,3,1), (1,4,7), (2,4,1), (3,4,0),
  (1,5,24), (2,5,6), (3,5,1), (4,5,0), (1,6,32), (2,6,8),
  (3,6,1), (4,6,1), (5,6,0), (1,7,108), (2,7,30), (3,7,9),
  (4,7,3), (5,7,1), (6,7,0), (1,8,49), (2,8,13), (3,8,4),
  (4,8,1), (5,8,0), (6,8,0), (7,8,0), (1,9,469), (2,9,143),
  (3,9,20), (4,9,17), (5,9,6), (6,9,1), (7,9,1), (8,9,0),
  (1,10,545), (2,10,170), (3,10,60), (4,10,22), (5,10,2), (6,10,3),
  (7,10,1), (8,10,0), (9,10,0), (1,11,1995), (2,11,647), (3,11,235),
  (4,11,88), (5,11,34), (6,11,13), (7,11,5), (8,11,2), (9,11,0),
  (10,11,0), (1,12,1253), (2,12,408), (3,12,59), (4,12,57), (5,12,22),
  (6,12,3), (7,12,3), (8,12,1), (9,12,0), (10,12,0), (11,12,0),
  (1,13,8388), (2,13,2832), (3,13,1063), (4,13,415), (5,13,164), (6,13,65),
  (7,13,26), (8,13,10), (9,13,4), (10,13,1), (11,13,0), (12,13,0),
  (1,14,9290), (2,14,3170), (3,14,1202), (4,14,475), (5,14,191), (6,14,77),
  (7,14,6), (8,14,12), (9,14,5), (10,14,2), (11,14,1), (12,14,0),
  (13,14,0), (1,15,34965), (2,15,12163), (3,15,1740), (4,15,1873), (5,15,179),
  (6,15,116), (7,15,129), (8,15,52), (9,15,8), (10,15,2), (11,15,3),
  (12,15,0), (13,15,0), (14,15,0), (1,16,6083), (2,16,2098), (3,16,806),
  (4,16,324), (5,16,133), (6,16,55), (7,16,23), (8,16,9), (9,16,4),
  (10,16,2), (11,16,1), (12,16,0), (13,16,0), (14,16,0), (15,16,0),
  (1,17,144866), (2,17,51567), (3,17,20218), (4,17,8242), (5,17,3425), (6,17,1437),
  (7,17,605), (8,17,254), (9,17,106), (10,17,44), (11,17,18), (12,17,7),
  (13,17,3), (14,17,1), (15,17,0), (16,17,0), (1,18,156454), (2,18,56049),
  (3,18,8111), (4,18,9070), (5,18,3796), (6,18,586), (7,18,682), (8,18,290),
  (9,18,16), (10,18,52), (11,18,21), (12,18,3), (13,18,4), (14,18,1),
  (15,18,0), (16,18,0), (17,18,0), (1,19,0), (2,19,0), (3,19,0),
  (4,19,0), (5,19,0), (6,19,0), (7,19,0), (8,19,0), (9,19,0),
  (10,19,0), (11,19,0), (12,19,0), (13,19,0), (14,19,0), (15,19,0),
  (16,19,0), (17,19,0), (18,19,0), (1,20,338870), (2,20,123151), (3,20,49167),
  (4,20,20409), (5,20,1970), (6,20,3705), (7,20,1597), (8,20,691), (9,20,298),
  (10,20,29), (11,20,55), (12,20,23), (13,20,10), (14,20,4), (15,20,0),
  (16,20,1), (17,20,0), (18,20,0), (19,20,0), (1,21,0), (2,21,0),
  (3,21,0), (4,21,0), (5,21,0), (6,21,0), (7,21,0), (8,21,0),
  (9,21,0), (10,21,0), (11,21,0), (12,21,0), (13,21,0), (14,21,0),
  (15,21,0), (16,21,0), (17,21,0), (18,21,0), (19,21,0), (20,21,0),
  (1,22,0), (2,22,0), (3,22,0), (4,22,0), (5,22,0), (6,22,0),
  (7,22,0), (8,22,0), (9,22,0), (10,22,0), (11,22,52), (12,22,0),
  (13,22,0), (14,22,0), (15,22,0), (16,22,0), (17,22,0), (18,22,0),
  (19,22,0), (20,22,0), (21,22,0)
]

theorem exactCoverage : brackets.map (fun (u,v,_) => (u,v)) = allUV := by decide

theorem exactBrackets : brackets.all (fun (u,v,k) => check u v k) = true := by decide

#print axioms exactCoverage
#print axioms exactBrackets
end CyclicEvenCertificate
