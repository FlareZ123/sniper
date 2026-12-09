import Std

/-! Literal six-rim block for a ten-colour proper wheel. Each block serves
nine consecutive possible hub pairs, not merely a matching. All finite
coverage tests below use the kernel's `decide` (no native_decide). -/
namespace Wheel30Agent110
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev C := Fin 10
abbrev D := Fin 8
abbrev B := Fin 6
abbrev E := Fin 9
abbrev H := Fin 5

def diff (x y : D) : Nat := (x.val + 8 - y.val) % 8

def A0 (d : Nat) : Bool := d == 2 || d == 3 || d == 4 || d == 5 || d == 6
def A1 (d : Nat) : Bool := d == 2 || d == 3 || d == 5 || d == 6
def A2 (d : Nat) : Bool := d == 2 || d == 4 || d == 6
def A3 (d : Nat) : Bool := d == 1 || d == 4 || d == 7
def A4 (d : Nat) : Bool := d == 1 || d == 7

def target (i : B) (a b x : D) : Bool :=
  match i.val with
  | 0 => (x != b) && !(A0 (diff x b))
  | 1 => (x != a) && (x != b) && A0 (diff a x) && !(A1 (diff x b))
  | 2 => (x != a) && (x != b) && A1 (diff a x) && !(A2 (diff x b))
  | 3 => (x != a) && (x != b) && A2 (diff a x) && !(A3 (diff x b))
  | 4 => (x != a) && (x != b) && A3 (diff a x) && !(A4 (diff x b))
  | _ => (x != a) && A4 (diff a x)

