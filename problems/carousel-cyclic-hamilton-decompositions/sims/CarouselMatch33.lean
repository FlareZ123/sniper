import Std

namespace CarouselMatch33

/-- Ordered forbidden-residue matching. `Avoid f y` requires equal lengths and no
    position receiving its forbidden residue. Values may repeat in either list. -/
def Avoid : List Nat → List Nat → Prop
  | [], [] => True
  | f :: fs, y :: ys => f ≠ y ∧ Avoid fs ys
  | _, _ => False

theorem countTwoLe (a b : Nat) (hne : a ≠ b) (xs : List Nat) :
    xs.count a + xs.count b ≤ xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    by_cases ha : x = a
    · subst x
      simp [List.count_cons_of_ne hne] at *
      omega
    · by_cases hb : x = b
      · subst x
        simp [List.count_cons_of_ne ha] at *
        omega
      · simp [List.count_cons_of_ne ha, List.count_cons_of_ne hb]
        omega

private theorem uniqueSaturated (f : Nat) (fs ys : List Nat)
    (hl : ys.length = fs.length + 1) {a b : Nat}
    (ha : a ≠ f) (hb : b ≠ f)
    (sa : (f :: fs).count a + ys.count a = ys.length)
    (sb : (f :: fs).count b + ys.count b = ys.length) : a = b := by
  apply Classical.byContradiction
  intro hab
  have h1 := countTwoLe a b hab fs
  have h2 := countTwoLe a b hab ys
  rw [List.count_cons_of_ne (Ne.symm ha)] at sa
  rw [List.count_cons_of_ne (Ne.symm hb)] at sb
  omega

private theorem chooseEntry (f : Nat) (fs ys : List Nat)
    (hl : ys.length = fs.length + 1)
    (hc : ∀ a, (f :: fs).count a + ys.count a ≤ ys.length) :
    ∃ y ∈ ys, y ≠ f ∧
      ∀ a, a ≠ f → (f :: fs).count a + ys.count a = ys.length → a = y := by
  classical
  by_cases hs : ∃ a, a ≠ f ∧ (f :: fs).count a + ys.count a = ys.length
  · obtain ⟨a, hne, hsat⟩ := hs
    have ha := List.count_le_length (a := a) (l := fs)
    have he := hsat
    rw [List.count_cons_of_ne (Ne.symm hne)] at he
    have hpos : 0 < ys.count a := by omega
    refine ⟨a, List.count_pos_iff.mp hpos, hne, ?_⟩
    intro b hb hbs
    exact uniqueSaturated f fs ys hl hb hne hbs hsat
  · have hnot : ∃ y ∈ ys, y ≠ f := by
      apply Classical.byContradiction
      intro hn
      have he : ys.count f = ys.length := List.count_eq_length.mpr (by
        intro y hy
        apply Classical.byContradiction
        intro hne
        exact hn ⟨y, hy, Ne.symm hne⟩)
      have hf := hc f
      rw [List.count_cons_self, he] at hf
      omega
    obtain ⟨y, hy, hn⟩ := hnot
    exact ⟨y, hy, hn, fun a ha he => False.elim (hs ⟨a, ha, he⟩)⟩

/-- The special Hall criterion for a bipartite graph in which a position forbids
    exactly one color: for each color, its two multiplicities sum to at most t.
    No Hall theorem, finite search, distinctness assumption or primality is needed. -/
