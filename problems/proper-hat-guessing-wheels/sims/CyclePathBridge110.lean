import CycleInvariant110

namespace CyclePathBridge110
open CycleInvariant110

-- A proper all-miss path through the indicated internal rules. The two
-- boundary pairs may overlap for a short path. No restriction is imposed
-- on rule functions (in particular, they need not be shift-invariant).
inductive Chain : V → V → List Rule → V → V → Prop where
  | nil (x y : V) (hne : x ≠ y) : Chain x y [] x y
  | cons {x y z u v : V} {f : Rule} {fs : List Rule}
      (hne : x ≠ y) (miss : f x z ≠ y)
      (tail : Chain y z fs u v) : Chain x y (f::fs) u v

set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem chain_start {x y u v : V} {fs : List Rule} (h : Chain x y fs u v) : x ≠ y := by
  cases h with
  | nil _ _ h => exact h
  | cons h _ _ => exact h

theorem chain_end {x y u v : V} {fs : List Rule} (h : Chain x y fs u v) : u ≠ v := by
  induction h with
  | nil _ _ h => exact h
  | cons _ _ _ ih => exact ih

theorem chain_append {x y u v z w : V} {fs gs : List Rule}
    (h : Chain x y fs u v) (k : Chain u v gs z w) : Chain x y (fs++gs) z w := by
  induction h with
  | nil _ _ _ => exact k
  | cons h m _ ih => exact .cons h m (ih k)

theorem chain_split {x y u v : V} {fs gs : List Rule}
    (h : Chain x y (fs++gs) u v) : ∃ z w, Chain x y fs z w ∧ Chain z w gs u v := by
  induction fs generalizing x y with
  | nil => exact ⟨x,y,.nil _ _ (chain_start h),h⟩
  | cons f fs ih =>
    cases h with
    | cons h m tail =>
      obtain ⟨z,w,h1,h2⟩ := ih tail
      exact ⟨z,w,.cons h m h1,h2⟩

def flipRule (f : Rule) : Rule := fun x z => f z x
@[simp] theorem flip_twice (f : Rule) : flipRule (flipRule f) = f := by rfl

theorem chain_reverse {x y u v : V} {fs : List Rule}
    (h : Chain x y fs u v) : Chain v u (fs.reverse.map flipRule) y x := by
  induction h with
  | nil x y h => exact .nil y x h.symm
  | @cons x y z u v f fs h m tail ih =>
    simp only [List.reverse_cons,List.map_append,List.map_cons,List.map_nil]
    exact chain_append ih (.cons (chain_start tail).symm m (.nil _ _ h.symm))

-- A literal colour word: start with two colours x,y, then append exactly
-- one colour for each rule. This is separate from the Boolean recurrence.
def wordMiss (x y : V) : List Rule → List V → Prop
  | [], [] => x ≠ y
  | f::fs, z::zs => x ≠ y ∧ f x z ≠ y ∧ wordMiss y z fs zs
  | _, _ => False

def endPair (x y : V) : List V → V × V
  | [] => (x,y)
  | z::zs => endPair y z zs

theorem chain_word {x y u v : V} {fs : List Rule} : Chain x y fs u v ↔
    ∃ zs, wordMiss x y fs zs ∧ endPair x y zs = (u,v) := by
  constructor
  · intro h
    induction h with
    | nil x y h => exact ⟨[],h,rfl⟩
    | @cons x y z u v f fs h m tail ih =>
      obtain ⟨zs,hm,he⟩ := ih
      exact ⟨z::zs,⟨h,m,hm⟩,he⟩
  · intro h
    induction fs generalizing x y with
    | nil =>
      obtain ⟨zs,hm,he⟩ := h
      cases zs with
      | nil =>
        simp [endPair] at he
        obtain ⟨rfl,rfl⟩ := he
        exact .nil _ _ hm
      | cons => exact False.elim hm
    | cons f fs ih =>
      obtain ⟨zs,hm,he⟩ := h
      cases zs with
      | nil => exact False.elim hm
      | cons z zs =>
        obtain ⟨h,m,tail⟩ := hm
        exact .cons h m (ih ⟨zs,tail,he⟩)

theorem word_length {x y : V} {fs : List Rule} {zs : List V}
    (h : wordMiss x y fs zs) : zs.length = fs.length := by
  induction fs generalizing x y zs with
  | nil => cases zs <;> first | rfl | exact False.elim h
  | cons f fs ih =>
    cases zs with
    | nil => exact False.elim h
    | cons z zs => exact congrArg Nat.succ (ih h.2.2)

