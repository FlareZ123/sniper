import Std

/-! Ten colours on every wheel with at least twenty-five rim vertices.
A five-vertex shared path separates C4 + C4 + K2 on the hub colours.
Five relabelled blocks partition all missing pairs. Kernel decide checks the
literal local rules, not the discovery algorithm. -/
namespace Wheel25TenAgent110
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 2048
set_option synthInstance.maxHeartbeats 0
abbrev C := Fin 10
abbrev B := Fin 5

def codeRows : Array (Array Nat) := #[
  #[1784162391, 5995756606, 784464003, 995250401, 7332908878, 1332022391, 7330228871, 5100906658, 10704406, 110406653],
  #[5552127751, 5225256622, 1334164191, 1114161491, 7332111171, 1332126691, 1331124491, 5114166651, 4114167741, 1551116651, 7552228822, 6550702302, 4334060004, 4004960008, 7332908808, 6332022302, 4330722302, 6004468802, 4004967707, 550800004, 7119198171, 6990000007, 1783434091, 781910008, 7783908078, 1993036091, 1780734091, 6100408061, 4010907047, 110800064, 7992121871, 6990700006, 780400001, 1781810496, 7782000878, 1992020691, 1780720491, 6100400861, 4010700746, 110800064, 5995117751, 5995706606, 1783300091, 1781800096, 783807703, 1993006691, 1000700091, 5001006651, 1707706, 551806653, 8992121181, 6990002302, 784064001, 784060401, 782008801, 6992022361, 4780022341, 6004068861, 4064401, 2361, 5991158851, 5990752302, 780434003, 780010409, 908803, 990032301, 4780732342, 5000418852, 914407, 550412353, 5915158851, 5905652302, 1304460093, 1104960096, 3908803, 1903032391, 1000032392, 5104468852, 900006, 501412353, 5195157751, 5095652302, 1034360091, 1014960096, 3907703, 1093032391, 1000232391, 5000200051, 14967706, 51012353, 1552128871, 550600002, 784360041, 784860046, 782808873, 2022361, 780222341, 4268861, 4067746, 550802363],
  #[1554167791, 5332226622, 1554166191, 1552121691, 5332116651, 1224167791, 5331127751, 1314165591, 6134167761, 1553136651, 4554267722, 220404403, 554464003, 552820404, 220908803, 7224068802, 7220908808, 4004968808, 4967704, 550800003, 4781117141, 993434003, 789494003, 789890004, 331908003, 7991018071, 7330918078, 4301918048, 31917004, 783834003, 4781111741, 990700406, 789790001, 789890401, 110700806, 7991010871, 7110800871, 4100800846, 10600701, 780800407, 1551117791, 990605503, 1995300091, 1995800091, 110605503, 1991007791, 5000807751, 1100805596, 10607701, 550805503, 4784162341, 4332026602, 4784066041, 4782020641, 6332008861, 8224062381, 8330022381, 4304068841, 6034062361, 783036641, 4551112341, 990704404, 990754004, 990450402, 908807, 8990012381, 8110902382, 4100908842, 10902304, 550704402, 1511112391, 5900406603, 1905456093, 1905450692, 5100906653, 1901012391, 5100902352, 1100905592, 6000902364, 500306652, 1151112391, 5090706606, 1095756091, 1095250691, 5010706656, 1091012391, 5010202351, 1000605592, 6010602361, 50706652, 1784167741, 332720006, 784764001, 782220401, 332708806, 224068871, 330228871, 304668842, 34667701, 783734402],
  #[5552127751, 5553236622, 5553131151, 5552121151, 6332117761, 6332127761, 5331127751, 5112126651, 6112127761, 1553136651, 8992222322, 4993736604, 4993938004, 4992020809, 6332908807, 6332028802, 4330928807, 4902926604, 4092726604, 3730004, 1789197191, 4789090004, 1990404091, 789890001, 1780807091, 1000007091, 4780807041, 1900804094, 4090407041, 780800044, 1552121791, 4005750006, 550000006, 1552820496, 1220800797, 1220000791, 4220800747, 1200800496, 4020700746, 550800047, 5119118851, 5993706606, 5993908056, 5991900856, 6331908867, 6331008861, 5000908857, 5901906656, 6091700066, 331006657, 8784162381, 784062302, 4068001, 781010801, 8781002381, 114068801, 8780012381, 104060001, 14062301, 781012301, 5111197751, 990335502, 990935003, 990910502, 7000900072, 330017701, 5330917753, 900915502, 90017703, 330315502, 1514162391, 4504662303, 1504664093, 1501810496, 1001002398, 1104060091, 4000812343, 1104864496, 4000602343, 501812343, 1154162391, 54462302, 1054460091, 1051210091, 1001202391, 1014060091, 12301, 1000400092, 14462301, 51412302, 1784161181, 784360002, 4368041, 780200841, 780208861, 4068861, 780308841, 4066642, 4366641, 780306642],
  #[4331116641, 6220908807, 5991817056, 5780700754, 993605503, 4784068841, 990932304, 1502322392, 1052227791, 554868861]
]
def guess (i : B) (h a b : C) : C :=
  let row := codeRows.getD i.val #[]
  let idx := if i.val == 0 then b.val else if i.val == 4 then a.val else 10*a.val+b.val
  Fin.ofNat 10 ((row.getD idx 0) / (10^h.val) % 10)

