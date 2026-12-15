import Std

/- Exact integer support split of the Agent29 rank-eight obstruction.
   The two displayed products factor through dimensions 6 and 7.
   The mathematical transfer to real rank uses only ordinary linear algebra. -/
namespace RankEightAsymmetric29

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def rowMasks : Array Nat := #[3267612, 1109028, 3474828, 3466604, 3195772, 1244161, 1180545, 1154207, 3601737, 36955, 3330905, 1353199, 1082367, 4193280, 3922448, 4129664, 1944742, 1673910, 2986074, 827490, 4121440, 4031486, 2079875, 1809043, 4166619, 2008035]
def redRows : Array Nat := #[1, 8, 9, 10, 16, 17, 18, 24]
def redBasis : Array Nat := #[1, 8, 9, 10, 16, 18]
def redCoeff : Array (Array Int) := #[#[0, 0, 0, 0, 0, 0],
  #[1, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0],
  #[0, 1, 0, 0, 0, 0],
  #[0, 0, 1, 0, 0, 0],
  #[0, 0, 0, 1, 0, 0],
  #[0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 1, 0],
  #[0, -1, 0, 1, 1, 0],
  #[0, 0, 0, 0, 0, 1],
  #[0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0],
  #[-1, 0, 0, 1, 1, 0],
  #[0, 0, 0, 0, 0, 0]]
def blueBasis : Array Nat := #[0, 2, 3, 4, 5, 7, 13]
def blueCoeff : Array (Array Int) := #[#[1, 0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0, 0],
  #[0, 1, 0, 0, 0, 0, 0],
  #[0, 0, 1, 0, 0, 0, 0],
  #[0, 0, 0, 1, 0, 0, 0],
  #[0, 0, 0, 0, 1, 0, 0],
  #[-1, 1, -1, 1, 1, 0, 0],
  #[0, 0, 0, 0, 0, 1, 0],
  #[0, 0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0, 0],
  #[-1, 0, 1, 0, 0, 1, 0],
  #[-1, 0, 0, 1, 0, 1, 0],
  #[0, 0, 0, 0, 0, 0, 1],
  #[0, 0, -1, 1, 0, 0, 1],
  #[-1, 1, -1, 1, 0, 0, 1],
  #[0, 0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0, 0],
  #[-1, -1, 1, 0, -1, 1, 1],
  #[-1, 0, 0, 1, 0, 0, 1],
  #[-1, 0, 0, 1, -1, 1, 1],
  #[-1, 0, 0, 0, 0, 1, 1],
  #[-1, 0, -1, 1, 0, 1, 1],
  #[0, 0, 0, 0, 0, 0, 0],
  #[-2, 0, 0, 1, 0, 1, 1]]

def entry (i j : Nat) : Int := if (rowMasks[i]!).testBit j then 1 else 0

def red (i j : Nat) : Int := if redRows.contains i then entry i j else 0
def blue (i j : Nat) : Int := if redRows.contains i then 0 else entry i j

def prod (coeff : Array (Array Int)) (basis : Array Nat) (i j : Nat) : Int :=
  ((List.range basis.size).map (fun k => coeff[i]![k]! * entry basis[k]! j)).sum

theorem literalSplit : ∀ i : Fin 26, ∀ j : Fin 22,
    red i.val j.val + blue i.val j.val = entry i.val j.val ∧
    (red i.val j.val = 0 ∨ red i.val j.val = entry i.val j.val) ∧
    (blue i.val j.val = 0 ∨ blue i.val j.val = entry i.val j.val) := by decide +kernel

theorem redFactor : redBasis.size = 6 ∧ ∀ i : Fin 26, ∀ j : Fin 22,
    red i.val j.val = prod redCoeff redBasis i.val j.val := by decide +kernel

theorem blueFactor : blueBasis.size = 7 ∧ ∀ i : Fin 26, ∀ j : Fin 22,
    blue i.val j.val = prod blueCoeff blueBasis i.val j.val := by decide +kernel

#print axioms literalSplit
#print axioms redFactor
#print axioms blueFactor
end RankEightAsymmetric29