-- Boolean reachability is exact for every list of arbitrary rules and every
-- initial relation supported on proper ordered pairs.
theorem steps_chain (R : Rel) (hv : valid R) (fs : List Rule) (u v : V) :
    steps R fs v u = true ↔ ∃ x y, R y x = true ∧ Chain x y fs u v := by
  induction fs generalizing R with
  | nil =>
    constructor
    · intro h
      have ne : u ≠ v := by intro e; subst v; have := hv u; simp [steps,this] at h
      exact ⟨u,v,h,.nil _ _ ne⟩
    · rintro ⟨x,y,h,k⟩
      cases k
      exact h
  | cons f fs ih =>
    change steps (step R f) fs v u = true ↔ _
    rw [ih (step R f) (valid_step R f)]
    constructor
    · rintro ⟨y,z,h,k⟩
      obtain ⟨hne,x,hr,hm⟩ := (pair_step R f z y).1 h
      have hxy : x ≠ y := by intro e; subst y; simp [hv x] at hr
      exact ⟨x,y,hr,.cons hxy hm k⟩
    · rintro ⟨x,y,h,k⟩
      cases k with
      | @cons _ _ z _ _ _ _ hxy hm tail =>
        exact ⟨y,z,(pair_step R f z y).2 ⟨chain_start tail,x,h,hm⟩,tail⟩

def startRel (A : V → Bool) (b : V) : Rel := fun y x => (x == b) && A y && y != b

theorem valid_start (A : V → Bool) (b : V) : valid (startRel A b) := by
  intro c; by_cases h : c = b <;> simp [startRel,h]

theorem step_start (A : V → Bool) (b : V) (f : Rule) (hA : A b = false) :
    step (startRel A b) f = initial A b f := by
  funext c u
  apply Bool.eq_iff_iff.mpr
  rw [pair_step]
  simp only [initial,Bool.and_eq_true,bne_iff_ne]
  constructor
  · rintro ⟨hne,x,h,hm⟩
    simp [startRel] at h
    obtain ⟨⟨rfl,ha⟩,_⟩ := h
    exact ⟨⟨ha,hne⟩,hm⟩
  · rintro ⟨⟨ha,hne⟩,hm⟩
    have hub : u ≠ b := by intro e; subst u; simp [hA] at ha
    exact ⟨hne,b,by simp [startRel,ha,hub],hm⟩

-- Literal losing complementary path between fixed true endpoint colours b,a.
-- A,B are the safe sets for the exterior colours at those two fixed players.
def Loses (A B : V → Bool) (b a : V) (fs : List Rule) : Prop :=
  ∃ x y, A x = true ∧ B y = true ∧ Chain b x fs y a

theorem loses_word (A B : V → Bool) (b a : V) (fs : List Rule) :
    Loses A B b a fs ↔ ∃ x y zs, A x = true ∧ B y = true ∧
      zs.length = fs.length ∧ wordMiss b x fs zs ∧ endPair b x zs = (y,a) := by
  constructor
  · rintro ⟨x,y,hx,hy,h⟩
    obtain ⟨zs,hm,he⟩ := chain_word.mp h
    exact ⟨x,y,zs,hx,hy,word_length hm,hm,he⟩
  · rintro ⟨x,y,zs,hx,hy,_,hm,he⟩
    exact ⟨x,y,hx,hy,chain_word.mpr ⟨zs,hm,he⟩⟩

theorem loses_reverse {A B : V → Bool} {b a : V} {fs : List Rule}
    (h : Loses A B b a fs) : Loses B A a b (fs.reverse.map flipRule) := by
  obtain ⟨x,y,hx,hy,h⟩ := h
  exact ⟨y,x,hy,hx,chain_reverse h⟩

theorem dense_steps (R : Rel) (fs : List Rule) (hd : ∀ c, 2 ≤ cnt (R c)) :
    ∀ c, 2 ≤ cnt (steps R fs c) := by
  induction fs generalizing R with
  | nil => exact hd
  | cons f fs ih => exact ih (step R f) (dense_step R f hd)

