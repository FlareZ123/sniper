import Std

/- Arithmetic exclusion for nontrivial normalized-Laplacian PST trees of
   maximum degree at most six. The spectral/graph bridge is analytic;
   these computations use integer operations only. -/
namespace BoundedDegreePSTCritic
abbrev Root := Nat × Nat
abbrev Spectrum := List Root

def sq (n : Nat) := n*n
def gap (r : Root) := sq r.2 - sq r.1
def roots : List Root := [(1,15),(1,5),(1,3),(7,15),(3,5),(11,15),(13,15)]
def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | x::xs => let t := subsets xs; t ++ t.map (x::·)
def tuples (xs : List Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => xs.flatMap fun x => (tuples xs n).map (x::·)
def geom (h : Nat) := ((List.range h).map fun j => 5^j).sum


def vprod (S : Spectrum) := (S.map fun r => sq r.2).prod
def uprod (S : Spectrum) := (S.map fun r => sq r.1).prod
def gprod (S : Spectrum) := (S.map gap).prod

def massCap (s d : Nat) := 2+(d-2)*geom (2*s)
def firstLevelCap (s : Nat) (ts : List Nat) :=
  2+(ts.map fun t => 1+(t-1)*geom (2*s-1)).sum

structure Case where
  S : Spectrum
  d : Nat
  C : Nat
  ts : List Nat
  deriving Repr

def leading (c : Case) := c.C * vprod c.S / c.d
def constantAbs (c : Case) := c.C * uprod c.S / 2
def mass (c : Case) := c.C * gprod c.S

def anumer (c : Case) : Int :=
  let T := leading c
  let V := vprod c.S
  Int.ofNat (2*T + (c.ts.map fun t => T/t).sum) -
    Int.ofNat (c.C * (V + (c.S.map fun r => sq r.1 * (V / sq r.2)).sum))

-- Keep all choices (ordered tuples, no symmetry reduction). The initial mass
-- cap is only a way to make the enumeration finite; the tighter root cap
-- uses the actual first-level branching factors.
def rawCases (s : Nat) : List Case :=
  ((subsets roots).filter fun S => S.length == s).flatMap fun S =>
  [3,4,5,6].flatMap fun d =>
  ((List.range (massCap s d / (2*gprod S))).map fun i => 2*(i+1)).flatMap fun C =>
  if C*vprod S % d != 0 then [] else
  let T := C*vprod S/d
  let ts := [2,3,4,5,6].filter fun t => T % t == 0
  (tuples ts (d-2)).filterMap fun q =>
    let c : Case := ⟨S,d,C,q⟩
    if mass c ≤ firstLevelCap s q then some c else none

def traceCases (s : Nat) := (rawCases s).filter fun c => anumer c % (c.d : Int) == 0

-- Homogeneous evaluation of D(u^2/v^2), multiplied by v^(2s).
def evalHom (coeff : List Int) (s : Nat) (r : Root) : Int :=
  ((coeff.zipIdx).map fun (a,i) => a * (sq r.1 : Int)^i * (sq r.2 : Int)^(s-i)).sum

def alternating (coeff : List Int) (S : Spectrum) : Bool :=
  let s := S.length
  (S.zipIdx).all fun (r,i) =>
    let val := evalHom coeff s r
    if (s-i)%2 == 0 then val > 0 else val < 0

def possible (c : Case) : Bool :=
  let T : Int := leading c
  let B : Int := constantAbs c
  let a := anumer c / (c.d : Int)
  match c.S.length with
  | 1 => a == -B && T-B == 1 && alternating [-B,T] c.S
  | 2 => T+a+B == 1 && alternating [B,a,T] c.S
  | 3 => alternating [-B,1+B-T-a,a,T] c.S
  | _ => true

-- Seven possible proper reduced odd fractions with denominator dividing 15.
def rootUniverse : List Root :=
  ([3,5,15].flatMap fun v => ((List.range v).filter fun u =>
    u % 2 == 1 && Nat.gcd u v == 1).map fun u => (u,v))
theorem root_universe_exact :
  rootUniverse.length = 7 ∧
  rootUniverse.all (fun r => roots.contains r) = true ∧
  roots.all (fun r => rootUniverse.contains r) = true := by decide

-- Each theorem is kernel checked with `decide`, not native_decide.
theorem exclude_one : (traceCases 1).any possible = false := by decide
theorem exclude_two : (traceCases 2).any possible = false := by decide
theorem exclude_three : (traceCases 3).any possible = false := by decide
theorem exclude_four : rawCases 4 = [] := by decide
theorem exclude_five : rawCases 5 = [] := by decide
theorem exclude_six : rawCases 6 = [] := by decide
theorem exclude_seven : rawCases 7 = [] := by decide

#eval (List.range 7).map fun j => ((rawCases (j+1)).length,(traceCases (j+1)).length)
#print axioms root_universe_exact
#print axioms exclude_one
#print axioms exclude_two
#print axioms exclude_three
#print axioms exclude_four
#print axioms exclude_five
#print axioms exclude_six
#print axioms exclude_seven
end BoundedDegreePSTCritic
