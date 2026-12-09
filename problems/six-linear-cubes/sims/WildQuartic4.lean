import Std

/- Exact finite certificate for a quartic 3-adic scalar template.
   The multivariate Hensel bridge is analytic, not formalized here. -/
namespace WildQuartic4
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def mul (a b : Array Int) (p : Int) : Array Int := Id.run do
  let mut c := Array.replicate (a.size + b.size - 1) (0 : Int)
  for i in [:a.size] do
    for j in [:b.size] do
      let k : Int := if i % 3 + j % 3 >= 3 then 3 else 1
      c := c.set! (i+j) ((c[i+j]! + k * a[i]! * b[j]!) % p)
  return c

def add (a b : Array Int) (p : Int) : Array Int :=
  (Array.range (max a.size b.size)).map (fun i => (a.getD i 0 + b.getD i 0) % p)

def sc (a : Array Int) (k p : Int) : Array Int := a.map (fun x => (k*x)%p)

def pw (a : Array Int) (n : Nat) (p : Int) : Array Int :=
  (List.range n).foldl (fun c _ => mul c a p) #[1]

def r : Array Int := #[0, 6127, 1984, 5472, 3934]
def s : Array Int := #[1, 1, 12327, 5077, 177]
def g : Array Int := #[20105, 7874, 9042, 56132, 5202, 18004, 22570, 30, 16148]
def z : Array Int := #[27438, 11454, 13028, 24484, 5918, 14833, 0, 1, 3768]
def keys : Array (Nat × Nat) := #[(1, 2), (1, 3), (1, 4), (2, 0), (2, 5), (2, 1), (2, 2), (2, 3), (2, 4), (2, 6), (2, 7), (2, 8), (3, 0), (3, 3), (3, 1), (3, 2), (3, 4), (3, 5), (0, 3), (3, 6), (3, 7), (0, 4), (0, 2)]
def cert : Array (Array Int) := #[
  #[69, 54, 48, 75, 24, 30, 69, 63, 18, 0, 9, 18, 33, 54, 15, 51, 9, 9, 15, 39, 63, 24, 33],
  #[48, 27, 78, 24, 48, 69, 66, 0, 63, 45, 63, 45, 66, 36, 3, 21, 0, 54, 12, 39, 18, 57, 63],
  #[45, 0, 36, 63, 72, 36, 72, 54, 54, 27, 0, 0, 72, 0, 18, 45, 27, 36, 18, 30, 63, 27, 57],
  #[33, 63, 3, 30, 78, 66, 69, 27, 45, 36, 63, 9, 42, 36, 24, 33, 45, 27, 42, 6, 63, 24, 45],
  #[75, 27, 60, 24, 66, 78, 75, 63, 27, 0, 63, 27, 30, 18, 57, 75, 72, 54, 66, 60, 63, 21, 3],
  #[51, 72, 48, 12, 24, 66, 33, 27, 45, 63, 9, 54, 6, 54, 33, 51, 72, 63, 33, 3, 18, 60, 69],
  #[12, 54, 78, 15, 39, 24, 57, 36, 63, 54, 45, 54, 12, 9, 48, 75, 9, 0, 57, 48, 0, 66, 27],
  #[48, 54, 78, 78, 30, 42, 66, 63, 63, 45, 54, 18, 66, 9, 57, 75, 0, 27, 39, 12, 45, 30, 18],
  #[3, 63, 15, 15, 66, 69, 75, 45, 45, 72, 18, 36, 48, 63, 39, 57, 18, 36, 48, 33, 36, 75, 75],
  #[51, 27, 12, 12, 78, 48, 33, 0, 45, 63, 72, 9, 6, 45, 15, 78, 63, 0, 6, 33, 63, 15, 9],
  #[60, 54, 57, 30, 15, 12, 42, 63, 45, 9, 36, 36, 15, 36, 78, 60, 36, 27, 42, 75, 36, 15, 33],
  #[45, 54, 9, 36, 18, 45, 18, 0, 9, 27, 45, 45, 72, 72, 63, 45, 18, 27, 27, 60, 54, 18, 15],
  #[18, 72, 9, 36, 54, 9, 72, 72, 54, 27, 54, 27, 45, 18, 72, 72, 18, 0, 45, 36, 27, 72, 45],
  #[36, 63, 45, 45, 18, 18, 9, 45, 27, 0, 45, 54, 9, 36, 9, 9, 0, 54, 36, 72, 27, 36, 27],
  #[24, 72, 30, 39, 69, 30, 33, 45, 9, 63, 36, 36, 60, 72, 33, 51, 72, 18, 33, 51, 72, 15, 36],
  #[15, 63, 39, 12, 69, 48, 60, 54, 36, 27, 36, 54, 51, 45, 6, 6, 72, 36, 15, 57, 36, 33, 33],
  #[54, 27, 9, 54, 63, 9, 54, 27, 45, 54, 9, 45, 0, 54, 9, 27, 18, 54, 0, 9, 36, 27, 72],
  #[63, 18, 72, 0, 18, 27, 54, 54, 27, 0, 45, 54, 45, 27, 0, 9, 63, 63, 18, 48, 36, 0, 30],
  #[6, 54, 30, 3, 15, 12, 69, 36, 72, 9, 36, 9, 42, 36, 78, 6, 9, 27, 42, 75, 63, 57, 42],
  #[15, 54, 48, 48, 78, 30, 24, 36, 72, 36, 9, 9, 51, 63, 6, 15, 36, 27, 24, 24, 9, 60, 27],
  #[12, 27, 6, 60, 39, 6, 3, 0, 45, 72, 0, 36, 57, 54, 12, 66, 9, 27, 57, 63, 36, 39, 78],
  #[72, 54, 63, 9, 45, 72, 45, 0, 63, 27, 72, 72, 18, 18, 36, 72, 45, 27, 27, 15, 54, 45, 38],
  #[75, 54, 78, 33, 3, 6, 57, 9, 45, 72, 18, 36, 75, 45, 48, 21, 27, 27, 18, 75, 74, 45, 8]
]

