import Std

namespace UniversalOdd6

def F (m : Nat) : Nat := 1 + (m+1)*(m+1)/4
def T (m : Nat) : Nat := m*(m+1)/2
def Q (c b : Nat) : Nat :=
  let t := c/b
  let r := c%b
  1+(b-r)*(F t-1)+r*(F (t+1)-1)
def oddCeil (n : Nat) : Nat := n + (1-n%2)
def ceilDiv (n d : Nat) : Nat := (n+d-1)/d

-- Multiplicative recurrence, exact over naturals.  Only bounded n,t below.
def binom (n t : Nat) : Nat :=
  (List.range t).foldl (fun c i => c*(n-i)/(i+1)) 1

def tailCount (n t : Nat) : Nat :=
  ((List.range (t+1)).map (binom n)).foldl (·+·) 0

-- Validate the recurrence against Pascal on the complete rank-check range
-- would be more expensive than needed; the mathematical identity is exact.
-- This is the literal cross-multiplied union bound.
def rootP (x p : Nat) : Nat :=
  (List.range (x+1)).foldl (fun r j => if p*j*j<=x*x then j else r) 0

def rankOk (m R3 R5 R7 : Nat) : Bool :=
  let x := m+1
  let hi := 2*F m-2
  let lo := max 1127 (F (m-1)+1)
  let p := R3*R5*R7
  if R3>m+3 || oddCeil (ceilDiv lo p)*p>hi then true else
    let d := if m%2=1 then 1 else 2
    let n3 := x-rootP x 3-d
    let n5 := x-rootP x 5-d
    let n7 := x-rootP x 7-d
    let b3 := 2^n3; let b5 := 2^n5; let b7 := 2^n7
    decide (6*(R3-1)*tailCount n3 5*b5*b7 +
      3*(R5-1)*tailCount n5 7*b3*b7 +
      2*(R7-1)*tailCount n7 9*b3*b5 < 6*b3*b5*b7)

def rankBatch (lo len : Nat) : Bool :=
  (List.range len).all fun i =>
    ([1,3,9,27] : List Nat).all fun r3 =>
      ([1,5,25,125,625] : List Nat).all fun r5 =>
        ([1,7,49,343,2401] : List Nat).all fun r7 => rankOk (lo+i) r3 r5 r7

-- m=47..64, R3 may be 1.  Larger prime powers exceed the bounds.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rank_47_52 : rankBatch 47 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rank_53_58 : rankBatch 53 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rank_59_64 : rankBatch 59 6 = true := by decide

-- If R3=1, the rank-five and rank-seven coefficients lose the factor 1/3.
def noThreeTail (m : Nat) : Bool :=
  let x := m+1
  let n5 := 11*x/20-1
  let n7 := 3*x/5-1
  let b5 := 2^n5; let b7 := 2^n7
  decide (3*(x*x-2)*tailCount n5 7*b7 +
     2*(x*x-2)*tailCount n7 9*b5 < 12*b5*b7)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_three_tail_base : (List.range 5).all (fun i => noThreeTail (65+i)) = true := by decide

-- Reserve three singletons at endpoint I. Only index-five subgroups are active.
def skewTail (k : Nat) : Bool :=
  let n := 11*(2*k)/20-2
  decide (k*k*tailCount n 7 < 2*(2^n))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem skew_tail_base : (List.range 10).all (fun i => skewTail (34+2*i)) = true := by decide

-- At the three new relaxed order-seven invalidity rows, either maximum
-- signed multiplicity is one or a repeated bin gives an interior extra fiber.
def primeSevenOk (s : Nat) : Bool :=
  let c := s-2
  decide (4*Q c 1 >= T s+1 ∧ 4*Q c 2+Q (c-2) 2 >= T s+1)
theorem order_seven_repairs : (List.range 3).all (fun i => primeSevenOk (22+i)) = true := by decide

-- All odd-II endpoints above M=1125 have k>=33, not necessarily k=1 mod3.
theorem capped_lengths (a b h k : Int)
    (ha : 1<=a) (hb : 1<=b) (hak : a+2*b=2*k+1)
    (hah : a<h) (hbh : b<h) (hh : k+2<=h) (hk : 33<=k) :
    2*(a+2*b)+1 < min h (2*max a b-1)+2*min h (a+b-1)+min h (2*b-1) := by omega

theorem quarter_arc_33 (k : Int) (hk : 33<=k) :
    16*k-16 < k*k+k+1 ∧ 8*k < k*k+k+1 := by
  have p := Int.mul_nonneg (show 0<=k-33 by omega) (show 0<=k+18 by omega)
  have e : (k-33)*(k+18)=k*k-15*k-594 := by grind
  omega