def encRows : Array (Array Nat) := #[
  #[0, 0, 0, 4, 1, 5, 2, 6, 3, 7],
  #[0, 0, 0, 4, 1, 5, 2, 6, 3, 7],
  #[0, 4, 0, 0, 1, 5, 2, 6, 3, 7],
  #[0, 4, 1, 0, 0, 5, 2, 6, 3, 7],
  #[0, 4, 1, 5, 0, 0, 2, 6, 3, 7],
  #[0, 4, 1, 5, 2, 0, 0, 6, 3, 7],
  #[0, 4, 1, 5, 2, 6, 0, 0, 3, 7],
  #[0, 4, 1, 5, 2, 6, 3, 0, 0, 7],
  #[0, 4, 1, 5, 2, 6, 3, 7, 0, 0]
]
def encode (e : E) (x : C) : D := Fin.ofNat 8 ((encRows.getD e.val #[]).getD x.val 0)
def leftHub (e : E) : C := Fin.ofNat 10 e.val
def rightHub (e : E) : C := Fin.ofNat 10 (e.val+1)
def allowed (e : E) (x : C) : Prop := x ≠ leftHub e ∧ x ≠ rightHub e
instance (e : E) (x : C) : Decidable (allowed e x) := inferInstanceAs (Decidable (_ ∧ _))

def codeRows : Array (Array Nat) := #[
  #[7292929490, 3638385802, 404060094, 5151710585, 2628206062, 7393071737, 1410828484, 5009395959, 14161636, 50707072],
  #[1111111320, 3638385800, 3434365030, 5151710850, 5658705650, 4343071730, 1410787870, 6504365650, 1014161630, 658787870, 7292929400, 2, 404060003, 5252720002, 5252706002, 7494027402, 7490727402, 5004969602, 94969602, 50707002, 7191919030, 3638385003, 3030350031, 5151710085, 5658700065, 7393071073, 7190787087, 6509395065, 19191063, 658787087, 7292920940, 608080002, 404060094, 2020200021, 2628200062, 7494000474, 7490820474, 6004960696, 94960696, 608080072, 7191901930, 303008502, 303000093, 5151700585, 5057005051, 7393001737, 7190008787, 5009309595, 19101939, 50708787, 2121029490, 608008002, 4040060094, 2121000082, 2628006062, 4040024041, 1410028484, 6000069696, 41069696, 608008082, 7290191930, 300305002, 300305093, 2520710052, 2520005052, 7390071737, 7900707071, 5000395959, 191939, 500707072, 2102121430, 6300808002, 4304060043, 2101210082, 6208206062, 4300021434, 4100828484, 6004606061, 4161636, 808082, 1092929490, 30305002, 30305094, 52720052, 52705052, 93027474, 727474, 9395959, 90909091, 50707072, 212121430, 638385802, 434365043, 121210585, 628206565, 343021434, 410828484, 4365656, 14161636, 680808081],
  #[3638385850, 3638385800, 5454767030, 5454760850, 3638306760, 3638076760, 4540385850, 5408385850, 1054767670, 454767670, 7292929400, 7292929402, 5454767003, 5454760002, 7292907602, 7292067602, 4540929402, 5402929402, 54767602, 454767602, 7698989030, 7698989003, 5151717085, 5151710085, 7698900076, 7698071076, 1510898085, 5109898085, 51717076, 151717076, 7698980940, 7698980002, 404060094, 404060494, 7698900676, 7698000676, 400980494, 4008980494, 4060676, 404060676, 7393908980, 7393909802, 101000098, 101000898, 7393901737, 7393001737, 100009898, 1009309898, 1001737, 101001737, 2628098980, 2628089802, 1010060098, 1010000898, 2628006062, 2628006062, 100089898, 1000089898, 10006062, 10006062, 2320395950, 2320395902, 500010095, 500100595, 2320001032, 2320001032, 500395959, 5000395959, 101032, 500101032, 3202828480, 3202828402, 4101010084, 4100100484, 3208201032, 3200001032, 4100828484, 4102828484, 101032, 101032, 1032325450, 32325402, 50707054, 50700454, 23207072, 32007072, 325454, 2325454, 50707072, 50707072, 232325450, 232325402, 414161054, 414160454, 323201636, 232061636, 410325454, 2325454, 14161636, 414161636],
  #[5454767670, 5454767600, 5151717030, 1414610760, 1111101730, 1111061620, 1510111320, 4101111320, 1057171720, 414161630, 5454767600, 5454767602, 5057070003, 404060002, 7002, 6002, 500000002, 4000000002, 50707002, 404606002, 3638385030, 7909090003, 7698989076, 7698980076, 7393900073, 680098061, 300395031, 3008080031, 30350071, 30350063, 1681810760, 7292920002, 7698980076, 7698980676, 7909000071, 2628000062, 200900021, 2002820021, 20200072, 20200061, 5157105850, 5057009002, 5151700085, 91, 101009898, 1010009898, 500009595, 1001008081, 50705051, 101005051, 4141081820, 4040029402, 1010098081, 4040000494, 1010009898, 1010089898, 9091, 4100028484, 24041, 141024041, 1310171720, 7290707002, 7900171071, 7900000071, 7390001737, 200000021, 2320101032, 3200101032, 707072, 320101031, 6304161620, 2004606002, 6001010061, 6004060061, 3001001031, 6200006062, 3200101032, 3200101032, 21, 4161636, 1031351520, 92929402, 9090051, 90900494, 39309091, 20009091, 395959, 2024041, 32325454, 32325454, 638385850, 202024002, 608080085, 680800041, 303008081, 628008081, 320305051, 2828484, 32325454, 232325454],
  #[1111111320, 7292929400, 7191919030, 7292920940, 7191901930, 2121029490, 7290191930, 2102121430, 1092929490, 212121430, 3638385800, 2, 3638385003, 608080002, 303008502, 608008002, 300305002, 6300808002, 30305002, 638385802, 3434365030, 404060003, 3030350031, 404060094, 303000093, 4040060094, 300305093, 4304060043, 30305094, 434365043, 5151710850, 5252720002, 5151710085, 2020200021, 5151700585, 2121000082, 2520710052, 2101210082, 52720052, 121210585, 5658705650, 5252706002, 5658700065, 2628200062, 5057005051, 2628006062, 2520005052, 6208206062, 52705052, 628206565, 4343071730, 7494027402, 7393071073, 7494000474, 7393001737, 4040024041, 7390071737, 4300021434, 93027474, 343021434, 1410787870, 7490727402, 7190787087, 7490820474, 7190008787, 1410028484, 7900707071, 4100828484, 727474, 410828484, 6504365650, 5004969602, 6509395065, 6004960696, 5009309595, 6000069696, 5000395959, 6004606061, 9395959, 4365656, 1014161630, 94969602, 19191063, 94960696, 19101939, 41069696, 191939, 4161636, 90909091, 14161636, 658787870, 50707002, 658787087, 608080072, 50708787, 608008082, 500707072, 808082, 50707072, 680808081],
  #[7292929490, 3638385802, 404060094, 5151710585, 2628206062, 7393071737, 1410828484, 5009395959, 14161636, 50707072]
]
def blockGuess (i : B) (h a b : C) : C :=
  let row := codeRows.getD i.val #[]
  let idx := if i.val == 0 then b.val else if i.val == 5 then a.val else 10*a.val+b.val
  Fin.ofNat 10 ((row.getD idx 0) / (10^h.val) % 10)

def orderRows : Array (Array Nat) := #[
  #[0, 9, 1, 8, 2, 7, 3, 6, 4, 5],
  #[1, 0, 2, 9, 3, 8, 4, 7, 5, 6],
  #[2, 1, 3, 0, 4, 9, 5, 8, 6, 7],
  #[3, 2, 4, 1, 5, 0, 6, 9, 7, 8],
  #[4, 3, 5, 2, 6, 1, 7, 0, 8, 9]
]
def inverseRows : Array (Array Nat) := #[
  #[0, 2, 4, 6, 8, 9, 7, 5, 3, 1],
  #[1, 0, 2, 4, 6, 8, 9, 7, 5, 3],
  #[3, 1, 0, 2, 4, 6, 8, 9, 7, 5],
  #[5, 3, 1, 0, 2, 4, 6, 8, 9, 7],
  #[7, 5, 3, 1, 0, 2, 4, 6, 8, 9]
]
def order (b : H) (i : C) : C := Fin.ofNat 10 ((orderRows.getD b.val #[]).getD i.val 0)
def index (b : H) (x : C) : C := Fin.ofNat 10 ((inverseRows.getD b.val #[]).getD x.val 0)

-- Finite local checks, independent of the discovery DP.
theorem order_inverse : ∀ b : H, ∀ x : C, order b (index b x) = x := by decide
theorem index_inverse : ∀ b : H, ∀ x : C, index b (order b x) = x := by decide
theorem pair_cover : ∀ h k : C, h ≠ k → ∃ b : H, ∃ e : E,
    (index b h = leftHub e ∧ index b k = rightHub e) ∨
    (index b k = leftHub e ∧ index b h = rightHub e) := by decide

theorem encode_injective : ∀ e : E, ∀ x y : C,
    allowed e x → allowed e y → encode e x = encode e y → x = y := by decide

theorem target_cap : ∀ i : B, ∀ a b : D,
    ((List.finRange 8).filter (target i a b)).length ≤ 2 := by decide

-- A proper template path wins by propagation of five edge-difference states.
theorem gadget_wins (p0 p1 p2 p3 p4 p5 : D)
    (h01 : p0 ≠ p1) (h12 : p1 ≠ p2) (h23 : p2 ≠ p3)
    (h34 : p3 ≠ p4) (h45 : p4 ≠ p5) :
    target 0 0 p1 p0 = true ∨ target 1 p0 p2 p1 = true ∨
    target 2 p1 p3 p2 = true ∨ target 3 p2 p4 p3 = true ∨
    target 4 p3 p5 p4 = true ∨ target 5 p4 0 p5 = true := by
  by_cases a0 : A0 (diff p0 p1) = true
  · by_cases a1 : A1 (diff p1 p2) = true
    · by_cases a2 : A2 (diff p2 p3) = true
      · by_cases a3 : A3 (diff p3 p4) = true
        · by_cases a4 : A4 (diff p4 p5) = true
          · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by change ((p5 != p4) && A4 (diff p4 p5)) = true; simp [h45.symm, a4])))))
          · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by change ((p4 != p3) && (p4 != p5) && A3 (diff p3 p4) && !(A4 (diff p4 p5))) = true; simp [h34.symm, h45, a3, a4])))))
        · exact Or.inr (Or.inr (Or.inr (Or.inl (by change ((p3 != p2) && (p3 != p4) && A2 (diff p2 p3) && !(A3 (diff p3 p4))) = true; simp [h23.symm, h34, a2, a3]))))
      · exact Or.inr (Or.inr (Or.inl (by change ((p2 != p1) && (p2 != p3) && A1 (diff p1 p2) && !(A2 (diff p2 p3))) = true; simp [h12.symm, h23, a1, a2])))
    · exact Or.inr (Or.inl (by change ((p1 != p0) && (p1 != p2) && A0 (diff p0 p1) && !(A1 (diff p1 p2))) = true; simp [h01.symm, h12, a0, a1]))
  · exact Or.inl (by change ((p0 != p1) && !(A0 (diff p0 p1))) = true; simp [h01, a0])