theorem dense_terminal (R : Rel) (B : V → Bool) (g : Rule) (a : V)
    (hd : ∀ c, 2 ≤ cnt (R c)) (hB : 3 ≤ cnt B)
    (cover : ∀ c u, B c = true → R c u = true → g u a = c) : False := by
  obtain ⟨c,d,e,hcd,hce,hde,hc,hd',he⟩ := exists_three_true B hB
  have disj (z w : V) (hz : B z = true) (hw : B w = true) (hzw : z ≠ w) : disjoint R z w := by
    intro u ⟨h1,h2⟩
    exact hzw ((cover z u hz h1).symm.trans (cover w u hw h2))
  exact three_disjoint_impossible R c d e (hd c) (hd d) (hd e)
    (disj c d hc hd' hcd) (disj c e hc he hce) (disj d e hd' he hde)

-- The terminal demand is equivalent to the literal absence of a losing
-- word, not just necessary in an abstract relaxation.
theorem terminal_equiv (A B : V → Bool) (b a : V) (f g : Rule) (fs : List Rule)
    (hA : A b = false) (hB : B a = false) :
    ¬ Loses A B b a ([f]++fs++[g]) ↔
      ∀ c u, B c = true → steps (initial A b f) fs c u = true → g u a = c := by
  constructor
  · intro win c u hc hr
    by_cases hm : g u a = c
    · exact hm
    exfalso
    have hca : c ≠ a := by intro e; subst c; simp [hB] at hc
    have H : steps (startRel A b) ([f]++fs) c u = true := by
      change steps (step (startRel A b) f) fs c u = true
      rw [step_start A b f hA]; exact hr
    obtain ⟨x,y,h,k⟩ := (steps_chain _ (valid_start A b) _ u c).mp H
    simp [startRel] at h
    obtain ⟨⟨rfl,hy⟩,_⟩ := h
    exact win ⟨y,c,hy,hc,chain_append k (.cons (chain_end k) hm (.nil _ _ hca))⟩
  · intro cover h
    obtain ⟨x,y,hx,hy,k⟩ := h
    obtain ⟨u,c,k1,k2⟩ := chain_split k
    cases k2 with
    | cons huc hm tail =>
      cases tail
      have H : steps (startRel A b) ([f]++fs) y u = true :=
        (steps_chain _ (valid_start A b) _ u y).mpr
          ⟨b,x,by simp [startRel,hx,Ne.symm (chain_start k1)],k1⟩
      change steps (step (startRel A b) f) fs y u = true at H
      rw [step_start A b f hA] at H
      exact hm (cover y u hy H)

theorem dense_forces_loss (A B : V → Bool) (b a : V) (f g : Rule) (fs : List Rule)
    (hA : A b = false) (hB : B a = false) (h4 : 4 ≤ cnt A) (h3 : 3 ≤ cnt B) :
    Loses A B b a ([f]++fs++[g]) := by
  classical
  apply Classical.byContradiction
  intro h
  apply dense_terminal (steps (initial A b f) fs) B g a _ h3 ((terminal_equiv A B b a f g fs hA hB).mp h)
  apply dense_steps
  intro c
  have := initial_bound A b f c
  omega

theorem cnt_le_four (A : V → Bool) (b : V) (hA : A b = false) : cnt A ≤ 4 := by
  have h0 := bool_nat_le (A 0); have h1 := bool_nat_le (A 1); have h2 := bool_nat_le (A 2)
  have h3 := bool_nat_le (A 3); have h4 := bool_nat_le (A 4)
  rcases cases5 b with rfl|rfl|rfl|rfl|rfl <;> simp [cnt,hA] <;> omega

-- At least two internal vertices. The exact game theorem p+r>=2 follows
-- since p=4-|B| and r=4-|A|. Both orientations are accounted for.
theorem winning_endpoint_count (A B : V → Bool) (b a : V) (f g : Rule) (fs : List Rule)
    (hA : A b = false) (hB : B a = false)
    (win : ¬ Loses A B b a ([f]++fs++[g])) : cnt A + cnt B ≤ 6 := by
  have a4 := cnt_le_four A b hA
  have b4 := cnt_le_four B a hB
  apply Classical.byContradiction
  intro h
  by_cases c : 4 ≤ cnt A
  · exact win (dense_forces_loss A B b a f g fs hA hB c (by omega))
  · have L := dense_forces_loss B A a b (flipRule g) (flipRule f)
      (fs.reverse.map flipRule) hB hA (by omega) (by omega)
    have H := loses_reverse L
    apply win
    simpa [List.reverse_append,List.map_append,List.map_reverse,flipRule,List.map_map,Function.comp_def,List.append_assoc] using H

