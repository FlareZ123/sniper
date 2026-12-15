import LiCapTransfer17

namespace LiSignedTransfer17
open LiCapTransfer17

-- The two columns move toward one another at unchanged coordinatewise sum.
structure Move where
  p : Nat
  q : Nat
  pp : Nat
  qq : Nat
  deriving Repr

def GoodMove (m : Move) : Prop :=
  m.p+m.q=m.pp+m.qq ∧ min m.p m.q<=m.pp ∧ m.pp<=max m.p m.q

def before (m : Move) : Nat × Nat := (m.p,m.q)
def after (m : Move) : Nat × Nat := (m.pp,m.qq)
def lossP (m : Move) : Int := max 0 ((m.p : Int)-m.pp)
def lossQ (m : Move) : Int := max 0 ((m.p : Int)-m.qq)

structure MoveCoord where
  m : Move
  e : Int
  deriving Repr

def old (c : MoveCoord) : Coord := ⟨c.m.p,c.m.q,c.e⟩
def new (c : MoveCoord) : Coord := ⟨c.m.pp,c.m.qq,c.e⟩
def lossesP (ms : List Move) : Int := (ms.map lossP).sum
def lossesQ (ms : List Move) : Int := (ms.map lossQ).sum

def GoodMC (c : MoveCoord) : Prop := GoodMove c.m ∧ 0<=c.e

theorem move_bounds (c : MoveCoord) (h : GoodMC c) :
    high (old c).p (old c).e - low (old c).q (old c).e <=
      high (new c).p (new c).e - low (new c).q (new c).e ∧
    high (new c).p (new c).e-high (old c).p (old c).e >= -lossP c.m ∧
    c.e-low (new c).q (new c).e-high (old c).p (old c).e >= -lossQ c.m := by
  obtain ⟨⟨hs,hlo,hhi⟩,he⟩ := h
  simp only [old,new,low,high,lossP,lossQ]
  omega

theorem lists_bounds (cs : List MoveCoord)
    (hg : ∀ c ∈ cs, GoodMC c) (hs : ∀ c ∈ cs.map old, LiCapTransfer17.Nonempty c) :
    (∀ c ∈ cs.map new, LiCapTransfer17.Nonempty c) ∧
    WidthLE (widths (cs.map old)) (widths (cs.map new)) ∧
    highs (cs.map new)-highs (cs.map old) >= -lossesP (cs.map MoveCoord.m) ∧
    totals (cs.map old)-lows (cs.map new)-highs (cs.map old) >= -lossesQ (cs.map MoveCoord.m) := by
  induction cs with
  | nil => simp [widths,highs,lows,totals,lossesP,lossesQ]; exact WidthLE.nil
  | cons c cs ih =>
    have hc := move_bounds c (hg c (by simp))
    have hn : LiCapTransfer17.Nonempty (old c) := hs _ (by simp)
    have ht : ∀ d ∈ cs, GoodMC d := fun d hd => hg d (by simp [hd])
    have hnt : ∀ d ∈ cs.map old, LiCapTransfer17.Nonempty d := fun d hd => hs d (by simp [hd])
    obtain ⟨hn',hw',hb',ha'⟩ := ih ht hnt
    unfold LiCapTransfer17.Nonempty at hn
    have hn0 : LiCapTransfer17.Nonempty (new c) := by unfold LiCapTransfer17.Nonempty; omega
    constructor
    · intro d hd
      simp only [List.map_cons,List.mem_cons] at hd
      rcases hd with rfl | hd
      · exact hn0
      · exact hn' d hd
    constructor
    · simp only [List.map_cons,widths]
      apply WidthLE.cons _ hw'
      omega
    simp only [List.map_cons,highs,lows,totals,lossesP,lossesQ,List.sum_cons]
    change high (new c).p (new c).e + highs (cs.map new) - (high (old c).p (old c).e + highs (cs.map old)) >=
        -(lossP c.m+(cs.map MoveCoord.m |>.map lossP).sum) ∧
      c.e+totals (cs.map old)-(low (new c).q (new c).e+lows (cs.map new))-(high (old c).p (old c).e+highs (cs.map old)) >=
        -(lossQ c.m+(cs.map MoveCoord.m |>.map lossQ).sum)
    simp only [lossesP,lossesQ] at hb' ha'
    constructor <;> omega

