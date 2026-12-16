import Std

namespace ShiftedPower100
abbrev Poly := List Int

def trim (p : Poly) : Poly := (p.reverse.dropWhile (· == 0)).reverse

def add (p q : Poly) : Poly :=
  (List.range (max p.length q.length)).map (fun i => p.getD i 0 + q.getD i 0)

def coeffStep (a b : Int) (p : Poly) : Poly :=
  add (p.mapIdx fun i x => (b * (Int.ofNat i) - a) * x)
      (0 :: (p.mapIdx fun i x => -b * (Int.ofNat (i+1)) * x))

def shifted (a b : Int) : Nat → Poly
  | 0 => [1]
  | n+1 => coeffStep a b (shifted a b n)

def deriv (p : Poly) : Poly := p.tail.mapIdx (fun i x => Int.ofNat (i+1) * x)

def prim (p : Poly) : Poly :=
  let g := p.foldl (fun g x => Nat.gcd g x.natAbs) 0
  if g == 0 then [] else p.map (fun x => x / Int.ofNat g)

-- Fixed-fuel positive pseudo-division. Each step multiplies by abs(lc b).
def prem (b : Poly) : Nat → Poly → Poly
  | 0, p => p
  | fuel+1, p =>
    if p.isEmpty || p.length < b.length then p else
      let a := p.getLastD 0
      let c := b.getLastD 0
      let sh := p.length - b.length
      let s := p.map (fun x => Int.ofNat c.natAbs * x)
      let t := List.replicate sh 0 ++ b.map (fun x => -(c.sign * a) * x)
      prem b fuel (prim (trim (add s t)))

def sturmRest : Nat → Poly → Poly → List Poly
  | 0, _, _ => []
  | fuel+1, p, q =>
    let r := (prem q (p.length+1) p).map (fun x => -x)
    if r.isEmpty then [] else r :: sturmRest fuel q r

def sturm (p : Poly) : List Poly := p :: deriv p :: sturmRest p.length p (deriv p)

def sig0 (p : Poly) : Int := (p.headD 0).sign

def sig1 (p : Poly) : Int := (p.foldl (· + ·) 0).sign

def alternating (n : Nat) : List Int := (List.range n).map (fun i => if i % 2 == 0 then 1 else -1)

def certificate (n : Nat) (a b : Int) : Prop :=
  let s := sturm (shifted a b n)
  let t := sturm (shifted a b (n+2))
  s.map List.length = (List.range (n+1)).reverse.map (·+1) ∧
  t.map List.length = (List.range (n+3)).reverse.map (·+1) ∧
  s.map sig0 = alternating n ++ [-1] ∧
  s.map sig1 = List.replicate n 1 ++ [-1] ∧
  t.map sig0 = alternating (n+3) ∧
  t.map sig1 = List.replicate (n+3) 1

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c2 : certificate 2 11 50 := by unfold certificate; decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c4 : certificate 4 49 200 := by unfold certificate; decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c6 : certificate 6 259 1000 := by unfold certificate; decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c8 : certificate 8 133 500 := by unfold certificate; decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c10 : certificate 10 27 100 := by unfold certificate; decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c12 : certificate 12 137 500 := by unfold certificate; decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c14 : certificate 14 553 2000 := by unfold certificate; decide

#print axioms c2
#print axioms c4
#print axioms c6
#print axioms c8
#print axioms c10
#print axioms c12
#print axioms c14
end ShiftedPower100
