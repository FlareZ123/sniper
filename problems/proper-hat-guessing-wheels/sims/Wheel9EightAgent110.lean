import Std

/-! Eight-colour proper wheel with at least nine rim vertices. The three
consecutive path blocks separate all 28 pairs, with 10+9+9 pairs respectively.
The literal finite checks use kernel decide. No SAT solver is trusted. -/
namespace Wheel9EightAgent110
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev C := Fin 8
abbrev B := Fin 9

def codeRows : Array (Array Nat) := #[
  #[2667432, 8489862, 11791931, 10518572, 7311230, 2097686, 8628474, 1139996],
  #[11268024, 9170816, 9694776, 9052584, 13340240, 8923248, 2192144, 666032, 7073664, 9170822, 7597574, 9052546, 7049094, 6846914, 4292356, 665986, 6658616, 11647492, 11569723, 11567164, 2916923, 6555673, 2145852, 1149468, 2875752, 10739718, 10739758, 11018284, 2850862, 2105396, 2334764, 74156, 7111544, 10586950, 10684981, 10518570, 7111214, 6292018, 2130490, 789098, 2654128, 8400774, 1073214, 9445799, 2625086, 2123798, 2129428, 551316, 6528872, 8519495, 6327855, 10506554, 10718971, 6295322, 8436202, 101146, 367528, 121730, 35374, 33068, 360985, 540, 45164, 101277],
  #[7401048, 7060994, 3441180, 2687382, 10519082, 8419750, 10730299, 637870],
  #[4046816, 677316, 13508132, 4755940, 14421421, 14421377, 4216045, 1344705],
  #[6874336, 4845504, 7126048, 4755936, 13929880, 12860816, 4430560, 824736, 14637312, 4351172, 8280582, 4915204, 13372803, 8152454, 4348163, 21892, 14473256, 14551556, 4083750, 135204, 1346049, 3959815, 154148, 1313316, 14471464, 4874564, 4083751, 5443841, 12615725, 14422084, 4346157, 1347937, 14520232, 13471685, 4034102, 13107701, 13897133, 3933686, 102381, 525741, 4732152, 4719815, 7081473, 4719041, 13373123, 4732353, 12031, 787457, 6337784, 6522055, 6331905, 4545, 32795, 2110913, 102363, 1113, 743720, 207109, 887809, 659764, 985974, 277905, 108845, 924073],
  #[4775352, 13208964, 1989668, 12718573, 99821, 7083223, 4243137, 924196],
  #[11951568, 12055747, 9572359, 11788405, 14484057, 4464642, 8647257, 1072550],
  #[13725280, 9594048, 9575472, 10981872, 2395608, 14447320, 8548952, 1270488, 11624256, 11259907, 11951619, 14512453, 1836354, 6057986, 4452677, 598019, 9436208, 9691139, 9694259, 495671, 265247, 14446617, 8646681, 1269787, 11788656, 11788290, 11788293, 12046807, 1311191, 6057986, 29013, 1138690, 12029528, 12025858, 11995651, 1507433, 459613, 262682, 230111, 1507866, 13657184, 9461954, 9462323, 6033521, 14419154, 14423250, 8393938, 1074402, 10638456, 10627589, 10637885, 10735697, 4260673, 4203009, 4346433, 74241, 349536, 1462467, 1462811, 332101, 263509, 532673, 151873, 1384643],
  #[5334232, 6123842, 1270275, 5332997, 11501917, 10255473, 4215523, 398386]
]
def guess (i : B) (h a b : C) : C :=
  let row := codeRows.getD i.val #[]
  let idx := if i.val == 0 || i.val == 3 || i.val == 6 then b.val
    else if i.val == 2 || i.val == 5 || i.val == 8 then a.val
    else 8*a.val+b.val
  Fin.ofNat 8 ((row.getD idx 0) / (8^h.val) % 8)

def allowed (h k x : C) : Prop := x ≠ h ∧ x ≠ k
instance (h k x : C) : Decidable (allowed h k x) := inferInstanceAs (Decidable (_ ∧ _))
def pairHit (i : B) (h k a b x : C) : Prop := guess i h a b = x ∨ guess i k a b = x
instance (i : B) (h k a b x : C) : Decidable (pairHit i h k a b x) := inferInstanceAs (Decidable (_ ∨ _))

def three0OK (h k : C) : Prop := ∀ a b c : C,
    a ≠ b → b ≠ c → allowed h k a → allowed h k b → allowed h k c →
    pairHit 0 h k 0 b a ∨
    pairHit 1 h k a c b ∨
    pairHit 2 h k b 0 c
