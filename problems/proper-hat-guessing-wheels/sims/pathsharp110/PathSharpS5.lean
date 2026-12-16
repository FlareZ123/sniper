import Std

/-! Literal strategy certificates: at most s guesses for 4s colors, and
    every proper path coloring has a correct guess. No native_decide. -/
namespace PathSharp110
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Rel (q : Nat) := Fin q → Fin q → Bool

def maskRel {q : Nat} (ms : List Nat) : Rel q := fun c a => (ms[c.val]?.getD 0).testBit a.val

def endpoint {q : Nat} (X : Rel q) (c : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun a => decide (a ≠ c) && !(X c a))

def interior {q : Nat} (X Y : Rel q) (a c : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun b => decide (b ≠ c) && X b a && !(Y c b))

def central {q : Nat} (X Y : Rel q) (a b : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun c => X c a && Y c b)

theorem first_step {q : Nat} (X : Rel q) (a c : Fin q)
    (hne : a ≠ c) (hm : a ∉ endpoint X c) : X c a = true := by
  cases h : X c a with
  | false => exact False.elim (hm (by simp [endpoint, hne, h]))
  | true => rfl

theorem next_step {q : Nat} (X Y : Rel q) (a b c : Fin q)
    (hne : b ≠ c) (hx : X b a = true) (hm : b ∉ interior X Y a c) : Y c b = true := by
  cases h : Y c b with
  | false => exact False.elim (hm (by simp [interior, hne, hx, h]))
  | true => rfl

theorem center_hit {q : Nat} (X Y : Rel q) (a b c : Fin q)
    (hx : X c a = true) (hy : Y c b = true) : c ∈ central X Y a b := by
  simp [central, hx, hy]
