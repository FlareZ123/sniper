import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

namespace WeightedFiber17

-- Multi-excursion charge: x = I + A_s, B = cutoff, e = external carry.
theorem multi_charge (n s x B e : Nat)
    (h1 : 2*x+B ≤ 2*n) (h2 : s*(e+1) ≤ B)
    (h3 : 2*x ≤ e+n) :
    2*(s+1)*x+s ≤ (s+2)*n := by
  have hm := Nat.mul_le_mul_left s h3
  simp only [Nat.mul_add, Nat.mul_one] at h2 hm
  have eq1 : 2*(s+1)*x+s = s*(2*x)+2*x+s := by
    simp [Nat.mul_add, Nat.add_mul, Nat.mul_comm, Nat.mul_left_comm]
  rw [eq1]
  simp only [Nat.add_mul]
  omega

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

-- The exact arithmetic for the large-L bound, with sixth powers clearing radicals.
theorem threshold28 : fact 28 ^ 6 * 2 ^ 330 * 3 ^ 28 ≥ 5 ^ 414 := by decide

theorem base_lt29 : 29 ^ 6 * 2 ^ 12 * 3 ≥ 5 ^ 15 := by decide

def aBound (n i : Nat) : Nat :=
  min i (min ((n-1)/2) (min ((2*n-1-2*i)/3) ((3*n-1)/4-i)))

def cs (n s : Nat) : Nat := ((s+2)*n-s)/(2*(s+1))

def balanced (i L : Nat) : Nat :=
  fact i / (fact (i/L) ^ (L-i%L) * fact (i/L+1) ^ (i%L))

def weightedCell (n L i : Nat) : Bool :=
  let a := aBound n i
  let t := min a (cs n 2-i)
  decide (5^(a+n-L)*balanced i L ≤ fact ((n+1)/2)*3^(a-t)*2^(n-L))

def weightedCheck (n L : Nat) : Bool :=
  (List.range (min (n/2) (n-L)+1)).all (weightedCell n L)

def uniformPair (n i : Nat) : Nat → Nat × Nat
  | 0 => (1,1)
  | s+1 =>
    let (a,b) := uniformPair n i s
    let v := min (aBound n i) (cs n (s+1)-i)
    (a*(s+2)^v,b*(s+1)^v)

def uniformCell (n L i : Nat) : Bool :=
  let (a,b) := uniformPair n i (L-1)
  decide (L^(n-L)*a ≤ fact ((n+1)/2)*b)

def uniformCheck (n L : Nat) : Bool :=
  (List.range (min (n/2) (n-L)+1)).all (uniformCell n L)

theorem uniform3a : uniformCheck 89 3 = true := by decide
theorem uniform3b : uniformCheck 90 3 = true := by decide
theorem uniform4a : uniformCheck 195 4 = true := by decide
theorem uniform4b : uniformCheck 196 4 = true := by decide

-- Exact integer upper bound, not an actual-fiber census.
theorem weighted5 : (List.range 35).all (fun n => weightedCheck (279+n) 5) = true := by decide

#print axioms multi_charge
#print axioms threshold28
#print axioms base_lt29
#print axioms uniform3a
#print axioms uniform3b
#print axioms uniform4a
#print axioms uniform4b
#print axioms weighted5

end WeightedFiber17