theorem signed_fiber_nonempty (cs : List MoveCoord) (A B H : Int)
    (hP : lossesP (cs.map MoveCoord.m)<=H)
    (hQ : lossesQ (cs.map MoveCoord.m)<=A-B-H)
    (ht : totals (cs.map old)=A+B)
    (hg : ∀ c ∈ cs, GoodMC c) (hs : ∀ c ∈ cs.map old, LiCapTransfer17.Nonempty c) :
    coeff (widths (cs.map old)) (A-lows (cs.map old)) <=
      coeff (widths (cs.map new)) (A-H-lows (cs.map new)) := by
  obtain ⟨hs',hw,hb,ha⟩ := lists_bounds cs hg hs
  have hd0 := degree_widths (cs.map old) hs
  have hd1 := degree_widths (cs.map new) hs'
  have he : degree (widths (cs.map old)) - (A-lows (cs.map old)) = highs (cs.map old)-A := by omega
  rw [coeff_symm (widths (cs.map old)) (A-lows (cs.map old)),he]
  apply Nat.le_trans (coeff_mono hw (highs (cs.map old)-A))
  apply coeff_center
  · omega
  · omega

theorem signed_fiber (cs : List MoveCoord) (A B H : Int)
    (hP : lossesP (cs.map MoveCoord.m)<=H)
    (hQ : lossesQ (cs.map MoveCoord.m)<=A-B-H)
    (ht : totals (cs.map old)=A+B)
    (hg : ∀ c ∈ cs, GoodMC c) : fiber (cs.map old) A <= fiber (cs.map new) (A-H) := by
  by_cases hs : ∀ c ∈ cs.map old, LiCapTransfer17.Nonempty c
  · have hs' := (lists_bounds cs hg hs).1
    have hb : (cs.map old).all (fun c => decide (low c.q c.e <= high c.p c.e)) = true := by
      simp [List.all_eq_true, LiCapTransfer17.Nonempty] at hs ⊢; exact hs
    have hb' : (cs.map new).all (fun c => decide (low c.q c.e <= high c.p c.e)) = true := by
      simp [List.all_eq_true, LiCapTransfer17.Nonempty] at hs' ⊢; exact hs'
    simp only [fiber,hb,hb',ite_true]
    exact signed_fiber_nonempty cs A B H hP hQ ht hg hs
  · have hb : (cs.map old).all (fun c => decide (low c.q c.e <= high c.p c.e)) = false := by
      rw [Bool.eq_false_iff]
      simpa [List.all_eq_true,LiCapTransfer17.Nonempty] using hs
    simp [fiber,hb]

def moveLists : List Move -> List (List MoveCoord)
  | [] => [[]]
  | m::ms => (interval 0 ((m.p : Int)+m.q)).flatMap (fun e =>
      (moveLists ms).map (fun cs => (⟨m,e⟩ : MoveCoord)::cs))

theorem old_lists (ms : List Move) :
    coordLists (ms.map before) = (moveLists ms).map (fun cs => cs.map old) := by
  induction ms with
  | nil => rfl
  | cons m ms ih =>
    simp only [List.map_cons,before,coordLists,moveLists,List.map_flatMap,List.map_map,Function.comp_def,ih,old]


theorem new_lists (ms : List Move) (hg : ∀ m ∈ ms, GoodMove m) :
    coordLists (ms.map after) = (moveLists ms).map (fun cs => cs.map new) := by
  induction ms with
  | nil => rfl
  | cons m ms ih =>
    have he := (hg m (by simp)).1
    have ht : ∀ m ∈ ms, GoodMove m := fun m hm => hg m (by simp [hm])
    simp only [List.map_cons,after,coordLists,moveLists,List.map_flatMap,List.map_map,Function.comp_def,ih ht]
    have hs : (m.pp : Int)+m.qq=(m.p : Int)+m.q := by omega
    rw [hs]
    rfl

theorem moveLists_props (ms : List Move) (hg : ∀ m ∈ ms, GoodMove m) :
    ∀ cs ∈ moveLists ms, cs.map MoveCoord.m=ms ∧ ∀ c ∈ cs, GoodMC c := by
  induction ms with
  | nil => intro cs hc; simp [moveLists] at hc; subst cs; simp
  | cons m ms ih =>
    intro cs hc
    simp only [moveLists,List.mem_flatMap,List.mem_map] at hc
    obtain ⟨e,he,ds,hd,heq⟩ := hc
    rw [← heq]
    obtain ⟨hm,hgood⟩ := ih (fun m hm => hg m (by simp [hm])) ds hd
    constructor
    · simp [hm]
    · intro c hc
      simp only [List.mem_cons] at hc
      rcases hc with rfl | hc
      · exact ⟨hg m (by simp),(mem_interval _ _ _).1 he |>.1⟩
      · exact hgood c hc

theorem totals_same (cs : List MoveCoord) : totals (cs.map old)=totals (cs.map new) := by
  induction cs with
  | nil => rfl
  | cons c cs ih => simp [totals,old,new,ih]

-- Fully aggregated signed cap transfer, without any restriction on the direction
-- of an individual cap move. H is independent of the sum of those moves.
theorem signed_cap_transfer (ms : List Move) (A B H : Int)
    (hg : ∀ m ∈ ms, GoodMove m)
    (hP : lossesP ms<=H) (hQ : lossesQ ms<=A-B-H) :
    coeff (ms.map Move.p) A * coeff (ms.map Move.q) B <=
      coeff (ms.map Move.pp) (A-H) * coeff (ms.map Move.qq) (B+H) := by
  have hp := agg_eq_product (ms.map before) A B
  have hq := agg_eq_product (ms.map after) (A-H) (B+H)
  simp only [List.map_map,Function.comp_def,before,after] at hp hq
  rw [← hp, ← hq]
  simp only [agg,old_lists,new_lists ms hg,sumF_map,← totals_same]
  apply sumF_mono
  intro cs hc
  have he : A-H+(B+H)=A+B := by omega
  rw [he]
  split
  · rename_i ht
    obtain ⟨hm,hgood⟩ := moveLists_props ms hg cs hc
    apply signed_fiber cs A B H
    · rwa [hm]
    · rwa [hm]
    · exact ht
    · exact hgood
  · exact Nat.le_refl _

-- A symmetric truncation preserves the interval slide conditions.
theorem clip_slide (l u lp up e d : Int)
    (hl : l<=lp) (hu : u<=up) (hw : lp-l<=up-u)
    (he : lp+u<=e) (hd : 2*d<=e) :
    let ll := max l d
    let ul := min u (e-d)
    let llp := max lp d
    let ulp := min up (e-d)
    0<=llp-ll ∧ llp-ll<=ulp-ul ∧ llp+ul<=e := by
  dsimp
  omega

theorem lower_slide (p q e : Int) (h : p+1<=q) :
    let l := max 0 (e-q)
    let u := min e p
    let lp := max 0 (e-q+1)
    let up := min e (p+1)
    l<=lp ∧ u<=up ∧ lp-l<=up-u ∧ lp+u<=e := by
  dsimp
  omega

theorem upper_slide (p q e U : Int) (h : p+1<=q) :
    let l := max p (e-U)
    let u := min U (e-q)
    let lp := max (p+1) (e-U)
    let up := min U (e-q+1)
    l<=lp ∧ u<=up ∧ lp-l<=up-u ∧ lp+u<=e := by
  dsimp
  omega

-- A slide by an arbitrary integer d, provided the old thresholds are
-- separated by at least d. This handles both threshold averaging and TP2.
theorem lower_slide_general (p q e d : Int) (hd : 0<=d) (h : p+d<=q) :
    let l := max 0 (e-q)
    let u := min e p
    let lp := max 0 (e-q+d)
    let up := min e (p+d)
    l<=lp ∧ u<=up ∧ lp-l<=up-u ∧ lp+u<=e := by
  dsimp
  omega

theorem upper_slide_general (p q e U d : Int) (hd : 0<=d) (h : p+d<=q) :
    let l := max p (e-U)
    let u := min U (e-q)
    let lp := max (p+d) (e-U)
    let up := min U (e-q+d)
    l<=lp ∧ u<=up ∧ lp-l<=up-u ∧ lp+u<=e := by
  dsimp
  omega

#print axioms lower_slide_general
#print axioms upper_slide_general
#print axioms clip_slide
#print axioms lower_slide
#print axioms upper_slide
#print axioms signed_cap_transfer
end LiSignedTransfer17
