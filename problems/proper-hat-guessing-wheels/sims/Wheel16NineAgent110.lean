import Std

/-! Nine colours on every wheel with at least sixteen rim vertices.
A four-vertex shared path separates the nine edges of a hub Hamilton cycle.
Four relabelled blocks partition all missing pairs. Kernel decide checks the
literal local rules, not the discovery algorithm. -/
namespace Wheel16NineAgent110
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 2048
set_option synthInstance.maxHeartbeats 0
abbrev C := Fin 9
abbrev B := Fin 4

def codeRows : Array (Array Nat) := #[
  #[286918344, 262584997, 43584802, 53268833, 140419280, 149880568, 234559768, 217580064, 26498976],
  #[198685854, 286918281, 277114068, 179457183, 70745040, 276921360, 186642081, 47532222, 16695360, 198685791, 286918286, 262584349, 174352021, 242874371, 296548454, 172605337, 215711833, 2165618, 67918041, 286917638, 262584403, 43584802, 67906427, 296550694, 301432816, 47350814, 59, 48427362, 272268380, 262584403, 43585369, 53262272, 272097848, 301451770, 1548469, 56, 48421503, 87162725, 130734520, 43578808, 53268104, 140301182, 129141493, 1718326, 1594342, 62717589, 9585218, 143541586, 62710438, 53150006, 140301182, 148286245, 43066075, 20726218, 234432081, 224815583, 129320983, 172245970, 224803235, 138706859, 148345294, 215427892, 180839, 45272142, 259359251, 258490335, 174411100, 216359227, 129180777, 129213418, 216490774, 2346459, 26498970, 25409621, 14558928, 2480449, 25394761, 15416218, 431959, 1257169, 16695366],
  #[179195274, 198685791, 67918041, 179457093, 67907673, 62750637, 220122873, 45272142, 27741222, 298098549, 111503066, 286917638, 272268380, 242874938, 272117072, 225217991, 259834880, 25409621, 277114068, 301327050, 277114098, 262584403, 130734520, 296596621, 129320989, 262584399, 14529763, 179194698, 174352021, 4842091, 174352624, 43578808, 62710438, 301386160, 45271300, 391, 48424518, 111484517, 67906427, 87156343, 67912664, 53150006, 224803235, 1127836, 25394762, 276921369, 9570314, 276887379, 272097848, 143489827, 272102222, 138706859, 129180777, 15411808, 186602391, 172618783, 129245896, 172305592, 129141493, 172202959, 129246469, 129213418, 431959, 47532222, 216312529, 47531606, 173735317, 44647358, 43066075, 215414443, 44601349, 1257169, 16695360, 2165618, 14558918, 2165186, 1598014, 19136306, 180839, 2484487, 14529746],
  #[111503124, 277114692, 174352057, 67913393, 272220320, 130781743, 62670343, 215414444, 7008396]
]
def guess (i : B) (h a b : C) : C :=
  let row := codeRows.getD i.val #[]
  let idx := if i.val == 0 then b.val else if i.val == 3 then a.val else 9*a.val+b.val
  Fin.ofNat 9 ((row.getD idx 0) / (9^h.val) % 9)

def allowed (h k x : C) : Prop := x ≠ h ∧ x ≠ k
instance (h k x : C) : Decidable (allowed h k x) := inferInstanceAs (Decidable (_ ∧ _))
def pairHit (i : B) (h k a b x : C) : Prop := guess i h a b = x ∨ guess i k a b = x
instance (i : B) (h k a b x : C) : Decidable (pairHit i h k a b x) := inferInstanceAs (Decidable (_ ∨ _))
def succ (e : C) : C := Fin.ofNat 9 (e.val+1)
def FourOK (h k : C) : Prop := ∀ a b c d : C,
    a ≠ b → b ≠ c → c ≠ d →
    allowed h k a → allowed h k b → allowed h k c → allowed h k d →
    pairHit 0 h k 0 b a ∨ pairHit 1 h k a c b ∨ pairHit 2 h k b d c ∨ pairHit 3 h k c 0 d
