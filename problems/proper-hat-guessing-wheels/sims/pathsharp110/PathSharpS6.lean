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
def L6_0 : Rel 24 := maskRel [12302062, 7826909, 15653818, 14530421, 12283627, 7790039, 15580078, 14382941, 11988667, 7200119, 14400238, 12023261, 7269307, 14538614, 12300013, 7822811, 15645622, 14514029, 12250843, 7724471, 15448942, 14120669, 11464123, 6151031]
def L6_1 : Rel 24 := maskRel [4190990, 8381980, 16763960, 16750705, 16724195, 16671175, 16565135, 16353055, 15928895, 15080575, 13383935, 9990655, 3204095, 6408190, 12816380, 8855545, 933875, 1867750, 3735500, 7471000, 14942000, 13106785, 9436355, 2095495]
def L6_2 : Rel 24 := maskRel [15381932, 13986649, 11196083, 5614951, 11229902, 5682589, 11365178, 5953141, 11906282, 7035349, 14070698, 11364181, 5951147, 11902294, 7027373, 14054746, 11332277, 5887339, 11774678, 6772141, 13544282, 10311349, 3845483, 7690966]
def L6_3 : Rel 24 := maskRel [16382, 32764, 65528, 131056, 262112, 524224, 1048448, 2096896, 4193792, 8387584, 16775168, 16773121, 16769027, 16760839, 16744463, 16711711, 16646207, 16515199, 16253183, 15729151, 14681087, 12584959, 8392703, 8191]
def L6_4 : Rel 24 := maskRel [11187540, 11187540, 11195730, 11195730, 11228490, 11228490, 11359530, 11359530, 11883690, 11883690, 13980330, 13980330, 5589675, 5589675, 5581485, 5581485, 5548725, 5548725, 5417685, 5417685, 4893525, 4893525, 2796885, 2796885]
theorem capL6_end : ∀ c : Fin 24, (endpoint L6_0 c).length ≤ 6 := by decide
theorem capL6_1 : ∀ a c : Fin 24, (interior L6_0 L6_1 a c).length ≤ 6 := by decide
theorem capL6_2 : ∀ a c : Fin 24, (interior L6_1 L6_2 a c).length ≤ 6 := by decide
theorem capL6_3 : ∀ a c : Fin 24, (interior L6_2 L6_3 a c).length ≤ 6 := by decide
theorem capL6_4 : ∀ a c : Fin 24, (interior L6_3 L6_4 a c).length ≤ 6 := by decide
def R6_0 : Rel 24 := maskRel [10411742, 7204333, 8092537, 12040118, 15592934, 14606041, 12040091, 8092519, 14605933, 15592862, 8092087, 12039803, 15591134, 14604781, 12032891, 8087479, 14577133, 15572702, 7976887, 11959163, 15130334, 14282221, 10189691, 6797239]
def R6_1 : Rel 24 := maskRel [1026814, 1005053, 4107256, 4020212, 16429024, 16080848, 15384451, 13991747, 11206159, 5635343, 11270205, 5764158, 11526389, 6279418, 12551125, 8340458, 16650069, 16584618, 16268631, 16006827, 14742879, 13695663, 8639871, 4451007]
def R6_2 : Rel 24 := maskRel [12176602, 7785701, 15151977, 14365590, 10276263, 7130715, 7550621, 11745646, 13425270, 13428153, 3369435, 3380967, 13477740, 13523868, 3579315, 3763827, 14317260, 15055308, 6937395, 9889587, 10972366, 6003917, 10335033, 7238454]
def R6_3 : Rel 24 := maskRel [5592414, 11184813, 5592442, 11184821, 5592554, 11184853, 5593002, 11184981, 5594794, 11185493, 5601962, 11187541, 5630634, 11195733, 5745322, 11228501, 6204074, 11359573, 8039082, 11883861, 15379114, 13981013, 11184811, 5592407]
def R6_4 : Rel 24 := maskRel [10066330, 6710885, 10066330, 6710885, 10066342, 6710873, 10066342, 6710873, 10066534, 6710681, 10066534, 6710681, 10069606, 6707609, 10069606, 6707609, 10118758, 6658457, 10118758, 6658457, 10905190, 5872025, 10905190, 5872025]
theorem capR6_end : ∀ c : Fin 24, (endpoint R6_0 c).length ≤ 6 := by decide
theorem capR6_1 : ∀ a c : Fin 24, (interior R6_0 R6_1 a c).length ≤ 6 := by decide
theorem capR6_2 : ∀ a c : Fin 24, (interior R6_1 R6_2 a c).length ≤ 6 := by decide
theorem capR6_3 : ∀ a c : Fin 24, (interior R6_2 R6_3 a c).length ≤ 6 := by decide
theorem capR6_4 : ∀ a c : Fin 24, (interior R6_3 R6_4 a c).length ≤ 6 := by decide
theorem capC6 : ∀ a b : Fin 24, (central L6_4 R6_4 a b).length ≤ 6 := by decide
theorem path11_s6 (x0 : Fin 24) (x1 : Fin 24) (x2 : Fin 24) (x3 : Fin 24) (x4 : Fin 24) (x5 : Fin 24) (x6 : Fin 24) (x7 : Fin 24) (x8 : Fin 24) (x9 : Fin 24) (x10 : Fin 24)
    (h0 : x0 ≠ x1) (h1 : x1 ≠ x2) (h2 : x2 ≠ x3) (h3 : x3 ≠ x4) (h4 : x4 ≠ x5) (h5 : x5 ≠ x6) (h6 : x6 ≠ x7) (h7 : x7 ≠ x8) (h8 : x8 ≠ x9) (h9 : x9 ≠ x10) :
    x0 ∈ endpoint L6_0 x1 ∨
    x1 ∈ interior L6_0 L6_1 x0 x2 ∨
    x2 ∈ interior L6_1 L6_2 x1 x3 ∨
    x3 ∈ interior L6_2 L6_3 x2 x4 ∨
    x4 ∈ interior L6_3 L6_4 x3 x5 ∨
    x10 ∈ endpoint R6_0 x9 ∨
    x9 ∈ interior R6_0 R6_1 x10 x8 ∨
    x8 ∈ interior R6_1 R6_2 x9 x7 ∨
    x7 ∈ interior R6_2 R6_3 x8 x6 ∨
    x6 ∈ interior R6_3 R6_4 x7 x5 ∨
    x5 ∈ central L6_4 R6_4 x4 x6 := by
  by_cases mL0 : x0 ∈ endpoint L6_0 x1
  · exact Or.inl mL0
  right
  have tL0 := first_step L6_0 x0 x1 h0 mL0
  by_cases mL1 : x1 ∈ interior L6_0 L6_1 x0 x2
  · exact Or.inl mL1
  right
  have tL1 := next_step L6_0 L6_1 x0 x1 x2 h1 tL0 mL1
  by_cases mL2 : x2 ∈ interior L6_1 L6_2 x1 x3
  · exact Or.inl mL2
  right
  have tL2 := next_step L6_1 L6_2 x1 x2 x3 h2 tL1 mL2
  by_cases mL3 : x3 ∈ interior L6_2 L6_3 x2 x4
  · exact Or.inl mL3
  right
  have tL3 := next_step L6_2 L6_3 x2 x3 x4 h3 tL2 mL3
  by_cases mL4 : x4 ∈ interior L6_3 L6_4 x3 x5
  · exact Or.inl mL4
  right
  have tL4 := next_step L6_3 L6_4 x3 x4 x5 h4 tL3 mL4
  by_cases mR0 : x10 ∈ endpoint R6_0 x9
  · exact Or.inl mR0
  right
  have tR0 := first_step R6_0 x10 x9 h9.symm mR0
  by_cases mR1 : x9 ∈ interior R6_0 R6_1 x10 x8
  · exact Or.inl mR1
  right
  have tR1 := next_step R6_0 R6_1 x10 x9 x8 h8.symm tR0 mR1
  by_cases mR2 : x8 ∈ interior R6_1 R6_2 x9 x7
  · exact Or.inl mR2
  right
  have tR2 := next_step R6_1 R6_2 x9 x8 x7 h7.symm tR1 mR2
  by_cases mR3 : x7 ∈ interior R6_2 R6_3 x8 x6
  · exact Or.inl mR3
  right
  have tR3 := next_step R6_2 R6_3 x8 x7 x6 h6.symm tR2 mR3
  by_cases mR4 : x6 ∈ interior R6_3 R6_4 x7 x5
  · exact Or.inl mR4
  right
  have tR4 := next_step R6_3 R6_4 x7 x6 x5 h5.symm tR3 mR4
  exact center_hit L6_4 R6_4 x4 x6 x5 tL4 tR4
#print axioms path11_s6
#print axioms capC6
end PathSharp110