theorem avoidMatch (fs ys : List Nat) (hl : fs.length = ys.length)
    (hc : ∀ a, fs.count a + ys.count a ≤ ys.length) :
    ∃ zs, zs.Perm ys ∧ Avoid fs zs := by
  induction fs generalizing ys with
  | nil =>
    have hy : ys = [] := List.length_eq_zero_iff.mp (by simpa using hl.symm)
    subst ys
    exact ⟨[], List.Perm.refl [], trivial⟩
  | cons f fs ih =>
    have he : ys.length = fs.length + 1 := by simpa using hl.symm
    obtain ⟨y, hy, hn, hselect⟩ := chooseEntry f fs ys he hc
    have hlen : fs.length = (ys.erase y).length := by
      rw [List.length_erase_of_mem hy]
      omega
    have hcount : ∀ a, fs.count a + (ys.erase y).count a ≤ (ys.erase y).length := by
      intro a
      have ho := hc a
      rw [← hlen]
      by_cases haf : a = f
      · subst a
        rw [List.count_erase_of_ne (Ne.symm hn)]
        rw [List.count_cons_self] at ho
        omega
      · rw [List.count_cons_of_ne (Ne.symm haf)] at ho
        by_cases hay : a = y
        · subst a
          have hp := List.count_pos_iff.mpr hy
          rw [List.count_erase_self]
          omega
        · rw [List.count_erase_of_ne hay]
          have hstrict : fs.count a + ys.count a < ys.length := by
            apply Classical.byContradiction
            intro hns
            have hsat : (f :: fs).count a + ys.count a = ys.length := by
              rw [List.count_cons_of_ne (Ne.symm haf)]
              omega
            exact hay (hselect a haf hsat)
          omega
    obtain ⟨zs, hp, hz⟩ := ih (ys.erase y) hlen hcount
    exact ⟨y :: zs, (hp.cons y).trans (List.perm_cons_erase hy).symm, hn.symm, hz⟩

