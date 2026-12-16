import Std

namespace MultipivotInterval124

-- Block consisting of the initial k sign vectors; all others singletons.
def blocks (t k : Nat) : List (List Nat) :=
  List.range k :: ((List.range (2^t-k)).map (fun i => [k+i]))
def sign (n j : Nat) : Int := if n.testBit j then 1 else -1
def w1 (t : Nat) (block : List Nat) : Int :=
  (List.range t).foldl (fun z j =>
    let x := block.foldl (fun a n => a+sign n j) 0
    z+x*x) 0
def c0num (t k : Nat) : Nat :=
  (blocks t k).foldl (fun z a => z+a.length*a.length) 0
def cTnum (t k : Nat) : Int :=
  (blocks t k).foldl (fun z a => z+w1 t a) 0

theorem cube3 : c0num 3 3 = 14 /\ cTnum 3 3 = 26 := by decide
theorem cube4a : c0num 4 4 = 28 /\ cTnum 4 4 = 80 := by decide
theorem cube4b : c0num 4 6 = 46 /\ cTnum 4 6 = 84 := by decide

theorem certificateTotals :
  (7/10 : Rat)+(3/2)+(19/5)=6 /\
  (7/10 : Rat)*(14/64)+(3/2)*(28/256)+(19/5)*(46/256)=1 /\
  (7/10 : Rat)*(26/64)+(3/2)*(80/256)+(19/5)*(84/256)=2 /\
  (7/10 : Rat)*2*(3/8)+(3/2)*2*(4/16)+(19/5)*2*(6/16)=33/8 := by grind

theorem certificate (beta T A m E : Rat)
    (h1 : -m <= (14/64 : Rat)*beta+(26/64)*T-2*(3/8)*A+E)
    (h2 : -m <= (28/256 : Rat)*beta+(80/256)*T-2*(4/16)*A+E)
    (h3 : -m <= (46/256 : Rat)*beta+(84/256)*T-2*(6/16)*A+E) :
    (33/8 : Rat)*A <= 6*m+beta+2*T+6*E := by grind

theorem convexMix (D k A S p q z : Rat)
    (hp : 0 <= p) (hq : 0 <= q) (hz : 0 <= z) (hs : 0 <= S)
    (h1 : A/8-6242*S-49152*p-194*q-21*z <= D)
    (h2 : k/4-2*A-2*S-18*p-4*q-8*z <= D) :
    k/400+(83/800 : Rat)*A-6242*S-49152*p-194*q-21*z <= D := by grind

theorem constantMargins :
    (1/1000 : Rat) <= 1/400-12484/(2^24)-49152/(2^46) /\
    (1/10 : Rat) <= 83/800-37452/(2^24)-388/(2^22)-42/(2^20) := by grind

theorem substitutedMargin (D k A S p q z : Rat)
    (hk : 0 <= k) (ha : 0 <= A)
    (hs : S <= (2/(2^24) : Rat)*(k+3*A))
    (hp : p <= k/(2^46)) (hq : q <= 2*A/(2^22))
    (hz : z <= 2*A/(2^20))
    (h : k/400+(83/800 : Rat)*A-6242*S-49152*p-194*q-21*z <= D) :
    k/1000+A/10 <= D := by grind

theorem oneSidedParameters (s eps eta : Rat) (hs : s+eps=1)
    (he : eps <= 1/(2^44)) (heta : eta <= 1/(2^46)) :
    (1/2 : Rat) <= s /\ eps <= 1/(2^25) /\
    (1/(2^24) : Rat)+eps <= (2/(2^24) : Rat)*s /\
    eta <= (2/(2^24) : Rat)*s := by grind

theorem finalParameters (s eps eta d : Rat) (hs : s+eps=1)
    (he : eps <= 1/(2^148)) (heta : eta <= 1/(2^99))
    (hd : d <= 1/(2^300)) (_hep : 0 <= eps) :
    (99/1000 : Rat) <= s/10 /\
    (1/(2^25) : Rat)+eps <= s/(2^24) /\
    d+5*eps <= 1/(2^140) /\
    3 <= (39/10 : Rat)*s-4/(2^25)-6*eps-12*eta /\
    3 <= 3*s+1/(2^25)-3*eps-93*eta := by grind

#print axioms cube3
#print axioms cube4a
#print axioms cube4b
#print axioms certificateTotals
#print axioms certificate
#print axioms convexMix
#print axioms constantMargins
#print axioms substitutedMargin
#print axioms oneSidedParameters
#print axioms finalParameters
end MultipivotInterval124
