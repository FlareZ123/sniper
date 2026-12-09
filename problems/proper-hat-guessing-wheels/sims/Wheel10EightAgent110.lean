import Std

/-! Eight-colour proper wheel with at least ten rim vertices. The three
consecutive path blocks separate K4,4, two P4s, and their complements.
The literal finite checks use kernel decide. No SAT solver is trusted. -/
namespace Wheel10EightAgent110
set_option maxHeartbeats 0
set_option synthInstance.maxSize 2048
set_option synthInstance.maxHeartbeats 0
set_option maxRecDepth 100000
abbrev C := Fin 8
abbrev B := Fin 10

def codeRows : Array (Array Nat) := #[
  #[13853272, 10477763, 12579369, 13262853, 1508818, 9466898, 10515667, 1200193],
  #[13788240, 7501248, 11951152, 13361256, 14649960, 13663664, 8549456, 1201552, 9600384, 9592515, 11951110, 13852997, 12029318, 9465539, 8543749, 20675, 2588192, 8240647, 4190214, 10481670, 2064921, 8155673, 29217, 539, 9593296, 9576903, 13852717, 12046386, 12025919, 9462271, 8548370, 1200146, 13042768, 7177218, 12779549, 13041666, 298398, 12845275, 4227090, 787666, 10248792, 10237122, 3956737, 2383874, 1835609, 10248921, 5138, 1242, 8626768, 8647875, 10735661, 10735682, 10715737, 8417881, 2159698, 120146, 1121696, 1193155, 1527844, 1511426, 1507355, 1055963, 135186, 897026],
  #[13787760, 11692864, 12019760, 9589200, 11993680, 9465264, 10637904, 1462864, 14677184, 14677315, 14671875, 6287682, 6915394, 14446787, 10507458, 631107, 9583672, 12048388, 12005401, 9588799, 11993113, 9465886, 10509849, 1462297, 9597360, 9589126, 14639109, 9588754, 196626, 13656068, 10506578, 663557, 14648536, 14648515, 13372991, 2064850, 4784859, 14418139, 4260058, 525019, 14443128, 14446340, 14442497, 14446610, 593, 14442500, 2104834, 266242, 2355808, 10746820, 10739201, 8540671, 10486337, 8417283, 10736193, 138053, 1271000, 1267011, 995331, 1269778, 197970, 2267, 13522, 786770],
  #[14574168, 12047555, 12049921, 5337158, 14615890, 7086081, 8647387, 1191350],
  #[4526872, 6925058, 7462947, 11788588, 10718581, 2101182, 233018, 33306],
  #[4526864, 6924992, 2396696, 4526416, 5046992, 6558488, 2206048, 365400, 5336320, 6392322, 1245187, 4259842, 5049346, 9177090, 109314, 1174850, 11788824, 11513859, 1245217, 10715177, 786457, 9175075, 98348, 1171499, 11788704, 10715138, 1073204, 10715177, 49, 8388641, 300, 1245557, 12357104, 10719042, 262206, 10977661, 3121, 2100793, 2601, 265589, 4464112, 3586, 2097214, 4456506, 4197426, 2100793, 17, 3121, 2331600, 232962, 32825, 233530, 538, 991, 17, 33305, 332560, 2, 32801, 331793, 524826, 796, 67618, 33305],
  #[11516904, 1076226, 10981437, 4259890, 2917343, 8914978, 103261, 1142068],
  #[7118050, 14572948, 113793, 14455894, 4730861, 4785345, 4872511, 4805869],
  #[4756706, 4830418, 14531770, 13202514, 2827506, 14489850, 2733306, 5053666, 4871378, 4871188, 14573206, 14493079, 4924438, 13203735, 4793367, 4795796, 7115426, 112787, 113795, 1153, 44161, 71809, 2732675, 4987062, 2511954, 4871188, 14570625, 13202454, 2827350, 14488660, 2696209, 4789652, 4793578, 632021, 109247, 4728277, 4727853, 4793407, 4826367, 4793363, 4793554, 78867, 81027, 4785174, 4795777, 4785153, 6890689, 4797686, 4872426, 678165, 11143871, 599509, 4727853, 600383, 4793407, 4793380, 4805866, 4281557, 4217475, 4785173, 4795201, 4785153, 4793537, 4793363],
  #[14492922, 4830423, 2513572, 152853, 7021814, 14499263, 2624321, 4266241]
]
def guess (i : B) (h a b : C) : C :=
  let row := codeRows.getD i.val #[]
  let idx := if i.val == 0 || i.val == 4 || i.val == 7 then b.val
    else if i.val == 3 || i.val == 6 || i.val == 9 then a.val
    else 8*a.val+b.val
  Fin.ofNat 8 ((row.getD idx 0) / (8^h.val) % 8)