theorem avoidLength {fs ys : List Nat} (h : Avoid fs ys) : fs.length = ys.length := by
  induction fs generalizing ys with
  | nil => cases ys <;> simp [Avoid] at *
  | cons f fs ih =>
    cases ys with
    | nil => simp [Avoid] at h
    | cons y ys =>
      have h' := ih h.2
      simp [h']


/-- Necessity, by counting positions of any fixed color in the two lists. -/
theorem avoidCount {fs ys : List Nat} (h : Avoid fs ys) (a : Nat) :
    fs.count a + ys.count a ≤ ys.length := by
  induction fs generalizing ys with
  | nil => cases ys <;> simp [Avoid] at *
  | cons f fs ih =>
    cases ys with
    | nil => simp [Avoid] at h
    | cons y ys =>
      have hn : f ≠ y := h.1
      have ht := ih h.2
      by_cases hf : f = a
      · subst f
        rw [List.count_cons_self, List.count_cons_of_ne (Ne.symm hn)]
        simp only [List.length_cons]
        omega
      · by_cases hy : y = a
        · subst y
          rw [List.count_cons_of_ne hf, List.count_cons_self]
          simp only [List.length_cons]
          omega
        · rw [List.count_cons_of_ne hf, List.count_cons_of_ne hy]
          simp only [List.length_cons]
          omega

/-- Exact necessary and sufficient criterion for a forbidden-color matching. -/
theorem avoidMatchIff (fs ys : List Nat) :
    (∃ zs, zs.Perm ys ∧ Avoid fs zs) ↔
      fs.length = ys.length ∧ ∀ a, fs.count a + ys.count a ≤ ys.length := by
  constructor
  · rintro ⟨zs, hp, hz⟩
    refine ⟨(avoidLength hz).trans hp.length_eq, ?_⟩
    intro a
    have hc := avoidCount hz a
    rw [hp.count_eq a, hp.length_eq] at hc
    exact hc
  · rintro ⟨hl, hc⟩
    exact avoidMatch fs ys hl hc

/-- A permutation of colors can always be lifted to a permutation of the
    original entries, even when several distinct entries have the same color. -/
theorem liftPermutation {α : Type} [BEq α] [LawfulBEq α]
    (color : α → Nat) (zs : List Nat) (xs : List α)
    (h : zs.Perm (xs.map color)) :
    ∃ out : List α, out.Perm xs ∧ out.map color = zs := by
  induction zs generalizing xs with
  | nil =>
    have he := h.length_eq
    have hx : xs = [] := List.length_eq_zero_iff.mp (by simpa using he.symm)
    subst xs
    exact ⟨[], List.Perm.refl [], rfl⟩
  | cons z zs ih =>
    have hz : z ∈ xs.map color := h.mem_iff.mp (by simp)
    obtain ⟨x, hx, hc⟩ := List.mem_map.mp hz
    have hp := (List.perm_cons_erase hx).map color
    rw [List.map_cons, hc] at hp
    have ht : zs.Perm ((xs.erase x).map color) := (h.trans hp).cons_inv
    obtain ⟨out, hout, hm⟩ := ih (xs.erase x) ht
    exact ⟨x :: out, (hout.cons x).trans (List.perm_cons_erase hx).symm, by simp [hc, hm]⟩

/-- The exact multiplicity criterion applied directly to labeled entries. -/
theorem matchEntries {α : Type} [BEq α] [LawfulBEq α]
    (color : α → Nat) (fs : List Nat) (xs : List α)
    (hl : fs.length = xs.length)
    (hc : ∀ a, fs.count a + (xs.map color).count a ≤ xs.length) :
    ∃ out : List α, out.Perm xs ∧ Avoid fs (out.map color) := by
  obtain ⟨zs, hp, hz⟩ := avoidMatch fs (xs.map color) (by simpa using hl) (by simpa using hc)
  obtain ⟨out, ho, hm⟩ := liftPermutation color zs xs hp
  exact ⟨out, ho, hm ▸ hz⟩

/-- With distinct allowed colors and a surplus of entries, any shorter list
    of forbidden colors can be matched; unmatched entries are retained. -/
theorem surplusMatch (fs ys : List Nat) (hn : ys.Nodup)
    (hl : fs.length < ys.length) :
    ∃ used rest, (used ++ rest).Perm ys ∧ Avoid fs used := by
  induction fs generalizing ys with
  | nil => exact ⟨[], ys, List.Perm.refl ys, trivial⟩
  | cons f fs ih =>
    have hne : ∃ y ∈ ys, y ≠ f := by
      apply Classical.byContradiction
      intro hno
      have he : ys.count f = ys.length := List.count_eq_length.mpr (by
        intro y hy
        apply Classical.byContradiction
        intro hneq
        exact hno ⟨y, hy, Ne.symm hneq⟩)
      have hle := List.nodup_iff_count.mp hn f
      simp only [List.length_cons] at hl
      omega
    obtain ⟨y, hy, hneq⟩ := hne
    have ht : fs.length < (ys.erase y).length := by
      rw [List.length_erase_of_mem hy]
      simp only [List.length_cons] at hl
      omega
    obtain ⟨used, rest, hp, ha⟩ := ih (ys.erase y) (hn.erase y) ht
    exact ⟨y :: used, rest, (hp.cons y).trans (List.perm_cons_erase hy).symm, hneq.symm, ha⟩

/-- Distinct available colors and enough forbidden positions of different
    colors imply the exact matching criterion. -/
theorem distinctMatch (fs ys : List Nat) (hn : ys.Nodup)
    (hl : fs.length = ys.length)
    (hc : ∀ a ∈ ys, ∃ f ∈ fs, f ≠ a) :
    ∃ zs, zs.Perm ys ∧ Avoid fs zs := by
  apply avoidMatch fs ys hl
  intro a
  by_cases ha : a ∈ ys
  · obtain ⟨f, hf, hne⟩ := hc a ha
    have hle := List.nodup_iff_count.mp hn a
    have hfc := List.count_le_length (a := a) (l := fs)
    have hstrict : fs.count a < fs.length := by
      apply Classical.byContradiction
      intro hno
      have he : fs.count a = fs.length := by omega
      exact hne ((List.count_eq_length.mp he f hf).symm)
    omega
  · rw [List.count_eq_zero.mpr ha]
    simpa [← hl] using (List.count_le_length (a := a) (l := fs))

/-- Marked final-row matching: forbidden lists U,V for currently unmarked
    and already marked positions. Only U must receive target colors. Target
    and other lists partition a row of pairwise distinct colors. If U exactly
    exhausts targets, every target must be allowed somewhere in U. V is
    assumed nonconstant, ensuring that every leftover color is allowed there. -/
theorem markedDistinctMatch (U V targets other : List Nat)
    (hn : (targets ++ other).Nodup)
    (hu : U.length ≤ targets.length)
    (hl : U.length + V.length = targets.length + other.length)
    (hU : U.length = targets.length → ∀ a ∈ targets, ∃ f ∈ U, f ≠ a)
    (hV : ∃ f ∈ V, ∃ g ∈ V, f ≠ g) :
    ∃ used out, (used ++ out).Perm (targets ++ other) ∧
      Avoid U used ∧ Avoid V out ∧ ∀ a ∈ used, a ∈ targets := by
  have htarget := (List.nodup_append.mp hn).1
  have hpart : ∃ used rest, (used ++ rest).Perm targets ∧ Avoid U used := by
    by_cases he : U.length = targets.length
    · obtain ⟨used, hp, ha⟩ := distinctMatch U targets htarget he (hU he)
      exact ⟨used, [], by simpa using hp, ha⟩
    · exact surplusMatch U targets htarget (by omega)
  obtain ⟨used, rest, hp, huMatch⟩ := hpart
  have hpo : (used ++ (rest ++ other)).Perm (targets ++ other) := by
    simpa [List.append_assoc] using hp.append_right other
  have hnr : (rest ++ other).Nodup := (List.nodup_append.mp (hpo.nodup_iff.mpr hn)).2.1
  have hlen := hpo.length_eq
  have hused := avoidLength huMatch
  have hv : V.length = (rest ++ other).length := by
    simp only [List.length_append] at hlen ⊢
    omega
  have hcover : ∀ a ∈ rest ++ other, ∃ f ∈ V, f ≠ a := by
    intro a _
    obtain ⟨f, hf, g, hg, hfg⟩ := hV
    by_cases he : f = a
    · exact ⟨g, hg, fun h => hfg (he.trans h.symm)⟩
    · exact ⟨f, hf, he⟩
  obtain ⟨out, hout, ha⟩ := distinctMatch V (rest ++ other) hnr hv hcover
  refine ⟨used, out, (hout.append_left used).trans hpo, huMatch, ha, ?_⟩
  intro a ham
  exact hp.mem_iff.mp (List.mem_append_left rest ham)

#print axioms avoidMatchIff
#print axioms matchEntries
#print axioms markedDistinctMatch


/-- A labeled column, after the penultimate row has been assigned. A safe
    column already had a mark before that row, so its entry may be exchanged. -/
structure Slot where
  label : Nat
  psum : Nat
  entry : Nat
  safe : Bool
  deriving DecidableEq, BEq, ReflBEq, LawfulBEq

def Slot.base (s : Slot) : Nat × Nat × Bool × Option Nat :=
  (s.label, s.psum, s.safe, if s.safe then none else some s.entry)

/-- An exchange preserves all column labels, psum sums and safety flags;
    it also preserves the exact entry at every unsafe column and the entire
    multiset of penultimate entries. Column order itself is immaterial. -/
def Stable (old new : List Slot) : Prop :=
  (new.map Slot.base).Perm (old.map Slot.base) ∧
  (new.map Slot.entry).Perm (old.map Slot.entry)

theorem stableRefl (xs : List Slot) : Stable xs xs :=
  ⟨List.Perm.refl _, List.Perm.refl _⟩

theorem stableTrans {xs ys zs : List Slot} (h : Stable xs ys) (g : Stable ys zs) :
    Stable xs zs := ⟨g.1.trans h.1, g.2.trans h.2⟩

theorem stableLength {xs ys : List Slot} (h : Stable xs ys) : ys.length = xs.length := by
  simpa using h.1.length_eq

def unsafeCount (xs : List Slot) : Nat := xs.countP (fun s => !s.safe)

theorem stableUnsafe {xs ys : List Slot} (h : Stable xs ys) : unsafeCount ys = unsafeCount xs := by
  have hp := h.1.countP_eq (fun b => !b.2.2.1)
  simpa [unsafeCount, Slot.base, List.countP_map, Function.comp_def] using hp

def rightColors (color : Nat → Nat) (xs : List Slot) : List Nat :=
  xs.map (fun s => color s.entry)

theorem stableColors {xs ys : List Slot} (h : Stable xs ys) (color : Nat → Nat) :
    (rightColors color ys).Perm (rightColors color xs) := by
  simpa [rightColors, List.map_map, Function.comp_def] using h.2.map color

def combined (comb : Nat → Nat → Nat) (xs : List Slot) : List Nat :=
  xs.map (fun s => comb s.psum s.entry)

def goodSlot (comb : Nat → Nat → Nat) (z : Nat) (s : Slot) : Bool :=
  s.safe && (comb s.psum s.entry == z)

private theorem goodCount (comb : Nat → Nat → Nat) (z : Nat) (xs : List Slot) :
    (combined comb xs).count z ≤ (xs.filter (goodSlot comb z)).length + unsafeCount xs := by
  induction xs with
  | nil => simp [combined, unsafeCount]
  | cons s xs ih =>
    simp only [combined, unsafeCount, List.map_cons, List.count_cons, List.countP_cons,
      List.filter_cons, goodSlot] at *
    by_cases hs : s.safe = true <;> by_cases hz : comb s.psum s.entry = z <;>
      simp [hs, hz] at * <;> omega

private theorem distinctGood (color : Nat → Nat) (comb : Nat → Nat → Nat)
    (z R : Nat) (xs : List Slot)
    (hgood : R < (xs.filter (goodSlot comb z)).length)
    (hR : ∀ a, (rightColors color xs).count a ≤ R) :
    ∃ p ∈ xs, ∃ q ∈ xs, p.safe = true ∧ q.safe = true ∧
      comb p.psum p.entry = z ∧ comb q.psum q.entry = z ∧
      color p.entry ≠ color q.entry := by
  let gs := xs.filter (goodSlot comb z)
  have hnonempty : gs ≠ [] := by
    intro hnil
    have hl : gs.length = 0 := by simp [hnil]
    change R < gs.length at hgood
    omega
  let p := gs.head hnonempty
  have hp : p ∈ gs := List.head_mem hnonempty
  have hq : ∃ q ∈ gs, color p.entry ≠ color q.entry := by
    apply Classical.byContradiction
    intro hno
    have hall : ∀ a ∈ rightColors color gs, color p.entry = a := by
      intro a ha
      obtain ⟨q, hq, he⟩ := List.mem_map.mp ha
      apply Classical.byContradiction
      intro hne
      exact hno ⟨q, hq, fun heq => hne (heq.trans he)⟩
    have he := List.count_eq_length.mpr hall
    have hsub : (rightColors color gs).Sublist (rightColors color xs) := by
      exact List.Sublist.map _ List.filter_sublist
    have hle := hsub.count_le (color p.entry)
    have hcap := hR (color p.entry)
    have hel : (rightColors color gs).count (color p.entry) = gs.length := by simpa [rightColors] using he
    change R < gs.length at hgood
    omega
  obtain ⟨q, hq, hne⟩ := hq
  obtain ⟨hpx, hpg⟩ := List.mem_filter.mp hp
  obtain ⟨hqx, hqg⟩ := List.mem_filter.mp hq
  simp [goodSlot] at hpg hqg
  exact ⟨p, hpx, q, hqx, hpg.1, hqg.1, hpg.2, hqg.2, hne⟩

/-- One repair step for an oversized forbidden-color class. It moves two
    safe entries of different colors within that class, reducing it by two.
    No other class exceeds t-R after the step. The only algebraic condition
    is cancellation of different right colors for a fixed left psum sum. -/
theorem balanceStep (color : Nat → Nat) (comb : Nat → Nat → Nat)
    (cancel : ∀ x y y', color y ≠ color y' → comb x y ≠ comb x y')
    (xs : List Slot) (R d z : Nat)
    (ht : 2*R+1 ≤ xs.length) (hd : 2*R+d ≤ xs.length)
    (hu : unsafeCount xs ≤ d) (hR : ∀ a, (rightColors color xs).count a ≤ R)
    (hz : xs.length-R < (combined comb xs).count z) :
    ∃ ys, Stable xs ys ∧
      (combined comb ys).count z + 2 = (combined comb xs).count z ∧
      ∀ a, a ≠ z → (combined comb ys).count a ≤ ys.length-R := by
  have hg := goodCount comb z xs
  have hgood : R < (xs.filter (goodSlot comb z)).length := by omega
  obtain ⟨p, hp, q, hq, hps, hqs, hpz, hqz, hne⟩ := distinctGood color comb z R xs hgood hR
  have hqp : q ≠ p := by
    intro he
    subst q
    exact hne rfl
  have hqe : q ∈ xs.erase p := (List.mem_erase_of_ne hqp).mpr hq
  let rest := (xs.erase p).erase q
  have hpq : xs.Perm (p :: q :: rest) :=
    (List.perm_cons_erase hp).trans ((List.perm_cons_erase hqe).cons p)
  let p' : Slot := {p with entry := q.entry}
  let q' : Slot := {q with entry := p.entry}
  let ys := p' :: q' :: rest
  have hbaseP : p'.base = p.base := by simp [p', Slot.base, hps]
  have hbaseQ : q'.base = q.base := by simp [q', Slot.base, hqs]
  have hs : Stable xs ys := by
    constructor
    · have hpb := (hpq.map Slot.base).symm
      simpa [ys, hbaseP, hbaseQ] using hpb
    · have hpe := (hpq.map Slot.entry).symm
      have hsw := List.Perm.swap p.entry q.entry (rest.map Slot.entry)
      exact hsw.trans hpe
  have hpne : comb p'.psum p'.entry ≠ z := by
    intro he
    exact cancel p.psum p.entry q.entry hne (hpz.trans he.symm)
  have hqne : comb q'.psum q'.entry ≠ z := by
    intro he
    exact cancel q.psum q.entry p.entry (Ne.symm hne) (hqz.trans he.symm)
  have hcount := (hpq.map (fun s => comb s.psum s.entry)).count_eq z
  have hcount' : (combined comb xs).count z = (combined comb rest).count z + 2 := by
    simpa [combined, hpz, hqz, Nat.add_assoc] using hcount
  have hycount : (combined comb ys).count z = (combined comb rest).count z := by
    simp [ys, combined, List.count_cons_of_ne hpne, List.count_cons_of_ne hqne]
  have hl := hpq.length_eq
  have hly := stableLength hs
  refine ⟨ys, hs, by omega, ?_⟩
  intro a ha
  have htwo := countTwoLe a z ha (combined comb rest)
  have hc : (combined comb ys).count a ≤ (combined comb rest).count a + 2 := by
    simp only [ys, combined, List.map_cons, List.count_cons]
    split <;> split <;> omega
  rw [show (combined comb rest).length = rest.length by simp [combined]] at htwo
  simp only [List.length_cons] at hl
  omega

