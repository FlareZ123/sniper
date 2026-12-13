import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace LadderShell5Finite11

def vertices : List Nat := List.range 10

def bit (x : Nat) : Nat := 1 <<< x

def members (s : Nat) : List Nat := vertices.filter (fun x => s.testBit x)

def neighborMask (twist : Bool) (x : Nat) : Nat :=
  let i := x / 2
  let r := x % 2
  let f := if twist && i == 4 then 1-r else r
  let b := if twist && i == 0 then 1-r else r
  bit (2*i+1-r) ||| bit (2*((i+1)%5)+f) ||| bit (2*((i+4)%5)+b)

def step (twist : Bool) (s reach : Nat) : Nat :=
  (vertices.foldl (fun a x => if reach.testBit x then a ||| neighborMask twist x else a) reach) &&& s

def connected (twist : Bool) (s : Nat) : Bool :=
  match members s with
  | [] => true
  | x :: _ => (List.range 4).foldl (fun a _ => step twist s a) (bit x) == s

def allCuts (twist : Bool) : List Nat :=
  (List.range 1024).filter (fun s => (members s).length == 5 && !connected twist s)

def goodMask (seen b : Nat) : Nat :=
  vertices.foldl (fun a x => if !b.testBit x && (members b).any (fun y => seen.testBit ((b ^^^ bit y) ||| bit x)) then a ||| bit x else a) 0

def checkAux (seen : Nat) (prev : List Nat) : List Nat → Bool
  | [] => true
  | b::bs => !seen.testBit b && prev.all (fun a => (a &&& goodMask seen b) != 0) && checkAux (seen ||| bit b) (b::prev) bs

def check (twist : Bool) (cert : List Nat) : Bool :=
  let cuts := allCuts twist
  cert.length == cuts.length && cert.all cuts.contains && checkAux 0 [] cert

def cert0 : List Nat := [
  230, 678, 167, 182, 436, 482, 454, 614, 806, 310, 458, 421, 422, 805, 302, 677, 229, 902, 662, 398, 790,
  397, 227, 358, 370, 412, 307, 598, 242, 214, 484, 932, 433, 916, 866, 626, 812, 158, 295, 428, 143, 203,
  406, 868, 151, 466, 110, 357, 206, 179, 109, 460, 653, 661, 611, 620, 618, 563, 211, 566, 820, 908, 403,
  913, 716, 817, 659, 796, 286, 818, 405, 964, 668, 844, 241, 314, 283, 824, 710, 334, 872, 809, 613, 409,
  625, 793, 199, 346, 342, 118, 391, 155, 572, 364, 355, 440, 787, 856, 551, 632, 115, 968, 362, 920, 628,
  590, 218, 434, 316, 602, 617, 472, 313, 709, 838, 361, 794, 728, 713, 107, 457, 425, 595, 740, 665, 841,
  666, 395, 803, 79, 410, 589, 539, 865, 205, 185, 157, 569, 233, 583, 419, 557, 217, 91, 541, 103, 565, 426,
  345, 914, 604, 597, 721, 587, 681, 121, 601, 737, 905, 689
]

def cert1 : List Nat := [
  806, 902, 551, 805, 868, 812, 454, 964, 484, 422, 428, 790, 932, 425, 358, 419, 453, 355, 436, 391, 406,
  460, 405, 310, 838, 397, 398, 403, 316, 295, 440, 364, 613, 433, 803, 566, 614, 481, 820, 740, 421, 716,
  434, 710, 410, 361, 583, 412, 103, 307, 118, 920, 916, 167, 628, 242, 182, 905, 214, 179, 229, 472, 409,
  457, 301, 908, 818, 211, 563, 158, 572, 866, 787, 110, 844, 913, 227, 590, 796, 357, 620, 465, 626, 115,
  230, 558, 809, 369, 589, 313, 309, 155, 817, 668, 395, 283, 570, 690, 659, 611, 199, 914, 107, 824, 666,
  872, 604, 654, 794, 241, 968, 218, 233, 602, 109, 285, 738, 678, 865, 714, 333, 625, 542, 856, 618, 345,
  151, 601, 722, 539, 206, 728, 665, 205, 121, 79, 217, 91, 598, 595, 569, 587, 617, 841, 143, 203, 185, 793,
  157, 632, 713, 662
]

theorem circular_five : check false cert0 = true := by decide

theorem mobius_five : check true cert1 = true := by decide

#print axioms circular_five
#print axioms mobius_five
end LadderShell5Finite11