def L5_0 : Rel 20 := maskRel [899950, 751325, 454075, 908150, 767725, 486875, 973750, 898925, 749275, 449975, 899950, 751325, 454075, 908150, 767725, 486875, 973750, 898925, 749275, 449975]
def L5_1 : Rel 20 := maskRel [842958, 637341, 226107, 452214, 904428, 760281, 471987, 943974, 839373, 630171, 211767, 423534, 847068, 645561, 242547, 485094, 970188, 891801, 735027, 421479]
def L5_2 : Rel 20 := maskRel [4094, 8188, 16376, 32752, 65504, 131008, 262016, 524032, 1048064, 1047553, 1046531, 1044487, 1040399, 1032223, 1015871, 983167, 917759, 786943, 525311, 2047]
def L5_3 : Rel 20 := maskRel [699732, 699732, 701778, 701778, 709962, 709962, 742698, 742698, 873642, 873642, 348843, 348843, 346797, 346797, 338613, 338613, 305877, 305877, 174933, 174933]
theorem capL5_end : ∀ c : Fin 20, (endpoint L5_0 c).length ≤ 5 := by decide
theorem capL5_1 : ∀ a c : Fin 20, (interior L5_0 L5_1 a c).length ≤ 5 := by decide
theorem capL5_2 : ∀ a c : Fin 20, (interior L5_1 L5_2 a c).length ≤ 5 := by decide
theorem capL5_3 : ∀ a c : Fin 20, (interior L5_2 L5_3 a c).length ≤ 5 := by decide
def R5_0 : Rel 20 := maskRel [998652, 998652, 848883, 848883, 249807, 249807, 999228, 999228, 851187, 851187, 259023, 259023, 1036092, 1036092, 998643, 998643, 848847, 848847, 249663, 249663]
def R5_1 : Rel 20 := maskRel [678526, 370109, 616953, 431862, 370661, 678874, 434070, 618345, 687706, 376229, 653673, 456342, 517541, 776794, 1021590, 1010025, 940635, 894375, 616815, 431775]
def R5_2 : Rel 20 := maskRel [349534, 699053, 349562, 699061, 349674, 699093, 350122, 699221, 351914, 699733, 359082, 701781, 387754, 709973, 502442, 742741, 961194, 873813, 699051, 349527]
def R5_3 : Rel 20 := maskRel [629146, 419429, 629146, 419429, 629158, 419417, 629158, 419417, 629350, 419225, 629350, 419225, 632422, 416153, 632422, 416153, 681574, 367001, 681574, 367001]
theorem capR5_end : ∀ c : Fin 20, (endpoint R5_0 c).length ≤ 5 := by decide
theorem capR5_1 : ∀ a c : Fin 20, (interior R5_0 R5_1 a c).length ≤ 5 := by decide
theorem capR5_2 : ∀ a c : Fin 20, (interior R5_1 R5_2 a c).length ≤ 5 := by decide
theorem capR5_3 : ∀ a c : Fin 20, (interior R5_2 R5_3 a c).length ≤ 5 := by decide
theorem capC5 : ∀ a b : Fin 20, (central L5_3 R5_3 a b).length ≤ 5 := by decide
theorem path9_s5 (x0 : Fin 20) (x1 : Fin 20) (x2 : Fin 20) (x3 : Fin 20) (x4 : Fin 20) (x5 : Fin 20) (x6 : Fin 20) (x7 : Fin 20) (x8 : Fin 20)
    (h0 : x0 ≠ x1) (h1 : x1 ≠ x2) (h2 : x2 ≠ x3) (h3 : x3 ≠ x4) (h4 : x4 ≠ x5) (h5 : x5 ≠ x6) (h6 : x6 ≠ x7) (h7 : x7 ≠ x8) :
    x0 ∈ endpoint L5_0 x1 ∨
    x1 ∈ interior L5_0 L5_1 x0 x2 ∨
    x2 ∈ interior L5_1 L5_2 x1 x3 ∨
    x3 ∈ interior L5_2 L5_3 x2 x4 ∨
    x8 ∈ endpoint R5_0 x7 ∨
    x7 ∈ interior R5_0 R5_1 x8 x6 ∨
    x6 ∈ interior R5_1 R5_2 x7 x5 ∨
    x5 ∈ interior R5_2 R5_3 x6 x4 ∨
    x4 ∈ central L5_3 R5_3 x3 x5 := by
  by_cases mL0 : x0 ∈ endpoint L5_0 x1
  · exact Or.inl mL0
  right
  have tL0 := first_step L5_0 x0 x1 h0 mL0
  by_cases mL1 : x1 ∈ interior L5_0 L5_1 x0 x2
  · exact Or.inl mL1
  right
  have tL1 := next_step L5_0 L5_1 x0 x1 x2 h1 tL0 mL1
  by_cases mL2 : x2 ∈ interior L5_1 L5_2 x1 x3
  · exact Or.inl mL2
  right
  have tL2 := next_step L5_1 L5_2 x1 x2 x3 h2 tL1 mL2
  by_cases mL3 : x3 ∈ interior L5_2 L5_3 x2 x4
  · exact Or.inl mL3
  right
  have tL3 := next_step L5_2 L5_3 x2 x3 x4 h3 tL2 mL3
  by_cases mR0 : x8 ∈ endpoint R5_0 x7
  · exact Or.inl mR0
  right
  have tR0 := first_step R5_0 x8 x7 h7.symm mR0
  by_cases mR1 : x7 ∈ interior R5_0 R5_1 x8 x6
  · exact Or.inl mR1
  right
  have tR1 := next_step R5_0 R5_1 x8 x7 x6 h6.symm tR0 mR1
  by_cases mR2 : x6 ∈ interior R5_1 R5_2 x7 x5
  · exact Or.inl mR2
  right
  have tR2 := next_step R5_1 R5_2 x7 x6 x5 h5.symm tR1 mR2
  by_cases mR3 : x5 ∈ interior R5_2 R5_3 x6 x4
  · exact Or.inl mR3
  right
  have tR3 := next_step R5_2 R5_3 x6 x5 x4 h4.symm tR2 mR3
  exact center_hit L5_3 R5_3 x3 x5 x4 tL3 tR3
#print axioms path9_s5
#print axioms capC5
end PathSharp110