/-- Iterate the repair. No cardinality bound, primality, or distinctness of
    the actual entries is required beyond the displayed multiplicity cap. -/
theorem balanceColors (color : Nat → Nat) (comb : Nat → Nat → Nat)
    (cancel : ∀ x y y', color y ≠ color y' → comb x y ≠ comb x y')
    (xs : List Slot) (R d z : Nat)
    (ht : 2*R+1 ≤ xs.length) (hd : 2*R+d ≤ xs.length)
    (hu : unsafeCount xs ≤ d) (hR : ∀ a, (rightColors color xs).count a ≤ R)
    (hother : ∀ a, a ≠ z → (combined comb xs).count a ≤ xs.length-R) :
    ∃ ys, Stable xs ys ∧ ∀ a, (combined comb ys).count a ≤ ys.length-R := by
  by_cases hz : (combined comb xs).count z ≤ xs.length-R
  · refine ⟨xs, stableRefl xs, ?_⟩
    intro a
    by_cases ha : a = z
    · simpa [ha] using hz
    · exact hother a ha
  · have hbad : xs.length-R < (combined comb xs).count z := by omega
    obtain ⟨ys, hs, hdec, hyother⟩ := balanceStep color comb cancel xs R d z ht hd hu hR hbad
    have hlen := stableLength hs
    have hyu : unsafeCount ys ≤ d := by rw [stableUnsafe hs]; exact hu
    have hyR : ∀ a, (rightColors color ys).count a ≤ R := by
      intro a
      rw [(stableColors hs color).count_eq a]
      exact hR a
    obtain ⟨zs, hsz, hfin⟩ := balanceColors color comb cancel ys R d z
      (by omega) (by omega) hyu hyR hyother
    exact ⟨zs, stableTrans hs hsz, hfin⟩
termination_by (combined comb xs).count z
decreasing_by omega

/-- Balance every combined forbidden-color class, allowing swaps only at
    safe columns. There can be at most one oversized class initially. -/
theorem balanceAll (color : Nat → Nat) (comb : Nat → Nat → Nat)
    (cancel : ∀ x y y', color y ≠ color y' → comb x y ≠ comb x y')
    (xs : List Slot) (R d : Nat)
    (ht : 2*R+1 ≤ xs.length) (hd : 2*R+d ≤ xs.length)
    (hu : unsafeCount xs ≤ d) (hR : ∀ a, (rightColors color xs).count a ≤ R) :
    ∃ ys, Stable xs ys ∧ ∀ a, (combined comb ys).count a ≤ ys.length-R := by
  classical
  by_cases hb : ∃ z, xs.length-R < (combined comb xs).count z
  · obtain ⟨z, hz⟩ := hb
    apply balanceColors color comb cancel xs R d z ht hd hu hR
    intro a ha
    have htwo := countTwoLe a z ha (combined comb xs)
    rw [show (combined comb xs).length = xs.length by simp [combined]] at htwo
    omega
  · refine ⟨xs, stableRefl xs, ?_⟩
    intro a
    by_cases h : xs.length-R < (combined comb xs).count a
    · exact False.elim (hb ⟨a,h⟩)
    · omega

#print axioms balanceAll


/-- The nonnegative representative of the additive inverse modulo r. -/
def negMod (r a : Nat) : Nat := if a % r = 0 then 0 else r - a % r

theorem addZeroIff (r a b : Nat) (hr : 0 < r) :
    (a+b)%r = 0 ↔ b%r = negMod r a := by
  have ha := Nat.mod_lt a hr
  have hb := Nat.mod_lt b hr
  rw [Nat.add_mod_eq_ite]
  unfold negMod
  split <;> split <;> omega

theorem addCancelMod (r a b c : Nat) (hr : 0 < r)
    (he : (a+b)%r = (a+c)%r) : b%r = c%r := by
  have ha := Nat.mod_lt a hr
  have hb := Nat.mod_lt b hr
  have hc := Nat.mod_lt c hr
  rw [Nat.add_mod_eq_ite, Nat.add_mod_eq_ite] at he
  split at he <;> split at he <;> omega

theorem negModCancel (r a b : Nat) (hr : 0 < r) (h : negMod r a = negMod r b) :
    a%r = b%r := by
  have ha := Nat.mod_lt a hr
  have hb := Nat.mod_lt b hr
  unfold negMod at h
  split at h <;> split at h <;> omega

def forbidden (r x y : Nat) : Nat := negMod r (x+y)

theorem forbiddenCancel (r : Nat) (hr : 0 < r) :
    ∀ x y y', y%r ≠ y'%r → forbidden r x y ≠ forbidden r x y' := by
  intro x y y' hne he
  exact hne (addCancelMod r x y y' hr (negModCancel r (x+y) (x+y') hr he))