instance (h k : C) : Decidable (three0OK h k) := by unfold three0OK; infer_instance
theorem three0_2_3 : three0OK 2 3 := by decide
theorem three0_0_1 : three0OK 0 1 := by decide
theorem three0_4_5 : three0OK 4 5 := by decide
theorem three0_6_7 : three0OK 6 7 := by decide
theorem three0_1_4 : three0OK 1 4 := by decide
theorem three0_2_7 : three0OK 2 7 := by decide
theorem three0_0_5 : three0OK 0 5 := by decide
theorem three0_5_6 : three0OK 5 6 := by decide
theorem three0_3_6 : three0OK 3 6 := by decide
theorem three0_0_7 : three0OK 0 7 := by decide
def three0Edge (h k : C) : Prop :=
    (h = 2 ∧ k = 3) ∨
    (h = 0 ∧ k = 1) ∨
    (h = 4 ∧ k = 5) ∨
    (h = 6 ∧ k = 7) ∨
    (h = 1 ∧ k = 4) ∨
    (h = 2 ∧ k = 7) ∨
    (h = 0 ∧ k = 5) ∨
    (h = 5 ∧ k = 6) ∨
    (h = 3 ∧ k = 6) ∨
    (h = 0 ∧ k = 7)
instance (h k : C) : Decidable (three0Edge h k) := by unfold three0Edge; infer_instance
theorem three0Coverage (h k : C) (he : three0Edge h k) : three0OK h k := by
  rcases he with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact three0_2_3
  · exact three0_0_1
  · exact three0_4_5
  · exact three0_6_7
  · exact three0_1_4
  · exact three0_2_7
  · exact three0_0_5
  · exact three0_5_6
  · exact three0_3_6
  · exact three0_0_7

def threeAOK (h k : C) : Prop := ∀ a b c : C,
    a ≠ b → b ≠ c → allowed h k a → allowed h k b → allowed h k c →
    pairHit 3 h k 0 b a ∨
    pairHit 4 h k a c b ∨
    pairHit 5 h k b 0 c
instance (h k : C) : Decidable (threeAOK h k) := by unfold threeAOK; infer_instance
theorem threeA_1_3 : threeAOK 1 3 := by decide
theorem threeA_0_2 : threeAOK 0 2 := by decide
theorem threeA_5_7 : threeAOK 5 7 := by decide
theorem threeA_4_6 : threeAOK 4 6 := by decide
theorem threeA_0_3 : threeAOK 0 3 := by decide
theorem threeA_4_7 : threeAOK 4 7 := by decide
theorem threeA_1_2 : threeAOK 1 2 := by decide
theorem threeA_1_6 : threeAOK 1 6 := by decide
theorem threeA_2_5 : threeAOK 2 5 := by decide
def threeAEdge (h k : C) : Prop :=
    (h = 1 ∧ k = 3) ∨
    (h = 0 ∧ k = 2) ∨
    (h = 5 ∧ k = 7) ∨
    (h = 4 ∧ k = 6) ∨
    (h = 0 ∧ k = 3) ∨
    (h = 4 ∧ k = 7) ∨
    (h = 1 ∧ k = 2) ∨
    (h = 1 ∧ k = 6) ∨
    (h = 2 ∧ k = 5)
instance (h k : C) : Decidable (threeAEdge h k) := by unfold threeAEdge; infer_instance
theorem threeACoverage (h k : C) (he : threeAEdge h k) : threeAOK h k := by
  rcases he with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact threeA_1_3
  · exact threeA_0_2
  · exact threeA_5_7
  · exact threeA_4_6
  · exact threeA_0_3
  · exact threeA_4_7
  · exact threeA_1_2
  · exact threeA_1_6
  · exact threeA_2_5

def threeBOK (h k : C) : Prop := ∀ a b c : C,
    a ≠ b → b ≠ c → allowed h k a → allowed h k b → allowed h k c →
    pairHit 6 h k 0 b a ∨
    pairHit 7 h k a c b ∨
    pairHit 8 h k b 0 c
