import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace MerinoSelfDual6

theorem lagExponent (a b : Nat) :
    2 * (2*a*a+a+2*a*b+b*(b+1)/2) = (2*a+b)*(2*a+b+1) := by
  have h : b*(b+1)%2=0 := by
    rcases Nat.mod_two_eq_zero_or_one b with h | h
    · simp [Nat.mul_mod, h]
    · have h' : (b+1)%2=0 := by omega
      simp [Nat.mul_mod, h']
  have h2 : 2*(b*(b+1)/2)=b*(b+1) := by omega
  calc
    2 * (2*a*a+a+2*a*b+b*(b+1)/2) =
        2*(2*a*a+a+2*a*b)+b*(b+1) := by omega
    _ = (2*a+b)*(2*a+b+1) := by
      simp only [Nat.add_mul, Nat.mul_add, Nat.two_mul, Nat.mul_comm b a]
      omega

theorem packingSlack (a b l h e : Nat) (hl : 3*l <= a) (hh : 3*h <= b)
    (he : 6*e <= a) (he' : 6*e <= b) (hr : (a+b)%2=0) :
    a <= 2*(min (a-l) ((a+b)/2-h)-e) := by
  have H1 : a <= 2*(a-l-e) := by omega
  have H2 : a <= 2*((a+b)/2-h-e) := by omega
  rcases Nat.le_total (a-l) ((a+b)/2-h) with H | H
  · rwa [Nat.min_eq_left H]
  · rwa [Nat.min_eq_right H]

def central (m : Nat) : Nat :=
  let b := 2^(6*m)
  ((3+12*b+19*b^2+12*b^3+3*b^4)^m / b^(2*m)) % b

theorem finiteK3_237 :
    (2887*2^400-10000)*central 237*999 > 10000*2^400*48^237*1000 := by decide +kernel

theorem finiteK3_238 :
    (2887*2^400-10000)*central 238*981 > 10000*2^400*48^238*1000 := by decide +kernel

def addAt (a : Array Nat) (i v : Nat) : Array Nat := a.set! i (a[i]! + v)

def symStep (q d : Nat) (prev : Array Nat) : Array Nat := Id.run do
  let mut out := Array.replicate (d+2) 0
  for r in [:prev.size] do
    let a := prev[r]!
    out := addAt out r (a*q^r)
    out := addAt out (r+1) (a*q^r*(q-1))
    if r+2 < out.size then
      out := addAt out (r+2) (a*(q^d-q^r)*q)
  return out

def symCounts (q n : Nat) : Array Nat :=
  (List.range n).foldl (fun prev d => symStep q d prev) #[1]

def rectStep (q d : Nat) (prev : Array Nat) : Array Nat := Id.run do
  let mut out := Array.replicate (min d prev.size + 1) 0
  for r in [:prev.size] do
    let a := prev[r]!
    out := addAt out r (a*q^r)
    if r<d then out := addAt out (r+1) (a*(q^d-q^r))
  return out

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    (List.range k).foldl (fun a i => a*(n-i)) 1 / (List.range k).foldl (fun a i => a*(i+1)) 1

def moments (q m : Nat) : Nat × Int × Nat := Id.run do
  let d := m*(m+1)/2
  let mut B : Nat := 0
  let mut T : Int := 0
  let mut U : Nat := 0
  for c in [:m+1] do
    let mut C := symCounts q c
    for j in [c:m+1] do
      let mut D := C
      for i in [c:m-j+c+1] do
        let mult := choose m i * choose i c * choose (m-i) (j-c)
        let lift := q^(d-(i*j-c*(c-1)/2))
        let mut v : Int := 0
        for r in [:D.size] do
          let w : Int := D[r]!
          if (j-r)%2=0 then v := v+w else v := v-w
        T := T + (Int.ofNat (mult*3^(m-j)*lift))*v
        if i==j then
          B := B+mult*4^(m-i)*D[i]!*lift
          U := U+mult*4^(m-i)
        D := rectStep q j D
      C := rectStep q c C
  return (B,T,U)

def deltaNumer (q m : Nat) : Nat :=
  let d := m*m
  q^(d-m)+(List.range (m/2)).foldl (fun a i => a+choose m (i+1)*q^(d-(i+1)*(m-(i+1)))) 0

def goodGap (q m p r : Nat) : Bool :=
  let (B,T,U) := moments q m
  let D := q^(m*(m+1)/2)
  let L := q^(m*m)
  decide ((Int.ofNat (p*B) - Int.ofNat r*T)*Int.ofNat L > Int.ofNat (p*deltaNumer q m*U*D))

#eval goodGap 2 29 23 25
#eval goodGap 3 22 193 200

end MerinoSelfDual6