-- Literal cycle convention: at vertex 0 the left observation is the
-- last colour, then every rule sees the preceding and following colour.
-- wordMiss's recursive definition checks exactly those ordered observations.
def cycleMiss (fs : List Rule) (colors : List V) : Prop :=
  match colors with
  | [] => False
  | y::ys => ∃ x, ys.getLast? = some x ∧ wordMiss x y fs (ys ++ [y])

def cycleWins (fs : List Rule) : Prop := ∀ colors, ¬ cycleMiss fs colors

theorem endPair_append (x y z : V) (ys : List V) :
    endPair x y (ys ++ [z]) = (ys.getLast?.getD y,z) := by
  induction ys generalizing x y with
  | nil => rfl
  | cons a ys ih =>
    simp only [List.cons_append,endPair,ih,List.getLast?_cons,Option.getD_some]

theorem nonempty_last (ys : List V) (h : ys ≠ []) : ∃ x, ys.getLast? = some x := by
  cases e : ys.getLast? with
  | none => exact False.elim (h (List.getLast?_eq_none_iff.mp e))
  | some x => exact ⟨x,rfl⟩

theorem word_cycle_length {fs : List Rule} {colors : List V} (h : cycleMiss fs colors) :
    colors.length = fs.length := by
  cases colors with
  | nil => exact False.elim h
  | cons y ys =>
    obtain ⟨x,_,hm⟩ := h
    have hl := word_length hm
    simp at hl ⊢
    omega

-- Exact literal cycle equivalence for any m>=2 (the intended simple
-- cycles have m>=3). No symmetry or legality assumptions on the rules.
theorem cycle_closed_equiv (fs : List Rule) (hm : 2 ≤ fs.length) :
    cycleWins fs ↔ ∀ x y, ¬ Chain x y fs x y := by
  constructor
  · intro win x y H
    obtain ⟨zs,miss,ends⟩ := chain_word.mp H
    have hl := word_length miss
    have hn : zs ≠ [] := by intro h; rw [h] at hl; simp at hl; omega
    obtain ⟨z,hz⟩ := nonempty_last zs hn
    obtain ⟨ys,e⟩ := List.getLast?_eq_some_iff.mp hz
    subst zs
    rw [endPair_append] at ends
    have ez : z = y := congrArg Prod.snd ends
    subst z
    have hys : ys ≠ [] := by intro e; rw [e] at hl; simp at hl; omega
    obtain ⟨u,hu⟩ := nonempty_last ys hys
    have eu : u = x := by simpa [hu] using congrArg Prod.fst ends
    subst u
    exact win (y::ys) ⟨x,hu,miss⟩
  · intro win colors H
    cases colors with
    | nil => exact H
    | cons y ys =>
      obtain ⟨x,hx,miss⟩ := H
      exact win x y (chain_word.mpr ⟨ys++[y],miss,by simp [endPair_append,hx]⟩)

def leftSafe (fa : Rule) (a b : V) : V → Bool := fun x => x != a && fa x b != a
def rightSafe (fb : Rule) (a b : V) : V → Bool := fun y => y != b && fb a y != b

theorem fixed_edge_loses (fa fb : Rule) (fs : List Rule) (a b : V) (hab : a ≠ b)
    (H : Loses (rightSafe fb a b) (leftSafe fa a b) b a fs) :
    ∃ x, Chain x a (fa::fb::fs) x a := by
  obtain ⟨y,x,hy,hx,k⟩ := H
  simp [leftSafe,rightSafe] at hx hy
  exact ⟨x,.cons hx.1 hx.2 (.cons hab hy.2 k)⟩

theorem fixed_edge_iff (fa fb : Rule) (fs : List Rule) (a b : V) (_hab : a ≠ b) :
    Loses (rightSafe fb a b) (leftSafe fa a b) b a fs ↔
    ∃ x, ∃ y, x ≠ a ∧ fa x b ≠ a ∧ y ≠ b ∧ fb a y ≠ b ∧ Chain b y fs x a := by
  constructor
  · rintro ⟨y,x,hy,hx,k⟩
    simp [leftSafe,rightSafe] at hx hy
    exact ⟨x,y,hx.1,hx.2,hy.1,hy.2,k⟩
  · rintro ⟨x,y,hxa,ha,hyb,hb,k⟩
    exact ⟨y,x,by simp [rightSafe,hyb,hb],by simp [leftSafe,hxa,ha],k⟩