-- Definition of exact local coverage. Endpoint inputs outside the gadget are ignored.
def LocalOK (i : B) (e : E) : Prop := ∀ a b x : C,
  (i.val ≠ 0 → allowed e a) → (i.val ≠ 5 → allowed e b) → allowed e x →
  target i (encode e a) (encode e b) (encode e x) = true →
  blockGuess i (leftHub e) a b = x ∨ blockGuess i (rightHub e) a b = x
instance (i : B) (e : E) : Decidable (LocalOK i e) := by unfold LocalOK; infer_instance

theorem local_0_0 : LocalOK 0 0 := by decide
theorem local_0_1 : LocalOK 0 1 := by decide
theorem local_0_2 : LocalOK 0 2 := by decide
theorem local_0_3 : LocalOK 0 3 := by decide
theorem local_0_4 : LocalOK 0 4 := by decide
theorem local_0_5 : LocalOK 0 5 := by decide
theorem local_0_6 : LocalOK 0 6 := by decide
theorem local_0_7 : LocalOK 0 7 := by decide
theorem local_0_8 : LocalOK 0 8 := by decide
theorem local_1_0 : LocalOK 1 0 := by decide
theorem local_1_1 : LocalOK 1 1 := by decide
theorem local_1_2 : LocalOK 1 2 := by decide
theorem local_1_3 : LocalOK 1 3 := by decide
theorem local_1_4 : LocalOK 1 4 := by decide
theorem local_1_5 : LocalOK 1 5 := by decide
theorem local_1_6 : LocalOK 1 6 := by decide
theorem local_1_7 : LocalOK 1 7 := by decide
theorem local_1_8 : LocalOK 1 8 := by decide
theorem local_2_0 : LocalOK 2 0 := by decide
theorem local_2_1 : LocalOK 2 1 := by decide
theorem local_2_2 : LocalOK 2 2 := by decide
theorem local_2_3 : LocalOK 2 3 := by decide
theorem local_2_4 : LocalOK 2 4 := by decide
theorem local_2_5 : LocalOK 2 5 := by decide
theorem local_2_6 : LocalOK 2 6 := by decide
theorem local_2_7 : LocalOK 2 7 := by decide
theorem local_2_8 : LocalOK 2 8 := by decide
theorem local_3_0 : LocalOK 3 0 := by decide
theorem local_3_1 : LocalOK 3 1 := by decide
theorem local_3_2 : LocalOK 3 2 := by decide
theorem local_3_3 : LocalOK 3 3 := by decide
theorem local_3_4 : LocalOK 3 4 := by decide
theorem local_3_5 : LocalOK 3 5 := by decide
theorem local_3_6 : LocalOK 3 6 := by decide
theorem local_3_7 : LocalOK 3 7 := by decide
theorem local_3_8 : LocalOK 3 8 := by decide
theorem local_4_0 : LocalOK 4 0 := by decide
theorem local_4_1 : LocalOK 4 1 := by decide
theorem local_4_2 : LocalOK 4 2 := by decide
theorem local_4_3 : LocalOK 4 3 := by decide
theorem local_4_4 : LocalOK 4 4 := by decide
theorem local_4_5 : LocalOK 4 5 := by decide
theorem local_4_6 : LocalOK 4 6 := by decide
theorem local_4_7 : LocalOK 4 7 := by decide
theorem local_4_8 : LocalOK 4 8 := by decide
theorem local_5_0 : LocalOK 5 0 := by decide
theorem local_5_1 : LocalOK 5 1 := by decide
theorem local_5_2 : LocalOK 5 2 := by decide
theorem local_5_3 : LocalOK 5 3 := by decide
theorem local_5_4 : LocalOK 5 4 := by decide
theorem local_5_5 : LocalOK 5 5 := by decide
theorem local_5_6 : LocalOK 5 6 := by decide
theorem local_5_7 : LocalOK 5 7 := by decide
theorem local_5_8 : LocalOK 5 8 := by decide
theorem local_coverage (i : B) (e : E) : LocalOK i e := by
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 := by
    have h : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 ∨ i.val = 4 ∨ i.val = 5 := by omega
    rcases h with h0 | h1 | h2 | h3 | h4 | h5
    · exact Or.inl (Fin.ext h0)
    · exact Or.inr (Or.inl (Fin.ext h1))
    · exact Or.inr (Or.inr (Or.inl (Fin.ext h2)))
    · exact Or.inr (Or.inr (Or.inr (Or.inl (Fin.ext h3))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (Fin.ext h4)))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Fin.ext h5)))))
  have he : e = 0 ∨ e = 1 ∨ e = 2 ∨ e = 3 ∨ e = 4 ∨ e = 5 ∨ e = 6 ∨ e = 7 ∨ e = 8 := by
    have h : e.val = 0 ∨ e.val = 1 ∨ e.val = 2 ∨ e.val = 3 ∨ e.val = 4 ∨ e.val = 5 ∨ e.val = 6 ∨ e.val = 7 ∨ e.val = 8 := by omega
    rcases h with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8
    · exact Or.inl (Fin.ext h0)
    · exact Or.inr (Or.inl (Fin.ext h1))
    · exact Or.inr (Or.inr (Or.inl (Fin.ext h2)))
    · exact Or.inr (Or.inr (Or.inr (Or.inl (Fin.ext h3))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (Fin.ext h4)))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (Fin.ext h5))))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (Fin.ext h6)))))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (Fin.ext h7))))))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Fin.ext h8))))))))
  rcases hi with rfl | rfl | rfl | rfl | rfl | rfl <;> rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact local_0_0
  · exact local_0_1
  · exact local_0_2
  · exact local_0_3
  · exact local_0_4
  · exact local_0_5
  · exact local_0_6
  · exact local_0_7
  · exact local_0_8
  · exact local_1_0
  · exact local_1_1
  · exact local_1_2
  · exact local_1_3
  · exact local_1_4
  · exact local_1_5
  · exact local_1_6
  · exact local_1_7
  · exact local_1_8
  · exact local_2_0
  · exact local_2_1
  · exact local_2_2
  · exact local_2_3
  · exact local_2_4
  · exact local_2_5
  · exact local_2_6
  · exact local_2_7
  · exact local_2_8
  · exact local_3_0
  · exact local_3_1
  · exact local_3_2
  · exact local_3_3
  · exact local_3_4
  · exact local_3_5
  · exact local_3_6
  · exact local_3_7
  · exact local_3_8
  · exact local_4_0
  · exact local_4_1
  · exact local_4_2
  · exact local_4_3
  · exact local_4_4
  · exact local_4_5
  · exact local_4_6
  · exact local_4_7
  · exact local_4_8
  · exact local_5_0
  · exact local_5_1
  · exact local_5_2
  · exact local_5_3
  · exact local_5_4
  · exact local_5_5
  · exact local_5_6
  · exact local_5_7
  · exact local_5_8


