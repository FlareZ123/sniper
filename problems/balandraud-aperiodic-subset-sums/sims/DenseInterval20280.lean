import Std

def kpos (h : Nat) : Nat := (List.range 32).find? (fun k => 2^k-1 >= max 1 h+2*k) |>.getD 32
def U (h k : Nat) := 2*h+4*(k-1)+1+2^(k-1)
def C (h k : Nat) := 4*h*k+4*k*k-2*k
def Q (s : Nat) := s*(s+1)/2
def checkBlock (a b : Nat) : Bool :=
  let j := 7*b/5+1
  let H := j-a
  let l := a/2
  let k := kpos H
  let Ug := U H k
  let Cg := C H k
  let maxh := if Ug <= j then min (min H l) ((Cg-1)/(a-l)) else min H l
  a <= b && k <= 20 && Q l >= j-1 && (List.range 20).all (fun n =>
    let t := n+1
    let lo := max 1 (2^(t-1)-2*(t-1))
    let hi := min maxh (2^t-1-2*t)
    if lo > hi then true else
      U hi t <= l && C lo t <= lo*(a-l) && Q (l-hi) >= j-1+C hi t)

def blocks : List (Nat × Nat) := [(202, 203), (204, 205), (206, 210), (211, 218), (219, 232), (233, 247), (248, 257), (258, 264), (265, 269), (270, 273), (274, 279), (280, 287), (288, 299), (300, 316), (317, 340), (341, 374), (375, 423), (424, 473), (474, 509), (510, 534), (535, 557), (558, 590), (591, 637), (638, 704), (705, 800), (801, 924), (925, 1012), (1013, 1075), (1076, 1144), (1145, 1243), (1244, 1384), (1385, 1586), (1587, 1849), (1850, 2037), (2038, 2172), (2173, 2343), (2344, 2587), (2588, 2936), (2937, 3434), (3435, 3899), (3900, 4095)]

def covers (next : Nat) : List (Nat × Nat) → Bool
  | [] => next == 4096
  | (a,b)::rest => next == a && checkBlock a b && covers (b+1) rest

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem dense_block_certificate : covers 202 blocks = true := by decide
#print axioms dense_block_certificate