-- Endpoint I: direction index >=5, central run singleton, reflected pair.
theorem singleton_run_proper (s h : Int) (hs : 3<=s) (hh : s+2<=h) :
    4*s+3 < 2*min h (2*s-1)+2*s := by omega

theorem endpoint_I_scale (s : Int) (hs : 33<=s) :
    24*s < (s+1)*(s+1) := by
  have p := Int.mul_nonneg (show 0<=s-33 by omega) (show 0<=s+11 by omega)
  have e : (s-33)*(s+11)=s*s-22*s-363 := by grind
  have e2 : (s+1)*(s+1)=s*s+2*s+1 := by grind
  omega

theorem endpoint_I_balls (s j M : Int) (hj : 2*j=s+1)
    (hM : M=(s+1)*(s+1)+1) :
    j*(2*s+2)-1=M-2 ∧ M-((j-1)*(2*s+2)-1)=2*s+4 := by
  have he := congrArg (fun x : Int => x*(s+1)) hj
  grind

-- Cyclic geometric count, case a <= s.
theorem endpoint_I_near_zero (s N a b : Int) (hs : 33<=s) (hN : 12*s<N)
    (ha : 2<=a) (has : a<=s) (hb : b=a+s-1) :
    2*a<=b+1 ∧ 2*b<N ∧ 4*s+3<4*b+1 := by omega

-- Intermediate isolated intervals (positive half, reflected negative half).
theorem endpoint_I_small_middle (s N a b : Int) (hs : 33<=s) (hN : 12*s<N)
    (ha : s<a) (has : a<3*s) (hb : b=a+s-1) :
    s-1<a ∧ b<2*a ∧ 2*b<N ∧ 4*s+3<8*s-3 := by omega

-- If the run is far from both centers, its double is disjoint from the
-- central interval and cannot intersect both reflected length-s runs.
theorem endpoint_I_far (s N a b : Int) (hs : 33<=s) (ha : 3*s<=a)
    (hb : b<=N-3*s) :
    s-1<2*a ∧ 2*b<2*N+1-(s-1) ∧
    2*s-1<2*a ∧ 2*s-1<2*N+1-2*b ∧ 4*s+3<5*s-2 := by omega

-- Antipodal case: no collision with the near-zero doubled intervals.
theorem endpoint_I_antipode (s N a b a0 b0 : Int) (hs : 33<=s) (hN : 12*s<N)
    (hb : b=a+s-1) (ha0 : a0=N-b) (hb0 : b0=N-a)
    (hlo : 1<=a0) (hhi : a0<3*s) :
    s<=b0 ∧ 2*b0+1<a ∧ 2*b0+1<N ∧
    4*s+3<4*b0+3+2*s ∧ 4*s+3<8*s-3 := by omega

-- In the AP endpoint I case, the unique missing point forces u into A.
theorem endpoint_I_AP (s M L j : Int) (hM : M=(s+1)*(s+1)+1)
    (hL : 2*L=s*(s+1)+2) (hj : L<=j) (hj2 : 2*j<=M-1) :
    1<=M-2*j ∧ M-2*j<=s := by grind

-- Three-reserved-singleton skew tail growth: k -> k+20, n -> n+22.
-- A conservative 3-fold coefficient increase at k>=34 is more than enough.
theorem skew_coefficient (k : Int) (hk : 34<=k) :
    (k+20)*(k+20)<=3*k*k := by
  have p := Int.mul_nonneg (show 0<=k-34 by omega) (show 0<=2*k+28 by omega)
  have e : (k-34)*(2*k+28)=2*k*k-40*k-952 := by grind
  have e2 : (k+20)*(k+20)=k*k+40*k+400 := by grind
  have e3 : 2*k*k=2*(k*k) := by grind
  have e4 : 3*k*k=3*(k*k) := by grind
  omega

#print axioms rank_47_52
#print axioms rank_53_58
#print axioms rank_59_64
#print axioms no_three_tail_base
#print axioms skew_tail_base
#print axioms order_seven_repairs
#print axioms capped_lengths
#print axioms quarter_arc_33
#print axioms singleton_run_proper
#print axioms endpoint_I_scale
#print axioms endpoint_I_balls
#print axioms endpoint_I_near_zero
#print axioms endpoint_I_small_middle
#print axioms endpoint_I_far
#print axioms endpoint_I_antipode
#print axioms endpoint_I_AP
#print axioms skew_coefficient
end UniversalOdd6
