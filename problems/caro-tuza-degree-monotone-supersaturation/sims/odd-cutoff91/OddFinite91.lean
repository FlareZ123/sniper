/- Nonnegative, fraction-free version of the exact scalar predicate. -/
namespace OddFinite91
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.unusedVariables false

def state (k j m p q d : Nat) : Bool := Id.run do
  let M := (5*k+3)/6
  if j > M then return false
  let a := M-j
  let b := M+j+1
  let g := 2*j+1
  let n := 2*M+1
  let t := k+m+j*(j+1)
  let U := k*(M+1)
  let h := p+q
  if d < 2 || d < p || d < q then return false
  let lo := p*d-p*(p-1)/2
  if lo+q*d > t+q*(q-1)/2 then return true
  let hi := t+q*(q-1)/2-q*d
  if lo > t then return true
  let atlo := a*t+g*lo
  if atlo > U+m*t then return true
  let mut G := 0
  if h = 0 then
    let pos := min (U+2*(d-1)*m) (U+m*t)
    if pos < a*t then return true
    G := pos-a*t
  else
    if b < 2*(d-1) then return false
    let gap := b-2*(d-1)
    let scale := 2520
    if scale % h != 0 then return false
    let phi := if 2*m <= h*gap then scale*m*m/h
      else scale*gap*m-(scale/4)*h*gap*gap
    let hh := (scale*min t (a+b-2)+min (2*scale*m/h) (scale*gap))-scale*b
    let ta := if 2*q <= 2*p+g then lo else hi
    if ta > t || 2*ta < p*d || 2*(t-ta) < q*d then return false
    let lc := q*(2*ta-p*d)+p*(2*(t-ta)-q*d)
    let pos := scale*(U+b*m+lc)+p*q*hh
    let neg := scale*(a*t+g*ta)+phi
    if pos < neg then return true
    G := min ((pos-neg)/scale) (U+m*t-atlo)
  if a <= m then return false
  let E := G/(a-m)
  let q1 := min m ((m*t+U-atlo)/(t-2))
  let reward := max (h*(d-2)) (if m = 0 then 0 else (atlo-U+m-1)/m-4)
  let plus := 2*n+reward
  let minus := 3*t+E+2*m+2*q1
  if plus < minus then return false
  let W := (plus-minus+1)/2
  let u := min ((W+1)/2) (k/10)
  if u < 2 then return false
  let Q := G/u
  let mut centerPossible := false
  if j > 0 then
    let pmax := min b (2*(t-lo)/g)
    if pmax >= b then return false
    if pmax >= 2 && min (2*(b-2)) (pmax*(b-pmax)) <= t-lo+Q then return false
    if b <= Q then return false
    let centerMin := b-1-Q
    centerPossible := true
    if centerMin >= d && (q = 0 || centerMin+(h-1)*d > t+h*(h-1)/2) then
      centerPossible := false
    if centerPossible && 2*centerMin <= t+m+g then return false
  else
    if b <= m+2+Q then return false
    if b <= 2*m+2*Q then return false
  if a <= 2*m+Q then return false
  let den := a-m-Q
  let c := max 3 (2*t/den+1)
  if c > 20 || a <= m+2*t/c+Q then return false
  let s := Nat.sqrt (2*t)
  let Lh := if s*(s+1) < 2*t then s+1 else s
  if Lh*(Lh+1) < 2*t then return false
  let L := m*m+(Lh+g+c-1)*m+Q*(m+g+2*c-4-u)
  if centerPossible && a*m+j*(j+3)*a <= (j+1)*k+L+m+Q+2*j*m then return false
  if j >= 2 then return decide (a*m+(j+1)*j*a > (j+1)*k+L)
  if j = 1 then
    if m > 0 then return decide (a*m+2*a > 2*k+L)
    let Gb := 2*(k+1-M)
    return decide (Gb < a && a >= 2*(Gb/3)+u)
  if m >= 2 then return decide (M*m > k+L)
  if a+1 < m+u then return false
  let lowerA := (a+1-m-u+1)/2
  if lowerA > t then return false
  let B := t-lowerA
  if m = 1 then return decide (b > B+L && 2*a > k+L)
  return decide (B < a && 2*M > k && u >= 2)

structure Profile where
  p : Nat
  q : Nat
  num : Nat
  den : Nat
  deriving Repr, DecidableEq