def pprev (i : B) : B := ⟨i.val-1, by omega⟩
def pnext (i : B) : B := ⟨min 5 (i.val+1), by omega⟩
def PathProper (p : B → C) : Prop :=
  p 0 ≠ p 1 ∧ p 1 ≠ p 2 ∧ p 2 ≠ p 3 ∧ p 3 ≠ p 4 ∧ p 4 ≠ p 5

theorem block_pair_wins (e : E) (p : B → C) (hp : PathProper p)
    (ha : ∀ j, allowed e (p j)) : ∃ j : B,
    blockGuess j (leftHub e) (p (pprev j)) (p (pnext j)) = p j ∨
    blockGuess j (rightHub e) (p (pprev j)) (p (pnext j)) = p j := by
  have en {i j : B} (h : p i ≠ p j) : encode e (p i) ≠ encode e (p j) :=
    fun he => h (encode_injective e (p i) (p j) (ha i) (ha j) he)
  rcases hp with ⟨h01,h12,h23,h34,h45⟩
  have hw := gadget_wins (encode e (p 0)) (encode e (p 1)) (encode e (p 2))
    (encode e (p 3)) (encode e (p 4)) (encode e (p 5))
    (en h01) (en h12) (en h23) (en h34) (en h45)
  rcases hw with h0 | h1 | h2 | h3 | h4 | h5
  · exact ⟨0, local_coverage 0 e _ _ _ (fun _ => ha _) (fun _ => ha _) (ha 0) h0⟩
  · exact ⟨1, local_coverage 1 e _ _ _ (fun _ => ha _) (fun _ => ha _) (ha 1) h1⟩
  · exact ⟨2, local_coverage 2 e _ _ _ (fun _ => ha _) (fun _ => ha _) (ha 2) h2⟩
  · exact ⟨3, local_coverage 3 e _ _ _ (fun _ => ha _) (fun _ => ha _) (ha 3) h3⟩
  · exact ⟨4, local_coverage 4 e _ _ _ (fun _ => ha _) (fun _ => ha _) (ha 4) h4⟩
  · exact ⟨5, local_coverage 5 e _ _ _ (fun _ => ha _) (fun _ => ha _) (ha 5) h5⟩

