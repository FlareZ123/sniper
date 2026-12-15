import Std

namespace SymplecticCores31

-- Scalar kernel checks of the dimension/counting proof.
theorem pow_two_ge_twice (s : Nat) : 2^s >= 2*s := by
  induction s with
  | zero => decide
  | succ s ih =>
    rw [Nat.pow_succ]
    cases s with
    | zero => decide
    | succ k => omega

theorem pow_four_ge_twice_plus_one (s : Nat) : 4^s >= 2*s+1 := by
  induction s with
  | zero => decide
  | succ s ih => rw [Nat.pow_succ]; omega

theorem binary_layer_lower (m s t a : Nat) (hs : 2*s <= m)
    (ht : 2^s-1+(m-2*s) <= t) (ha : t <= a) : m-1 <= a := by
  have h := pow_two_ge_twice s
  omega

theorem larger_field_layer_lower (q m s t a : Nat) (hq : 4 <= q)
    (hs : 2*s <= m) (ht : q^s-1+(m-2*s) <= t) (ha : t <= a) : m <= a := by
  have h : 4^s <= q^s := Nat.pow_le_pow_left hq s
  have h2 := pow_four_ge_twice_plus_one s
  omega

theorem two_binary_cores (m a b d : Nat) (ha : m-1 <= a)
    (hb : m-1 <= b) (hd : a+b <= d) : 2*(m-1) <= d := by omega

theorem binary_bipartite_layer (m a z : Nat) (ha : a <= m)
    (hz : 2^(m-a)-1 <= z) : m <= a+z := by
  have h := pow_two_ge_twice (m-a)
  cases hma : m-a with
  | zero => omega
  | succ k => omega

-- Exact binary bilinear adjacency, with 0 in each of four blocks a connector.
def b (m x y : Nat) : Bool :=
  ((List.range (m/2)).foldl (fun acc j =>
    xor acc (xor (x.testBit (2*j) && y.testBit (2*j+1))
                  (x.testBit (2*j+1) && y.testBit (2*j)))) false)

def adj (m u v : Nat) : Bool := Id.run do
  let r := 2^m
  let i := u/r; let j := v/r
  let x := u%r; let y := v%r
  if u == v then return false
  if x == 0 && y == 0 then return true
  if x == 0 || y == 0 then return i == j
  return i/2 == j/2 && (x == y || b m x y)

def connector (m v : Nat) : Bool := v % 2^m == 0

def witness (m v : Nat) : Bool :=
  let r := 2^m
  let x := v % r
  if (v/r)%2 == 0 then x == 1
  else (List.range (m-2)).any fun j => x == 2^(j+2)

def allVertices (m : Nat) : List Nat := List.range (4*2^m)

def totalDom (m : Nat) (s : Nat → Bool) : Bool :=
  let vs := allVertices m
  let ss := vs.filter s
  vs.all fun v => ss.any fun u => adj m v u

def dominates (m : Nat) (s : Nat → Bool) : Bool :=
  let vs := allVertices m
  let ss := vs.filter s
  vs.all fun v => s v || ss.any (fun u => adj m v u)

def count (m : Nat) (s : Nat → Bool) : Nat := ((allVertices m).filter s).length

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem witness_m6 :
    count 6 (connector 6) = 4 ∧ totalDom 6 (connector 6) = true ∧
    count 6 (witness 6) = 10 ∧ dominates 6 (witness 6) = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem witness_m8 :
    count 8 (connector 8) = 4 ∧ totalDom 8 (connector 8) = true ∧
    count 8 (witness 8) = 14 ∧ dominates 8 (witness 8) = true := by decide

-- Numerical domination-counting bound for the two explicit witnesses.
theorem n256_counts (g w : Nat) (hg : 256 <= 67*g)
    (hw : 768 <= 67*w) : 4 <= g ∧ 12 <= w := by omega

theorem n1024_counts (g w : Nat) (hg : 1024 <= 259*g)
    (hw : 3072 <= 259*w) : 4 <= g ∧ 12 <= w := by omega

end SymplecticCores31