/-- The displayed result checks actual column sums, not merely a color-level
    condition. The list of slots is ordered to agree with the final row. -/
def NonzeroColumns (r : Nat) : List Slot → List Nat → Prop
  | [], [] => True
  | s::ss, y::ys => (s.psum+s.entry+y)%r ≠ 0 ∧ NonzeroColumns r ss ys
  | _, _ => False

theorem avoidNonzero (r : Nat) (hr : 0 < r) (ss : List Slot) (ys : List Nat)
    (h : Avoid (combined (forbidden r) ss) (ys.map (· % r))) : NonzeroColumns r ss ys := by
  induction ss generalizing ys with
  | nil => cases ys <;> simp [combined, Avoid, NonzeroColumns] at *
  | cons s ss ih =>
    cases ys with
    | nil => simp [combined, Avoid] at h
    | cons y ys =>
      have hn : forbidden r s.psum s.entry ≠ y%r := h.1
      refine ⟨?_, ih ys h.2⟩
      intro hz
      exact hn ((addZeroIff r (s.psum+s.entry) y hr).mp hz).symm

theorem stableLabels {xs ys : List Slot} (h : Stable xs ys) :
    (ys.map Slot.label).Perm (xs.map Slot.label) := by
  have hp := h.1.map (fun b => b.1)
  simpa [Slot.base, List.map_map, Function.comp_def] using hp

