import WheelPath9

namespace DirectorWheelLower54
abbrev C := Fin 10
abbrev P := Fin 9
abbrev J := Fin 6
abbrev Rim := P → J → C

-- Round-robin one-factorization of K10; color 9 is infinity.
def partner (t : P) (x : C) : C :=
  if x.val=9 then ⟨t.val,by omega⟩ else if x.val=t.val then 9 else Fin.ofNat 10 ((2*t.val+9-x.val)%9)

def allowed (x y : C) : List C := (List.finRange 10).filter (fun z => decide (z ≠ x ∧ z ≠ y))
def enc (x y z : C) : Fin 8 := Fin.ofNat 8 ((allowed x y).idxOf z)
def dec (x y : C) (a : Fin 8) : C := (allowed x y).getD a.val 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pair_cover : ∀ x y : C, x ≠ y → ∃ t : P, partner t x=y ∧ partner t y=x := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem enc_swap : ∀ x y z : C, enc y x z=enc x y z := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem dec_swap : ∀ (x y : C) (a : Fin 8), dec y x a=dec x y a := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem dec_enc : ∀ x y z : C, x ≠ y → z ≠ x → z ≠ y → dec x y (enc x y z)=z := by decide

-- The actual two-guess rules, with endpoints ignoring the extra neighbor.
def base (j : J) (a c : Fin 8) : List (Fin 8) :=
  match j.val with
  | 0 => WheelPath9.first c
  | 1 => WheelPath9.interior WheelPath9.A0 WheelPath9.A1 a c
  | 2 => WheelPath9.interior WheelPath9.A1 WheelPath9.A2 a c
  | 3 => WheelPath9.interior WheelPath9.A2 WheelPath9.A3 a c
  | 4 => WheelPath9.interior WheelPath9.A3 WheelPath9.A4 a c
  | _ => WheelPath9.last a

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem base_cap : ∀ (j : J) (a c : Fin 8), (base j a c).length ≤ 2 := by decide

def slot (x y : C) : Nat := if x.val<y.val then 0 else 1

def localGuess (t : P) (j : J) (x a c : C) : Option C :=
  let y := partner t x
  ((base j (enc x y a) (enc x y c))[slot x y]?).map (dec x y)

theorem two_slots {α : Type} (ls : List α) (a : α) (hc : ls.length ≤ 2) (hm : a∈ls) :
    ls[0]?=some a ∨ ls[1]?=some a := by
  obtain ⟨i,hi⟩ := List.mem_iff_getElem?.mp hm
  obtain ⟨hil,_⟩ := List.getElem?_eq_some_iff.mp hi
  have hn : i=0 ∨ i=1 := by omega
  rcases hn with rfl|rfl
  · exact Or.inl hi
  · exact Or.inr hi

theorem pair_hit (t : P) (j : J) (x y a b c : C) (hxy : x ≠ y)
    (hpx : partner t x=y) (hpy : partner t y=x) (hbx : b ≠ x) (hby : b ≠ y)
    (hm : enc x y b ∈ base j (enc x y a) (enc x y c)) :
    localGuess t j x a c=some b ∨ localGuess t j y a c=some b := by
  have hdec := dec_enc x y b hxy hbx hby
  have hs := two_slots _ _ (base_cap j (enc x y a) (enc x y c)) hm
  have hval : x.val ≠ y.val := fun h => hxy (Fin.ext h)
  by_cases hlt : x.val<y.val
  · have hnot : ¬ y.val<x.val := by omega
    rcases hs with h0|h1
    · left; simp [localGuess,hpx,slot,hlt,h0,hdec]
    · right; simp [localGuess,hpy,slot,hnot,enc_swap x y a,enc_swap x y c,dec_swap x y,h1,hdec]
  · have hy : y.val<x.val := by omega
    rcases hs with h0|h1
    · right; simp [localGuess,hpy,slot,hy,enc_swap x y a,enc_swap x y c,dec_swap x y,h0,hdec]
    · left; simp [localGuess,hpx,slot,hlt,h1,hdec]