-- Fully literal source-level critical-edge theorem at the first two
-- vertices of every cycle, with any colours a != b and any local tables.
theorem cycle_edge_safe_count (fa fb f g : Rule) (fs : List Rule) (a b : V)
    (hab : a ≠ b) (win : cycleWins (fa::fb::([f]++fs++[g]))) :
    cnt (rightSafe fb a b) + cnt (leftSafe fa a b) ≤ 6 := by
  have hw := (cycle_closed_equiv _ (by simp)).mp win
  apply winning_endpoint_count _ _ b a f g fs (by simp [rightSafe]) (by simp [leftSafe])
  intro h
  obtain ⟨x,hx⟩ := fixed_edge_loses fa fb _ a b hab h
  exact hw x a hx

-- Explicit count of endpoint success inputs, as in the source proof.
def leftHit (fa : Rule) (a b : V) : V → Bool := fun x => x != a && fa x b == a
def rightHit (fb : Rule) (a b : V) : V → Bool := fun y => y != b && fb a y == b

theorem left_partition (fa : Rule) (a b : V) :
    cnt (leftSafe fa a b) + cnt (leftHit fa a b) = 4 := by
  have h (x : V) : (leftSafe fa a b x).toNat + (leftHit fa a b x).toNat + (decide (x = a)).toNat = 1 := by
    by_cases h : x = a
    · simp [leftSafe,leftHit,h]
    · have h1 : (x != a) = true := bne_iff_ne.mpr h
      by_cases k : fa x b = a
      · simp [leftSafe,leftHit,h,h1,k]
      · have k1 : (fa x b != a) = true := bne_iff_ne.mpr k
        have k2 : (fa x b == a) = false := by cases E : (fa x b == a) <;> simp_all
        simp [leftSafe,leftHit,h,h1,k1,k2]
  have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3; have h4 := h 4
  have hd := cnt_eq_right a
  simp only [cnt] at hd ⊢
  omega

theorem right_partition (fb : Rule) (a b : V) :
    cnt (rightSafe fb a b) + cnt (rightHit fb a b) = 4 := by
  exact left_partition (flipRule fb) b a

theorem cycle_edge_hit_count (fa fb f g : Rule) (fs : List Rule) (a b : V)
    (hab : a ≠ b) (win : cycleWins (fa::fb::([f]++fs++[g]))) :
    2 ≤ cnt (leftHit fa a b) + cnt (rightHit fb a b) := by
  have h := cycle_edge_safe_count fa fb f g fs a b hab win
  have l := left_partition fa a b
  have r := right_partition fb a b
  omega

-- The three-fixed-vertex version needs only the actual missed middle.
theorem cycle_missed_triple_hit_count (fa fm fb f g : Rule) (fs : List Rule) (a z b : V)
    (haz : a ≠ z) (hzb : z ≠ b) (miss : fm a b ≠ z)
    (win : cycleWins (fa::fm::fb::([f]++fs++[g]))) :
    2 ≤ cnt (leftHit fa a z) + cnt (rightHit fb z b) := by
  have hw := (cycle_closed_equiv _ (by simp)).mp win
  have h : ¬ Loses (rightSafe fb z b) (leftSafe fa a z) b a ([f]++fs++[g]) := by
    rintro ⟨y,x,hy,hx,k⟩
    simp [leftSafe,rightSafe] at hx hy
    exact hw x a (.cons hx.1 hx.2 (.cons haz miss (.cons hzb hy.2 k)))
  have hsafe := winning_endpoint_count _ _ b a f g fs (by simp [rightSafe]) (by simp [leftSafe]) h
  have l := left_partition fa a z
  have r := right_partition fb z b
  omega

-- Count the successful exterior observations for arbitrary legal rules.
def legal (f : Rule) : Prop := ∀ x z, f x z ≠ x ∧ f x z ≠ z

def pcount (fa : Rule) (a b : V) : Nat := cnt (leftHit fa a b)
def rcount (fb : Rule) (a b : V) : Nat := cnt (rightHit fb a b)
def nsum (f : V → Nat) : Nat := f 0 + f 1 + f 2 + f 3 + f 4

theorem left_hit_exact (fa : Rule) (hf : legal fa) (a b x : V) :
    leftHit fa a b x = decide (fa x b = a) := by
  by_cases h : fa x b = a
  · have ne : x ≠ a := fun e => (hf x b).1 (h.trans e.symm)
    simp [leftHit,h,ne]
  · have e : (fa x b == a) = false := by cases E : (fa x b == a) <;> simp_all
    simp [leftHit,e,h]

