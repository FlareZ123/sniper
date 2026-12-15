import CountTerminal132
namespace DavenportCountSample132
open DavenportCountTerminal132
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def D : List Nat := [2, 10, 21, 50, 53, 250]
def bad : List Nat := [0, 7, 18, 24, 27, 34, 40, 46, 61, 63, 75, 78, 81, 84, 90, 92, 97, 99, 111, 113, 378, 384, 390, 397, 400, 406, 417, 424, 436, 438, 450, 452, 457, 459, 465, 468, 471, 474, 486, 488, 506, 516, 533, 543, 551, 554, 570, 572, 581, 583, 591, 593, 602, 604, 620, 623]
def witnesses : List (List Nat) := [[0, 0, 1, 3, 0, 0], [0, 1, 0, 0, 1, 0]]
theorem check : checkCover D 424 bad witnesses=true := by decide
theorem terminal (l : List Nat) (hl : l.length=13) (hd : ∀ a∈l,a∈D) (ht : sumCode l=424) (hs : Safe bad l) : False :=
  checkCover_sound D l bad 424 witnesses check (by decide) (by decide) hl hd ht hs
#print axioms check
#print axioms terminal
end DavenportCountSample132