-- Literal cyclic neighbourhoods on the m-rim wheel, with m>=30 in the theorem.
def prev {m : Nat} (i : Fin m) : Fin m :=
  if h : i.val = 0 then ⟨m-1, by omega⟩ else ⟨i.val-1, by omega⟩
def next {m : Nat} (i : Fin m) : Fin m :=
  if h : i.val+1 < m then ⟨i.val+1,h⟩ else ⟨0,by omega⟩
def ProperRim {m : Nat} (w : Fin m → C) : Prop := ∀ i, w i ≠ w (next i)
def Absent {m : Nat} (w : Fin m → C) (h : C) : Prop := ∀ i, w i ≠ h

def pos {m : Nat} (hm : 30 ≤ m) (b : H) (j : B) : Fin m :=
  ⟨6*b.val+j.val, by omega⟩

def rimGuess {m : Nat} (i : Fin m) (h a b : C) : C :=
  if hi : i.val < 30 then
    let t : H := ⟨i.val / 6, by omega⟩
    let j : B := ⟨i.val % 6, by omega⟩
    order t (blockGuess j (index t h) (index t a) (index t b))
  else 0

theorem rimGuess_pos {m : Nat} (hm : 30 ≤ m) (b : H) (j : B) (h a c : C) :
  rimGuess (pos hm b j) h a c = order b (blockGuess j (index b h) (index b a) (index b c)) := by
  have hlt : (pos hm b j).val < 30 := by change 6*b.val+j.val < 30; omega
  have ht : (pos hm b j).val / 6 = b.val := by change (6*b.val+j.val)/6 = b.val; omega
  have hj : (pos hm b j).val % 6 = j.val := by change (6*b.val+j.val)%6 = j.val; omega
  have he : (⟨(pos hm b j).val / 6, by omega⟩ : H) = b := Fin.ext ht
  have hf : (⟨(pos hm b j).val % 6, by omega⟩ : B) = j := Fin.ext hj
  simp only [rimGuess, dite_eq_left hlt]
  rw [he,hf]

