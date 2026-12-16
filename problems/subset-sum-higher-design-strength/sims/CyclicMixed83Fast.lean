import Std
namespace CyclicMixed83

def rawCount (n k x y : Nat) : Nat :=
  (List.range k).countP fun r0 =>
    let r := r0 + 1
    (x + n - (r * y) % n) % n <= k - r

def upTo (p r0 U : Nat) : Nat := (U+p-r0)/p

def inInterval (p r0 L U : Nat) : Nat :=
  upTo p r0 U - upTo p r0 (L-1)

def intervalCount (p k c r0 B : Nat) : Nat :=
  if c == 0 then inInterval p r0 1 (k-B)
  else if c == 1 then
    if B <= k then inInterval p r0 1 (min k B) else 0
  else inInterval p r0 (max 1 ((B-k+(c-2))/(c-1))) (min k (B/c))

def rawFast (p g k x c t : Nat) : Nat :=
  let n := 2*p*g
  ((List.range p).map fun r =>
    let r0 := r+1
    let w := (x+n-(2*g*t*r0)%n)%n
    intervalCount p k c r0 w + intervalCount p k c r0 (w+n)).sum

def hasWitness (p g k x : Nat) : Bool :=
  (List.range 4).any fun c =>
    let a := if c < 2 then 1 else 0
    let v := rawFast p g k x c a
    (List.range p).any fun z0 =>
      a < z0 && rawFast p g k x c z0 != v

def finiteProfile (p g j R b : Nat) : Bool :=
  let m := p*g
  let k := (p-1)*g+2*j
  let x := ((p-1)/2)*g+R+b*m
  (k == m-1 && x % m == (m-1)/2) || hasWitness p g k x

def finiteTail (p g : Nat) : Bool :=
  (List.range ((g+1)/2)).all fun j =>
    (List.range (2*j+1)).all fun R =>
      finiteProfile p g j R 0 && finiteProfile p g j R 1

set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem tail3_3 : finiteTail 3 3 = true := by decide +kernel
#print axioms tail3_3
theorem tail3_9 : finiteTail 3 9 = true := by decide +kernel
#print axioms tail3_9
theorem tail3_27 : finiteTail 3 27 = true := by decide +kernel
#print axioms tail3_27
theorem tail5_5 : finiteTail 5 5 = true := by decide +kernel
#print axioms tail5_5
theorem tail5_25 : finiteTail 5 25 = true := by decide +kernel
#print axioms tail5_25
theorem tail7_7 : finiteTail 7 7 = true := by decide +kernel
#print axioms tail7_7
theorem tail11_11 : finiteTail 11 11 = true := by decide +kernel
#print axioms tail11_11
theorem tail13_13 : finiteTail 13 13 = true := by decide +kernel
#print axioms tail13_13
theorem tail17_17 : finiteTail 17 17 = true := by decide +kernel
#print axioms tail17_17
theorem tail19_19 : finiteTail 19 19 = true := by decide +kernel
#print axioms tail19_19
theorem tail23_23 : finiteTail 23 23 = true := by decide +kernel
#print axioms tail23_23
theorem tail29_29 : finiteTail 29 29 = true := by decide +kernel
#print axioms tail29_29
theorem tail31_31 : finiteTail 31 31 = true := by decide +kernel
#print axioms tail31_31
end CyclicMixed83
