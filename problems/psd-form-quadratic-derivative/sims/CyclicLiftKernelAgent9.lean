import Std

/-! Kernel arithmetic for the generated exact moment certificates. -/
namespace CyclicLiftAgent9

def trips : Nat → List (Nat × Nat × Nat)
  | 4 => [(0,1,2)]
  | 5 => [(0,1,2),(0,1,3)]
  | 6 => [(0,1,2),(0,1,3),(0,2,4)]
  | 7 => [(0,1,2),(0,1,3),(0,1,4),(0,2,4)]
  | 8 => [(0,1,2),(0,1,3),(0,1,4),(0,2,4),(0,2,5)]
  | 9 => [(0,1,2),(0,1,3),(0,1,4),(0,1,5),(0,2,4),(0,2,5),(0,3,6)]
  | _ => []

def atom (m code : Nat) : List Nat :=
  let t (i : Nat) : Nat := code / (4^(i % m)) % 4
  let pureSum := (List.range m).foldl (fun s i => s + t i ^ 3) 0
  let pairs := (List.range (m/2)).map fun j0 =>
    let j := j0+1
    (List.range m).foldl (fun s i => s + (t i)^2 * (t (i+j) + t (i+m-j))) 0
  let triples := (trips m).map fun (i,j,k) =>
    (List.range m).foldl (fun s z => s + t (z+i)*t (z+j)*t (z+k) +
      t (z+m-i)*t (z+m-j)*t (z+m-k)) 0
  pureSum :: pairs ++ triples

def rhs (m : Nat) (v : List Nat) : List Nat :=
  let D := v[0]!
  let a (j : Nat) := v[j]!
  let dist (j : Nat) := min (j % m) (m - j % m)
  (15*D*m) :: ((List.range (m/2)).map fun j => 2*m*(D+6*a (j+1))) ++
    ((trips m).map fun (i,j,k) => 2*m*(a (dist (j-i))+a (dist (k-i))+a (dist (k-j))))

def unpack : List Nat → List (Nat × Nat)
  | c::w::xs => (c,w)::unpack xs
  | _ => []

def check (m : Nat) (cert : List Nat) : Bool :=
  let d := m/2
  let v := cert.take (d+1)
  let W := cert[d+1]!
  let cw := unpack (cert.drop (d+2))
  let target := rhs m v
  let sum := cw.foldl (fun acc (c,w) => List.zipWith (fun a b => a+w*b) acc (atom m c))
    (target.map fun _ => 0)
  v.length == d+1 && v[0]! > 0 && W > 0 && !cw.isEmpty &&
  (cw.all fun (c,w) => c > 0 && c < 4^m && w > 0) &&
  (sum.map fun x => 15*v[0]!*x) == (target.map fun x => W*x)

end CyclicLiftAgent9