def allowed (h k x : C) : Prop := x ≠ h ∧ x ≠ k
instance (h k x : C) : Decidable (allowed h k x) := inferInstanceAs (Decidable (_ ∧ _))
def pairHit (i : B) (h k a b x : C) : Prop := guess i h a b = x ∨ guess i k a b = x
instance (i : B) (h k a b x : C) : Decidable (pairHit i h k a b x) := inferInstanceAs (Decidable (_ ∨ _))

def fourOK (h k : C) : Prop := ∀ a b c d : C,
    a ≠ b → b ≠ c → c ≠ d → allowed h k a → allowed h k b → allowed h k c → allowed h k d →
    pairHit 0 h k 0 b a ∨
    pairHit 1 h k a c b ∨
    pairHit 2 h k b d c ∨
    pairHit 3 h k c 0 d
instance (h k : C) : Decidable (fourOK h k) := by unfold fourOK; infer_instance
theorem four_0_4 : fourOK 0 4 := by decide
theorem four_0_5 : fourOK 0 5 := by decide
theorem four_0_6 : fourOK 0 6 := by decide
theorem four_0_7 : fourOK 0 7 := by decide
theorem four_1_4 : fourOK 1 4 := by decide
theorem four_1_5 : fourOK 1 5 := by decide
theorem four_1_6 : fourOK 1 6 := by decide
theorem four_1_7 : fourOK 1 7 := by decide
theorem four_2_4 : fourOK 2 4 := by decide
theorem four_2_5 : fourOK 2 5 := by decide
theorem four_2_6 : fourOK 2 6 := by decide
theorem four_2_7 : fourOK 2 7 := by decide
theorem four_3_4 : fourOK 3 4 := by decide
theorem four_3_5 : fourOK 3 5 := by decide
theorem four_3_6 : fourOK 3 6 := by decide
theorem four_3_7 : fourOK 3 7 := by decide
def fourEdge (h k : C) : Prop :=
    (h = 0 ∧ k = 4) ∨
    (h = 0 ∧ k = 5) ∨
    (h = 0 ∧ k = 6) ∨
    (h = 0 ∧ k = 7) ∨
    (h = 1 ∧ k = 4) ∨
    (h = 1 ∧ k = 5) ∨
    (h = 1 ∧ k = 6) ∨
    (h = 1 ∧ k = 7) ∨
    (h = 2 ∧ k = 4) ∨
    (h = 2 ∧ k = 5) ∨
    (h = 2 ∧ k = 6) ∨
    (h = 2 ∧ k = 7) ∨
    (h = 3 ∧ k = 4) ∨
    (h = 3 ∧ k = 5) ∨
    (h = 3 ∧ k = 6) ∨
    (h = 3 ∧ k = 7)
instance (h k : C) : Decidable (fourEdge h k) := by unfold fourEdge; infer_instance
theorem fourCoverage (h k : C) (he : fourEdge h k) : fourOK h k := by
  rcases he with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact four_0_4
  · exact four_0_5
  · exact four_0_6
  · exact four_0_7
  · exact four_1_4
  · exact four_1_5
  · exact four_1_6
  · exact four_1_7
  · exact four_2_4
  · exact four_2_5
  · exact four_2_6
  · exact four_2_7
  · exact four_3_4
  · exact four_3_5
  · exact four_3_6
  · exact four_3_7

def threeAOK (h k : C) : Prop := ∀ a b c : C,
    a ≠ b → b ≠ c → allowed h k a → allowed h k b → allowed h k c →
    pairHit 4 h k 0 b a ∨
    pairHit 5 h k a c b ∨
    pairHit 6 h k b 0 c