theorem stableMark {xs ys : List Slot} (h : Stable xs ys) (target : Nat → Prop)
    (hm : ∀ s ∈ xs, s.safe = true ∨ target s.entry) :
    ∀ s ∈ ys, s.safe = true ∨ target s.entry := by
  intro s hs
  by_cases hsafe : s.safe = true
  · exact Or.inl hsafe
  · have hb : s.base ∈ xs.map Slot.base := h.1.mem_iff.mp (List.mem_map.mpr ⟨s,hs,rfl⟩)
    obtain ⟨p,hp,he⟩ := List.mem_map.mp hb
    have hps : p.safe = s.safe := by
      exact congrArg (fun b : Nat × Nat × Bool × Option Nat => b.2.2.1) he
    have hpe := congrArg (fun b : Nat × Nat × Bool × Option Nat => b.2.2.2) he
    have hentry : p.entry = s.entry := by
      simpa [Slot.base, hps, hsafe] using hpe
    rcases hm p hp with htrue | htarget
    · exact False.elim (hsafe (hps.symm.trans htrue))
    · exact Or.inr (hentry ▸ htarget)

/-- Complete repeated-residue final two-row repair, including exact preservation
    of the previously supplied marks. No use of Hall or an unproved assertion
    of convergence, and the theorem applies to all positive moduli. -/