instance (h k : C) : Decidable (threeBOK h k) := by unfold threeBOK; infer_instance
theorem threeB_0_4 : threeBOK 0 4 := by decide
theorem threeB_1_5 : threeBOK 1 5 := by decide
theorem threeB_2_6 : threeBOK 2 6 := by decide
theorem threeB_3_7 : threeBOK 3 7 := by decide
theorem threeB_2_4 : threeBOK 2 4 := by decide
theorem threeB_0_6 : threeBOK 0 6 := by decide
theorem threeB_1_7 : threeBOK 1 7 := by decide
theorem threeB_3_5 : threeBOK 3 5 := by decide
theorem threeB_3_4 : threeBOK 3 4 := by decide
def threeBEdge (h k : C) : Prop :=
    (h = 0 ∧ k = 4) ∨
    (h = 1 ∧ k = 5) ∨
    (h = 2 ∧ k = 6) ∨
    (h = 3 ∧ k = 7) ∨
    (h = 2 ∧ k = 4) ∨
    (h = 0 ∧ k = 6) ∨
    (h = 1 ∧ k = 7) ∨
    (h = 3 ∧ k = 5) ∨
    (h = 3 ∧ k = 4)
instance (h k : C) : Decidable (threeBEdge h k) := by unfold threeBEdge; infer_instance
theorem threeBCoverage (h k : C) (he : threeBEdge h k) : threeBOK h k := by
  rcases he with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact threeB_0_4
  · exact threeB_1_5
  · exact threeB_2_6
  · exact threeB_3_7
  · exact threeB_2_4
  · exact threeB_0_6
  · exact threeB_1_7
  · exact threeB_3_5
  · exact threeB_3_4

theorem pair_cover : ∀ h k : C, h.val < k.val → three0Edge h k ∨ threeAEdge h k ∨ threeBEdge h k := by decide

-- Literal cyclic neighbourhoods and the three consecutive blocks.
def prev {m : Nat} (i : Fin m) : Fin m :=
  if h : i.val = 0 then ⟨m-1, by omega⟩ else ⟨i.val-1, by omega⟩
def next {m : Nat} (i : Fin m) : Fin m :=
  if h : i.val+1 < m then ⟨i.val+1,h⟩ else ⟨0,by omega⟩
def ProperRim {m : Nat} (w : Fin m → C) : Prop := ∀ i, w i ≠ w (next i)
def Absent {m : Nat} (w : Fin m → C) (h : C) : Prop := ∀ i, w i ≠ h

def pos {m : Nat} (hm : 9 ≤ m) (j : B) : Fin m := ⟨j.val, by omega⟩
def rimGuess {m : Nat} (i : Fin m) (h a b : C) : C :=
  if hi : i.val < 9 then guess ⟨i.val,hi⟩ h a b else 0

theorem next_pos {m : Nat} (hm : 9 ≤ m) (j : B) (hj : j.val < 8) :
    next (pos hm j) = pos hm ⟨j.val+1,by omega⟩ := by
  have hlt : (pos hm j).val+1 < m := by change j.val+1 < m; omega
  apply Fin.ext
  simp only [next,dite_eq_left hlt]
  rfl

theorem prev_pos {m : Nat} (hm : 9 ≤ m) (j : B) (hj : 0 < j.val) :
    prev (pos hm j) = pos hm ⟨j.val-1,by omega⟩ := by
  have hn : (pos hm j).val ≠ 0 := by change j.val ≠ 0; omega
  apply Fin.ext
  simp only [prev,dite_eq_right hn]
  rfl

def Hit {m : Nat} (w : Fin m → C) (h : C) (i : Fin m) : Prop :=
  rimGuess i h (w (prev i)) (w (next i)) = w i