def allowed (h k x : C) : Prop := x ≠ h ∧ x ≠ k
instance (h k x : C) : Decidable (allowed h k x) := inferInstanceAs (Decidable (_ ∧ _))
def pairHit (i : B) (h k a b x : C) : Prop := guess i h a b = x ∨ guess i k a b = x
instance (i : B) (h k a b x : C) : Decidable (pairHit i h k a b x) := inferInstanceAs (Decidable (_ ∨ _))
def FiveSides (h k : C) : Prop := ∀ b c d : C,
    b ≠ c → c ≠ d → allowed h k b → allowed h k c → allowed h k d →
    pairHit 2 h k b d c ∨
    (∀ a : C, a ≠ b → allowed h k a → pairHit 0 h k 0 b a ∨ pairHit 1 h k a c b) ∨
    (∀ e : C, d ≠ e → allowed h k e → pairHit 3 h k c e d ∨ pairHit 4 h k d 0 e)
instance (h k : C) : Decidable (FiveSides h k) := by unfold FiveSides; infer_instance

def FiveOK (h k : C) : Prop := ∀ a b c d e : C,
    a ≠ b → b ≠ c → c ≠ d → d ≠ e →
    allowed h k a → allowed h k b → allowed h k c → allowed h k d → allowed h k e →
    pairHit 0 h k 0 b a ∨ pairHit 1 h k a c b ∨ pairHit 2 h k b d c ∨ pairHit 3 h k c e d ∨ pairHit 4 h k d 0 e

theorem sides_ok (h k : C) (H : FiveSides h k) : FiveOK h k := by
  intro a b c d e hab hbc hcd hde ha hb hc hd he
  rcases H b c d hbc hcd hb hc hd with Hm | Hl | Hr
  · exact Or.inr (Or.inr (Or.inl Hm))
  · rcases Hl a hab ha with H0 | H1
    · exact Or.inl H0
    · exact Or.inr (Or.inl H1)
  · rcases Hr e hde he with H3 | H4
    · exact Or.inr (Or.inr (Or.inr (Or.inl H3)))
    · exact Or.inr (Or.inr (Or.inr (Or.inr H4)))