theorem markedRepeatedMatch (r R d : Nat) (hr : 0 < r)
    (ss : List Slot) (last : List Nat) (target : Nat → Prop)
    (ht : 2*R+1 ≤ ss.length) (hd : 2*R+d ≤ ss.length)
    (hu : unsafeCount ss ≤ d) (hR : ∀ a, (rightColors (· % r) ss).count a ≤ R)
    (hlast : ∀ a, (last.map (· % r)).count a ≤ R)
    (hlen : last.length = ss.length)
    (hm : ∀ s ∈ ss, s.safe = true ∨ target s.entry) :
    ∃ ys zs, Stable ss ys ∧ zs.Perm last ∧ NonzeroColumns r ys zs ∧
      (∀ s ∈ ys, s.safe = true ∨ target s.entry) := by
  obtain ⟨ys, hs, hc⟩ := balanceAll (· % r) (forbidden r) (forbiddenCancel r hr) ss R d ht hd hu hR
  have hl := stableLength hs
  have he : (combined (forbidden r) ys).length = last.length := by
    simp only [combined, List.length_map]
    omega
  have hcount : ∀ a, (combined (forbidden r) ys).count a + (last.map (· % r)).count a ≤ last.length := by
    intro a
    have h1 := hc a
    have h2 := hlast a
    omega
  obtain ⟨zs, hp, ha⟩ := matchEntries (· % r) (combined (forbidden r) ys) last he hcount
  exact ⟨ys,zs,hs,hp,avoidNonzero r hr ys zs ha,stableMark hs target hm⟩

#print axioms forbiddenCancel
#print axioms stableMark
#print axioms markedRepeatedMatch

end CarouselMatch33