theorem adj {m : Nat} (hm : 9 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    (j : B) (hj : j.val < 8) : w (pos hm j) ≠ w (pos hm ⟨j.val+1,by omega⟩) := by
  have h := hp (pos hm j)
  rw [next_pos hm j hj] at h
  exact h

theorem hit0 {m : Nat} (hm : 9 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 0 h k 0 (w (pos hm 1)) (w (pos hm 0)) →
      Hit w h (pos hm 0) ∨ Hit w k (pos hm 0) := by
  unfold pairHit Hit
  change _ → (guess 0 h (w (prev (pos hm 0))) (w (next (pos hm 0))) = _ ∨
    guess 0 k (w (prev (pos hm 0))) (w (next (pos hm 0))) = _ )
  rw [next_pos hm 0 (by decide)]
  exact fun h => h

theorem hit1 {m : Nat} (hm : 9 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 1 h k (w (pos hm 0)) (w (pos hm 2)) (w (pos hm 1)) →
      Hit w h (pos hm 1) ∨ Hit w k (pos hm 1) := by
  unfold pairHit Hit
  change _ → (guess 1 h (w (prev (pos hm 1))) (w (next (pos hm 1))) = _ ∨
    guess 1 k (w (prev (pos hm 1))) (w (next (pos hm 1))) = _ )
  rw [prev_pos hm 1 (by decide)]
  rw [next_pos hm 1 (by decide)]
  exact fun h => h

theorem hit2 {m : Nat} (hm : 9 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 2 h k (w (pos hm 1)) 0 (w (pos hm 2)) →
      Hit w h (pos hm 2) ∨ Hit w k (pos hm 2) := by
  unfold pairHit Hit
  change _ → (guess 2 h (w (prev (pos hm 2))) (w (next (pos hm 2))) = _ ∨
    guess 2 k (w (prev (pos hm 2))) (w (next (pos hm 2))) = _ )
  rw [prev_pos hm 2 (by decide)]
  exact fun h => h

theorem hit3 {m : Nat} (hm : 9 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 3 h k 0 (w (pos hm 4)) (w (pos hm 3)) →
      Hit w h (pos hm 3) ∨ Hit w k (pos hm 3) := by
  unfold pairHit Hit
  change _ → (guess 3 h (w (prev (pos hm 3))) (w (next (pos hm 3))) = _ ∨
    guess 3 k (w (prev (pos hm 3))) (w (next (pos hm 3))) = _ )
  rw [next_pos hm 3 (by decide)]
  exact fun h => h

theorem hit4 {m : Nat} (hm : 9 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 4 h k (w (pos hm 3)) (w (pos hm 5)) (w (pos hm 4)) →
      Hit w h (pos hm 4) ∨ Hit w k (pos hm 4) := by
  unfold pairHit Hit
  change _ → (guess 4 h (w (prev (pos hm 4))) (w (next (pos hm 4))) = _ ∨
    guess 4 k (w (prev (pos hm 4))) (w (next (pos hm 4))) = _ )
  rw [prev_pos hm 4 (by decide)]
  rw [next_pos hm 4 (by decide)]
  exact fun h => h

theorem hit5 {m : Nat} (hm : 9 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 5 h k (w (pos hm 4)) 0 (w (pos hm 5)) →
      Hit w h (pos hm 5) ∨ Hit w k (pos hm 5) := by
  unfold pairHit Hit
  change _ → (guess 5 h (w (prev (pos hm 5))) (w (next (pos hm 5))) = _ ∨
    guess 5 k (w (prev (pos hm 5))) (w (next (pos hm 5))) = _ )
  rw [prev_pos hm 5 (by decide)]
  exact fun h => h

theorem hit6 {m : Nat} (hm : 9 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 6 h k 0 (w (pos hm 7)) (w (pos hm 6)) →
      Hit w h (pos hm 6) ∨ Hit w k (pos hm 6) := by
  unfold pairHit Hit
  change _ → (guess 6 h (w (prev (pos hm 6))) (w (next (pos hm 6))) = _ ∨
    guess 6 k (w (prev (pos hm 6))) (w (next (pos hm 6))) = _ )
  rw [next_pos hm 6 (by decide)]
  exact fun h => h

theorem hit7 {m : Nat} (hm : 9 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 7 h k (w (pos hm 6)) (w (pos hm 8)) (w (pos hm 7)) →
      Hit w h (pos hm 7) ∨ Hit w k (pos hm 7) := by
  unfold pairHit Hit
  change _ → (guess 7 h (w (prev (pos hm 7))) (w (next (pos hm 7))) = _ ∨
    guess 7 k (w (prev (pos hm 7))) (w (next (pos hm 7))) = _ )
  rw [prev_pos hm 7 (by decide)]
  rw [next_pos hm 7 (by decide)]
  exact fun h => h

theorem hit8 {m : Nat} (hm : 9 ≤ m) (w : Fin m → C) (h k : C) :
    pairHit 8 h k (w (pos hm 7)) 0 (w (pos hm 8)) →
      Hit w h (pos hm 8) ∨ Hit w k (pos hm 8) := by
  unfold pairHit Hit
  change _ → (guess 8 h (w (prev (pos hm 8))) (w (next (pos hm 8))) = _ ∨
    guess 8 k (w (prev (pos hm 8))) (w (next (pos hm 8))) = _ )
  rw [prev_pos hm 8 (by decide)]
  exact fun h => h

theorem three0Lift {m : Nat} (hm : 9 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    (h k : C) (hh : Absent w h) (hk : Absent w k) (he : three0OK h k) :
    ∃ i : Fin m, Hit w h i ∨ Hit w k i := by
  have hw := he (w (pos hm 0)) (w (pos hm 1)) (w (pos hm 2))
    (adj hm w hp 0 (by decide)) (adj hm w hp 1 (by decide))
    ⟨hh (pos hm 0),hk (pos hm 0)⟩ ⟨hh (pos hm 1),hk (pos hm 1)⟩ ⟨hh (pos hm 2),hk (pos hm 2)⟩
  rcases hw with hw | hw | hw
  · exact ⟨pos hm 0, hit0 hm w h k hw⟩
  · exact ⟨pos hm 1, hit1 hm w h k hw⟩
  · exact ⟨pos hm 2, hit2 hm w h k hw⟩

theorem threeALift {m : Nat} (hm : 9 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    (h k : C) (hh : Absent w h) (hk : Absent w k) (he : threeAOK h k) :
    ∃ i : Fin m, Hit w h i ∨ Hit w k i := by
  have hw := he (w (pos hm 3)) (w (pos hm 4)) (w (pos hm 5))
    (adj hm w hp 3 (by decide)) (adj hm w hp 4 (by decide))
    ⟨hh (pos hm 3),hk (pos hm 3)⟩ ⟨hh (pos hm 4),hk (pos hm 4)⟩ ⟨hh (pos hm 5),hk (pos hm 5)⟩
  rcases hw with hw | hw | hw
  · exact ⟨pos hm 3, hit3 hm w h k hw⟩
  · exact ⟨pos hm 4, hit4 hm w h k hw⟩
  · exact ⟨pos hm 5, hit5 hm w h k hw⟩

theorem threeBLift {m : Nat} (hm : 9 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    (h k : C) (hh : Absent w h) (hk : Absent w k) (he : threeBOK h k) :
    ∃ i : Fin m, Hit w h i ∨ Hit w k i := by
  have hw := he (w (pos hm 6)) (w (pos hm 7)) (w (pos hm 8))
    (adj hm w hp 6 (by decide)) (adj hm w hp 7 (by decide))
    ⟨hh (pos hm 6),hk (pos hm 6)⟩ ⟨hh (pos hm 7),hk (pos hm 7)⟩ ⟨hh (pos hm 8),hk (pos hm 8)⟩
  rcases hw with hw | hw | hw
  · exact ⟨pos hm 6, hit6 hm w h k hw⟩
  · exact ⟨pos hm 7, hit7 hm w h k hw⟩
  · exact ⟨pos hm 8, hit8 hm w h k hw⟩

theorem ordered_pair_separation {m : Nat} (hm : 9 ≤ m) (w : Fin m → C)
    (hp : ProperRim w) (h k : C) (hn : h.val < k.val) (hh : Absent w h) (hk : Absent w k) :
    ∃ i : Fin m, Hit w h i ∨ Hit w k i := by
  rcases pair_cover h k hn with e | e | e
  · exact three0Lift hm w hp h k hh hk (three0Coverage h k e)
  · exact threeALift hm w hp h k hh hk (threeACoverage h k e)
  · exact threeBLift hm w hp h k hh hk (threeBCoverage h k e)

theorem pair_separation {m : Nat} (hm : 9 ≤ m) (w : Fin m → C)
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

theorem bad_unique {m : Nat} (hm : 9 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    {h k : C} (hh : Bad w h) (hk : Bad w k) : h = k := by
  by_cases hn : h = k
  · exact hn
  · obtain ⟨i,hi⟩ := pair_separation hm w hp h k hn hh.1 hk.1
    exact False.elim (hi.elim (hh.2 i) (hk.2 i))

theorem wheel9_eight_winning {m : Nat} (hm : 9 ≤ m) (w : Fin m → C) (hp : ProperRim w)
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
theorem wheel_strategy (m : Nat) (hm : 9 ≤ m) :
    ∃ r : Fin m → C → C → C → C, ∃ hub : (Fin m → C) → C,
      ∀ (w : Fin m → C) (h : C), ProperRim w → Absent w h →
        hub w = h ∨ ∃ i, r i h (w (prev i)) (w (next i)) = w i := by
  exact ⟨rimGuess,hubGuess,fun w h hp ha => wheel9_eight_winning hm w hp h ha⟩


#print axioms three0Coverage
#print axioms threeACoverage
#print axioms threeBCoverage
#print axioms pair_cover
#print axioms pair_separation
#print axioms wheel_strategy
end Wheel9EightAgent110
