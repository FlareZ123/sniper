import Std

namespace SeriesSplit85

variable {A : Type} [DecidableEq A]

-- All results here are alphabet-independent; they need no field structure.
def mismatch (a b : A) : Nat := if a = b then 0 else 1

theorem mismatch_comm (a b : A) : mismatch a b = mismatch b a := by
  by_cases h : a = b <;> simp [mismatch, h, eq_comm]

theorem mismatch_triangle (a b c : A) : mismatch a c ≤ mismatch a b + mismatch b c := by
  by_cases h : a = c
  · simp [mismatch, h]
  · by_cases h' : a = b
    · subst b; simp [mismatch, h]
    · simp [mismatch, h, h']

def indicator (a b : A) : Bool := decide (a = b)
def cross (a b c : A) : Nat := if indicator a c = indicator b c then 0 else 1

def multiplicity (a : A) (L : List A) : Nat := (L.map (fun b => if b = a then 1 else 0)).sum

theorem multiplicity_eq_zero (a : A) (L : List A) (h : a ∉ L) :
    multiplicity a L = 0 := by
  induction L with
  | nil => rfl
  | cons b L ih =>
    have hb : b ≠ a := by intro he; subst b; exact h List.mem_cons_self
    have hl : a ∉ L := by intro hm; exact h (List.mem_cons_of_mem _ hm)
    change (if b = a then 1 else 0) + multiplicity a L = 0
    simp [hb, ih hl]

theorem multiplicity_eq_one (a : A) (L : List A) (nd : L.Nodup) (h : a ∈ L) :
    multiplicity a L = 1 := by
  induction L with
  | nil => simp at h
  | cons b L ih =>
    have hp := List.nodup_cons.mp nd
    change (if b = a then 1 else 0) + multiplicity a L = 1
    rcases List.mem_cons.mp h with he | hm
    · subst b; simp [multiplicity_eq_zero a L hp.1]
    · have hn : b ≠ a := by intro e; subst b; exact hp.1 hm
      simp [hn, ih hp.2 hm]

theorem cross_point (a b c : A) (h : a ≠ b) :
    cross a b c = (if c = a then 1 else 0) + (if c = b then 1 else 0) := by
  by_cases ha : c = a
  · subst c; simp [cross, indicator, h, Ne.symm h]
  · by_cases hb : c = b
    · subst c; simp [cross, indicator, h, Ne.symm h]
    · simp [cross, indicator, ha, hb, Ne.symm ha, Ne.symm hb]

theorem cross_sum_distinct (a b : A) (L : List A) (h : a ≠ b) :
    (L.map (cross a b)).sum = multiplicity a L + multiplicity b L := by
  induction L with
  | nil => rfl
  | cons c L ih =>
    simp only [List.map_cons, List.sum_cons, multiplicity] at *
    rw [cross_point a b c h, ih]
    omega

theorem cross_self_sum (a : A) (L : List A) : (L.map (cross a a)).sum = 0 := by
  induction L with
  | nil => rfl
  | cons c L ih =>
    change cross a a c + (L.map (cross a a)).sum = 0
    simp [cross, ih]

theorem cross_sum (a b : A) (L : List A) (nd : L.Nodup) (ha : a ∈ L) (hb : b ∈ L) :
    (L.map (cross a b)).sum = 2 * mismatch a b := by
  by_cases h : a = b
  · subst b
    simp [mismatch, cross_self_sum]
  · rw [cross_sum_distinct a b L h, multiplicity_eq_one a L nd ha,
       multiplicity_eq_one b L nd hb]
    simp [mismatch, h]

abbrev Edge := Nat × Nat

def edgeMismatch (z : Nat → A) (e : Edge) : Nat := mismatch (z e.1) (z e.2)
def edgeCut (z : Nat → A) (c : A) (e : Edge) : Nat := cross (z e.1) (z e.2) c
def cutSize (z : Nat → A) (G : List Edge) (c : A) : Nat := (G.map (edgeCut z c)).sum
def equalityCost (z : Nat → A) (G : List Edge) : Nat := (G.map (edgeMismatch z)).sum

theorem sum_map_add {B : Type} (L : List B) (f g : B → Nat) :
    (L.map (fun a => f a + g a)).sum = (L.map f).sum + (L.map g).sum := by
  induction L with
  | nil => rfl
  | cons a L ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem sum_map_zero {B : Type} (L : List B) (f : B → Nat) (h : ∀ b ∈ L, f b = 0) :
    (L.map f).sum = 0 := by
  induction L with
  | nil => rfl
  | cons a L ih => simp only [List.map_cons, List.sum_cons, h a List.mem_cons_self, ih (fun b hb => h b (List.mem_cons_of_mem _ hb)), Nat.zero_add]

theorem sum_all_label_cuts (z : Nat → A) (G : List Edge) (L : List A)
    (nd : L.Nodup) (cover : ∀ e ∈ G, z e.1 ∈ L ∧ z e.2 ∈ L) :
    (L.map (cutSize z G)).sum = 2 * equalityCost z G := by
  induction G with
  | nil =>
    change (L.map (cutSize z [])).sum = 0
    exact sum_map_zero L _ (fun _ _ => rfl)
  | cons e G ih =>
    have h := cover e List.mem_cons_self
    have hh := cross_sum (z e.1) (z e.2) L nd h.1 h.2
    have hi := ih (fun f hf => cover f (List.mem_cons_of_mem _ hf))
    change (L.map (fun c => edgeCut z c e + cutSize z G c)).sum =
      2 * (edgeMismatch z e + equalityCost z G)
    rw [sum_map_add, hi]
    change (L.map (cross (z e.1) (z e.2))).sum + 2 * equalityCost z G = _
    rw [hh]
    unfold edgeMismatch
    omega

-- A smaller-side matching can route TWO paths per pair in the double-linked
-- terminal-cycle construction. Each color cut has at least twice its min side.
def minside (n d : Nat) : Nat := min n (d-n)

theorem elem_le_sum (n : Nat) (L : List Nat) (h : n ∈ L) : n ≤ L.sum := by
  induction L with
  | nil => simp at h
  | cons a L ih =>
    rcases List.mem_cons.mp h with he | hm
    · subst a; simp
    · have hi := ih hm; simp only [List.sum_cons]; omega

theorem minside_sum_rest (L : List Nat) (d : Nat)
    (small : ∀ n ∈ L, 2*n ≤ d) :
    (L.map (fun n => minside n d)).sum = L.sum := by
  induction L with
  | nil => rfl
  | cons n L ih =>
    have hn := small n List.mem_cons_self
    have hle : n ≤ d-n := by omega
    have hi := ih (fun q hq => small q (List.mem_cons_of_mem _ hq))
    change minside n d + (L.map (fun q => minside q d)).sum = n + L.sum
    rw [hi]
    simp [minside, Nat.min_eq_left hle]

theorem plurality_minside (m : Nat) (rest : List Nat)
    (maximal : ∀ n ∈ rest, n ≤ m) :
    (m :: rest).sum - m ≤ ((m :: rest).map (fun n => minside n (m+rest.sum))).sum := by
  have small : ∀ n ∈ rest, 2*n ≤ m+rest.sum := by
    intro n hn
    have h1 := maximal n hn
    have h2 := elem_le_sum n rest hn
    omega
  have he := minside_sum_rest rest (m+rest.sum) small
  simp only [List.sum_cons, List.map_cons, he]
  omega

theorem sum_bound {B : Type} (L : List B) (f g : B → Nat)
    (h : ∀ a ∈ L, f a ≤ g a) : (L.map f).sum ≤ (L.map g).sum := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ha := h a List.mem_cons_self
    have hi := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem sum_double {B : Type} (L : List B) (f : B → Nat) :
    (L.map (fun a => 2 * f a)).sum = 2 * (L.map f).sum := by
  induction L with
  | nil => rfl
  | cons a L ih => simp only [List.map_cons, List.sum_cons, ih]; omega

def terminalCount (z : Nat → A) (T : List Nat) (c : A) : Nat := multiplicity c (T.map z)

theorem terminalCount_partition (z : Nat → A) (T : List Nat) (L : List A)
    (nd : L.Nodup) (cover : ∀ t ∈ T, z t ∈ L) :
    (L.map (terminalCount z T)).sum = T.length := by
  induction T with
  | nil =>
    exact sum_map_zero L _ (fun _ _ => rfl)
  | cons t T ih =>
    have ht := cover t List.mem_cons_self
    have hi := ih (fun v hv => cover v (List.mem_cons_of_mem _ hv))
    change (L.map (fun c => (if z t = c then 1 else 0) + terminalCount z T c)).sum = T.length + 1
    rw [sum_map_add, hi]
    have hm : (L.map (fun c => if z t = c then 1 else 0)).sum = 1 := by
      have hh := multiplicity_eq_one (z t) L nd ht
      simpa only [multiplicity, eq_comm] using hh
    omega

-- The chosen plurality label is first in a nodup enumeration of the alphabet.
-- No graph or field-specific assumption beyond the exact cut lower bounds.
theorem plurality_rounding (z : Nat → A) (G : List Edge) (T : List Nat)
    (a : A) (L : List A) (nd : (a :: L).Nodup)
    (coverE : ∀ e ∈ G, z e.1 ∈ a :: L ∧ z e.2 ∈ a :: L)
    (coverT : ∀ t ∈ T, z t ∈ a :: L)
    (maximal : ∀ c ∈ L, terminalCount z T c ≤ terminalCount z T a)
    (doubleCut : ∀ c ∈ a :: L, 2 * minside (terminalCount z T c) T.length ≤ cutSize z G c) :
    T.length - terminalCount z T a ≤ equalityCost z G := by
  let m := terminalCount z T a
  let rest := L.map (terminalCount z T)
  have hd := terminalCount_partition z T (a :: L) nd coverT
  change m + rest.sum = T.length at hd
  have hm : ∀ n ∈ rest, n ≤ m := by
    intro n hn
    obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hn
    exact maximal c hc
  have hmin := plurality_minside m rest hm
  rw [hd] at hmin
  have hmin' : T.length - m ≤ ((a :: L).map (fun c => minside (terminalCount z T c) T.length)).sum := by
    have hmin2 : m + rest.sum - m ≤ ((a :: L).map (fun c => minside (terminalCount z T c) T.length)).sum := by
      simpa only [List.sum_cons, List.map_cons, List.map_map, Function.comp_def, m, rest] using hmin
    omega
  have hc := sum_bound (a :: L) (fun c => 2 * minside (terminalCount z T c) T.length) (cutSize z G) doubleCut
  rw [sum_double, sum_all_label_cuts z G (a :: L) nd coverE] at hc
  omega

-- An arbitrary equation (linear or otherwise) depends only on its occurrence
-- list. Changing labels can introduce a violation only if some occurrence changed.
def changes (x y : Nat → A) (P : List Nat) : Nat := (P.map (fun p => mismatch (x p) (y p))).sum

theorem zero_changes (x y : Nat → A) (P : List Nat) (h : changes x y P = 0) :
    P.map x = P.map y := by
  induction P with
  | nil => rfl
  | cons p P ih =>
    simp only [changes, List.map_cons, List.sum_cons] at h
    have hp : x p = y p := by
      by_cases hn : x p = y p
      · exact hn
      · simp [mismatch, hn] at h
    have hs : changes x y P = 0 := by
      simp [changes, mismatch, hp] at h ⊢; exact h
    simp [hp, ih hs]

structure Constraint (A : Type) where
  vars : List Nat
  bad : List A → Bool

def violation (x : Nat → A) (e : Constraint A) : Nat := if e.bad (e.vars.map x) then 1 else 0

theorem equation_charge (x y : Nat → A) (e : Constraint A) :
    violation y e ≤ violation x e + changes x y e.vars := by
  by_cases h : changes x y e.vars = 0
  · have hh := zero_changes x y e.vars h
    simp [violation, hh, h]
  · have hpos : 1 ≤ changes x y e.vars := by omega
    unfold violation
    split <;> omega

def allOccurrences (E : List (Constraint A)) : List Nat := E.flatMap Constraint.vars
def totalViolations (x : Nat → A) (E : List (Constraint A)) : Nat := (E.map (violation x)).sum

theorem total_charge (x y : Nat → A) (E : List (Constraint A)) :
    totalViolations y E ≤ totalViolations x E + changes x y (allOccurrences E) := by
  induction E with
  | nil => simp [totalViolations, changes, allOccurrences]
  | cons e E ih =>
    have h := equation_charge x y e
    simp [totalViolations, allOccurrences, changes, List.sum_append] at *
    omega

-- Exact marked-cost comparison, conditional only on the explicit routing and
-- uniform extension proven combinatorially in the manuscript.
theorem exact_threshold (E : List (Constraint A)) (G : List Edge) (t : Nat)
    (old : (Nat → A) → Prop) (lifted : (Nat → A) → Prop)
    (rounding : ∀ z, lifted z → ∃ y, old y ∧ changes z y (allOccurrences E) ≤ equalityCost z G)
    (extension : ∀ y, old y → ∃ z, lifted z ∧ totalViolations z E = totalViolations y E ∧ equalityCost z G = 0) :
    (∃ z, lifted z ∧ totalViolations z E + equalityCost z G ≤ t) ↔
    (∃ y, old y ∧ totalViolations y E ≤ t) := by
  constructor
  · rintro ⟨z,hz,hcost⟩
    obtain ⟨y,hy,hcharge⟩ := rounding z hz
    have ht := total_charge z y E
    exact ⟨y,hy,by omega⟩
  · rintro ⟨y,hy,hcost⟩
    obtain ⟨z,hz,h1,h2⟩ := extension y hy
    exact ⟨z,hz,by omega⟩

-- Direct literal ring argument: a nonconstant ring has positive internal
-- cost; otherwise a single link to a constant reference ring charges a change.
structure Ring where
  terminal : Nat
  rest : List Nat

def nodes (r : Ring) : List Nat := r.terminal :: r.rest

def endNode (v : Nat) : List Nat → Nat
  | [] => v
  | w :: W => endNode w W

def pathCost (z : Nat → A) (v : Nat) : List Nat → Nat
  | [] => 0
  | w :: W => mismatch (z v) (z w) + pathCost z w W

def ringCost (z : Nat → A) (r : Ring) : Nat :=
  pathCost z r.terminal r.rest + mismatch (z (endNode r.terminal r.rest)) (z r.terminal)

theorem path_zero (z : Nat → A) (v : Nat) (W : List Nat) (h : pathCost z v W = 0) :
    ∀ w ∈ v :: W, z w = z v := by
  induction W generalizing v with
  | nil =>
    intro w hw
    have he : w = v := by simpa using hw
    rw [he]
  | cons u W ih =>
    change mismatch (z v) (z u) + pathCost z u W = 0 at h
    have he : z v = z u := by
      by_cases hh : z v = z u
      · exact hh
      · simp [mismatch, hh] at h
    have hz : pathCost z u W = 0 := by omega
    intro w hw
    rcases List.mem_cons.mp hw with hh | hm
    · subst w; rfl
    · exact (ih u hz w hm).trans he.symm

theorem ring_zero (z : Nat → A) (r : Ring) (h : ringCost z r = 0) (w : Nat) (hw : w ∈ nodes r) :
    z w = z r.terminal := by
  unfold ringCost at h
  exact path_zero z r.terminal r.rest (by omega) w hw

theorem ring_reference_charge (z : Nat → A) (r0 r : Ring) (e : Edge)
    (h0 : ringCost z r0 = 0) (hu : e.1 ∈ nodes r) (hv : e.2 ∈ nodes r0) :
    mismatch (z r.terminal) (z r0.terminal) ≤ ringCost z r + edgeMismatch z e := by
  by_cases hr : ringCost z r = 0
  · have h1 := ring_zero z r hr e.1 hu
    have h2 := ring_zero z r0 h0 e.2 hv
    simp [edgeMismatch, h1, h2, hr]
  · have hp : 1 ≤ ringCost z r := by omega
    unfold mismatch
    split <;> omega

def terminalChanges (z : Nat → A) (a : A) (R : List Ring) : Nat :=
  (R.map (fun r => mismatch (z r.terminal) a)).sum

def ringCosts (z : Nat → A) (R : List Ring) : Nat := (R.map (ringCost z)).sum

theorem all_nonconstant_charge (z : Nat → A) (a : A) (R : List Ring)
    (h : ∀ r ∈ R, ringCost z r ≠ 0) : terminalChanges z a R ≤ ringCosts z R := by
  apply sum_bound
  intro r hr
  have hp := h r hr
  unfold mismatch
  split <;> omega

theorem reference_sum (z : Nat → A) (r0 : Ring) (R : List Ring) (link : Ring → Edge)
    (h0 : ringCost z r0 = 0)
    (hu : ∀ r ∈ R, (link r).1 ∈ nodes r)
    (hv : ∀ r ∈ R, (link r).2 ∈ nodes r0) :
    terminalChanges z (z r0.terminal) R ≤ ringCosts z R + equalityCost z (R.map link) := by
  induction R with
  | nil => simp [terminalChanges, ringCosts, equalityCost]
  | cons r R ih =>
    have h := ring_reference_charge z r0 r (link r) h0 (hu r List.mem_cons_self) (hv r List.mem_cons_self)
    have hi := ih (fun q hq => hu q (List.mem_cons_of_mem _ hq)) (fun q hq => hv q (List.mem_cons_of_mem _ hq))
    simp only [terminalChanges, ringCosts, equalityCost, List.map_cons, List.sum_cons] at *
    omega

theorem perm_sum_nat {a b : List Nat} (h : a.Perm b) : a.sum = b.sum := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y l => simp; omega
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

-- The reference links are actual distinct edges, expressed as a multiset
-- inclusion by adjoining a list of unused links. All other edge costs are nonnegative.
theorem literal_ring_rounding (z : Nat → A) (r0 : Ring) (R : List Ring) (link : Ring → Edge)
    (G unused : List Edge) (h0 : ringCost z r0 = 0)
    (hu : ∀ r ∈ R, (link r).1 ∈ nodes r)
    (hv : ∀ r ∈ R, (link r).2 ∈ nodes r0)
    (inc : (R.map link ++ unused).Perm G) :
    terminalChanges z (z r0.terminal) (r0 :: R) ≤ ringCosts z (r0 :: R) + equalityCost z G := by
  have h := reference_sum z r0 R link h0 hu hv
  have hp := perm_sum_nat (inc.map (edgeMismatch z))
  simp only [List.map_append, List.sum_append] at hp
  simp only [terminalChanges, ringCosts, equalityCost, List.map_cons, List.sum_cons] at *
  simp [mismatch] at *
  omega

#print axioms cross_sum
#print axioms sum_all_label_cuts
#print axioms plurality_minside
#print axioms terminalCount_partition
#print axioms plurality_rounding
#print axioms equation_charge
#print axioms total_charge
#print axioms exact_threshold
#print axioms path_zero
#print axioms ring_reference_charge
#print axioms all_nonconstant_charge
#print axioms literal_ring_rounding

end SeriesSplit85