abbrev E := Fin 9
def edgeA (e : E) : C := Fin.ofNat 10 ((#[0, 1, 1, 9, 9, 4, 4, 6, 6] : Array Nat).getD e.val 0)
def edgeB (e : E) : C := Fin.ofNat 10 ((#[5, 2, 3, 2, 3, 7, 8, 7, 8] : Array Nat).getD e.val 0)
theorem edge0 : FiveSides 0 5 := by decide
theorem edge1 : FiveSides 1 2 := by decide
theorem edge2 : FiveSides 1 3 := by decide
theorem edge3 : FiveSides 9 2 := by decide
theorem edge4 : FiveSides 9 3 := by decide
theorem edge5 : FiveSides 4 7 := by decide
theorem edge6 : FiveSides 4 8 := by decide
theorem edge7 : FiveSides 6 7 := by decide
theorem edge8 : FiveSides 6 8 := by decide
theorem edgeSep (e : E) : FiveOK (edgeA e) (edgeB e) := by
  have he : e = 0 ∨ e = 1 ∨ e = 2 ∨ e = 3 ∨ e = 4 ∨ e = 5 ∨ e = 6 ∨ e = 7 ∨ e = 8 := (show ∀ x : E, x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 ∨ x = 5 ∨ x = 6 ∨ x = 7 ∨ x = 8 from by decide) e
  rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact sides_ok 0 5 edge0
  · exact sides_ok 1 2 edge1
  · exact sides_ok 1 3 edge2
  · exact sides_ok 9 2 edge3
  · exact sides_ok 9 3 edge4
  · exact sides_ok 4 7 edge5
  · exact sides_ok 4 8 edge6
  · exact sides_ok 6 7 edge7
  · exact sides_ok 6 8 edge8

def cycleRows : Array (Array Nat) := #[
  #[0, 1, 2, 3, 4, 5, 6, 7, 8, 9],
  #[1, 2, 3, 4, 0, 6, 7, 8, 9, 5],
  #[2, 3, 4, 0, 1, 7, 8, 9, 5, 6],
  #[3, 4, 0, 1, 2, 8, 9, 5, 6, 7],
  #[4, 0, 1, 2, 3, 9, 5, 6, 7, 8]
]

def invRows : Array (Array Nat) := #[
  #[0, 1, 2, 3, 4, 5, 6, 7, 8, 9],
  #[4, 0, 1, 2, 3, 9, 5, 6, 7, 8],
  #[3, 4, 0, 1, 2, 8, 9, 5, 6, 7],
  #[2, 3, 4, 0, 1, 7, 8, 9, 5, 6],
  #[1, 2, 3, 4, 0, 6, 7, 8, 9, 5]
]

def decode (t : B) (h : C) : C := Fin.ofNat 10 ((cycleRows.getD t.val #[]).getD h.val 0)
def encode (t : B) (h : C) : C := Fin.ofNat 10 ((invRows.getD t.val #[]).getD h.val 0)
theorem dec_enc : ∀ t : B, ∀ h : C, decode t (encode t h) = h := by decide
theorem enc_dec : ∀ t : B, ∀ h : C, encode t (decode t h) = h := by decide
theorem enc_inj (t : B) {a b : C} (h : encode t a = encode t b) : a = b := by
  have h' := congrArg (decode t) h
  simpa only [dec_enc] using h'
theorem pair_cover : ∀ h k : C, h ≠ k → ∃ t : B, ∃ e : E,
    (encode t h = edgeA e ∧ encode t k = edgeB e) ∨ (encode t k = edgeA e ∧ encode t h = edgeB e) := by decide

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
theorem lift4 (t : B) (h k a r x : C) :
    pairHit 4 (encode t h) (encode t k) (encode t a) 0 (encode t x) →
    blockPairHit t 4 h k a r x := by
  unfold pairHit blockPairHit blockGuess
  intro H
  rcases H with H | H
  · left
    change decode t (guess 4 (encode t h) (encode t a) 0) = x
    rw [H,dec_enc]
  · right
    change decode t (guess 4 (encode t k) (encode t a) 0) = x
    rw [H,dec_enc]

def prev {m : Nat} (i : Fin m) : Fin m :=
  if h : i.val = 0 then ⟨m-1, by omega⟩ else ⟨i.val-1, by omega⟩
def next {m : Nat} (i : Fin m) : Fin m :=
  if h : i.val+1 < m then ⟨i.val+1,h⟩ else ⟨0,by omega⟩
def ProperRim {m : Nat} (w : Fin m → C) : Prop := ∀ i, w i ≠ w (next i)
def Absent {m : Nat} (w : Fin m → C) (h : C) : Prop := ∀ i, w i ≠ h

def pos {m : Nat} (hm : 25 ≤ m) (t i : B) : Fin m := ⟨5*t.val+i.val, by omega⟩
def rimGuess {m : Nat} (i : Fin m) (h a b : C) : C :=
  if hi : i.val < 25 then blockGuess ⟨i.val/5,by omega⟩ ⟨i.val%5,by omega⟩ h a b else 0

theorem rimGuess_pos {m : Nat} (hm : 25 ≤ m) (t i : B) (h a b : C) :
    rimGuess (pos hm t i) h a b = blockGuess t i h a b := by
  unfold rimGuess
  have hh : (pos hm t i).val < 25 := by change 5*t.val+i.val < 25; omega
  rw [dite_eq_left hh]
  have t' : (⟨(pos hm t i).val/5,by omega⟩ : B) = t := by apply Fin.ext; change (5*t.val+i.val)/5=t.val; omega
  have i' : (⟨(pos hm t i).val%5,by omega⟩ : B) = i := by apply Fin.ext; change (5*t.val+i.val)%5=i.val; omega
  rw [t',i']

theorem next_pos {m : Nat} (hm : 25 ≤ m) (t i : B) (hi : i.val < 4) :
    next (pos hm t i) = pos hm t ⟨i.val+1,by omega⟩ := by
  have hlt : (pos hm t i).val+1 < m := by change 5*t.val+i.val+1 < m; omega
  apply Fin.ext
  simp only [next,dite_eq_left hlt]
  change 5*t.val+i.val+1 = 5*t.val+(i.val+1)
  omega

theorem prev_pos {m : Nat} (hm : 25 ≤ m) (t i : B) (hi : 0 < i.val) :
    prev (pos hm t i) = pos hm t ⟨i.val-1,by omega⟩ := by
  have hn : (pos hm t i).val ≠ 0 := by change 5*t.val+i.val ≠ 0; omega
  apply Fin.ext
  simp only [prev,dite_eq_right hn]
  change 5*t.val+i.val-1 = 5*t.val+(i.val-1)
  omega

def Hit {m : Nat} (w : Fin m → C) (h : C) (i : Fin m) : Prop :=
  rimGuess i h (w (prev i)) (w (next i)) = w i

theorem adj {m : Nat} (hm : 25 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    (t i : B) (hi : i.val < 4) : w (pos hm t i) ≠ w (pos hm t ⟨i.val+1,by omega⟩) := by
  have h := hp (pos hm t i)
  rw [next_pos hm t i hi] at h
  exact h

theorem blockLift {m : Nat} (hm : 25 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    (h k : C) (hh : Absent w h) (hk : Absent w k) (t : B × E)
    (he : encode t.1 h = edgeA t.2) (ke : encode t.1 k = edgeB t.2) :
    ∃ i : Fin m, Hit w h i ∨ Hit w k i := by
  let a := w (pos hm t.1 0)
  let b := w (pos hm t.1 1)
  let c := w (pos hm t.1 2)
  let d := w (pos hm t.1 3)
  let e := w (pos hm t.1 4)
  have H := edgeSep t.2
  rw [← ke, ← he] at H
  have nei0 : encode t.1 a ≠ encode t.1 b := fun x => adj hm w hp t.1 0 (by decide) (enc_inj t.1 x)
  have nei1 : encode t.1 b ≠ encode t.1 c := fun x => adj hm w hp t.1 1 (by decide) (enc_inj t.1 x)
  have nei2 : encode t.1 c ≠ encode t.1 d := fun x => adj hm w hp t.1 2 (by decide) (enc_inj t.1 x)
  have nei3 : encode t.1 d ≠ encode t.1 e := fun x => adj hm w hp t.1 3 (by decide) (enc_inj t.1 x)
  have ha (j : B) : allowed (encode t.1 h) (encode t.1 k) (encode t.1 (w (pos hm t.1 j))) :=
    ⟨fun x => hh (pos hm t.1 j) (enc_inj t.1 x), fun x => hk (pos hm t.1 j) (enc_inj t.1 x)⟩
  have H' := H (encode t.1 a) (encode t.1 b) (encode t.1 c) (encode t.1 d) (encode t.1 e) nei0 nei1 nei2 nei3 (ha 0) (ha 1) (ha 2) (ha 3) (ha 4)
  rcases H' with H' | H' | H' | H' | H'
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
    simp only [rimGuess_pos,prev_pos hm t.1 3 (by decide),next_pos hm t.1 3 (by decide)]
    exact liftMid t.1 3 h k c e d H'
  · refine ⟨pos hm t.1 4,?_⟩
    unfold Hit
    simp only [rimGuess_pos,prev_pos hm t.1 4 (by decide)]
    exact lift4 t.1 h k d _ e H'

theorem pair_separation {m : Nat} (hm : 25 ≤ m) (w : Fin m → C)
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

theorem bad_unique {m : Nat} (hm : 25 ≤ m) (w : Fin m → C) (hp : ProperRim w)
    {h k : C} (hh : Bad w h) (hk : Bad w k) : h = k := by
  by_cases hn : h = k
  · exact hn
  · obtain ⟨i,hi⟩ := pair_separation hm w hp h k hn hh.1 hk.1
    exact False.elim (hi.elim (hh.2 i) (hk.2 i))

theorem wheel25_ten_winning {m : Nat} (hm : 25 ≤ m) (w : Fin m → C) (hp : ProperRim w)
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

theorem wheel_strategy (m : Nat) (hm : 25 ≤ m) :
    ∃ r : Fin m → C → C → C → C, ∃ hub : (Fin m → C) → C,
      ∀ (w : Fin m → C) (h : C), ProperRim w → Absent w h →
        hub w = h ∨ ∃ i, r i h (w (prev i)) (w (next i)) = w i := by
  exact ⟨rimGuess,hubGuess,fun w h hp ha => wheel25_ten_winning hm w hp h ha⟩

#print axioms edgeSep
#print axioms pair_cover
#print axioms blockLift
#print axioms pair_separation
#print axioms wheel_strategy
end Wheel25TenAgent110