def profiles : List Profile := [
  ⟨0,0,10,357⟩, ⟨1,0,1219,10000⟩, ⟨0,1,1219,10000⟩,
  ⟨1,1,1737,10000⟩, ⟨2,0,1709,10000⟩, ⟨0,2,1709,10000⟩,
  ⟨2,1,477,2000⟩, ⟨1,2,477,2000⟩, ⟨3,0,449,2500⟩, ⟨0,3,449,2500⟩]

def checkJ (k j : Nat) : Bool :=
  profiles.all fun z =>
  (List.range (z.num*k/z.den+1)).all fun m =>
  state k j m z.p z.q ((1723*k+4999)/5000)

def checkK (k : Nat) : Bool := (List.range 3).all (checkJ k)


-- Every ordered actual-high-count pair, not just unordered representatives.
def orderedCounts : List (Nat × Nat) :=
  [(0,0),(0,1),(0,2),(0,3),(1,0),(1,1),(1,2),(2,0),(2,1),(3,0)]

def dynamicGroup (k j m : Nat) : Bool :=
  let t := k+m+j*(j+1)
  let d0 := max ((7*k+19)/20) ((t+6)/4+1)
  (List.range 4).any fun off =>
    let d := d0+off
    decide (4*d > t+6) &&
      orderedCounts.all (fun z => state k j m z.1 z.2 d)

def checkDynamicJ (k j : Nat) : Bool :=
  (List.range (406*k/1000+1)).all (dynamicGroup k j)

def StaticConclusion (k : Nat) : Prop :=
  ∀ j, j < 3 → checkJ k j = true

def DynamicConclusion (k : Nat) : Prop :=
  ∀ j, j < 4 → checkDynamicJ k j = true

def Covers (lo hi : Nat) (P : Nat → Prop) : Prop :=
  ∀ k, lo ≤ k → k < hi → P k

theorem coverEmpty (lo : Nat) (P : Nat → Prop) : Covers lo lo P := by
  intro k hlo hhi
  omega

theorem coverStep {lo hi : Nat} {P : Nat → Prop}
    (h0 : P lo) (ht : Covers (lo+1) hi P) : Covers lo hi P := by
  intro k hlo hhi
  by_cases hk : k = lo
  · simpa [hk] using h0
  · exact ht k (by omega) hhi

theorem coverAppend {lo mid hi : Nat} {P : Nat → Prop}
    (hl : Covers lo mid P) (hr : Covers mid hi P) : Covers lo hi P := by
  intro k hlo hhi
  by_cases hk : k < mid
  · exact hl k hlo hk
  · exact hr k (by omega) hhi

theorem staticRow {k : Nat}
    (h0 : checkJ k 0 = true) (h1 : checkJ k 1 = true)
    (h2 : checkJ k 2 = true) : StaticConclusion k := by
  intro j hj
  have h : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  rcases h with h | h | h
  · simpa [h] using h0
  · simpa [h] using h1
  · simpa [h] using h2

theorem dynamicRow {k : Nat}
    (h0 : checkDynamicJ k 0 = true) (h1 : checkDynamicJ k 1 = true)
    (h2 : checkDynamicJ k 2 = true) (h3 : checkDynamicJ k 3 = true) :
    DynamicConclusion k := by
  intro j hj
  have h : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
  rcases h with h | h | h | h
  · simpa [h] using h0
  · simpa [h] using h1
  · simpa [h] using h2
  · simpa [h] using h3

theorem twoUntouchedClosure (b uLow UB : Nat) (hub : 2 ≤ UB)
    (hopen : uLow*UB ≤ b) (hdensity : 5*b ≤ 2+6*uLow) : b ≤ 1 := by
  have hmul := Nat.mul_le_mul_left uLow hub
  omega

theorem leafSupportScalar (t s leaves excess z selected D : Nat)
    (degree_identity : 2*t+leaves = 2*s+excess)
    (leaf_edge_charge : leaves ≤ t+z)
    (high_degree_charge : selected*(D-2) ≤ excess) :
    2*s+selected*(D-2) ≤ 3*t+z := by omega

theorem k250 : checkK 250 = true := by decide +kernel
#print axioms k250
#print axioms twoUntouchedClosure
#print axioms leafSupportScalar
end OddFinite91
