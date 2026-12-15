import Std

namespace EscapeRigidity25

variable {V : Type} [DecidableEq V]

abbrev Counts (V : Type) := V → Nat

def mass (vs : List V) (c : Counts V) : Nat := (vs.map c).sum

def shift (c : Counts V) (i j : V) (t : Nat) : Counts V :=
  fun x => if x = i then c x - t else if x = j then c x + t else c x

theorem shift_src (c : Counts V) (i j : V) (t : Nat) :
    shift c i j t i = c i - t := by simp [shift]

theorem shift_dst (c : Counts V) {i j : V} (h : i ≠ j) (t : Nat) :
    shift c i j t j = c j + t := by simp [shift, Ne.symm h]

theorem shift_other (c : Counts V) {i j x : V} (hi : x ≠ i) (hj : x ≠ j) (t : Nat) :
    shift c i j t x = c x := by simp [shift, hi, hj]

omit [DecidableEq V] in theorem mass_perm {xs ys : List V} (p : xs.Perm ys) (c : Counts V) :
    mass xs c = mass ys c := (p.map c).sum_nat

theorem mass_pair (vs : List V) (c : Counts V) {i j : V}
    (hi : i ∈ vs) (hj : j ∈ vs) (hij : i ≠ j) :
    mass vs c = c i + c j + mass ((vs.erase i).erase j) c := by
  have hj' : j ∈ vs.erase i := List.mem_erase_of_ne (Ne.symm hij) |>.mpr hj
  have hp := (List.perm_cons_erase hi).trans (List.Perm.cons i (List.perm_cons_erase hj'))
  rw [mass_perm hp c]
  simp [mass, Nat.add_assoc]

omit [DecidableEq V] in theorem mass_congr (vs : List V) (c d : Counts V) (h : ∀ x ∈ vs, c x = d x) :
    mass vs c = mass vs d := by
  unfold mass
  rw [List.map_congr_left h]

theorem erased_pair_ne (vs : List V) (hn : vs.Nodup) {i j x : V}
    (hx : x ∈ (vs.erase i).erase j) : x ≠ i ∧ x ≠ j := by
  have h1 := (List.Nodup.mem_erase_iff (hn.erase i)).mp hx
  have h2 := (List.Nodup.mem_erase_iff hn).mp h1.2
  exact ⟨h2.1,h1.1⟩

theorem mass_shift (vs : List V) (c : Counts V) (hn : vs.Nodup) {i j : V}
    (hi : i ∈ vs) (hj : j ∈ vs) (hij : i ≠ j) {t : Nat} (ht : t <= c i) :
    mass vs (shift c i j t) = mass vs c := by
  rw [mass_pair vs _ hi hj hij, mass_pair vs c hi hj hij,
    shift_src, shift_dst c hij]
  have he : mass ((vs.erase i).erase j) (shift c i j t) = mass ((vs.erase i).erase j) c := by
    apply mass_congr
    intro x hx
    obtain ⟨hxi,hxj⟩ := erased_pair_ne vs hn hx
    exact shift_other c hxi hxj t
  rw [he]
  omega

theorem mass_pair_bound (vs : List V) (c : Counts V) {i j : V}
    (hi : i ∈ vs) (hj : j ∈ vs) (hij : i ≠ j) : c i + c j <= mass vs c := by
  rw [mass_pair vs c hi hj hij]
  omega

theorem mass_triple_bound (vs : List V) (c : Counts V) {i j l : V}
    (hi : i ∈ vs) (hj : j ∈ vs) (hl : l ∈ vs)
    (hij : i ≠ j) (hil : i ≠ l) (hjl : j ≠ l) :
    c i + c j + c l <= mass vs c := by
  rw [mass_pair vs c hi hj hij]
  have hli : l ∈ vs.erase i := (List.mem_erase_of_ne (Ne.symm hil)).mpr hl
  have hlj : l ∈ (vs.erase i).erase j := (List.mem_erase_of_ne (Ne.symm hjl)).mpr hli
  have hp := mass_perm (List.perm_cons_erase hlj) c
  simp [mass] at hp
  unfold mass at *
  omega

theorem shift_compose (c : Counts V) {i j : V} (hij : i ≠ j) (t u : Nat) :
    shift (shift c i j t) i j u = shift c i j (t+u) := by
  funext x
  by_cases hi : x = i
  · subst x; simp [shift]; omega
  · by_cases hj : x = j
    · subst x; simp [shift, Ne.symm hij, Nat.add_assoc]
    · simp [shift, hi, hj]

theorem shift_support_same (c : Counts V) {i j : V} (hij : i ≠ j) {t : Nat}
    (ht : 1 <= t) (hsmall : t < c i) (x : V) :
    0 < shift c i j t x ↔ 0 < shift c i j 1 x := by
  by_cases hi : x = i
  · subst x; simp [shift]; omega
  · by_cases hj : x = j
    · subst x; simp [shift, Ne.symm hij]; omega
    · simp [shift, hi, hj]

def Acyclic (arc : V → V → Prop) (c : Counts V) : Prop :=
  ∀ a b d, 0 < c a → 0 < c b → 0 < c d → ¬ (arc a b ∧ arc b d ∧ arc d a)

def Feasible (vs : List V) (arc : V → V → Prop) (alpha : Counts V) (k : Nat) (c : Counts V) : Prop :=
  mass vs c = k ∧ (∀ x, c x <= alpha x) ∧ Acyclic arc c

def Move (vs : List V) (arc : V → V → Prop) (alpha : Counts V) (k : Nat)
    (c : Counts V) (i j : V) : Prop :=
  i ≠ j ∧ arc i j ∧ 0 < c i ∧ Feasible vs arc alpha k (shift c i j 1)

-- A feasible first transfer from a persistent donor can be repeated until
-- it holds two tokens, provided the recipient has sufficient capacity.
-- The upper bound k-5 uses a second distinct persistent escape (>=3 tokens).
theorem repeat_feasible (vs : List V) (hn : vs.Nodup) (hall : ∀ x : V, x ∈ vs)
    (arc : V → V → Prop) (alpha : Counts V) (k : Nat) (c : Counts V)
    {i j l : V} (hij : i ≠ j) (hil : i ≠ l) (hjl : j ≠ l)
    (hci : 3 <= c i) (hcl : 3 <= c l) (hcap : k-5 <= alpha j)
    (hf : Feasible vs arc alpha k c)
    (hfirst : Feasible vs arc alpha k (shift c i j 1))
    {t : Nat} (ht : 1 <= t) (htop : t <= c i - 2) :
    Feasible vs arc alpha k (shift c i j t) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [mass_shift vs c hn (hall i) (hall j) hij (by omega), hf.1]
  · intro x
    by_cases hxi : x = i
    · subst x; simp [shift]; have := hf.2.1 i; omega
    · by_cases hxj : x = j
      · subst x
        rw [shift_dst c hij]
        have hp := mass_triple_bound vs c (hall i) (hall j) (hall l) hij hil hjl
        rw [hf.1] at hp
        omega
      · rw [shift_other c hxi hxj]; exact hf.2.1 x
  · intro a b d ha hb hd
    have hs x := shift_support_same c hij ht (by omega : t < c i) x
    exact hfirst.2.2 a b d ((hs a).mp ha) ((hs b).mp hb) ((hs d).mp hd)

def InRegion (C : Counts V → Prop) (E : V → Bool) : Prop :=
  ∀ c, C c → ∀ i, E i = true → 3 <= c i

-- Only an escape recipient can leave the normalized sink SCC.
def ClosedOutside (vs : List V) (arc : V → V → Prop) (alpha : Counts V) (k : Nat)
    (C : Counts V → Prop) (E : V → Bool) : Prop :=
  ∀ c, C c → ∀ i j, E j = false → Move vs arc alpha k c i j → C (shift c i j 1)

theorem no_escape_to_outside (vs : List V) (hn : vs.Nodup) (hall : ∀ x : V, x ∈ vs)
    (arc : V → V → Prop) (alpha : Counts V) (k : Nat)
    (C : Counts V → Prop) (E : V → Bool)
    (hpersist : InRegion C E)
    (hclose : ClosedOutside vs arc alpha k C E)
    (htwo : ∀ i, E i = true → ∃ l, l ≠ i ∧ E l = true)
    (hcap : ∀ j, E j = false → k-5 <= alpha j)
    {c : Counts V} (hc : C c) (hf : Feasible vs arc alpha k c)
    {i j : V} (hi : E i = true) (hj : E j = false) :
    ¬ Move vs arc alpha k c i j := by
  intro hm
  obtain ⟨hij, harc, _, hfirst⟩ := hm
  obtain ⟨l,hli,hl⟩ := htwo i hi
  have hjl : j ≠ l := by intro h; subst l; simp [hj] at hl
  have hci := hpersist c hc i hi
  have hcl := hpersist c hc l hl
  have hrep : ∀ t, t <= c i - 2 → C (shift c i j t) := by
    intro t
    induction t with
    | zero =>
      intro _
      have hz : shift c i j 0 = c := by
        funext x; simp [shift]
      rw [hz]; exact hc
    | succ t ih =>
      intro ht
      have hct := ih (by omega)
      have hnxt := repeat_feasible vs hn hall arc alpha k c hij (Ne.symm hli) hjl hci hcl
        (hcap j hj) hf hfirst (t := t+1) (by omega) ht
      have hstep : Move vs arc alpha k (shift c i j t) i j := by
        refine ⟨hij,harc,?_,?_⟩
        · rw [shift_src]; omega
        · rw [shift_compose c hij]; exact hnxt
      have hh := hclose _ hct i j hj hstep
      rw [shift_compose c hij] at hh
      exact hh
  have hfinal := hpersist _ (hrep (c i - 2) (by omega)) i hi
  rw [shift_src] at hfinal
  omega


def residual (vs : List V) (E : V → Bool) (c : Counts V) : Nat :=
  mass vs (fun x => if E x then 0 else c x)

-- The exact change of residual mass under any elementary count transfer.
theorem residual_shift (vs : List V) (hn : vs.Nodup) (hall : ∀ x : V, x ∈ vs)
    (E : V → Bool) (c : Counts V) {i j : V} (hij : i ≠ j) (hci : 0 < c i) :
    residual vs E (shift c i j 1) + (if E j then 1 else 0) =
      residual vs E c + (if E i then 1 else 0) := by
  unfold residual
  rw [mass_pair vs _ (hall i) (hall j) hij, mass_pair vs _ (hall i) (hall j) hij]
  have he : mass ((vs.erase i).erase j) (fun x => if E x then 0 else shift c i j 1 x) =
      mass ((vs.erase i).erase j) (fun x => if E x then 0 else c x) := by
    apply mass_congr
    intro x hx
    obtain ⟨hxi,hxj⟩ := erased_pair_ne vs hn hx
    rw [shift_other c hxi hxj]
  rw [he, shift_src, shift_dst c hij]
  cases E i <;> cases E j <;> simp <;> omega

theorem move_occupied (vs : List V) (hn : vs.Nodup) (hall : ∀ x : V, x ∈ vs)
    (arc : V → V → Prop) (alpha : Counts V) (k : Nat) (c : Counts V)
    {i j : V} (hij : i ≠ j) (ha : arc i j) (hci : 0 < c i)
    (hcj : 0 < c j) (hcap : c j + 1 <= alpha j) (hf : Feasible vs arc alpha k c) :
    Move vs arc alpha k c i j := by
  refine ⟨hij,ha,hci,?_,?_,?_⟩
  · rw [mass_shift vs c hn (hall i) (hall j) hij (by omega), hf.1]
  · intro x
    by_cases hxi : x = i
    · subst x; rw [shift_src]; have := hf.2.1 i; omega
    · by_cases hxj : x = j
      · subst x; rw [shift_dst c hij]; exact hcap
      · rw [shift_other c hxi hxj]; exact hf.2.1 x
  · intro a b d ha hb hd
    have hs (x : V) (hx : 0 < shift c i j 1 x) : 0 < c x := by
      by_cases hxi : x = i
      · subst x; exact hci
      · by_cases hxj : x = j
        · subst x; exact hcj
        · rw [shift_other c hxi hxj] at hx; exact hx
    exact hf.2.2 a b d (hs a ha) (hs b hb) (hs d hd)

def Tournament (arc : V → V → Prop) : Prop :=
  (∀ a, ¬ arc a a) ∧ ∀ a b, a ≠ b → (arc a b ∧ ¬ arc b a) ∨ (arc b a ∧ ¬ arc a b)

-- All data and hypotheses used by the count-rigidity step; E is the actual
-- recipient set of outside edges of a normalized sink count SCC.
structure Data (V : Type) [DecidableEq V] where
  vs : List V
  arc : V → V → Prop
  alpha : Counts V
  k : Nat
  C : Counts V → Prop
  E : V → Bool
  b : Counts V
  nodup : vs.Nodup
  complete : ∀ x, x ∈ vs
  tournament : Tournament arc
  feasible : ∀ c, C c → Feasible vs arc alpha k c
  persistent : InRegion C E
  closedOutside : ClosedOutside vs arc alpha k C E
  twoEscapes : ∀ i, E i = true → ∃ l, l ≠ i ∧ E l = true
  outsideCapacity : ∀ j, E j = false → k-5 <= alpha j
  capBound : ∀ c, C c → ∀ i, c i <= b i
  capFeasible : ∀ i, b i <= alpha i
  closedCap : ∀ c, C c → ∀ i j, Move vs arc alpha k c i j →
    (∀ x, shift c i j 1 x <= b x) → C (shift c i j 1)
  actualEscape : ∀ i, E i = true → ∃ c j, C c ∧ Move vs arc alpha k c j i ∧ ¬ C (shift c j i 1)

variable (D : Data V)

theorem no_outgoing (D : Data V) {c : Counts V} (hc : D.C c) {i j : V}
    (hi : D.E i = true) (hj : D.E j = false) : ¬ Move D.vs D.arc D.alpha D.k c i j :=
  no_escape_to_outside D.vs D.nodup D.complete D.arc D.alpha D.k D.C D.E
    D.persistent D.closedOutside D.twoEscapes D.outsideCapacity hc (D.feasible c hc) hi hj

theorem outsider_beats_escape (D : Data V) {c : Counts V} (hc : D.C c) {i j : V}
    (hi : D.E i = true) (hj : D.E j = false) (hcj : 0 < c j) : D.arc j i := by
  have hij : i ≠ j := by intro h; subst j; simp [hi] at hj
  obtain ⟨l,hli,hl⟩ := D.twoEscapes i hi
  have hjl : j ≠ l := by intro h; subst l; simp [hj] at hl
  have hci := D.persistent c hc i hi
  have hcl := D.persistent c hc l hl
  have hp := mass_triple_bound D.vs c (D.complete i) (D.complete j) (D.complete l) hij (Ne.symm hli) hjl
  rw [(D.feasible c hc).1] at hp
  have hcap := D.outsideCapacity j hj
  rcases D.tournament.2 i j hij with ha | ha
  · have hm := move_occupied D.vs D.nodup D.complete D.arc D.alpha D.k c hij ha.1 (by omega) hcj (by omega) (D.feasible c hc)
    exact False.elim (no_outgoing D hc hi hj hm)
  · exact ha.1

-- A path is a finite sequence of legal count moves staying in C.
inductive Path (D : Data V) : Counts V → Counts V → Prop
  | refl (c) : D.C c → Path D c c
  | next {c d : Counts V} (i j : V) : D.C c → Move D.vs D.arc D.alpha D.k c i j →
      Path D (shift c i j 1) d → Path D c d

theorem residual_step_le (D : Data V) {c : Counts V} (hc : D.C c) {i j : V}
    (hm : Move D.vs D.arc D.alpha D.k c i j) :
    residual D.vs D.E (shift c i j 1) <= residual D.vs D.E c := by
  have h := residual_shift D.vs D.nodup D.complete D.E c hm.1 hm.2.2.1
  cases hi : D.E i <;> cases hj : D.E j <;> simp [hi,hj] at h
  · omega
  · omega
  · exact False.elim (no_outgoing D hc hi hj hm)
  · omega

theorem residual_path_le (D : Data V) {c d : Counts V} (hp : Path D c d) :
    residual D.vs D.E d <= residual D.vs D.E c := by
  induction hp with
  | refl => exact Nat.le_refl _
  | next i j hc hm _ ih => exact Nat.le_trans ih (residual_step_le D hc hm)

def Strong (D : Data V) : Prop := ∀ c d, D.C c → D.C d → Path D c d

theorem residual_constant (D : Data V) (hs : Strong D) {c d : Counts V}
    (hc : D.C c) (hd : D.C d) : residual D.vs D.E c = residual D.vs D.E d :=
  Nat.le_antisymm (residual_path_le D (hs d c hd hc)) (residual_path_le D (hs c d hc hd))

omit [DecidableEq V] in theorem mass_positive (vs : List V) (f : V → Nat) :
    0 < mass vs f ↔ ∃ x ∈ vs, 0 < f x := by
  induction vs with
  | nil => simp [mass]
  | cons a xs ih =>
    simp only [mass, List.map_cons, List.sum_cons] at *
    constructor
    · intro h
      by_cases ha : 0 < f a
      · exact ⟨a, List.mem_cons_self,ha⟩
      · obtain ⟨x,hx,hfx⟩ := ih.mp (by omega)
        exact ⟨x,List.mem_cons_of_mem _ hx,hfx⟩
    · rintro ⟨x,hx,hfx⟩
      rcases List.mem_cons.mp hx with he | ht
      · subst x; omega
      · have := ih.mpr ⟨x,ht,hfx⟩; omega

theorem residual_positive (D : Data V) (c : Counts V) :
    0 < residual D.vs D.E c ↔ ∃ j, D.E j = false ∧ 0 < c j := by
  unfold residual
  rw [mass_positive]
  constructor
  · rintro ⟨j,_,hj⟩
    cases he : D.E j <;> simp [he] at hj
    exact ⟨j,he,hj⟩
  · rintro ⟨j,he,hj⟩
    exact ⟨j,D.complete j,by simpa [he] using hj⟩

-- A finite nonempty triangle-free induced subtournament has a source.
omit [DecidableEq V] in theorem source_list (arc : V → V → Prop) (ht : Tournament arc)
    (xs : List V) (hn : xs.Nodup) (hne : xs ≠ [])
    (hac : ∀ a b c, a ∈ xs → b ∈ xs → c ∈ xs → ¬ (arc a b ∧ arc b c ∧ arc c a)) :
    ∃ a ∈ xs, ∀ b ∈ xs, a ≠ b → arc a b := by
  induction xs with
  | nil => exact False.elim (hne rfl)
  | cons x xs ih =>
    have hnd := List.nodup_cons.mp hn
    by_cases hempty : xs = []
    · subst xs
      refine ⟨x,List.mem_cons_self,?_⟩
      intro b hb hxb
      simp at hb
      exact False.elim (hxb hb.symm)
    obtain ⟨y,hy,hsource⟩ := ih hnd.2 hempty
      (fun a b c ha hb hc => hac a b c (List.mem_cons_of_mem _ ha) (List.mem_cons_of_mem _ hb) (List.mem_cons_of_mem _ hc))
    have hxy : x ≠ y := by intro h; subst y; exact hnd.1 hy
    rcases ht.2 x y hxy with harc | harc
    · refine ⟨x,List.mem_cons_self,?_⟩
      intro b hb hxb
      rcases List.mem_cons.mp hb with he | hbt
      · exact False.elim (hxb he.symm)
      by_cases hyb : y = b
      · subst b; exact harc.1
      rcases ht.2 x b hxb with h | h
      · exact h.1
      · exact False.elim (hac x y b List.mem_cons_self (List.mem_cons_of_mem _ hy) hb
          ⟨harc.1,hsource b hbt hyb,h.1⟩)
    · refine ⟨y,List.mem_cons_of_mem _ hy,?_⟩
      intro b hb hyb
      rcases List.mem_cons.mp hb with he | hbt
      · subst b; exact harc.1
      · exact hsource b hbt hyb

theorem escape_source (D : Data V) {c : Counts V} (hc : D.C c)
    (hne : ∃ i, D.E i = true) : ∃ i, D.E i = true ∧ ∀ j, D.E j = true → ¬ D.arc j i := by
  let xs := D.vs.filter D.E
  have hn : xs.Nodup := D.nodup.filter _
  have hm (i : V) : i ∈ xs ↔ D.E i = true := by
    simp [xs,D.complete]
  have hxs : xs ≠ [] := by
    intro h
    obtain ⟨i,hi⟩ := hne
    have := (hm i).mpr hi
    rw [h] at this
    exact List.not_mem_nil this
  obtain ⟨i,hi,hsource⟩ := source_list D.arc D.tournament xs hn hxs (by
    intro a b d ha hb hd
    exact (D.feasible c hc).2.2 a b d
      (by have := D.persistent c hc a ((hm a).mp ha); omega)
      (by have := D.persistent c hc b ((hm b).mp hb); omega)
      (by have := D.persistent c hc d ((hm d).mp hd); omega))
  refine ⟨i,(hm i).mp hi,?_⟩
  intro j hj harc
  by_cases he : j = i
  · subst j; exact D.tournament.1 i harc
  · rcases D.tournament.2 i j (Ne.symm he) with h | h
    · exact h.2 harc
    · exact h.2 (hsource j ((hm j).mpr hj) (Ne.symm he))

theorem residual_nonzero (D : Data V) (hs : Strong D) {c : Counts V} (hc : D.C c)
    (hne : ∃ i, D.E i = true) : ∃ j, D.E j = false ∧ 0 < c j := by
  obtain ⟨i,hi,hsource⟩ := escape_source D hc hne
  obtain ⟨d,j,hd,hm,_⟩ := D.actualEscape i hi
  have hj : D.E j = false := by
    cases he : D.E j
    · rfl
    · exact False.elim (hsource j he hm.2.1)
  have hr := (residual_positive D d).mpr ⟨j,hj,hm.2.2.1⟩
  rw [residual_constant D hs hd hc] at hr
  exact (residual_positive D c).mp hr

-- Main formal result: every actual escape is always at its cap.  All
-- hypotheses are explicit; the independent fiber argument gives persistence
-- and at least two escapes, and normalized count sinkhood gives the closures.
theorem escape_rigidity (D : Data V) (hs : Strong D) {c : Counts V} (hc : D.C c)
    {i : V} (hi : D.E i = true) : c i = D.b i := by
  have hbound := D.capBound c hc i
  by_cases he : c i = D.b i
  · exact he
  obtain ⟨j,hj,hcj⟩ := residual_nonzero D hs hc ⟨i,hi⟩
  have hji : j ≠ i := by intro h; subst j; simp [hi] at hj
  have hci := D.persistent c hc i hi
  have ha := outsider_beats_escape D hc hi hj hcj
  have hcap := D.capFeasible i
  have hm := move_occupied D.vs D.nodup D.complete D.arc D.alpha D.k c hji ha hcj (by omega) (by omega) (D.feasible c hc)
  have hwithin : ∀ x, shift c j i 1 x <= D.b x := by
    intro x
    by_cases hxj : x = j
    · subst x; rw [shift_src]; have := D.capBound c hc j; omega
    · by_cases hxi : x = i
      · subst x; rw [shift_dst c hji]; omega
      · rw [shift_other c hxj hxi]; exact D.capBound c hc x
  have hd := D.closedCap c hc j i hm hwithin
  have hconst := residual_constant D hs hc hd
  have hchange := residual_shift D.vs D.nodup D.complete D.E c hji hcj
  simp [hi,hj] at hchange
  omega

#print axioms no_escape_to_outside
#print axioms outsider_beats_escape
#print axioms residual_nonzero
#print axioms escape_rigidity
end EscapeRigidity25