def F (p : Int) : Array Int :=
  add (add (sc (pw s 6 p) 8 p) (sc (pw r 6 p) (-8) p) p)
    (add (pw g 3 p) (sc (mul g (pw z 2 p) p) 3 p) p) p

def deriv (p : Int) : Array (Array Int) := #[
  sc (pw r 5 p) (-48) p, sc (pw s 5 p) 48 p,
  sc (add (pw g 2 p) (pw z 2 p) p) 3 p, sc (mul g z p) 6 p]

def jac (p : Int) : Array (Array Int) :=
  let ds := deriv p
  let cols := keys.map (fun k => mul ds[k.1]! ((Array.replicate k.2 (0 : Int)).push 1) p)
  (Array.range 23).map (fun i => cols.map (fun c => c.getD (i+2) 0))

def resid : Bool := ((F 59049).toList.drop 2).all (fun x => x == 0)
def exceptional : Bool := (F 9)[0]! == 7
def nonzeroStep : Bool := (F 27)[1]! % 9 == 0 && (F 27)[1]! != 0

def matrixCheck : Bool :=
  let M := jac 81
  (List.range 23).all (fun i => (List.range 23).all (fun j =>
    ((List.range 23).foldl (fun s k => (s + M[i]![k]! * cert[k]![j]!) % 81) 0)
      == (if i == j then 27 else 0)))

theorem residual_cert : resid = true := by decide +kernel
theorem exceptional_cert : exceptional = true := by decide +kernel
theorem step_cert : nonzeroStep = true := by decide +kernel
theorem right_inverse_cert : matrixCheck = true := by decide +kernel
#print axioms residual_cert
#print axioms exceptional_cert
#print axioms step_cert
#print axioms right_inverse_cert
end WildQuartic4
