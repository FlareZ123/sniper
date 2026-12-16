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
def L7_0 : Rel 28 := maskRel [200791766, 133148077, 266296154, 264156853, 259878251, 251321047, 234206639, 199977823, 131520191, 263040382, 257645309, 246855163, 225274871, 182114287, 95793119, 191586238, 114737021, 229474042, 190512629, 112589803, 225179606, 181923757, 95412059, 190824118, 113212781, 226425562, 184415669, 100395883]
def L7_1 : Rel 28 := maskRel [150979806, 33524157, 67048314, 134096628, 268193256, 267951057, 267466659, 266497863, 264560271, 260685087, 252934719, 237433983, 206432511, 144429567, 20423679, 40847358, 81694716, 163389432, 58343409, 116686818, 233373636, 198311817, 128188179, 256376358, 244317261, 220199067, 171962679, 75489903]
def L7_2 : Rel 28 := maskRel [64869746, 129739492, 259478984, 250522513, 232609571, 196783687, 125131919, 250263838, 232092221, 195748987, 123062519, 246125038, 223814621, 179193787, 89952119, 179904238, 91373021, 182746042, 97056629, 194113258, 119791061, 239582122, 210728789, 153022123, 37608791, 75217582, 150435164, 32434873]
def L7_3 : Rel 28 := maskRel [241620588, 214805721, 161175987, 53916519, 107833038, 215666076, 162896697, 57357939, 114715878, 229431756, 190428057, 112420659, 224841318, 181247181, 94058907, 188117814, 107800173, 215600346, 162765237, 57095019, 114190038, 228380076, 188324697, 108213939, 216427878, 164420301, 60405147, 120810294]
def L7_4 : Rel 28 := maskRel [65534, 131068, 262136, 524272, 1048544, 2097088, 4194176, 8388352, 16776704, 33553408, 67106816, 134213632, 268427264, 268419073, 268402691, 268369927, 268304399, 268173343, 267911231, 267387007, 266338559, 264241663, 260047871, 251660287, 234885119, 201334783, 134234111, 32767]
def L7_5 : Rel 28 := maskRel [178967892, 178967892, 179000658, 179000658, 179131722, 179131722, 179655978, 179655978, 181753002, 181753002, 190141098, 190141098, 223693482, 223693482, 89467563, 89467563, 89434797, 89434797, 89303733, 89303733, 88779477, 88779477, 86682453, 86682453, 78294357, 78294357, 44741973, 44741973]
theorem capL7_end : ∀ c : Fin 28, (endpoint L7_0 c).length ≤ 7 := by decide
theorem capL7_1 : ∀ a c : Fin 28, (interior L7_0 L7_1 a c).length ≤ 7 := by decide
theorem capL7_2 : ∀ a c : Fin 28, (interior L7_1 L7_2 a c).length ≤ 7 := by decide
theorem capL7_3 : ∀ a c : Fin 28, (interior L7_2 L7_3 a c).length ≤ 7 := by decide
theorem capL7_4 : ∀ a c : Fin 28, (interior L7_3 L7_4 a c).length ≤ 7 := by decide
theorem capL7_5 : ∀ a c : Fin 28, (interior L7_4 L7_5 a c).length ≤ 7 := by decide
def R7_0 : Rel 28 := maskRel [163509182, 108917629, 117165817, 167235062, 200227814, 132069337, 264040345, 259841894, 250855015, 234061211, 198113695, 130938479, 255583869, 255318462, 217029111, 215967483, 62810079, 58563567, 251240316, 234254268, 199654899, 131710707, 261748685, 258407374, 241688375, 228323131, 161447135, 107986159]
def R7_1 : Rel 28 := maskRel [135986174, 69597181, 7073785, 9953270, 28295140, 39813080, 113180560, 159252320, 184286786, 100138369, 200276233, 132118022, 264234021, 260036634, 251629719, 234840171, 201212511, 134054319, 267979133, 267781822, 266610167, 265820923, 261134303, 257977327, 239230847, 226602943, 151617023, 101105407]
def R7_2 : Rel 28 := maskRel [29048622, 41369373, 116194488, 165477492, 196342498, 125039057, 248499081, 231720774, 188689959, 121576731, 217888925, 217871470, 66249335, 66179515, 264997340, 264718060, 254682995, 253565875, 213425615, 208957135, 48396095, 30522175, 193584380, 122088700, 237466609, 219919346, 144560071, 74371019]
def R7_3 : Rel 28 := maskRel [194418394, 124348901, 240802665, 228960150, 157904295, 110534235, 94746269, 173701486, 110549622, 157935033, 173763034, 94869221, 158181225, 111041430, 95853989, 175730266, 114980502, 166050153, 191486554, 127329701, 229075305, 240883350, 110994855, 158227035, 175543966, 96037229, 165304953, 115713462]
def R7_4 : Rel 28 := maskRel [89478494, 178956973, 89478522, 178956981, 89478634, 178957013, 89479082, 178957141, 89480874, 178957653, 89488042, 178959701, 89516714, 178967893, 89631402, 179000661, 90090154, 179131733, 91925162, 179656021, 99265194, 181753173, 128625322, 190141781, 246065834, 223696213, 178956971, 89478487]
def R7_5 : Rel 28 := maskRel [161061274, 107374181, 161061274, 107374181, 161061286, 107374169, 161061286, 107374169, 161061478, 107373977, 161061478, 107373977, 161064550, 107370905, 161064550, 107370905, 161113702, 107321753, 161113702, 107321753, 161900134, 106535321, 161900134, 106535321, 174483046, 93952409, 174483046, 93952409]
theorem capR7_end : ∀ c : Fin 28, (endpoint R7_0 c).length ≤ 7 := by decide
theorem capR7_1 : ∀ a c : Fin 28, (interior R7_0 R7_1 a c).length ≤ 7 := by decide
theorem capR7_2 : ∀ a c : Fin 28, (interior R7_1 R7_2 a c).length ≤ 7 := by decide
theorem capR7_3 : ∀ a c : Fin 28, (interior R7_2 R7_3 a c).length ≤ 7 := by decide
theorem capR7_4 : ∀ a c : Fin 28, (interior R7_3 R7_4 a c).length ≤ 7 := by decide
theorem capR7_5 : ∀ a c : Fin 28, (interior R7_4 R7_5 a c).length ≤ 7 := by decide
theorem capC7 : ∀ a b : Fin 28, (central L7_5 R7_5 a b).length ≤ 7 := by decide
theorem path13_s7 (x0 : Fin 28) (x1 : Fin 28) (x2 : Fin 28) (x3 : Fin 28) (x4 : Fin 28) (x5 : Fin 28) (x6 : Fin 28) (x7 : Fin 28) (x8 : Fin 28) (x9 : Fin 28) (x10 : Fin 28) (x11 : Fin 28) (x12 : Fin 28)
    (h0 : x0 ≠ x1) (h1 : x1 ≠ x2) (h2 : x2 ≠ x3) (h3 : x3 ≠ x4) (h4 : x4 ≠ x5) (h5 : x5 ≠ x6) (h6 : x6 ≠ x7) (h7 : x7 ≠ x8) (h8 : x8 ≠ x9) (h9 : x9 ≠ x10) (h10 : x10 ≠ x11) (h11 : x11 ≠ x12) :
    x0 ∈ endpoint L7_0 x1 ∨
    x1 ∈ interior L7_0 L7_1 x0 x2 ∨
    x2 ∈ interior L7_1 L7_2 x1 x3 ∨
    x3 ∈ interior L7_2 L7_3 x2 x4 ∨
    x4 ∈ interior L7_3 L7_4 x3 x5 ∨
    x5 ∈ interior L7_4 L7_5 x4 x6 ∨
    x12 ∈ endpoint R7_0 x11 ∨
    x11 ∈ interior R7_0 R7_1 x12 x10 ∨
    x10 ∈ interior R7_1 R7_2 x11 x9 ∨
    x9 ∈ interior R7_2 R7_3 x10 x8 ∨
    x8 ∈ interior R7_3 R7_4 x9 x7 ∨
    x7 ∈ interior R7_4 R7_5 x8 x6 ∨
    x6 ∈ central L7_5 R7_5 x5 x7 := by
  by_cases mL0 : x0 ∈ endpoint L7_0 x1
  · exact Or.inl mL0
  right
  have tL0 := first_step L7_0 x0 x1 h0 mL0
  by_cases mL1 : x1 ∈ interior L7_0 L7_1 x0 x2
  · exact Or.inl mL1
  right
  have tL1 := next_step L7_0 L7_1 x0 x1 x2 h1 tL0 mL1
  by_cases mL2 : x2 ∈ interior L7_1 L7_2 x1 x3
  · exact Or.inl mL2
  right
  have tL2 := next_step L7_1 L7_2 x1 x2 x3 h2 tL1 mL2
  by_cases mL3 : x3 ∈ interior L7_2 L7_3 x2 x4
  · exact Or.inl mL3
  right
  have tL3 := next_step L7_2 L7_3 x2 x3 x4 h3 tL2 mL3
  by_cases mL4 : x4 ∈ interior L7_3 L7_4 x3 x5
  · exact Or.inl mL4
  right
  have tL4 := next_step L7_3 L7_4 x3 x4 x5 h4 tL3 mL4
  by_cases mL5 : x5 ∈ interior L7_4 L7_5 x4 x6
  · exact Or.inl mL5
  right
  have tL5 := next_step L7_4 L7_5 x4 x5 x6 h5 tL4 mL5
  by_cases mR0 : x12 ∈ endpoint R7_0 x11
  · exact Or.inl mR0
  right
  have tR0 := first_step R7_0 x12 x11 h11.symm mR0
  by_cases mR1 : x11 ∈ interior R7_0 R7_1 x12 x10
  · exact Or.inl mR1
  right
  have tR1 := next_step R7_0 R7_1 x12 x11 x10 h10.symm tR0 mR1
  by_cases mR2 : x10 ∈ interior R7_1 R7_2 x11 x9
  · exact Or.inl mR2
  right
  have tR2 := next_step R7_1 R7_2 x11 x10 x9 h9.symm tR1 mR2
  by_cases mR3 : x9 ∈ interior R7_2 R7_3 x10 x8
  · exact Or.inl mR3
  right
  have tR3 := next_step R7_2 R7_3 x10 x9 x8 h8.symm tR2 mR3
  by_cases mR4 : x8 ∈ interior R7_3 R7_4 x9 x7
  · exact Or.inl mR4
  right
  have tR4 := next_step R7_3 R7_4 x9 x8 x7 h7.symm tR3 mR4
  by_cases mR5 : x7 ∈ interior R7_4 R7_5 x8 x6
  · exact Or.inl mR5
  right
  have tR5 := next_step R7_4 R7_5 x8 x7 x6 h6.symm tR4 mR5
  exact center_hit L7_5 R7_5 x5 x7 x6 tL5 tR5
#print axioms path13_s7
#print axioms capC7
end PathSharp110
