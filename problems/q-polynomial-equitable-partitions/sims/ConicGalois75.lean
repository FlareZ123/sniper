import Std

namespace ConicGalois75
open Lean.Grind Std

-- Algebraic cutoff: the variance lower bounds exceed n^2/4 above these limits.
theorem oddOrderBound (d : Int) (hd : d >= 0)
    (h : 2*d*(d*d-1) <= 3*(2*d+1)*(2*d+1)) : d <= 7 := by
  by_cases h8 : 8 <= d
  · have h1 : 0 <= d*d*(d-8) := Int.mul_nonneg (Int.mul_nonneg hd hd) (by omega)
    have h2 : 0 <= d*(d-8) := Int.mul_nonneg hd (by omega)
    grind
  · omega

theorem evenOrderBound (d : Int) (hd : d >= 0)
    (h : (d-1)*d*(d-2) <= 6*d*d) : d <= 8 := by
  by_cases h9 : 9 <= d
  · have h1 : 0 <= d*d*(d-9) := Int.mul_nonneg (Int.mul_nonneg hd hd) (by omega)
    grind
  · omega

end ConicGalois75

namespace ConicGalois75

structure Candidate where
  n : Nat
  k : Nat
  vals : List Int
  terminal : Option Int
  deriving DecidableEq, Repr

-- Choose exactly m entries with an exact remaining square-sum budget.
def chooseBudget : Nat → Int → List Int → List (List Int)
  | 0, b, _ => if b == 0 then [[]] else []
  | _+1, _, [] => []
  | m+1, b, a::as =>
    if b < 0 || m >= as.length + 1 then [] else
      (if a*a <= b then (chooseBudget m (b-a*a) as).map (fun xs => a::xs) else []) ++
        chooseBudget (m+1) b as

def moment (c : Candidate) (h : Nat) : Int :=
  (c.k : Int)^h + 2*(c.vals.map (fun v => v^h)).sum -
    (match c.terminal with | none => 0 | some v => v^h)

def check (c : Candidate) : Bool :=
  c.n*c.k % 2 == 0 && moment c 1 == 0 && moment c 2 == (c.n*c.k : Nat) && moment c 3 % 6 == 0

def insertSorted (v : Int) : List Int → List Int
  | [] => [v]
  | x::xs => if v <= x then v::x::xs else x::insertSorted v xs

def atOrder (n : Nat) : List Candidate :=
  ((List.range ((n-1)/2+1)).filter (· >= 2)).flatMap fun k =>
    let es := (List.range (2*k)).map fun (i : Nat) => (Int.ofNat i) - (Int.ofNat k)
    let b : Int := (n : Int)*k-(k : Int)^2
    (if n % 2 == 1 then [none] else es.map some).flatMap fun term =>
      let b' := b-(match term with | none => 0 | some v => v*v)
      if b' % 2 != 0 then [] else
        let vs := chooseBudget (n/2-(if term.isSome then 1 else 0)) (b'/2)
          (es.filter fun v => some v != term)
        vs.filterMap fun xs =>
          let ys := match term with | none => xs | some v => insertSorted v xs
          let c : Candidate := ⟨n,k,ys,term⟩
          if check c then some c else none

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem trace5 : atOrder 5 = [] := by decide
theorem trace6 : atOrder 6 = [⟨6,2,[-2,-1,1],some (-2)⟩] := by decide +kernel
theorem trace7 : atOrder 7 = [⟨7,2,[-2,0,1],none⟩] := by decide
theorem trace8 : atOrder 8 = [] := by decide +kernel
theorem trace9 : atOrder 9 = [] := by decide
theorem trace10 : atOrder 10 = [] := by decide +kernel
theorem trace11 : atOrder 11 = [] := by decide
theorem trace12 : atOrder 12 = [] := by decide
theorem trace13 : atOrder 13 = [] := by decide
theorem trace14 : atOrder 14 = [] := by decide
theorem trace15 : atOrder 15 = [] := by decide
theorem trace16 : atOrder 16 = [] := by decide

theorem finiteTraceCertificate :
  atOrder 5 ++ atOrder 6 ++ atOrder 7 ++ atOrder 8 ++ atOrder 9 ++ atOrder 10 ++ atOrder 11 ++ atOrder 12 ++ atOrder 13 ++ atOrder 14 ++ atOrder 15 ++ atOrder 16 =
  [⟨6,2,[-2,-1,1],some (-2)⟩, ⟨7,2,[-2,0,1],none⟩] := by
  rw [trace5, trace6, trace7, trace8, trace9, trace10, trace11, trace12, trace13, trace14, trace15, trace16]
  rfl

#print axioms oddOrderBound
#print axioms evenOrderBound
#print axioms finiteTraceCertificate

end ConicGalois75
