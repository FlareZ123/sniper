import Lean

def kDen (b h bp hp : Nat) : Int :=
  ((bp : Int) - b) * h * (hp - 1) - (b : Int) * (bp + 1) * (h - hp)

def endpointRow (b h bp hp : Nat) : Option (Nat × Nat × Nat × Nat × Nat) := Id.run do
  if !(0 < b && 2 <= h && b < bp && b + 2 <= hp && hp < h && bp + 2 <= h && b + h <= 12 && bp + hp <= 12) then
    return none
  let k := kDen b h bp hp
  if k <= 0 then return none
  let den := k.toNat
  let num := 2 * h * hp * (bp - b)
  if num % den != 0 then return none
  let t := num / den
  if t < 5 then return none
  return some (b,h,bp,hp,t)

def endpointCandidates : List (Nat × Nat × Nat × Nat × Nat) :=
  (List.range 11).flatMap fun b =>
  (List.range 12).flatMap fun h =>
  (List.range 10).flatMap fun bp =>
  (List.range 11).filterMap fun hp => endpointRow b h bp hp

theorem endpoint_candidates_exact : endpointCandidates = [
  (1,5,3,3,5),
  (1,6,2,3,12),
  (1,6,3,3,6),
  (1,7,2,3,21),
  (1,7,3,3,7),
  (1,8,2,3,48),
  (1,8,3,3,8),
  (1,9,2,4,6),
  (1,9,3,3,9),
  (1,9,5,3,6),
  (1,10,3,3,10),
  (1,11,3,3,11),
  (2,6,3,4,24),
  (2,6,4,4,6),
  (2,8,3,5,10),
  (2,8,4,4,16),
  (2,8,5,4,8),
  (2,9,4,4,36),
  (2,10,5,5,5),
  (3,7,5,5,7),
  (3,8,5,5,16),
  (3,9,5,6,6),
  (4,8,6,6,8)
] := by decide

def zDen (b hp t : Nat) : Int :=
  (t : Int) * (b + 1) - (hp : Int) * ((t : Int) - 2 - 4*b)

def tNum (b hp t : Nat) : Nat := 2*b*hp*29^2*(t+2)

def rowTData (r : Nat × Nat × Nat × Nat × Nat) : Option (Nat × Nat × Nat × Nat × Nat × Nat) := Id.run do
  let (b,h,bp,hp,t) := r
  let z := zDen b hp t
  if z <= 0 then return none
  let zn := z.toNat
  let n := tNum b hp t
  if n % zn != 0 then return none
  return some (b,h,bp,hp,t,n/zn)

def positiveIntegralRows : List (Nat × Nat × Nat × Nat × Nat × Nat) :=
  endpointCandidates.filterMap rowTData

theorem positive_integral_T_exact : positiveIntegralRows = [
  (1,6,2,3,12,11774),
  (1,6,3,3,6,3364),
  (1,8,3,3,8,5046),
  (1,9,5,3,6,3364),
  (1,10,3,3,10,7569),
  (2,6,3,4,24,21866),
  (2,8,3,5,10,6728),
  (2,8,4,4,16,10092),
  (2,8,5,4,8,4205),
  (2,9,4,4,36,127832),
  (3,8,5,5,16,8410),
  (3,9,5,6,6,3364)
] := by decide

def q (t z : Nat) : Nat := 8*z^2 + t*(4*z-1)

structure ScalarSolution where
  b : Nat
  h : Nat
  bp : Nat
  hp : Nat
  t : Nat
  f : Nat
  c : Nat
  e : Nat
  g : Nat
  deriving DecidableEq, Repr

def scalarSolutionsForRow (r : Nat × Nat × Nat × Nat × Nat × Nat) : List ScalarSolution := Id.run do
  let (b,h,bp,hp,t,T) := r
  let base := (t+2)*14*29
  if T <= base then return []
  let R := T-base
  let A := q t (14-b)
  let C := q t h
  return (List.range (14-b-h)).flatMap fun f =>
    if f == 0 then [] else
    let B := q t (f+h)
    (List.range (R/A+1)).flatMap fun c =>
      if c == 0 then [] else
      (List.range (R/B+1)).filterMap fun e =>
        if e == 0 then none else
        let rem := R-A*c-B*e
        if rem == 0 || rem % C != 0 then none else
        let g := rem/C
        if g == 0 then none else
        some ⟨b,h,bp,hp,t,f,c,e,g⟩

def scalarSolutions : List ScalarSolution :=
  positiveIntegralRows.flatMap scalarSolutionsForRow

theorem scalar_solutions_exact : scalarSolutions = [
  ⟨2,9,4,4,36,1,2,6,49⟩
] := by decide

theorem candidate_moments_no (dp cp ep gp : Nat)
    (hdp : 1 <= dp) (hdp' : dp <= 5)
    (hs : cp + ep + gp = 57)
    (hm : 4*cp + (4+dp)*ep + 10*gp = 273)
    (hn : 16*cp + (4+dp)^2*ep + 100*gp = 1329) : False := by
  have hcases : dp = 1 ∨ dp = 2 ∨ dp = 3 ∨ dp = 4 ∨ dp = 5 := by omega
  rcases hcases with h1 | h2 | h3 | h4 | h5
  · subst dp
    omega
  · subst dp
    omega
  · subst dp
    omega
  · subst dp
    omega
  · subst dp
    omega

#print axioms endpoint_candidates_exact
#print axioms positive_integral_T_exact
#print axioms scalar_solutions_exact
#print axioms candidate_moments_no
