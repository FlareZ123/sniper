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
def L4_0 : Rel 16 := maskRel [16252, 32504, 65008, 64481, 63427, 61319, 57103, 48671, 31807, 63614, 61693, 57851, 50167, 34799, 4063, 8126]
def L4_1 : Rel 16 := maskRel [60252, 54969, 44403, 23271, 46542, 27549, 55098, 44661, 23787, 47574, 29613, 59226, 52917, 40299, 15063, 30126]
def L4_2 : Rel 16 := maskRel [1022, 2044, 4088, 8176, 16352, 32704, 65408, 65281, 65027, 64519, 63503, 61471, 57407, 49279, 33023, 511]
def L4_3 : Rel 16 := maskRel [43860, 43860, 44370, 44370, 46410, 46410, 54570, 54570, 21675, 21675, 21165, 21165, 19125, 19125, 10965, 10965]
theorem capL4_end : ∀ c : Fin 16, (endpoint L4_0 c).length ≤ 4 := by decide
theorem capL4_1 : ∀ a c : Fin 16, (interior L4_0 L4_1 a c).length ≤ 4 := by decide
theorem capL4_2 : ∀ a c : Fin 16, (interior L4_1 L4_2 a c).length ≤ 4 := by decide
theorem capL4_3 : ∀ a c : Fin 16, (interior L4_2 L4_3 a c).length ≤ 4 := by decide
def R4_0 : Rel 16 := maskRel [8186, 12277, 32744, 49108, 65442, 65361, 65163, 64839, 64047, 62751, 59583, 54399, 41727, 20991, 35837, 18430]
def R4_1 : Rel 16 := maskRel [47578, 30437, 59241, 56214, 40359, 28251, 30365, 47470, 55926, 58809, 27099, 38631, 42862, 23453, 40377, 28278]
def R4_2 : Rel 16 := maskRel [21854, 43693, 21882, 43701, 21994, 43733, 22442, 43861, 24234, 44373, 31402, 46421, 60074, 54613, 43691, 21847]
def R4_3 : Rel 16 := maskRel [39322, 26213, 39322, 26213, 39334, 26201, 39334, 26201, 39526, 26009, 39526, 26009, 42598, 22937, 42598, 22937]
theorem capR4_end : ∀ c : Fin 16, (endpoint R4_0 c).length ≤ 4 := by decide
theorem capR4_1 : ∀ a c : Fin 16, (interior R4_0 R4_1 a c).length ≤ 4 := by decide
theorem capR4_2 : ∀ a c : Fin 16, (interior R4_1 R4_2 a c).length ≤ 4 := by decide
theorem capR4_3 : ∀ a c : Fin 16, (interior R4_2 R4_3 a c).length ≤ 4 := by decide
theorem capC4 : ∀ a b : Fin 16, (central L4_3 R4_3 a b).length ≤ 4 := by decide
theorem path9_s4 (x0 : Fin 16) (x1 : Fin 16) (x2 : Fin 16) (x3 : Fin 16) (x4 : Fin 16) (x5 : Fin 16) (x6 : Fin 16) (x7 : Fin 16) (x8 : Fin 16)
    (h0 : x0 ≠ x1) (h1 : x1 ≠ x2) (h2 : x2 ≠ x3) (h3 : x3 ≠ x4) (h4 : x4 ≠ x5) (h5 : x5 ≠ x6) (h6 : x6 ≠ x7) (h7 : x7 ≠ x8) :
    x0 ∈ endpoint L4_0 x1 ∨
    x1 ∈ interior L4_0 L4_1 x0 x2 ∨
    x2 ∈ interior L4_1 L4_2 x1 x3 ∨
    x3 ∈ interior L4_2 L4_3 x2 x4 ∨
    x8 ∈ endpoint R4_0 x7 ∨
    x7 ∈ interior R4_0 R4_1 x8 x6 ∨
    x6 ∈ interior R4_1 R4_2 x7 x5 ∨
    x5 ∈ interior R4_2 R4_3 x6 x4 ∨
    x4 ∈ central L4_3 R4_3 x3 x5 := by
  by_cases mL0 : x0 ∈ endpoint L4_0 x1
  · exact Or.inl mL0
  right
  have tL0 := first_step L4_0 x0 x1 h0 mL0
  by_cases mL1 : x1 ∈ interior L4_0 L4_1 x0 x2
  · exact Or.inl mL1
  right
  have tL1 := next_step L4_0 L4_1 x0 x1 x2 h1 tL0 mL1
  by_cases mL2 : x2 ∈ interior L4_1 L4_2 x1 x3
  · exact Or.inl mL2
  right
  have tL2 := next_step L4_1 L4_2 x1 x2 x3 h2 tL1 mL2
  by_cases mL3 : x3 ∈ interior L4_2 L4_3 x2 x4
  · exact Or.inl mL3
  right
  have tL3 := next_step L4_2 L4_3 x2 x3 x4 h3 tL2 mL3
  by_cases mR0 : x8 ∈ endpoint R4_0 x7
  · exact Or.inl mR0
  right
  have tR0 := first_step R4_0 x8 x7 h7.symm mR0
  by_cases mR1 : x7 ∈ interior R4_0 R4_1 x8 x6
  · exact Or.inl mR1
  right
  have tR1 := next_step R4_0 R4_1 x8 x7 x6 h6.symm tR0 mR1
  by_cases mR2 : x6 ∈ interior R4_1 R4_2 x7 x5
  · exact Or.inl mR2
  right
  have tR2 := next_step R4_1 R4_2 x7 x6 x5 h5.symm tR1 mR2
  by_cases mR3 : x5 ∈ interior R4_2 R4_3 x6 x4
  · exact Or.inl mR3
  right
  have tR3 := next_step R4_2 R4_3 x6 x5 x4 h4.symm tR2 mR3
  exact center_hit L4_3 R4_3 x3 x5 x4 tL3 tR3
#print axioms path9_s4
#print axioms capC4
end PathSharp110
