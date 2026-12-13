import Lean

/-! Independent exact finite coefficient certificate for the negative-q
Rogers--Ramanujan root. See the accompanying manuscript for the Lagrange
inversion and the coefficient bound justifying balanced base decoding.
No native_decide, external axioms, or sorry are used. -/
namespace Negative139

def tri (j : Nat) : Nat := j * (j-1) / 2

def dpoly (j x : Nat) : Nat :=
  ((List.range (j/2)).foldl (fun s i => s + x^(2*i)*(x+1)^(j-2-2*i)) 0) +
    if j%2 = 1 then x^(j-1) else 0

def degD (j : Nat) : Nat := if j%2 = 0 then j-2 else j-1

def fact (n : Nat) : Nat := (List.range n).foldl (fun a i => a*(i+1)) 1

def js (n : Nat) : List Nat := (List.range (n+1)).filter (fun j => 2 ≤ j && tri j ≤ n)

-- Input parts in decreasing order, enumerate all weighted multiplicities.
def parts : List Nat → Nat → List (List (Nat × Nat))
  | [], n => if n = 0 then [[]] else []
  | [j], n => if n % tri j = 0 then [[(j,n/tri j)]] else []
  | j::rest, n => (List.range (n / tri j + 1)).flatMap fun k =>
      (parts rest (n-k*tri j)).map (fun v => (j,k)::v)

def mass (m : List (Nat × Nat)) : Nat := m.foldl (fun a (_,k) => a+k) 0

def len (m : List (Nat × Nat)) : Nat := m.foldl (fun a (j,k) => a+(j-1)*k) 0

def sign (m : List (Nat × Nat)) : Int :=
  if m.foldl (fun a (j,k) => a+j*k) 0 % 2 = 0 then 1 else -1

def denPow (j : Nat) (m : List (Nat × Nat)) : Nat :=
  m.foldl (fun a (i,k) => if i ≥ j then a+k else a) 0

def pstep (a : Nat) (cs : List Nat) : List Nat :=
  List.zipWith (·+·) ((cs.map (a*·))++[0]) (0::cs)

def rising (l m : Nat) : List Nat :=
  (List.range (m-1)).foldl (fun cs i => pstep (l-2+i) cs) [1]

def precomp (n base : Nat) (jj : List Nat) : Array (Array Nat) :=
  ((List.range ((jj.headD 0)+1)).map fun j =>
    if j<2 then #[] else ((List.range (n/tri j+1)).map (fun k => dpoly j base ^ k)).toArray).toArray

def signedPacked (n : Nat) (cache : Array (Array Nat)) (jj : List Nat) (m : List (Nat × Nat)) : List Int := Id.run do
  let mult := fact n / m.foldl (fun a (_,k) => a * fact k) 1
  let z := jj.foldl (fun a j => a * cache[j]![n/tri j-denPow j m]!) mult
  return (rising (len m) (mass m)).map (fun c => sign m * Int.ofNat (c*z))

def addPoly (n : Nat) (a b : List Int) : List Int :=
  (List.range n).map (fun i => (a[i]?.getD 0)+(b[i]?.getD 0))

def degree (n : Nat) (jj : List Nat) : Nat := jj.foldl (fun a j => a+degD j*(n/tri j)) 0

def baseBound (n : Nat) (jj : List Nat) : Nat :=
  4*(jj.foldl (fun a j => a*(dpoly j 1)^(n/tri j)) (2^n*fact n*(2*n)^(n-1)))+1

-- Decode centered base digits; reject negative coefficients and nonzero tail.
def goodDigits (base : Int) : Nat → Int → Bool
  | 0, v => v == 0
  | d+1, v => let a := v % base
              let a := if 2*a ≥ base then a-base else a
              0 ≤ a && goodDigits base d ((v-a)/base)

def certificate (n : Nat) : Bool :=
  let jj := (js n).reverse
  let base := baseBound n jj
  let d := degree n jj
  let cache := precomp n base jj
  let acc := (parts jj n).foldl (fun a m => addPoly n a (signedPacked n cache jj m)) []
  acc.all (goodDigits (Int.ofNat base) (d+1))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem lowDegrees : (List.range 9).all (fun n => certificate (n+4)) = true := by decide +kernel

#print axioms lowDegrees
-- Executable independent cross-check (not a kernel theorem for degrees 13--44).
#eval (List.range 41).all (fun n => certificate (n+4))

end Negative139
