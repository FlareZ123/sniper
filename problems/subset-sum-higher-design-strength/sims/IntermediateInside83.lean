import Std
namespace IntermediateInside83

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    (List.range (min k (n-k))).foldl (fun a i => a*(n-i)/(i+1)) 1

def odd (p g k : Nat) : Nat :=
  let s := (k-1)/p
  let d := (k-1)%p+1
  let a := d*(d+1)/2 - (if d==p then 1 else 0)
  let b := (p-d-1)*(p-d-2)/2
  let c := p*(p-1)-a-b
  let v : Int := (a*choose (2*g-3) s : Nat) - (c*choose (2*g-3) (s-1) : Nat) + (if s>=2 then (b*choose (2*g-3) (s-2) : Nat) else 0)
  v.natAbs

def even (p g k : Nat) : Nat :=
  let j := k/2
  let t := (j-1)/p
  let a := min ((j-1)%p+1) (p-1)
  let b := p-1-a
  let v : Int := (a*choose (g-2) t : Nat) - (if t>=1 then (b*choose (g-2) (t-1) : Nat) else 0)
  v.natAbs

def boundAt (p n k q e : Nat) : Nat :=
  let N := n/e
  let step := e/p
  (List.range (min (p-1) (k/step))).foldl (fun z i =>
    let D := k-step*(i+1)
    let a := if N>=3 then min e (D+1)*choose (N-2) (D/e) else D+1
    z+(q/p)*a) 0

def high (p a k : Nat) : Nat :=
  let n := 2*p^(a+1)
  (List.range a).foldl (fun z i =>
    let q := p^(i+2)
    if i+2>a+1 then z else z+boundAt p n k q q+boundAt p n k q (2*q)) 0

def margin (p a k : Nat) : Bool :=
  let g := p^a
  let j := k/2
  decide (15*odd p g k > 15*(even p g k+high p a k)+16*j*(j+1))

def profiles (p a : Nat) : List Nat :=
  let g := p^a
  if g>=64*p*p then [] else
  let top := if g>=256 then min (p*g-3) (12*p) else p*g-3
  ((List.range (top/2+1)).map (fun i => 2*i)).filter fun k => k>=2*p && (k-1)/p>=2

def finite (p : Nat) : Bool :=
  (List.range 5).all fun i =>
    let a := i+2
    (profiles p a).all fun k => margin p a k || (p==3 && a==2 && k==10)

def carry (p k X c : Nat) : Nat :=
  ((List.range k).foldl (fun z j =>
    let r := j+1
    if r%p==0 then z else
    z + ((List.range (k-r+1)).filter (fun i => (r*c+i)%(2*p)==X)).length) 0)%p

def exceptional : Bool :=
  (List.range 6).all fun X =>
    (List.range 4).any fun i => carry 3 10 X (i+2) != 0

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem tail3 : finite 3 = true := by decide +kernel
theorem exception : exceptional = true := by decide +kernel
#print axioms tail3
#print axioms exception
theorem tail5 : finite 5 = true := by decide +kernel
#print axioms tail5
theorem tail7 : finite 7 = true := by decide +kernel
#print axioms tail7
theorem tail11 : finite 11 = true := by decide +kernel
#print axioms tail11
theorem tail13 : finite 13 = true := by decide +kernel
#print axioms tail13
theorem tail17 : finite 17 = true := by decide +kernel
#print axioms tail17
theorem tail19 : finite 19 = true := by decide +kernel
#print axioms tail19
theorem tail23 : finite 23 = true := by decide +kernel
#print axioms tail23
theorem tail29 : finite 29 = true := by decide +kernel
#print axioms tail29
theorem tail31 : finite 31 = true := by decide +kernel
#print axioms tail31
theorem tail37 : finite 37 = true := by decide +kernel
#print axioms tail37
theorem tail41 : finite 41 = true := by decide +kernel
#print axioms tail41
theorem tail43 : finite 43 = true := by decide +kernel
#print axioms tail43
theorem tail47 : finite 47 = true := by decide +kernel
#print axioms tail47
theorem tail53 : finite 53 = true := by decide +kernel
#print axioms tail53
theorem tail59 : finite 59 = true := by decide +kernel
#print axioms tail59
theorem tail61 : finite 61 = true := by decide +kernel
#print axioms tail61
theorem tail67 : finite 67 = true := by decide +kernel
#print axioms tail67
theorem tail71 : finite 71 = true := by decide +kernel
#print axioms tail71
theorem tail73 : finite 73 = true := by decide +kernel
#print axioms tail73
theorem tail79 : finite 79 = true := by decide +kernel
#print axioms tail79
theorem tail83 : finite 83 = true := by decide +kernel
#print axioms tail83
theorem tail89 : finite 89 = true := by decide +kernel
#print axioms tail89
theorem tail97 : finite 97 = true := by decide +kernel
#print axioms tail97
theorem tail101 : finite 101 = true := by decide +kernel
#print axioms tail101
theorem tail103 : finite 103 = true := by decide +kernel
#print axioms tail103
theorem tail107 : finite 107 = true := by decide +kernel
#print axioms tail107
theorem tail109 : finite 109 = true := by decide +kernel
#print axioms tail109
theorem tail113 : finite 113 = true := by decide +kernel
#print axioms tail113
theorem tail127 : finite 127 = true := by decide +kernel
#print axioms tail127
theorem tail131 : finite 131 = true := by decide +kernel
#print axioms tail131
theorem tail137 : finite 137 = true := by decide +kernel
#print axioms tail137
theorem tail139 : finite 139 = true := by decide +kernel
#print axioms tail139
theorem tail149 : finite 149 = true := by decide +kernel
#print axioms tail149
theorem tail151 : finite 151 = true := by decide +kernel
#print axioms tail151
theorem tail157 : finite 157 = true := by decide +kernel
#print axioms tail157
theorem tail163 : finite 163 = true := by decide +kernel
#print axioms tail163
theorem tail167 : finite 167 = true := by decide +kernel
#print axioms tail167
theorem tail173 : finite 173 = true := by decide +kernel
#print axioms tail173
theorem tail179 : finite 179 = true := by decide +kernel
#print axioms tail179
theorem tail181 : finite 181 = true := by decide +kernel
#print axioms tail181
theorem tail191 : finite 191 = true := by decide +kernel
#print axioms tail191
theorem tail193 : finite 193 = true := by decide +kernel
#print axioms tail193
theorem tail197 : finite 197 = true := by decide +kernel
#print axioms tail197
theorem tail199 : finite 199 = true := by decide +kernel
#print axioms tail199
theorem tail211 : finite 211 = true := by decide +kernel
#print axioms tail211
theorem tail223 : finite 223 = true := by decide +kernel
#print axioms tail223
theorem tail227 : finite 227 = true := by decide +kernel
#print axioms tail227
theorem tail229 : finite 229 = true := by decide +kernel
#print axioms tail229
theorem tail233 : finite 233 = true := by decide +kernel
#print axioms tail233
theorem tail239 : finite 239 = true := by decide +kernel
#print axioms tail239
theorem tail241 : finite 241 = true := by decide +kernel
#print axioms tail241
theorem tail251 : finite 251 = true := by decide +kernel
#print axioms tail251
end IntermediateInside83