theorem pcount_diag (fa : Rule) (hf : legal fa) (a : V) : pcount fa a a = 0 := by
  have h (x : V) : leftHit fa a a x = false := by rw [left_hit_exact fa hf]; simp [(hf x a).2]
  simp [pcount,cnt,h]

theorem rcount_flip (fb : Rule) (a b : V) : rcount fb a b = pcount (flipRule fb) b a := rfl

theorem legal_flip (f : Rule) (hf : legal f) : legal (flipRule f) := by
  intro x z; exact ⟨(hf z x).2,(hf z x).1⟩

theorem rcount_diag (fb : Rule) (hf : legal fb) (a : V) : rcount fb a a = 0 :=
  pcount_diag (flipRule fb) (legal_flip fb hf) a

theorem pcount_sum (fa : Rule) (hf : legal fa) (b : V) : nsum (fun a => pcount fa a b) = 5 := by
  have h0 := cnt_eq_left (fa 0 b); have h1 := cnt_eq_left (fa 1 b); have h2 := cnt_eq_left (fa 2 b)
  have h3 := cnt_eq_left (fa 3 b); have h4 := cnt_eq_left (fa 4 b)
  simp only [cnt] at h0 h1 h2 h3 h4
  simp only [nsum,pcount,cnt,left_hit_exact fa hf]
  omega

theorem rcount_sum (fb : Rule) (hf : legal fb) (a : V) : nsum (rcount fb a) = 5 :=
  pcount_sum (flipRule fb) (legal_flip fb hf) a

def pHeavy (fa : Rule) : Rel := fun a b => decide (2 ≤ pcount fa a b)
def rHeavy (fb : Rule) : Rel := fun a b => decide (2 ≤ rcount fb a b)

theorem heavy_le (n : Nat) : 2 * (decide (2 ≤ n)).toNat ≤ n := by
  by_cases h : 2 ≤ n <;> simp [h]

theorem pHeavy_col (fa : Rule) (hf : legal fa) (b : V) : cnt (tpose (pHeavy fa) b) ≤ 2 := by
  have h0 := heavy_le (pcount fa 0 b); have h1 := heavy_le (pcount fa 1 b); have h2 := heavy_le (pcount fa 2 b)
  have h3 := heavy_le (pcount fa 3 b); have h4 := heavy_le (pcount fa 4 b)
  have H := pcount_sum fa hf b
  simp only [nsum] at H
  simp only [cnt,tpose,pHeavy]
  omega

theorem rHeavy_row (fb : Rule) (hf : legal fb) (a : V) : cnt (rHeavy fb a) ≤ 2 :=
  pHeavy_col (flipRule fb) (legal_flip fb hf) a

theorem pHeavy_total (fa : Rule) (hf : legal fa) : total (pHeavy fa) ≤ 10 := by
  rw [total_transpose]
  have h0 := pHeavy_col fa hf 0; have h1 := pHeavy_col fa hf 1; have h2 := pHeavy_col fa hf 2
  have h3 := pHeavy_col fa hf 3; have h4 := pHeavy_col fa hf 4
  unfold total; omega

theorem rHeavy_total (fb : Rule) (hf : legal fb) : total (rHeavy fb) ≤ 10 := by
  have h0 := rHeavy_row fb hf 0; have h1 := rHeavy_row fb hf 1; have h2 := rHeavy_row fb hf 2
  have h3 := rHeavy_row fb hf 3; have h4 := rHeavy_row fb hf 4
  unfold total; omega

def unionRel (R S : Rel) : Rel := fun a b => R a b || S a b
def interRel (R S : Rel) : Rel := fun a b => R a b && S a b

theorem bool_union_inter (a b : Bool) : a.toNat + b.toNat = (a || b).toNat + (a && b).toNat := by
  cases a <;> cases b <;> decide

theorem row_union_inter (R S : Rel) (a : V) : cnt (R a) + cnt (S a) = cnt (unionRel R S a) + cnt (interRel R S a) := by
  have h0 := bool_union_inter (R a 0) (S a 0); have h1 := bool_union_inter (R a 1) (S a 1)
  have h2 := bool_union_inter (R a 2) (S a 2); have h3 := bool_union_inter (R a 3) (S a 3)
  have h4 := bool_union_inter (R a 4) (S a 4)
  simp only [cnt,unionRel,interRel]
  omega

theorem total_union_inter (R S : Rel) : total R + total S = total (unionRel R S) + total (interRel R S) := by
  have h0 := row_union_inter R S 0; have h1 := row_union_inter R S 1; have h2 := row_union_inter R S 2
  have h3 := row_union_inter R S 3; have h4 := row_union_inter R S 4
  unfold total; omega

