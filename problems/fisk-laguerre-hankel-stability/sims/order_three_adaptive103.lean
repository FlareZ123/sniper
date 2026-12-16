import Std
namespace Fisk103
set_option maxHeartbeats 0
set_option maxRecDepth 200000

structure Box where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving DecidableEq, Repr
def boxes : List Box := [
  ⟨64,73,9,10⟩,
  ⟨64,73,10,11⟩,
  ⟨73,82,9,10⟩,
  ⟨73,82,10,11⟩,
  ⟨64,73,11,12⟩,
  ⟨64,73,12,13⟩,
  ⟨73,82,11,12⟩,
  ⟨73,82,12,13⟩,
  ⟨82,91,9,10⟩,
  ⟨82,91,10,11⟩,
  ⟨91,100,9,10⟩,
  ⟨91,100,10,11⟩,
  ⟨82,91,11,13⟩,
  ⟨91,100,11,13⟩,
  ⟨100,118,9,10⟩,
  ⟨100,118,10,11⟩,
  ⟨100,109,11,13⟩,
  ⟨109,118,11,13⟩,
  ⟨118,136,9,10⟩,
  ⟨118,136,10,11⟩,
  ⟨118,127,11,13⟩,
  ⟨127,136,11,13⟩,
  ⟨136,154,9,10⟩,
  ⟨136,154,10,11⟩,
  ⟨154,172,9,11⟩,
  ⟨136,154,11,13⟩,
  ⟨154,172,11,13⟩,
  ⟨172,190,9,11⟩,
  ⟨190,208,9,11⟩,
  ⟨172,190,11,13⟩,
  ⟨190,208,11,13⟩,
  ⟨208,244,9,11⟩,
  ⟨208,244,11,13⟩,
  ⟨244,280,9,11⟩,
  ⟨244,280,11,13⟩,
  ⟨280,316,9,13⟩,
  ⟨316,352,9,13⟩,
  ⟨352,388,9,13⟩,
  ⟨388,424,9,13⟩,
  ⟨424,496,9,13⟩,
  ⟨496,640,9,13⟩
]

def kernelFloor (a b : Nat) : Nat :=
  let u := a^4
  let v := b^4
  1000000*u*(3*v-u)*v/(u+v)^3

def negKernelCeil (a b : Nat) : Nat :=
  let u := a^4
  let v := b^4
  let D := (u+v)^3
  (1000000*u*(u-3*v)*v+D-1)/D

def lowerIntegral : Nat :=
  (List.range 150).foldl (fun acc j =>
    acc+min (kernelFloor (60+j) 200) (kernelFloor (61+j) 200)) 0

def upperIntegral : Nat :=
  (List.range 670).foldl (fun acc j =>
    let i := 130+j
    acc + if i == 165 || i == 166 then 56000
      else max (negKernelCeil i 100) (negKernelCeil (i+1) 100)) 0

def sumBox (q : Box) : Nat :=
  (List.range 31).foldl (fun acc j =>
    let lo := q.a*(20+j*q.c)
    let hi := q.b*(80+5*j*q.d)
    if 10*hi ≤ 13*51200 then
      acc+min (kernelFloor lo 12800) (kernelFloor hi 51200)
    else acc) 0

def validBox (q : Box) : Bool :=
  decide (64 ≤ q.a ∧ q.a < q.b ∧ q.b ≤ 640 ∧
          9 ≤ q.c ∧ q.c < q.d ∧ q.d ≤ 13 ∧
          sumBox q * q.a*q.c > 857600000 + 56000*q.a*q.c)

-- For each R unit strip, consecutive B-intervals cover the entire range.
def intervalChain : Nat → List Box → Bool
  | x, [] => x == 640
  | x, q::qs => (x == q.a) && decide (q.a < q.b) && intervalChain q.b qs

def coverRow (c : Nat) : Bool :=
  intervalChain 64 (boxes.filter (fun q => decide (q.c ≤ c ∧ c+1 ≤ q.d)))

theorem lowerIntegral_exact : lowerIntegral = 35866597 := by decide
theorem upperIntegral_exact : upperIntegral = 6606397 := by decide
theorem lowerIntegral_bound : lowerIntegral > 35800000 := by decide
theorem upperIntegral_bound :
    (upperIntegral*1536+100000000)*1000 < 67*100000000*1536 := by decide

theorem adaptive_boxes : boxes.all validBox = true := by decide
theorem cover_9 : coverRow 9 = true := by decide
theorem cover_10 : coverRow 10 = true := by decide
theorem cover_11 : coverRow 11 = true := by decide
theorem cover_12 : coverRow 12 = true := by decide

-- Scalar rational inequalities with cleared positive denominators.
theorem scalar_checks :
  3605^2 < 13*1000^2 ∧ 13*1000^2 < 3606^2 ∧
  395*2606*1000*50 < 19*1394^3 ∧
  7606*4606*1000*125 < 7*8605^3 ∧
  13^4 < 3*10^4 ∧ 3*289^2 > 500^2 ∧
  3*20^2*500*288 > 3*21^2*289*288+3*5*20^2*500+20^2*500*288 ∧
  100*206^2*32*25 > 13^2*4800*32*25+5*100*206^2*25+16*100*206^2*32 ∧
  7^2 > 3*4^2 ∧
  (179*4*1000-67*7*1000)*200*125*50 > 13*(19*125+7*50)*7000*1000 ∧
  314^2*20^2 > 100^2*9^2*48 ∧ 22^2*20^2 < 7^2*13^2*24 ∧
  166^4*1000 < 7605*100^4 ∧ 7606*200^4 < 333^4*1000 := by decide

theorem density_expansion (p p1 p2 p3 s : Int) :
  let v := p*p1+s*(p*p2-p1^2)
  let v1 := 2*p*p2+s*(p*p3-p1*p2)
  p*v+2*s*(p*v1-2*p1*v) =
    p^2*p1+5*s*p^2*p2-5*s*p*p1^2+2*s^2*p^2*p3-
      6*s^2*p*p1*p2+4*s^2*p1^3 := by
  dsimp
  grind

#print axioms lowerIntegral_exact
#print axioms upperIntegral_exact
#print axioms lowerIntegral_bound
#print axioms upperIntegral_bound
#print axioms adaptive_boxes
#print axioms cover_9
#print axioms cover_10
#print axioms cover_11
#print axioms cover_12
#print axioms scalar_checks
#print axioms density_expansion

end Fisk103
