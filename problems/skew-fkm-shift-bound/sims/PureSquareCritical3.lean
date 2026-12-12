import Std

/-! Exact finite rational-interval seeds for the analytic critical-cap proof.
The grid is 10^-160. Bounds for gamma and K are obtained separately from
Machin's formula; this checks the arithmetic conditional on those bounds.
No claim of a kernel-formalized complex saddle or transcendental estimate. -/
namespace PureSquareCritical3
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def S : Int := 10^160
structure I where
  lo : Int
  hi : Int

def point (n : Int) : I := ⟨n*S, n*S⟩
def plus (a b : I) : I := ⟨a.lo+b.lo,a.hi+b.hi⟩
def neg (a : I) : I := ⟨-a.hi,-a.lo⟩
def minus (a b : I) : I := plus a (neg b)
def mul (a b : I) : I :=
  let p := a.lo*b.lo
  let q := a.lo*b.hi
  let r := a.hi*b.lo
  let s := a.hi*b.hi
  ⟨min (min p q) (min r s) / S, -((-max (max p q) (max r s))/S)⟩
def divNat (a : I) (n : Nat) : I := ⟨a.lo / (Int.ofNat n), -((-a.hi)/(Int.ofNat n))⟩
def gamma : I := ⟨430020459109326522458960702514182514574177815299707689794422962874454157259939860509672197460873600496866343128544620308701927224878652895042562877690697737120,
430020459109326522458960702514182514574177815299707689794422962874454157259939860509672197460873600496866343128544620308701927224878652895042562877690697737121⟩
def K : I := ⟨5506156805457160385837429129872209452230030199018842570317847836606963590849181682585207715728376237249181022813229080858312619394825840325033570673886598094928,
5506156805457160385837429129872209452230030199018842570317847836606963590849181682585207715728376237249181022813229080858312619394825840325033570673886598094930⟩

def check : Nat → Nat → I → I → I → I → Bool
  | 0, _, _, _, _, _ => true
  | fuel+1, n, e0, e1, g0, g1 =>
    let e := divNat (minus (neg e1) (mul (mul (point 2) gamma) e0)) n
    let g := divNat (minus (plus (neg g1) (mul K g0)) e) (n-1)
    decide (0 < g.lo) && check fuel (n+1) e1 e g1 g

theorem finiteCritical : check 99 2 (point 1) (point (-1)) (point 1) (point 0) = true := by decide

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

theorem momentSeed : 3^50 * 10^100 * fact 100 > 4 * 27^100 * 25^50 * fact 50 := by decide
theorem growthSeed : 2 * 6^50 > (20+8*50) * 5^51 := by decide

def majorant (j : Nat) : Bool :=
  decide (9^(2*j) * 200^j * fact j ≤ 20 * 13^j * 10^(2*j) * fact (2*j)) &&
  decide (9^(2*j+1) * 200^j * fact j ≤ 20 * 13^j * 10^(2*j+1) * fact (2*j+1))

theorem majorantSeeds : (List.range 10).all majorant = true := by decide
theorem ratioSeed : 81*200 < 100*2*13*21 := by decide

#print axioms finiteCritical
#print axioms momentSeed
#print axioms growthSeed
#print axioms majorantSeeds
#print axioms ratioSeed
end PureSquareCritical3
