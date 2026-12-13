import Std

namespace FiskShiftFour

def qDesc : List Int := [
  134217728,
  11542724608,
  477882220544,
  12682635771904,
  242383862104064,
  3552694170025984,
  41530717863149568,
  397537566573723648,
  3174478940171403264,
  21436015932126265344,
  123636767061684781056,
  613621398039797170176,
  2634721037564752232448,
  9823305146580834189312,
  31875209591982786871296,
  90102504442815675531264,
  221808267815978101972992,
  474769302819222132350976,
  880933693728449268324352,
  1410359540165765300074496,
  1935111320381460222627328,
  22537603595320103227960,
  2197709806102986098814976,
  1758002091025928734182656,
  1116465755534089036317384,
  530164553019346900198800,
  162890212900635093361500,
  14323229696240288910000,
  -12685261334550970556250,
  -5989617811033333087500,
  -919819451883357421875
]

/-- Integer Horner evaluation of d^30*q(p/d), for descending coefficients. -/
def scaledEval : List Int → Int → Int → Nat → Int
  | [], _, _, _ => 0
  | a :: as, p, d, k => a * p ^ k + d * scaledEval as p d (k - 1)

def allPositive : List Int → Bool := fun xs => xs.all (fun x => decide (0 < x))
def allNegative : List Int → Bool := fun xs => xs.all (fun x => decide (x < 0))

theorem q_has_one_descending_sign_change_data :
    allPositive (qDesc.take 28) = true ∧
    allNegative (qDesc.drop 28) = true := by
  decide

theorem q_lower_endpoint_negative :
    scaledEval qDesc 290288502102627 1000000000000000 30 < 0 := by
  decide

theorem q_upper_endpoint_positive :
    scaledEval qDesc 290288502102629 1000000000000000 30 > 0 := by
  decide

end FiskShiftFour
