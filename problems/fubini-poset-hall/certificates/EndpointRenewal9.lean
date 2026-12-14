import Std
namespace EndpointRenewal9

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def surj : Nat → Nat → Nat
  | 0, k => if k=0 then 1 else 0
  | n+1, 0 => 0
  | n+1, k+1 => if k > n then 0 else (k+1)*(surj n k + surj n (k+1))

-- Floor of the first twenty positive terms of exp(a/500)-1.
def lowerT (a : Nat) : Nat :=
  ((List.range 20).foldl (fun z i => z + a^(i+1)*500^(19-i)*(fac 20 / fac (i+1))) 0) /
    (500^20 * fac 20)

def check (a b r : Nat) : Bool :=
  let t := lowerT a
  let right := b*t^(r-1) + (List.range (r-1)).foldl (fun z j =>
    let i := j+2
    z + surj r i * ((i*b-r*500)*t + i*b)*t^(r-i)) 0
  (0 < t) && (a < b) && (b < r*500) && (r*500 ≤ 2*a) &&
    ((r*500-b)*t^r > right)

def segments : List (Nat × Nat × Nat) := [
 (4250,4251,10),(4251,4252,10),(4252,4253,10),(4253,4254,10),
 (4254,4255,10),(4255,4256,10),(4256,4257,10),(4257,4258,10),
 (4258,4259,10),(4259,4261,10),(4261,4263,10),(4263,4265,10),
 (4265,4267,10),(4267,4269,10),(4269,4271,10),(4271,4273,10),
 (4273,4275,10),(4275,4278,10),(4278,4281,10),(4281,4284,10),
 (4284,4287,10),(4287,4290,10),(4290,4293,10),(4293,4296,10),
 (4296,4299,10),(4299,4303,10),(4303,4307,10),(4307,4311,10),
 (4311,4315,10),(4315,4319,10),(4319,4323,10),(4323,4327,10),
 (4327,4331,10),(4331,4335,11),(4335,4341,11),(4341,4349,11),
 (4349,4360,11),(4360,4376,11),(4376,4398,11),(4398,4428,11),
 (4428,4468,11),(4468,4520,11),(4520,4586,11),(4586,4667,11),
 (4667,4759,11),(4759,4856,11),(4856,4992,12),(4992,5168,12),
 (5168,5364,12),(5364,5500,13)]

def cover : Nat → List (Nat × Nat × Nat) → Bool
 | a, [] => a == 5500
 | a, (l,r,_)::xs => (a == l) && (l < r) && cover r xs

theorem coverage : cover 4250 segments = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate : segments.all (fun (a,b,r) => check a b r) = true := by decide

-- The rational Taylor checks used for the analytic tail.
def expLowerNum (a b m : Nat) : Nat :=
  (List.range (m+1)).foldl (fun z i => z+a^i*b^(m-i)*(fac m/fac i)) 0

def expCheck (a b c d : Nat) : Bool :=
  d*expLowerNum a b 30 > c*b^30*fac 30

theorem expBounds : [expCheck 7 10 2 1, expCheck 11 10 3 1,
    expCheck 3 10 4 3, expCheck 11 1 50000 1, expCheck 33 10 27 1,
    expCheck 99 10 19000 1, expCheck 77 10 1000 1].all id = true := by decide

#print axioms coverage
#print axioms certificate
#print axioms expBounds
end EndpointRenewal9