theorem next_pos {m : Nat} (hm : 30 ≤ m) (b : H) (j : B) (hj : j.val < 5) :
    next (pos hm b j) = pos hm b (pnext j) := by
  have hlt : (pos hm b j).val+1 < m := by change 6*b.val+j.val+1 < m; omega
  apply Fin.ext
  simp only [next,dite_eq_left hlt]
  change 6*b.val+j.val+1 = 6*b.val+min 5 (j.val+1)
  omega

theorem prev_pos {m : Nat} (hm : 30 ≤ m) (b : H) (j : B) (hj : 0 < j.val) :
    prev (pos hm b j) = pos hm b (pprev j) := by
  have hn : (pos hm b j).val ≠ 0 := by change 6*b.val+j.val ≠ 0; omega
  apply Fin.ext
  simp only [prev,dite_eq_right hn]
  change 6*b.val+j.val-1 = 6*b.val+(j.val-1)
  omega

theorem index_inj (b : H) {x y : C} (h : index b x = index b y) : x = y := by
  calc
    x = order b (index b x) := (order_inverse b x).symm
    _ = order b (index b y) := congrArg (order b) h
    _ = y := order_inverse b y

def blockWord {m : Nat} (hm : 30 ≤ m) (b : H) (w : Fin m → C) (j : B) : C :=
  index b (w (pos hm b j))