instance (h k : C) : Decidable (threeAOK h k) := by unfold threeAOK; infer_instance
theorem threeA_0_1 : threeAOK 0 1 := by decide
theorem threeA_1_2 : threeAOK 1 2 := by decide
theorem threeA_2_3 : threeAOK 2 3 := by decide
theorem threeA_4_5 : threeAOK 4 5 := by decide
theorem threeA_5_6 : threeAOK 5 6 := by decide
theorem threeA_6_7 : threeAOK 6 7 := by decide
def threeAEdge (h k : C) : Prop :=
    (h = 0 ∧ k = 1) ∨
    (h = 1 ∧ k = 2) ∨
    (h = 2 ∧ k = 3) ∨
    (h = 4 ∧ k = 5) ∨
    (h = 5 ∧ k = 6) ∨
    (h = 6 ∧ k = 7)
instance (h k : C) : Decidable (threeAEdge h k) := by unfold threeAEdge; infer_instance
theorem threeACoverage (h k : C) (he : threeAEdge h k) : threeAOK h k := by
  rcases he with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact threeA_0_1
  · exact threeA_1_2
  · exact threeA_2_3
  · exact threeA_4_5
  · exact threeA_5_6
  · exact threeA_6_7

def threeBOK (h k : C) : Prop := ∀ a b c : C,
    a ≠ b → b ≠ c → allowed h k a → allowed h k b → allowed h k c →
    pairHit 7 h k 0 b a ∨
    pairHit 8 h k a c b ∨
    pairHit 9 h k b 0 c
instance (h k : C) : Decidable (threeBOK h k) := by unfold threeBOK; infer_instance
theorem threeB_0_2 : threeBOK 0 2 := by decide
theorem threeB_0_3 : threeBOK 0 3 := by decide
theorem threeB_1_3 : threeBOK 1 3 := by decide
theorem threeB_4_6 : threeBOK 4 6 := by decide
theorem threeB_4_7 : threeBOK 4 7 := by decide
theorem threeB_5_7 : threeBOK 5 7 := by decide
def threeBEdge (h k : C) : Prop :=
    (h = 0 ∧ k = 2) ∨
    (h = 0 ∧ k = 3) ∨
    (h = 1 ∧ k = 3) ∨
    (h = 4 ∧ k = 6) ∨
    (h = 4 ∧ k = 7) ∨
    (h = 5 ∧ k = 7)
instance (h k : C) : Decidable (threeBEdge h k) := by unfold threeBEdge; infer_instance
theorem threeBCoverage (h k : C) (he : threeBEdge h k) : threeBOK h k := by
  rcases he with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact threeB_0_2
  · exact threeB_0_3
  · exact threeB_1_3
  · exact threeB_4_6
  · exact threeB_4_7
  · exact threeB_5_7

theorem pair_cover : ∀ h k : C, h.val < k.val → fourEdge h k ∨ threeAEdge h k ∨ threeBEdge h k := by decide

-- Literal cyclic neighbourhoods and the three consecutive blocks.
def prev {m : Nat} (i : Fin m) : Fin m :=
  if h : i.val = 0 then ⟨m-1, by omega⟩ else ⟨i.val-1, by omega⟩
def next {m : Nat} (i : Fin m) : Fin m :=
  if h : i.val+1 < m then ⟨i.val+1,h⟩ else ⟨0,by omega⟩
def ProperRim {m : Nat} (w : Fin m → C) : Prop := ∀ i, w i ≠ w (next i)
def Absent {m : Nat} (w : Fin m → C) (h : C) : Prop := ∀ i, w i ≠ h

def pos {m : Nat} (hm : 10 ≤ m) (j : B) : Fin m := ⟨j.val, by omega⟩
def rimGuess {m : Nat} (i : Fin m) (h a b : C) : C :=
  if hi : i.val < 10 then guess ⟨i.val,hi⟩ h a b else 0