instance (h k : C) : Decidable (FourOK h k) := by unfold FourOK; infer_instance

theorem edge0 : FourOK 0 1 := by decide
theorem edge1 : FourOK 1 2 := by decide
theorem edge2 : FourOK 2 3 := by decide
theorem edge3 : FourOK 3 4 := by decide
theorem edge4 : FourOK 4 5 := by decide
theorem edge5 : FourOK 5 6 := by decide
theorem edge6 : FourOK 6 7 := by decide
theorem edge7 : FourOK 7 8 := by decide
theorem edge8 : FourOK 8 0 := by decide
theorem edgeSep (e : C) : FourOK e (succ e) := by
  have he : e = 0 ∨ e = 1 ∨ e = 2 ∨ e = 3 ∨ e = 4 ∨ e = 5 ∨ e = 6 ∨ e = 7 ∨ e = 8 := (show ∀ x : C, x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 ∨ x = 5 ∨ x = 6 ∨ x = 7 ∨ x = 8 from by decide) e
  rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact edge0
  · exact edge1
  · exact edge2
  · exact edge3
  · exact edge4
  · exact edge5
  · exact edge6
  · exact edge7
  · exact edge8

def cycleRows : Array (Array Nat) := #[
  #[8, 0, 7, 1, 6, 2, 5, 3, 4],
  #[8, 1, 0, 2, 7, 3, 6, 4, 5],
  #[8, 2, 1, 3, 0, 4, 7, 5, 6],
  #[8, 3, 2, 4, 1, 5, 0, 6, 7]
]