def prev (j : J) : J := Fin.ofNat 6 (j.val+5)
def next (j : J) : J := Fin.ofNat 6 (j.val+1)
def RimHit (r : Rim) (x : C) : Prop := ∃ t j, localGuess t j x (r t (prev j)) (r t (next j))=some (r t j)
def Possible (r : Rim) (x : C) : Prop := ∀ t j, r t j ≠ x
def Proper (r : Rim) : Prop := ∀ t, r t 0 ≠ r t 1 ∧ r t 1 ≠ r t 2 ∧ r t 2 ≠ r t 3 ∧ r t 3 ≠ r t 4 ∧ r t 4 ≠ r t 5

theorem enc_ne (x y a b : C) (hxy : x ≠ y) (ha : a ≠ x ∧ a ≠ y) (hb : b ≠ x ∧ b ≠ y) (hne : a ≠ b) : enc x y a ≠ enc x y b := by
  intro he
  have h1 := dec_enc x y a hxy ha.1 ha.2
  have h2 := dec_enc x y b hxy hb.1 hb.2
  rw [he,h2] at h1
  exact hne h1.symm

theorem pair_winning (r : Rim) (hr : Proper r) (x y : C) (hxy : x ≠ y) (hx : Possible r x) (hy : Possible r y) :
    RimHit r x ∨ RimHit r y := by
  obtain ⟨t,hpx,hpy⟩ := pair_cover x y hxy
  let v : J → Fin 8 := fun j => enc x y (r t j)
  have hn : ∀ a b : J, r t a ≠ r t b → v a ≠ v b := fun a b h => enc_ne x y _ _ hxy ⟨hx t a,hy t a⟩ ⟨hx t b,hy t b⟩ h
  obtain ⟨h0,h1,h2,h3,h4⟩ := hr t
  have hw := WheelPath9.path6_winning (v 0) (v 1) (v 2) (v 3) (v 4) (v 5)
    ⟨hn _ _ h0,hn _ _ h1,hn _ _ h2,hn _ _ h3,hn _ _ h4⟩
  have transfer : ∀ j : J, v j ∈ base j (v (prev j)) (v (next j)) → RimHit r x ∨ RimHit r y := by
    intro j hm
    rcases pair_hit t j x y (r t (prev j)) (r t j) (r t (next j)) hxy hpx hpy (hx t j) (hy t j) hm with h|h
    · exact Or.inl ⟨t,j,h⟩
    · exact Or.inr ⟨t,j,h⟩
  rcases hw with h|h|h|h|h|h
  · exact transfer 0 h
  · exact transfer 1 h
  · exact transfer 2 h
  · exact transfer 3 h
  · exact transfer 4 h
  · exact transfer 5 h

-- A hub sees the entire rim, and can decode the unique possible bad world.
noncomputable def bad (r : Rim) : List C := by
  classical
  exact (List.finRange 10).filter (fun x => decide (Possible r x ∧ ¬ RimHit r x))

noncomputable def hubGuess (r : Rim) : Option C := (bad r).head?

theorem bad_mem (r : Rim) (x : C) : x ∈ bad r ↔ Possible r x ∧ ¬ RimHit r x := by
  classical
  simp [bad,List.mem_finRange]

theorem bad_unique (r : Rim) (hr : Proper r) (x y : C) (hx : x∈bad r) (hy : y∈bad r) : x=y := by
  apply Classical.byContradiction
  intro hn
  obtain ⟨px,nx⟩ := (bad_mem r x).mp hx
  obtain ⟨py,ny⟩ := (bad_mem r y).mp hy
  exact (pair_winning r hr x y hn px py).elim nx ny

-- All proper assignments of a hub plus nine disjoint six-vertex paths are won.
-- Any wheel with >=54 rim vertices contains this subgraph; cross-block edges are ignored.
theorem wheel54_winning (r : Rim) (x : C) (hr : Proper r) (hx : Possible r x) :
    RimHit r x ∨ hubGuess r=some x := by
  classical
  by_cases hw : RimHit r x
  · exact Or.inl hw
  · right
    have hb := (bad_mem r x).mpr ⟨hx,hw⟩
    cases he : bad r with
    | nil => simp [he] at hb
    | cons y ys =>
      have hy : y∈bad r := by simp [he]
      have hyx := bad_unique r hr y x hy hb
      simp [hubGuess,he,hyx]

#print axioms pair_cover
#print axioms pair_winning
#print axioms wheel54_winning
end DirectorWheelLower54