theorem next_pos {m : Nat} (hm : 10 ≤ m) (j : B) (hj : j.val < 9) :
    next (pos hm j) = pos hm ⟨j.val+1,by omega⟩ := by
  have hlt : (pos hm j).val+1 < m := by change j.val+1 < m; omega
  apply Fin.ext
  simp only [next,dite_eq_left hlt]
  rfl

theorem prev_pos {m : Nat} (hm : 10 ≤ m) (j : B) (hj : 0 < j.val) :
    prev (pos hm j) = pos hm ⟨j.val-1,by omega⟩ := by
  have hn : (pos hm j).val ≠ 0 := by change j.val ≠ 0; omega
  apply Fin.ext
  simp only [prev,dite_eq_right hn]
  rfl

def Hit {m : Nat} (w : Fin m → C) (h : C) (i : Fin m) : Prop :=
  rimGuess i h (w (prev i)) (w (next i)) = w i

theorem adj {m : Nat} (hm : 10 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    (j : B) (hj : j.val < 9) : w (pos hm j) ≠ w (pos hm ⟨j.val+1,by omega⟩) := by
  have h := hp (pos hm j)
  rw [next_pos hm j hj] at h
  exact h

theorem hit0 {m : Nat} (hm : 10 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 0 h k 0 (w (pos hm 1)) (w (pos hm 0)) →
      Hit w h (pos hm 0) ∨ Hit w k (pos hm 0) := by
  unfold pairHit Hit
  change _ → (guess 0 h (w (prev (pos hm 0))) (w (next (pos hm 0))) = _ ∨
    guess 0 k (w (prev (pos hm 0))) (w (next (pos hm 0))) = _ )
  rw [next_pos hm 0 (by decide)]
  exact fun h => h

theorem hit1 {m : Nat} (hm : 10 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 1 h k (w (pos hm 0)) (w (pos hm 2)) (w (pos hm 1)) →
      Hit w h (pos hm 1) ∨ Hit w k (pos hm 1) := by
  unfold pairHit Hit
  change _ → (guess 1 h (w (prev (pos hm 1))) (w (next (pos hm 1))) = _ ∨
    guess 1 k (w (prev (pos hm 1))) (w (next (pos hm 1))) = _ )
  rw [prev_pos hm 1 (by decide)]
  rw [next_pos hm 1 (by decide)]
  exact fun h => h

theorem hit2 {m : Nat} (hm : 10 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 2 h k (w (pos hm 1)) (w (pos hm 3)) (w (pos hm 2)) →
      Hit w h (pos hm 2) ∨ Hit w k (pos hm 2) := by
  unfold pairHit Hit
  change _ → (guess 2 h (w (prev (pos hm 2))) (w (next (pos hm 2))) = _ ∨
    guess 2 k (w (prev (pos hm 2))) (w (next (pos hm 2))) = _ )
  rw [prev_pos hm 2 (by decide)]
  rw [next_pos hm 2 (by decide)]
  exact fun h => h

theorem hit3 {m : Nat} (hm : 10 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 3 h k (w (pos hm 2)) 0 (w (pos hm 3)) →
      Hit w h (pos hm 3) ∨ Hit w k (pos hm 3) := by
  unfold pairHit Hit
  change _ → (guess 3 h (w (prev (pos hm 3))) (w (next (pos hm 3))) = _ ∨
    guess 3 k (w (prev (pos hm 3))) (w (next (pos hm 3))) = _ )
  rw [prev_pos hm 3 (by decide)]
  exact fun h => h

theorem hit4 {m : Nat} (hm : 10 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 4 h k 0 (w (pos hm 5)) (w (pos hm 4)) →
      Hit w h (pos hm 4) ∨ Hit w k (pos hm 4) := by
  unfold pairHit Hit
  change _ → (guess 4 h (w (prev (pos hm 4))) (w (next (pos hm 4))) = _ ∨
    guess 4 k (w (prev (pos hm 4))) (w (next (pos hm 4))) = _ )
  rw [next_pos hm 4 (by decide)]
  exact fun h => h

theorem hit5 {m : Nat} (hm : 10 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 5 h k (w (pos hm 4)) (w (pos hm 6)) (w (pos hm 5)) →
      Hit w h (pos hm 5) ∨ Hit w k (pos hm 5) := by
  unfold pairHit Hit
  change _ → (guess 5 h (w (prev (pos hm 5))) (w (next (pos hm 5))) = _ ∨
    guess 5 k (w (prev (pos hm 5))) (w (next (pos hm 5))) = _ )
  rw [prev_pos hm 5 (by decide)]
  rw [next_pos hm 5 (by decide)]
  exact fun h => h

theorem hit6 {m : Nat} (hm : 10 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 6 h k (w (pos hm 5)) 0 (w (pos hm 6)) →
      Hit w h (pos hm 6) ∨ Hit w k (pos hm 6) := by
  unfold pairHit Hit
  change _ → (guess 6 h (w (prev (pos hm 6))) (w (next (pos hm 6))) = _ ∨
    guess 6 k (w (prev (pos hm 6))) (w (next (pos hm 6))) = _ )
  rw [prev_pos hm 6 (by decide)]
  exact fun h => h

theorem hit7 {m : Nat} (hm : 10 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 7 h k 0 (w (pos hm 8)) (w (pos hm 7)) →
      Hit w h (pos hm 7) ∨ Hit w k (pos hm 7) := by
  unfold pairHit Hit
  change _ → (guess 7 h (w (prev (pos hm 7))) (w (next (pos hm 7))) = _ ∨
    guess 7 k (w (prev (pos hm 7))) (w (next (pos hm 7))) = _ )
  rw [next_pos hm 7 (by decide)]
  exact fun h => h

theorem hit8 {m : Nat} (hm : 10 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 8 h k (w (pos hm 7)) (w (pos hm 9)) (w (pos hm 8)) →
      Hit w h (pos hm 8) ∨ Hit w k (pos hm 8) := by
  unfold pairHit Hit
  change _ → (guess 8 h (w (prev (pos hm 8))) (w (next (pos hm 8))) = _ ∨
    guess 8 k (w (prev (pos hm 8))) (w (next (pos hm 8))) = _ )
  rw [prev_pos hm 8 (by decide)]
  rw [next_pos hm 8 (by decide)]
  exact fun h => h

theorem hit9 {m : Nat} (hm : 10 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 9 h k (w (pos hm 8)) 0 (w (pos hm 9)) →
      Hit w h (pos hm 9) ∨ Hit w k (pos hm 9) := by
  unfold pairHit Hit
  change _ → (guess 9 h (w (prev (pos hm 9))) (w (next (pos hm 9))) = _ ∨
    guess 9 k (w (prev (pos hm 9))) (w (next (pos hm 9))) = _ )
  rw [prev_pos hm 9 (by decide)]
  exact fun h => h

theorem fourLift {m : Nat} (hm : 10 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    (h k : C) (hh : Absent w h) (hk : Absent w k) (he : fourOK h k) :
    ∃ i : Fin m, Hit w h i ∨ Hit w k i := by
  have hw := he (w (pos hm 0)) (w (pos hm 1)) (w (pos hm 2)) (w (pos hm 3))
    (adj hm w hp 0 (by decide)) (adj hm w hp 1 (by decide)) (adj hm w hp 2 (by decide))
    ⟨hh (pos hm 0),hk (pos hm 0)⟩ ⟨hh (pos hm 1),hk (pos hm 1)⟩ ⟨hh (pos hm 2),hk (pos hm 2)⟩ ⟨hh (pos hm 3),hk (pos hm 3)⟩
  rcases hw with hw | hw | hw | hw
  · exact ⟨pos hm 0, hit0 hm w h k hw⟩
  · exact ⟨pos hm 1, hit1 hm w h k hw⟩
  · exact ⟨pos hm 2, hit2 hm w h k hw⟩
  · exact ⟨pos hm 3, hit3 hm w h k hw⟩

theorem threeALift {m : Nat} (hm : 10 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    (h k : C) (hh : Absent w h) (hk : Absent w k) (he : threeAOK h k) :
    ∃ i : Fin m, Hit w h i ∨ Hit w k i := by
  have hw := he (w (pos hm 4)) (w (pos hm 5)) (w (pos hm 6))
    (adj hm w hp 4 (by decide)) (adj hm w hp 5 (by decide))
    ⟨hh (pos hm 4),hk (pos hm 4)⟩ ⟨hh (pos hm 5),hk (pos hm 5)⟩ ⟨hh (pos hm 6),hk (pos hm 6)⟩
  rcases hw with hw | hw | hw
  · exact ⟨pos hm 4, hit4 hm w h k hw⟩
  · exact ⟨pos hm 5, hit5 hm w h k hw⟩
  · exact ⟨pos hm 6, hit6 hm w h k hw⟩

theorem threeBLift {m : Nat} (hm : 10 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    (h k : C) (hh : Absent w h) (hk : Absent w k) (he : threeBOK h k) :
    ∃ i : Fin m, Hit w h i ∨ Hit w k i := by
  have hw := he (w (pos hm 7)) (w (pos hm 8)) (w (pos hm 9))
    (adj hm w hp 7 (by decide)) (adj hm w hp 8 (by decide))
    ⟨hh (pos hm 7),hk (pos hm 7)⟩ ⟨hh (pos hm 8),hk (pos hm 8)⟩ ⟨hh (pos hm 9),hk (pos hm 9)⟩
  rcases hw with hw | hw | hw
  · exact ⟨pos hm 7, hit7 hm w h k hw⟩
  · exact ⟨pos hm 8, hit8 hm w h k hw⟩
  · exact ⟨pos hm 9, hit9 hm w h k hw⟩

theorem ordered_pair_separation {m : Nat} (hm : 10 ≤ m) (w : Fin m → C)
    (hp : ProperRim w) (h k : C) (hn : h.val < k.val) (hh : Absent w h) (hk : Absent w k) :
    ∃ i : Fin m, Hit w h i ∨ Hit w k i := by
  rcases pair_cover h k hn with e | e | e
  · exact fourLift hm w hp h k hh hk (fourCoverage h k e)
  · exact threeALift hm w hp h k hh hk (threeACoverage h k e)
  · exact threeBLift hm w hp h k hh hk (threeBCoverage h k e)

theorem pair_separation {m : Nat} (hm : 10 ≤ m) (w : Fin m → C)
    (hp : ProperRim w) (h k : C) (hn : h ≠ k) (hh : Absent w h) (hk : Absent w k) :
    ∃ i : Fin m, Hit w h i ∨ Hit w k i := by
  have neq : h.val ≠ k.val := fun e => hn (Fin.ext e)
  rcases Nat.lt_or_gt_of_ne neq with hl | hr
  · exact ordered_pair_separation hm w hp h k hl hh hk
  · obtain ⟨i,hi⟩ := ordered_pair_separation hm w hp k h hr hk hh
    exact ⟨i,hi.symm⟩

def Bad {m : Nat} (w : Fin m → C) (h : C) : Prop := Absent w h ∧ ∀ i, ¬Hit w h i
noncomputable def hubGuess {m : Nat} (w : Fin m → C) : C := by
  classical
  exact if h : ∃ x, Bad w x then Classical.choose h else 0

theorem bad_unique {m : Nat} (hm : 10 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    {h k : C} (hh : Bad w h) (hk : Bad w k) : h = k := by
  by_cases hn : h = k
  · exact hn
  · obtain ⟨i,hi⟩ := pair_separation hm w hp h k hn hh.1 hk.1
    exact False.elim (hi.elim (hh.2 i) (hk.2 i))

theorem wheel10_eight_winning {m : Nat} (hm : 10 ≤ m) (w : Fin m → C) (hp : ProperRim w)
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
theorem wheel_strategy (m : Nat) (hm : 10 ≤ m) :
    ∃ r : Fin m → C → C → C → C, ∃ hub : (Fin m → C) → C,
      ∀ (w : Fin m → C) (h : C), ProperRim w → Absent w h →
        hub w = h ∨ ∃ i, r i h (w (prev i)) (w (next i)) = w i := by
  exact ⟨rimGuess,hubGuess,fun w h hp ha => wheel10_eight_winning hm w hp h ha⟩


#print axioms fourCoverage
#print axioms threeACoverage
#print axioms threeBCoverage
#print axioms pair_cover
#print axioms pair_separation
#print axioms wheel_strategy
end Wheel10EightAgent110