theorem offdiag_cnt (a : V) : cnt (fun b => a != b) = 4 := by
  rcases cases5 a with rfl|rfl|rfl|rfl|rfl <;> decide

theorem offdiag_total : total (fun a b => a != b) = 20 := by
  simp [total,offdiag_cnt]

theorem total_zero (R : Rel) (h : total R = 0) (a b : V) : R a b = false := by
  cases H : R a b
  · rfl
  · have K := cnt_pos (R a) ⟨b,H⟩
    rcases cases5 a with rfl|rfl|rfl|rfl|rfl <;> unfold total at h <;> omega

theorem heavy_cover (fa fb : Rule) (ha : legal fa) (hb : legal fb)
    (crit : ∀ a b, a ≠ b → 2 ≤ pcount fa a b + rcount fb a b)
    (nb : ∀ a b, a ≠ b → ¬ (pcount fa a b = 1 ∧ rcount fb a b = 1)) :
    unionRel (pHeavy fa) (rHeavy fb) = (fun a b => a != b) := by
  funext a b
  by_cases e : a = b
  · subst b; simp [unionRel,pHeavy,rHeavy,pcount_diag fa ha,rcount_diag fb hb]
  · have h : 2 ≤ pcount fa a b ∨ 2 ≤ rcount fb a b := by
      have H := crit a b e; have K := nb a b e; omega
    have E : (a != b) = true := bne_iff_ne.mpr e
    rw [E]
    rcases h with h|h <;> simp [unionRel,pHeavy,rHeavy,h]

theorem no_balanced_heavy_partition (fa fb : Rule) (ha : legal fa) (hb : legal fb)
    (crit : ∀ a b, a ≠ b → 2 ≤ pcount fa a b + rcount fb a b)
    (nb : ∀ a b, a ≠ b → ¬ (pcount fa a b = 1 ∧ rcount fb a b = 1)) :
    (∀ a b, a ≠ b → ((2 ≤ pcount fa a b ∧ rcount fb a b < 2) ∨
        (pcount fa a b < 2 ∧ 2 ≤ rcount fb a b))) ∧
    (∀ b, cnt (tpose (pHeavy fa) b) = 2) ∧ (∀ a, cnt (rHeavy fb a) = 2) := by
  have hu := heavy_cover fa fb ha hb crit nb
  have hI := total_union_inter (pHeavy fa) (rHeavy fb)
  rw [hu,offdiag_total] at hI
  have hp := pHeavy_total fa ha; have hr := rHeavy_total fb hb
  have hi : total (interRel (pHeavy fa) (rHeavy fb)) = 0 := by omega
  have p10 : total (pHeavy fa) = 10 := by omega
  have r10 : total (rHeavy fb) = 10 := by omega
  refine ⟨?_,?_,?_⟩
  · intro a b hab
    have h := total_zero _ hi a b
    have h' := congrFun (congrFun hu a) b
    have E : (a != b) = true := bne_iff_ne.mpr hab
    rw [E] at h'
    by_cases pa : 2 ≤ pcount fa a b <;> by_cases rb : 2 ≤ rcount fb a b <;>
      simp_all [unionRel,interRel,pHeavy,rHeavy] <;> omega
  · intro b
    rw [total_transpose] at p10
    have h0 := pHeavy_col fa ha 0; have h1 := pHeavy_col fa ha 1; have h2 := pHeavy_col fa ha 2
    have h3 := pHeavy_col fa ha 3; have h4 := pHeavy_col fa ha 4
    rcases cases5 b with rfl|rfl|rfl|rfl|rfl <;> unfold total at p10 <;> omega
  · intro a
    have h0 := rHeavy_row fb hb 0; have h1 := rHeavy_row fb hb 1; have h2 := rHeavy_row fb hb 2
    have h3 := rHeavy_row fb hb 3; have h4 := rHeavy_row fb hb 4
    rcases cases5 a with rfl|rfl|rfl|rfl|rfl <;> unfold total at r10 <;> omega

-- Exactly fifty total successful endpoint inputs across twenty proper pairs.
theorem endpoint_total (fa fb : Rule) (ha : legal fa) (hb : legal fb) :
    nsum (fun a => nsum (fun b => pcount fa a b + rcount fb a b)) = 50 := by
  have p0 := pcount_sum fa ha 0; have p1 := pcount_sum fa ha 1; have p2 := pcount_sum fa ha 2
  have p3 := pcount_sum fa ha 3; have p4 := pcount_sum fa ha 4
  have r0 := rcount_sum fb hb 0; have r1 := rcount_sum fb hb 1; have r2 := rcount_sum fb hb 2
  have r3 := rcount_sum fb hb 3; have r4 := rcount_sum fb hb 4
  simp only [nsum] at *
  omega

