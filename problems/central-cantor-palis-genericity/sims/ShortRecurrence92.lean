/- Exact short-return certificate. Lean 4.36.0-rc2, no mathlib. -/
import Lean
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ShortRecurrence92
abbrev Aff := Int × Int
abbrev Iv := Aff × Aff
abbrev Cell := Nat × Nat × Nat × Nat
-- All affine coefficients scaled by D; slopes s = k/10000.
def D : Int := 2000 * 23^72
-- D*g^(-k), g=23/20, k<=72.
def sc (k : Nat) : Int := 2000 * 20^k * 23^(72-k)
def rsc (i : Nat) : Int := sc (9*i)
def vsc (j : Nat) : Int := sc (7*j)
def trim (i : Nat) : Int := 20^(9*i) * 23^(72-9*i)
def plus (a b : Aff) : Aff := (a.1+b.1, a.2+b.2)
def value (a : Aff) (s : Nat) : Int := 10000*a.1 + (s:Int)*a.2
-- Gap > 10^(-10) at both ends of a cell.
def gap (a b : Aff) (l h : Nat) : Bool :=
  decide (10000000000*(value b l-value a l)>10000*D) &&
  decide (10000000000*(value b h-value a h)>10000*D)

def leaf (i j : Nat) : Iv := ((trim i, -vsc (j+1)), (rsc (i+1)-trim i, 0))
def shifts (i j : Nat) : List Aff :=
  (List.range (i+1)).map (fun k => (rsc k-rsc (k+1),0)) ++
  (List.range (j+1)).map (fun k => (0,vsc (k+1)-vsc k))
def shiftIv (a : Aff) (z : Iv) : Iv := (plus z.1 a,plus z.2 a)

-- Midpoint key evaluates 2*D*(10000*a + s_mid*b)/D.
def midKey (a : Aff) (l h : Nat) : Int := 20000*a.1 + ((l+h:Nat):Int)*a.2
-- Midpoint endpoint choices need only be consistent; either choice is sound.
def mergeStepExact (l h : Nat) (out : List Iv) (z : Iv) : List Iv :=
  match out with
  | [] => [z]
  | c::cs =>
    if gap z.1 c.2 l h && gap c.1 z.2 l h then
      let a := if midKey c.1 l h <= midKey z.1 l h then c.1 else z.1
      let b := if midKey c.2 l h >= midKey z.2 l h then c.2 else z.2
      (a,b)::cs
    else z::out

def insertBy {α : Type} (le : α → α → Bool) (x : α) : List α → List α
  | [] => [x]
  | y::ys => if le x y then x::y::ys else y::insertBy le x ys

def sortBy {α : Type} (le : α → α → Bool) : List α → List α
  | [] => []
  | x::xs => insertBy le x (sortBy le xs)

def addShift (l h : Nat) (zs : List Iv) (a : Aff) : List Iv :=
  let all := sortBy (fun x y => decide (midKey x.1 l h <= midKey y.1 l h)) (zs ++ zs.map (shiftIv a))
  (all.foldl (mergeStepExact l h) []).reverse

def cover (i j l h : Nat) : List Iv :=
  let ordered := sortBy (fun a b => decide ((midKey a l h).natAbs <= (midKey b l h).natAbs)) (shifts i j)
  ordered.foldl (addShift l h) [leaf i j]

def target (d e : Nat) : Iv :=
  let a := (d:Int)*(D-rsc 1)
  let b := (e:Int)*(D-vsc 1)
  ((a+trim 0, -b-vsc 1), (a+rsc 1-trim 0, -b))
def targets : List Iv := [target 0 0,target 0 1,target 1 0,target 1 1]
def contains (l h : Nat) (x y : Iv) : Bool := gap x.1 y.1 l h && gap y.2 x.2 l h
def check (c : Cell) : Bool :=
  let (i,j,l,h) := c
  gap (leaf i j).1 (leaf i j).2 l h &&
  let zs := cover i j l h
  targets.all (fun t => zs.any (fun z => contains l h z t))

def cells : List Cell := [(4,5,10500,10600),(3,4,12200,12300)] ++
  ((List.range 16).map (fun k => (7,9,10600+100*k,10700+100*k))).filter (fun c => c.2.2.1 != 11500) ++
  (List.range 9).map (fun k => (7,9,11510+10*k,11520+10*k)) ++
  (List.range 10).map (fun k => (7,9,11500+k,11501+k))

-- Exact interval-cover check, with no floating arithmetic.
#eval cells.map check
#eval cells.length

theorem all_cells : cells.all check = true := by decide
#print axioms all_cells

-- Nominal and extreme band thickness: a/(1-a)+b/(1-b)<1
-- equivalent to (1-2a)(1-2b)>ab. Delta=10^-12.
def Q : Nat := 23^9 * 23^7 * 10^12
def ra : Nat := 20^9 * 23^7 * 10^12 + 23^9 * 23^7
def va : Nat := 20^7 * 23^9 * 10^12 + 23^9 * 23^7
theorem upper_thickness : (Q-2*ra)*(Q-2*va)>ra*va := by decide
theorem bands : 4*(ra-2*23^16)>Q ∧ 3*(va-2*23^16)>Q ∧ 2*ra<Q ∧ 2*va<Q ∧ ra<va-2*23^16 := by decide
#print axioms upper_thickness
#print axioms bands
-- Closed scale cells cover the whole strip, with a 1/100 inner margin.
def checkScale (c : Cell) : Bool :=
  let (i,j,l,h) := c
  let (p,q) : Nat × Nat := if i==4 && j==5 then (23,20) else if i==3 && j==4 then (20,23) else (1,1)
  decide (10600*q <= l*p ∧ h*p <= 12200*q)

def sortedCells : List Cell := sortBy (fun a b => decide (a.2.2.1 <= b.2.2.1)) cells
def adjacent : List Cell → Bool
  | a::b::cs => (a.2.2.2 == b.2.2.1) && adjacent (b::cs)
  | _ => true

theorem scale_margin : cells.all checkScale = true := by decide
theorem partition : sortedCells.length = 36 ∧ (sortedCells.head!).2.2.1 = 10500 ∧
    (sortedCells.getLast!).2.2.2 = 12300 ∧ adjacent sortedCells = true := by decide
-- Alignment: (1/3)*g^10>211/200 and 4/g^10<211/200.
theorem alignment : 200*23^10 > 3*211*20^10 ∧ 800*20^10 < 211*23^10 ∧
    211*23 < 122*40 := by decide
-- Endpoint and scale errors remain below certified margins.
theorem tolerance : 42*10^10 < (10^12 : Nat) ∧ 1440*200 < (10^12 : Nat) := by decide
#print axioms scale_margin
#print axioms partition
#print axioms alignment
#print axioms tolerance
end ShortRecurrence92