def invRows : Array (Array Nat) := #[
  #[1, 3, 5, 7, 8, 6, 4, 2, 0],
  #[2, 1, 3, 5, 7, 8, 6, 4, 0],
  #[4, 2, 1, 3, 5, 7, 8, 6, 0],
  #[6, 4, 2, 1, 3, 5, 7, 8, 0]
]
def decode (t : B) (h : C) : C := Fin.ofNat 9 ((cycleRows.getD t.val #[]).getD h.val 0)
def encode (t : B) (h : C) : C := Fin.ofNat 9 ((invRows.getD t.val #[]).getD h.val 0)
theorem dec_enc : ∀ t : B, ∀ h : C, decode t (encode t h) = h := by decide
theorem enc_dec : ∀ t : B, ∀ h : C, encode t (decode t h) = h := by decide
theorem enc_inj (t : B) {a b : C} (h : encode t a = encode t b) : a = b := by
  have h' := congrArg (decode t) h
  simpa only [dec_enc] using h'
theorem pair_cover : ∀ h k : C, h ≠ k → ∃ t : B, ∃ e : C,
    (encode t h = e ∧ encode t k = succ e) ∨ (encode t k = e ∧ encode t h = succ e) := by decide

def blockGuess (t i : B) (h a b : C) : C :=
  decode t (guess i (encode t h) (encode t a) (encode t b))
def blockPairHit (t i : B) (h k a b x : C) : Prop :=
  blockGuess t i h a b = x ∨ blockGuess t i k a b = x

theorem lift0 (t : B) (h k l b x : C) :
    pairHit 0 (encode t h) (encode t k) 0 (encode t b) (encode t x) →
    blockPairHit t 0 h k l b x := by
  unfold pairHit blockPairHit blockGuess
  intro H
  rcases H with H | H
  · left
    change decode t (guess 0 (encode t h) 0 (encode t b)) = x
    rw [H,dec_enc]
  · right
    change decode t (guess 0 (encode t k) 0 (encode t b)) = x
    rw [H,dec_enc]
theorem liftMid (t i : B) (h k a b x : C) :
    pairHit i (encode t h) (encode t k) (encode t a) (encode t b) (encode t x) →
    blockPairHit t i h k a b x := by
  unfold pairHit blockPairHit blockGuess
  intro H
  rcases H with H | H
  · left; rw [H,dec_enc]
  · right; rw [H,dec_enc]
theorem lift3 (t : B) (h k a r x : C) :
    pairHit 3 (encode t h) (encode t k) (encode t a) 0 (encode t x) →
    blockPairHit t 3 h k a r x := by
  unfold pairHit blockPairHit blockGuess
  intro H
  rcases H with H | H
  · left
    change decode t (guess 3 (encode t h) (encode t a) 0) = x
    rw [H,dec_enc]
  · right
    change decode t (guess 3 (encode t k) (encode t a) 0) = x
    rw [H,dec_enc]

def prev {m : Nat} (i : Fin m) : Fin m :=
  if h : i.val = 0 then ⟨m-1, by omega⟩ else ⟨i.val-1, by omega⟩
def next {m : Nat} (i : Fin m) : Fin m :=
  if h : i.val+1 < m then ⟨i.val+1,h⟩ else ⟨0,by omega⟩
def ProperRim {m : Nat} (w : Fin m → C) : Prop := ∀ i, w i ≠ w (next i)
def Absent {m : Nat} (w : Fin m → C) (h : C) : Prop := ∀ i, w i ≠ h

def pos {m : Nat} (hm : 16 ≤ m) (t i : B) : Fin m := ⟨4*t.val+i.val, by omega⟩
def rimGuess {m : Nat} (i : Fin m) (h a b : C) : C :=
  if hi : i.val < 16 then blockGuess ⟨i.val/4,by omega⟩ ⟨i.val%4,by omega⟩ h a b else 0

theorem rimGuess_pos {m : Nat} (hm : 16 ≤ m) (t i : B) (h a b : C) :
    rimGuess (pos hm t i) h a b = blockGuess t i h a b := by
  unfold rimGuess
  have hh : (pos hm t i).val < 16 := by change 4*t.val+i.val < 16; omega
  rw [dite_eq_left hh]
  have t' : (⟨(pos hm t i).val/4,by omega⟩ : B) = t := by apply Fin.ext; change (4*t.val+i.val)/4=t.val; omega
  have i' : (⟨(pos hm t i).val%4,by omega⟩ : B) = i := by apply Fin.ext; change (4*t.val+i.val)%4=i.val; omega
  rw [t',i']

theorem next_pos {m : Nat} (hm : 16 ≤ m) (t i : B) (hi : i.val < 3) :
    next (pos hm t i) = pos hm t ⟨i.val+1,by omega⟩ := by
  have hlt : (pos hm t i).val+1 < m := by change 4*t.val+i.val+1 < m; omega
  apply Fin.ext
  simp only [next,dite_eq_left hlt]
  change 4*t.val+i.val+1 = 4*t.val+(i.val+1)
  omega

theorem prev_pos {m : Nat} (hm : 16 ≤ m) (t i : B) (hi : 0 < i.val) :
    prev (pos hm t i) = pos hm t ⟨i.val-1,by omega⟩ := by
  have hn : (pos hm t i).val ≠ 0 := by change 4*t.val+i.val ≠ 0; omega
  apply Fin.ext
  simp only [prev,dite_eq_right hn]
  change 4*t.val+i.val-1 = 4*t.val+(i.val-1)
  omega

def Hit {m : Nat} (w : Fin m → C) (h : C) (i : Fin m) : Prop :=
  rimGuess i h (w (prev i)) (w (next i)) = w i

theorem adj {m : Nat} (hm : 16 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    (t i : B) (hi : i.val < 3) : w (pos hm t i) ≠ w (pos hm t ⟨i.val+1,by omega⟩) := by
  have h := hp (pos hm t i)
  rw [next_pos hm t i hi] at h
  exact h

theorem blockLift {m : Nat} (hm : 16 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    (h k : C) (hh : Absent w h) (hk : Absent w k) (t : B × C)
    (he : encode t.1 h = t.2) (ke : encode t.1 k = succ t.2) :
    ∃ i : Fin m, Hit w h i ∨ Hit w k i := by
  let a := w (pos hm t.1 0)
  let b := w (pos hm t.1 1)
  let c := w (pos hm t.1 2)
  let d := w (pos hm t.1 3)
  have H := edgeSep t.2
  rw [← ke, ← he] at H
  have nei0 : encode t.1 a ≠ encode t.1 b := fun x => adj hm w hp t.1 0 (by decide) (enc_inj t.1 x)
  have nei1 : encode t.1 b ≠ encode t.1 c := fun x => adj hm w hp t.1 1 (by decide) (enc_inj t.1 x)
  have nei2 : encode t.1 c ≠ encode t.1 d := fun x => adj hm w hp t.1 2 (by decide) (enc_inj t.1 x)
  have ha (j : B) : allowed (encode t.1 h) (encode t.1 k) (encode t.1 (w (pos hm t.1 j))) :=
    ⟨fun x => hh (pos hm t.1 j) (enc_inj t.1 x), fun x => hk (pos hm t.1 j) (enc_inj t.1 x)⟩
  have H' := H (encode t.1 a) (encode t.1 b) (encode t.1 c) (encode t.1 d) nei0 nei1 nei2 (ha 0) (ha 1) (ha 2) (ha 3)
  rcases H' with H' | H' | H' | H'
  · refine ⟨pos hm t.1 0,?_⟩
    unfold Hit
    simp only [rimGuess_pos,next_pos hm t.1 0 (by decide)]
    exact lift0 t.1 h k _ b a H'
  · refine ⟨pos hm t.1 1,?_⟩
    unfold Hit
    simp only [rimGuess_pos,prev_pos hm t.1 1 (by decide),next_pos hm t.1 1 (by decide)]
    exact liftMid t.1 1 h k a c b H'
  · refine ⟨pos hm t.1 2,?_⟩
    unfold Hit
    simp only [rimGuess_pos,prev_pos hm t.1 2 (by decide),next_pos hm t.1 2 (by decide)]
    exact liftMid t.1 2 h k b d c H'
  · refine ⟨pos hm t.1 3,?_⟩
    unfold Hit
    simp only [rimGuess_pos,prev_pos hm t.1 3 (by decide)]
    exact lift3 t.1 h k c _ d H'

theorem pair_separation {m : Nat} (hm : 16 ≤ m) (w : Fin m → C)
    (hp : ProperRim w) (h k : C) (hn : h ≠ k) (hh : Absent w h) (hk : Absent w k) :
    ∃ i : Fin m, Hit w h i ∨ Hit w k i := by
  obtain ⟨t,e,he⟩ := pair_cover h k hn
  rcases he with ⟨he,ke⟩ | ⟨ke,he⟩
  · exact blockLift hm w hp h k hh hk (t,e) he ke
  · obtain ⟨i,hi⟩ := blockLift hm w hp k h hk hh (t,e) ke he
    exact ⟨i,hi.symm⟩

def Bad {m : Nat} (w : Fin m → C) (h : C) : Prop := Absent w h ∧ ∀ i, ¬Hit w h i
noncomputable def hubGuess {m : Nat} (w : Fin m → C) : C := by
  classical
  exact if h : ∃ x, Bad w x then Classical.choose h else 0

theorem bad_unique {m : Nat} (hm : 16 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    {h k : C} (hh : Bad w h) (hk : Bad w k) : h = k := by
  by_cases hn : h = k
  · exact hn
  · obtain ⟨i,hi⟩ := pair_separation hm w hp h k hn hh.1 hk.1
    exact False.elim (hi.elim (hh.2 i) (hk.2 i))

theorem wheel16_nine_winning {m : Nat} (hm : 16 ≤ m) (w : Fin m → C) (hp : ProperRim w)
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

theorem wheel_strategy (m : Nat) (hm : 16 ≤ m) :
    ∃ r : Fin m → C → C → C → C, ∃ hub : (Fin m → C) → C,
      ∀ (w : Fin m → C) (h : C), ProperRim w → Absent w h →
        hub w = h ∨ ∃ i, r i h (w (prev i)) (w (next i)) = w i := by
  exact ⟨rimGuess,hubGuess,fun w h hp ha => wheel16_nine_winning hm w hp h ha⟩

#print axioms edgeSep
#print axioms pair_cover
#print axioms blockLift
#print axioms pair_separation
#print axioms wheel_strategy
end Wheel16NineAgent110