theorem block_proper {m : Nat} (hm : 30 ≤ m) (b : H) (w : Fin m → C)
    (hp : ProperRim w) : PathProper (blockWord hm b w) := by
  have step (j : B) (hj : j.val < 5) : blockWord hm b w j ≠ blockWord hm b w (pnext j) := by
    intro eq
    have he := index_inj b eq
    have hn := hp (pos hm b j)
    rw [next_pos hm b j hj] at hn
    exact hn he
  exact ⟨step 0 (by decide),step 1 (by decide),step 2 (by decide),step 3 (by decide),step 4 (by decide)⟩

theorem blockGuess_left_ignore (h a a' c : C) : blockGuess 0 h a c = blockGuess 0 h a' c := rfl
theorem blockGuess_right_ignore (h a c c' : C) : blockGuess 5 h a c = blockGuess 5 h a c' := rfl

theorem local_correspondence {m : Nat} (hm : 30 ≤ m) (b : H) (w : Fin m → C)
    (j : B) (h : C) :
    rimGuess (pos hm b j) h (w (prev (pos hm b j))) (w (next (pos hm b j))) =
    order b (blockGuess j (index b h) (blockWord hm b w (pprev j)) (blockWord hm b w (pnext j))) := by
  rw [rimGuess_pos]
  by_cases h0 : j.val = 0
  · have eq : j = 0 := Fin.ext h0
    subst j
    rw [next_pos hm b 0 (by decide)]
    apply congrArg (order b)
    exact blockGuess_left_ignore _ _ _ _
  · by_cases h5 : j.val = 5
    · have eq : j = 5 := Fin.ext h5
      subst j
      rw [prev_pos hm b 5 (by decide)]
      apply congrArg (order b)
      exact blockGuess_right_ignore _ _ _ _
    · have hj1 : 0 < j.val := by omega
      have hj2 : j.val < 5 := by omega
      rw [prev_pos hm b j hj1,next_pos hm b j hj2]
      rfl

def Hit {m : Nat} (w : Fin m → C) (h : C) (i : Fin m) : Prop :=
  rimGuess i h (w (prev i)) (w (next i)) = w i

theorem ordered_pair_separation {m : Nat} (hm : 30 ≤ m) (w : Fin m → C)
    (hp : ProperRim w) (h k : C) (hh : Absent w h) (hk : Absent w k)
    (b : H) (e : E) (hl : index b h = leftHub e) (hr : index b k = rightHub e) :
    ∃ i : Fin m, Hit w h i ∨ Hit w k i := by
  let p := blockWord hm b w
  have ha (j : B) : allowed e (p j) := by
    constructor
    · intro he
      have eq : index b (w (pos hm b j)) = index b h := he.trans hl.symm
      exact hh (pos hm b j) (index_inj b eq)
    · intro he
      have eq : index b (w (pos hm b j)) = index b k := he.trans hr.symm
      exact hk (pos hm b j) (index_inj b eq)
  obtain ⟨j,hj⟩ := block_pair_wins e p (block_proper hm b w hp) ha
  refine ⟨pos hm b j,?_⟩
  rcases hj with hj | hj
  · left
    unfold Hit
    rw [local_correspondence hm b w j h,hl]
    change order b (blockGuess j (leftHub e) (p (pprev j)) (p (pnext j))) = w (pos hm b j)
    rw [hj]
    exact order_inverse b _
  · right
    unfold Hit
    rw [local_correspondence hm b w j k,hr]
    change order b (blockGuess j (rightHub e) (p (pprev j)) (p (pnext j))) = w (pos hm b j)
    rw [hj]
    exact order_inverse b _

theorem pair_separation {m : Nat} (hm : 30 ≤ m) (w : Fin m → C)
    (hp : ProperRim w) (h k : C) (hn : h ≠ k) (hh : Absent w h) (hk : Absent w k) :
    ∃ i : Fin m, Hit w h i ∨ Hit w k i := by
  obtain ⟨b,e,he⟩ := pair_cover h k hn
  rcases he with ⟨hl,hr⟩ | ⟨hl,hr⟩
  · exact ordered_pair_separation hm w hp h k hh hk b e hl hr
  · obtain ⟨i,hi⟩ := ordered_pair_separation hm w hp k h hk hh b e hl hr
    exact ⟨i,hi.symm⟩

def Bad {m : Nat} (w : Fin m → C) (h : C) : Prop := Absent w h ∧ ∀ i, ¬Hit w h i
noncomputable def hubGuess {m : Nat} (w : Fin m → C) : C := by
  classical
  exact if h : ∃ x, Bad w x then Classical.choose h else 0

theorem bad_unique {m : Nat} (hm : 30 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    {h k : C} (hh : Bad w h) (hk : Bad w k) : h = k := by
  by_cases hn : h = k
  · exact hn
  · obtain ⟨i,hi⟩ := pair_separation hm w hp h k hn hh.1 hk.1
    exact False.elim (hi.elim (hh.2 i) (hk.2 i))

theorem wheel30_winning {m : Nat} (hm : 30 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    (h : C) (ha : Absent w h) : hubGuess w = h ∨ ∃ i, Hit w h i := by
  classical
  by_cases hr : ∃ i, Hit w h i
  · exact Or.inr hr
  · left
    have hb : Bad w h := ⟨ha,fun i hi => hr ⟨i,hi⟩⟩
    have ex : ∃ x, Bad w x := ⟨h,hb⟩
    unfold hubGuess
    rw [dite_eq_left ex]
    exact bad_unique hm w hp (Classical.choose_spec ex) hb

-- A literal local-rule strategy for the proper wheel on m+1 vertices.
-- No additional information about the rim word enters any rim rule.
theorem wheel_strategy (m : Nat) (hm : 30 ≤ m) :
    ∃ r : Fin m → C → C → C → C, ∃ hub : (Fin m → C) → C,
      ∀ (w : Fin m → C) (h : C), ProperRim w → Absent w h →
        hub w = h ∨ ∃ i, r i h (w (prev i)) (w (next i)) = w i := by
  exact ⟨rimGuess,hubGuess,fun w h hp ha => wheel30_winning hm w hp h ha⟩

#print axioms target_cap
#print axioms gadget_wins
#print axioms local_coverage
#print axioms pair_cover
#print axioms block_pair_wins
#print axioms pair_separation
#print axioms wheel30_winning
#print axioms wheel_strategy
end Wheel30Agent110