theorem no_balanced_has_zero_two (fa fb : Rule) (ha : legal fa) (hb : legal fb)
    (crit : ∀ a b, a ≠ b → 2 ≤ pcount fa a b + rcount fb a b)
    (nb : ∀ a b, a ≠ b → ¬ (pcount fa a b = 1 ∧ rcount fb a b = 1)) :
    ∃ a b, a ≠ b ∧ ((pcount fa a b = 0 ∧ rcount fb a b = 2) ∨
      (pcount fa a b = 2 ∧ rcount fb a b = 0)) := by
  classical
  apply Classical.byContradiction
  intro H
  have ge3 (a b : V) (hab : a ≠ b) : 3 ≤ pcount fa a b + rcount fb a b := by
    have h := crit a b hab; have k := nb a b hab
    by_cases h0 : pcount fa a b = 0 ∧ rcount fb a b = 2
    · exact False.elim (H ⟨a,b,hab,Or.inl h0⟩)
    by_cases h2 : pcount fa a b = 2 ∧ rcount fb a b = 0
    · exact False.elim (H ⟨a,b,hab,Or.inr h2⟩)
    omega
  have t := endpoint_total fa fb ha hb
  have h01 := ge3 0 1 (by decide)
  have h02 := ge3 0 2 (by decide)
  have h03 := ge3 0 3 (by decide)
  have h04 := ge3 0 4 (by decide)
  have h10 := ge3 1 0 (by decide)
  have h12 := ge3 1 2 (by decide)
  have h13 := ge3 1 3 (by decide)
  have h14 := ge3 1 4 (by decide)
  have h20 := ge3 2 0 (by decide)
  have h21 := ge3 2 1 (by decide)
  have h23 := ge3 2 3 (by decide)
  have h24 := ge3 2 4 (by decide)
  have h30 := ge3 3 0 (by decide)
  have h31 := ge3 3 1 (by decide)
  have h32 := ge3 3 2 (by decide)
  have h34 := ge3 3 4 (by decide)
  have h40 := ge3 4 0 (by decide)
  have h41 := ge3 4 1 (by decide)
  have h42 := ge3 4 2 (by decide)
  have h43 := ge3 4 3 (by decide)
  simp only [nsum] at t
  omega

-- The actual literal cycle supplies the premise crit at every proper pair.
theorem no_balanced_cycle_normalization (fa fb f g : Rule) (fs : List Rule)
    (ha : legal fa) (hb : legal fb) (win : cycleWins (fa::fb::([f]++fs++[g])))
    (nb : ∀ a b, a ≠ b → ¬ (pcount fa a b = 1 ∧ rcount fb a b = 1)) :
    (∀ a b, a ≠ b → ((2 ≤ pcount fa a b ∧ rcount fb a b < 2) ∨
        (pcount fa a b < 2 ∧ 2 ≤ rcount fb a b))) ∧
    (∀ b, cnt (tpose (pHeavy fa) b) = 2) ∧ (∀ a, cnt (rHeavy fb a) = 2) ∧
    (∃ a b, a ≠ b ∧ ((pcount fa a b = 0 ∧ rcount fb a b = 2) ∨
      (pcount fa a b = 2 ∧ rcount fb a b = 0))) := by
  have crit (a b : V) (hab : a ≠ b) : 2 ≤ pcount fa a b + rcount fb a b := cycle_edge_hit_count fa fb f g fs a b hab win
  obtain ⟨h1,h2,h3⟩ := no_balanced_heavy_partition fa fb ha hb crit nb
  exact ⟨h1,h2,h3,no_balanced_has_zero_two fa fb ha hb crit nb⟩

#print axioms no_balanced_heavy_partition
#print axioms no_balanced_has_zero_two
#print axioms no_balanced_cycle_normalization
#print axioms cycle_closed_equiv
#print axioms cycle_edge_hit_count
#print axioms cycle_missed_triple_hit_count
#print axioms chain_word
#print axioms chain_reverse
#print axioms steps_chain
#print axioms loses_word
#print axioms terminal_equiv
#print axioms dense_forces_loss
#print axioms winning_endpoint_count
end CyclePathBridge110
