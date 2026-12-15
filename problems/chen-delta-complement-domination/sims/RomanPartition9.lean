import Std

set_option linter.unusedSectionVars false

/- Core-only finite Roman domination. Lists enumerate vertices without repeats.
   All graph assumptions and all local optimization hypotheses are explicit. -/
namespace RomanPartition9

variable {V : Type} [DecidableEq V]
abbrev Adj (V : Type) := V → V → Bool

def Simple (A : Adj V) : Prop :=
  (∀ v, A v v = false) ∧ (∀ u v, A u v = A v u)

def comp (A : Adj V) : Adj V := fun u v => if u = v then false else !A u v

def wt (xs : List V) (f : V → Nat) : Nat := (xs.map f).sum

def RDF (xs : List V) (A : Adj V) (f : V → Nat) : Prop :=
  ∀ v ∈ xs, f v ≤ 2 ∧ (f v = 0 → ∃ w ∈ xs, A v w = true ∧ f w = 2)

theorem wt_nil (f : V → Nat) : wt [] f = 0 := rfl

theorem wt_cons (v : V) (xs : List V) (f : V → Nat) :
    wt (v :: xs) f = f v + wt xs f := rfl

theorem wt_append (xs ys : List V) (f : V → Nat) :
    wt (xs ++ ys) f = wt xs f + wt ys f := by
  simp [wt, List.sum_append]

theorem wt_congr {xs : List V} {f g : V → Nat}
    (h : ∀ v ∈ xs, f v = g v) : wt xs f = wt xs g := by
  unfold wt
  rw [List.map_congr_left h]

theorem wt_mono {xs : List V} {f g : V → Nat}
    (h : ∀ v ∈ xs, f v ≤ g v) : wt xs f ≤ wt xs g := by
  induction xs with
  | nil => simp [wt]
  | cons v xs ih =>
    rw [wt_cons, wt_cons]
    have hv := h v (by simp)
    have ht := ih (fun w hw => h w (by simp [hw]))
    omega

theorem wt_add (xs : List V) (f g : V → Nat) :
    wt xs (fun v => f v + g v) = wt xs f + wt xs g := by
  induction xs with
  | nil => simp [wt]
  | cons v xs ih => rw [wt_cons, wt_cons, wt_cons, ih]; omega

theorem wt_const (xs : List V) (c : Nat) : wt xs (fun _ => c) = xs.length * c := by
  induction xs with
  | nil => simp [wt]
  | cons v xs ih => rw [wt_cons, ih, List.length_cons, Nat.add_mul]; omega

theorem wt_perm {xs ys : List V} (h : xs.Perm ys) (f : V → Nat) : wt xs f = wt ys f := by
  induction h with
  | nil => rfl
  | cons x _ ih => rw [wt_cons, wt_cons, ih]
  | swap x y l => simp only [wt_cons]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem rdf_ones (xs : List V) (A : Adj V) : RDF xs A (fun _ => 1) := by
  intro v hv; simp

theorem rdf_exists_min (xs : List V) (A : Adj V) :
    ∃ f, RDF xs A f ∧ ∀ g, RDF xs A g → wt xs f ≤ wt xs g := by
  let P := fun k : Nat => ∃ f, RDF xs A f ∧ wt xs f = k
  have hleast : ∀ k, P k → ∃ j, P j ∧ ∀ l, P l → j ≤ l := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro hk
      by_cases h : ∃ l, l < k ∧ P l
      · obtain ⟨l, hl, hp⟩ := h
        exact ih l hl hp
      · exact ⟨k, hk, fun l hl => by
          by_cases hkl : k ≤ l
          · exact hkl
          · exact False.elim (h ⟨l, by omega, hl⟩)⟩
  obtain ⟨j, ⟨f, hf, he⟩, hj⟩ := hleast (wt xs (fun _ => 1)) ⟨_, rdf_ones xs A, rfl⟩
  refine ⟨f, hf, fun g hg => ?_⟩
  rw [he]
  exact hj (wt xs g) ⟨g, hg, rfl⟩

noncomputable def opt (xs : List V) (A : Adj V) : V → Nat :=
  Classical.choose (rdf_exists_min xs A)

noncomputable def gamma (xs : List V) (A : Adj V) : Nat := wt xs (opt xs A)

theorem opt_rdf (xs : List V) (A : Adj V) : RDF xs A (opt xs A) :=
  (Classical.choose_spec (rdf_exists_min xs A)).1

theorem gamma_le {xs : List V} {A : Adj V} {f : V → Nat} (h : RDF xs A f) :
    gamma xs A ≤ wt xs f := (Classical.choose_spec (rdf_exists_min xs A)).2 f h

theorem gamma_ones (xs : List V) (A : Adj V) : gamma xs A ≤ xs.length := by
  have h := gamma_le (rdf_ones xs A)
  rw [wt_const] at h
  simpa using h

theorem rdf_congr {xs : List V} {A B : Adj V} {f g : V → Nat}
    (hab : ∀ u ∈ xs, ∀ v ∈ xs, A u v = true → B u v = true)
    (hfg : ∀ v ∈ xs, f v = g v) (hf : RDF xs A f) : RDF xs B g := by
  intro v hv
  have h := hf v hv
  constructor
  · rw [← hfg v hv]; exact h.1
  · intro hg
    obtain ⟨w, hw, haw, hfw⟩ := h.2 (by rwa [hfg v hv])
    exact ⟨w, hw, hab v hv w hw haw, (hfg w hw) ▸ hfw⟩

-- A one-vertex label change, with exact weight accounting.
def setLabel (f : V → Nat) (v : V) (c : Nat) : V → Nat :=
  fun w => if w = v then c else f w

theorem wt_set_absent {xs : List V} {f : V → Nat} {v : V} {c : Nat}
    (h : v ∉ xs) : wt xs (setLabel f v c) = wt xs f := by
  apply wt_congr
  intro w hw
  have hne : w ≠ v := fun he => h (he ▸ hw)
  simp [setLabel, hne]

theorem wt_set {xs : List V} (hn : xs.Nodup) {f : V → Nat} {v : V} {c : Nat}
    (hv : v ∈ xs) : wt xs (setLabel f v c) + f v = wt xs f + c := by
  induction xs with
  | nil => simp at hv
  | cons a xs ih =>
    rw [List.nodup_cons] at hn
    rw [List.mem_cons] at hv
    rcases hv with rfl | hv
    · rw [wt_cons, wt_cons, wt_set_absent hn.1]
      simp [setLabel]; omega
    · have hne : a ≠ v := fun he => hn.1 (he ▸ hv)
      rw [wt_cons, wt_cons]
      rw [show setLabel f v c a = f a by simp [setLabel, hne]]
      have ht := ih hn.2 hv
      omega

theorem rdf_save {xs : List V} {A : Adj V} {f : V → Nat} {v w : V}
    (hf : RDF xs A f) (hw : w ∈ xs) (_hv : v ∈ xs)
    (ha : A v w = true) (h1 : f v = 1) (h2 : f w = 2) :
    RDF xs A (setLabel f v 0) := by
  have hvw : v ≠ w := fun he => by rw [he, h2] at h1; omega
  intro x hx
  by_cases he : x = v
  · subst x
    constructor
    · simp [setLabel]
    · intro _
      exact ⟨w, hw, ha, by simp [setLabel, Ne.symm hvw, h2]⟩
  · rw [show setLabel f v 0 x = f x by simp [setLabel, he]]
    refine ⟨(hf x hx).1, ?_⟩
    intro hz
    obtain ⟨y, hy, hay, hfy⟩ := (hf x hx).2 hz
    have hyv : y ≠ v := fun h => by rw [h, h1] at hfy; omega
    exact ⟨y, hy, hay, by simp [setLabel, hyv, hfy]⟩

theorem gamma_strict_from_cross {xs : List V} {A : Adj V} {f : V → Nat}
    (hn : xs.Nodup) (hf : RDF xs A f) {v w : V} (hv : v ∈ xs) (hw : w ∈ xs)
    (ha : A v w = true) (h1 : f v = 1) (h2 : f w = 2) :
    gamma xs A + 1 ≤ wt xs f := by
  have hm := gamma_le (rdf_save hf hw hv ha h1 h2)
  have he := wt_set (c := 0) hn (f := f) hv
  omega


-- Promoting a 1 to 2 never invalidates an RDF.
theorem rdf_promote {xs : List V} {A : Adj V} {f : V → Nat} {u : V}
    (hf : RDF xs A f) (h1 : f u = 1) : RDF xs A (setLabel f u 2) := by
  intro x hx
  by_cases he : x = u
  · subst x; simp [setLabel]
  · rw [show setLabel f u 2 x = f x by simp [setLabel, he]]
    refine ⟨(hf x hx).1, ?_⟩
    intro hz
    obtain ⟨y, hy, hay, hfy⟩ := (hf x hx).2 hz
    have hyu : y ≠ u := fun h => by rw [h, h1] at hfy; omega
    exact ⟨y, hy, hay, by simp [setLabel, hyu, hfy]⟩

theorem three_ones_save {xs : List V} {A : Adj V} {f : V → Nat}
    (hn : xs.Nodup) (hf : RDF xs A f) {u v w : V}
    (hu : u ∈ xs) (hv : v ∈ xs) (hw : w ∈ xs)
    (hvu : v ≠ u) (hwu : w ≠ u) (hwv : w ≠ v)
    (hav : A v u = true) (haw : A w u = true)
    (fu : f u = 1) (fv : f v = 1) (fw : f w = 1) :
    gamma xs A + 1 ≤ wt xs f := by
  let g := setLabel f u 2
  have hg := rdf_promote hf fu
  have gu : g u = 2 := by simp [g, setLabel]
  have gv : g v = 1 := by simp [g, setLabel, hvu, fv]
  have gw : g w = 1 := by simp [g, setLabel, hwu, fw]
  let h := setLabel g v 0
  have hh : RDF xs A h := rdf_save hg hu hv hav gv gu
  have hhu : h u = 2 := by simp [h, setLabel, Ne.symm hvu, gu]
  have hhw : h w = 1 := by simp [h, setLabel, hwv, gw]
  have hmin := gamma_le (rdf_save hh hu hw haw hhw hhu)
  have e1 : wt xs g + f u = wt xs f + 2 := wt_set hn hu
  have e2 : wt xs h + g v = wt xs g + 0 := wt_set hn hv
  have e3 := wt_set (c := 0) hn (f := h) hw
  omega

def deg (xs : List V) (A : Adj V) (v : V) : Nat :=
  wt xs (fun w => if A v w then 1 else 0)

def star (A : Adj V) (v : V) : V → Nat := fun w =>
  if w = v then 2 else if A w v then 0 else 1

theorem star_rdf {xs : List V} {A : Adj V} {v : V} (hv : v ∈ xs) : RDF xs A (star A v) := by
  intro w hw
  by_cases h : w = v
  · simp [star, h]
  · by_cases hA : A w v = true
    · simp [star, h, hA]
      exact ⟨v, hv, hA, by simp⟩
    · simp [star, h, hA]

theorem star_weight {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    {v : V} (hv : v ∈ xs) : wt xs (star A v) + deg xs A v = xs.length + 1 := by
  have h : ∀ w ∈ xs, star A v w + (if A v w then 1 else 0) = setLabel (fun _ => 1) v 2 w := by
    intro w _
    by_cases he : w = v
    · subst w; simp [star, setLabel, hs.1]
    · rw [hs.2 v w]
      cases hA : A w v <;> simp [star, setLabel, he, hA]
  have e := wt_congr h
  rw [wt_add] at e
  have ee := wt_set (c := 2) hn (f := fun _ => 1) hv
  rw [wt_const] at ee
  unfold deg
  omega

theorem comp_simple {A : Adj V} (hs : Simple A) : Simple (comp A) := by
  constructor
  · intro v; simp [comp]
  · intro u v
    by_cases he : u = v
    · subst u; rfl
    · simp [comp, he, Ne.symm he, hs.2 u v]

theorem comp_comp {A : Adj V} (hs : Simple A) : comp (comp A) = A := by
  funext u v
  by_cases he : u = v
  · subst u; simp [comp, hs.1]
  · simp [comp, he]

theorem degree_complement {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    {v : V} (hv : v ∈ xs) : deg xs A v + deg xs (comp A) v + 1 = xs.length := by
  have h : ∀ w ∈ xs, (if A v w then 1 else 0) + (if comp A v w then 1 else 0) = setLabel (fun _ => 1) v 0 w := by
    intro w _
    by_cases he : w = v
    · subst w; simp [comp, setLabel, hs.1]
    · cases hA : A v w <;> simp [comp, setLabel, he, Ne.symm he, hA]
  have e := wt_congr h
  rw [wt_add] at e
  have ee := wt_set (c := 0) hn (f := fun _ => 1) hv
  rw [wt_const] at ee
  unfold deg
  omega

theorem star_min_bound {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    {v : V} (hv : v ∈ xs) : gamma xs A + deg xs A v ≤ xs.length + 1 := by
  have h := gamma_le (star_rdf (A := A) hv)
  have e := star_weight hn hs hv
  omega

theorem ordinary_bound {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    (hne : xs ≠ []) : gamma xs A + gamma xs (comp A) ≤ xs.length + 3 := by
  cases xs with
  | nil => contradiction
  | cons v xs =>
    have hv : v ∈ v :: xs := by simp
    have h1 := star_min_bound hn hs hv
    have h2 := star_min_bound hn (comp_simple hs) hv
    have h3 := degree_complement hn hs hv
    omega

theorem tight_star {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    (ht : gamma xs A + gamma xs (comp A) = xs.length + 3) {v : V} (hv : v ∈ xs) :
    gamma xs A = wt xs (star A v) ∧ gamma xs (comp A) = wt xs (star (comp A) v) := by
  have w1 := star_weight hn hs hv
  have w2 := star_weight hn (comp_simple hs) hv
  have h3 := degree_complement hn hs hv
  have h1 := gamma_le (star_rdf (A := A) hv)
  have h2 := gamma_le (star_rdf (A := comp A) hv)
  omega

theorem tight_regular {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    (ht : gamma xs A + gamma xs (comp A) = xs.length + 3)
    {v w : V} (hv : v ∈ xs) (hw : w ∈ xs) : deg xs A v = deg xs A w := by
  have w1 := star_weight hn hs hv
  have w2 := star_weight hn hs hw
  have e1 := (tight_star hn hs ht hv).1
  have e2 := (tight_star hn hs ht hw).1
  omega

theorem tight_nonzero_degree {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    (ht : gamma xs A + gamma xs (comp A) = xs.length + 3)
    {v : V} (hv : v ∈ xs) : 1 ≤ deg xs A v := by
  have w := star_weight hn hs hv
  have e := (tight_star hn hs ht hv).1
  have h := gamma_ones xs A
  omega

-- A tight graph's non-neighbor set around any root induces maximum degree one.
theorem tight_outside_no_fork {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    (ht : gamma xs A + gamma xs (comp A) = xs.length + 3)
    {r u v w : V} (hr : r ∈ xs) (hu : u ∈ xs) (hv : v ∈ xs) (hw : w ∈ xs)
    (ur : u ≠ r) (vr : v ≠ r) (wr : w ≠ r)
    (vu : v ≠ u) (wu : w ≠ u) (wv : w ≠ v)
    (hur : A u r = false) (hvr : A v r = false) (hwr : A w r = false)
    (hvu : A v u = true) (hwu : A w u = true) : False := by
  have hf := star_rdf (A := A) hr
  have hsave := three_ones_save hn hf hu hv hw vu wu wv hvu hwu
      (by simp [star, ur, hur]) (by simp [star, vr, hvr]) (by simp [star, wr, hwr])
  have he := (tight_star hn hs ht hr).1
  omega


theorem wt_filter (xs : List V) (p : V → Bool) (f : V → Nat) :
    wt (xs.filter p) f = wt xs (fun v => if p v then f v else 0) := by
  induction xs with
  | nil => rfl
  | cons v xs ih =>
    cases hv : p v <;> simp [hv, wt_cons, ih]

theorem degree_length (xs : List V) (A : Adj V) (v : V) :
    deg xs A v = (xs.filter (A v)).length := by
  have h := wt_filter xs (A v) (fun _ => 1)
  rw [wt_const, Nat.mul_one] at h
  exact h.symm

theorem nodup_filter (xs : List V) (hn : xs.Nodup) (p : V → Bool) :
    (xs.filter p).Nodup := List.Nodup.sublist (List.filter_sublist (p := p)) hn

theorem length_le_one_of_unique {xs : List V} (hn : xs.Nodup)
    (h : ∀ a ∈ xs, ∀ b ∈ xs, a = b) : xs.length ≤ 1 := by
  cases xs with
  | nil => simp
  | cons a xs =>
    cases xs with
    | nil => simp
    | cons b ys =>
      have hab := h a (by simp) b (by simp)
      have hno := (List.nodup_cons.mp hn).1
      exact False.elim (hno (by simp [hab]))

theorem degree_le_one_of_unique {xs : List V} (hn : xs.Nodup) {A : Adj V} {v : V}
    (h : ∀ a ∈ xs, ∀ b ∈ xs, A v a = true → A v b = true → a = b) : deg xs A v ≤ 1 := by
  rw [degree_length]
  apply length_le_one_of_unique (nodup_filter xs hn (A v))
  intro a ha b hb
  exact h a (List.mem_filter.mp ha).1 b (List.mem_filter.mp hb).1 (List.mem_filter.mp ha).2 (List.mem_filter.mp hb).2

theorem degree_one_neighbor {xs : List V} {A : Adj V} {v : V}
    (h : deg xs A v = 1) : ∃ w ∈ xs, A v w = true ∧ ∀ u ∈ xs, A v u = true → u = w := by
  rw [degree_length] at h
  obtain ⟨w, hw⟩ := List.length_eq_one_iff.mp h
  have hwm : w ∈ xs.filter (A v) := by rw [hw]; simp
  refine ⟨w, (List.mem_filter.mp hwm).1, (List.mem_filter.mp hwm).2, ?_⟩
  intro u hu hA
  have hm : u ∈ xs.filter (A v) := List.mem_filter.mpr ⟨hu, hA⟩
  rw [hw] at hm
  exact List.eq_of_mem_singleton hm

theorem wt_root_split {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    {r : V} (hr : r ∈ xs) (f : V → Nat) :
    wt xs f = f r + wt (xs.filter (A r)) f + wt (xs.filter (comp A r)) f := by
  have h : ∀ w ∈ xs, f w = setLabel (fun _ => 0) r (f r) w +
      (if A r w then f w else 0) + (if comp A r w then f w else 0) := by
    intro w _
    by_cases he : w = r
    · subst w; simp [comp, setLabel, hs.1]
    · cases hA : A r w <;> simp [comp, setLabel, he, Ne.symm he, hA]
  have he := wt_congr h
  rw [wt_add, wt_add, ← wt_filter, ← wt_filter] at he
  have h0 := wt_set (c := f r) hn (f := fun _ => 0) hr
  rw [wt_const] at h0
  simp at h0
  omega

theorem degree_root_split {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    {r : V} (hr : r ∈ xs) (v : V) :
    deg xs A v = (if A v r then 1 else 0) + deg (xs.filter (A r)) A v + deg (xs.filter (comp A r)) A v :=
  wt_root_split hn hs hr (fun w => if A v w then 1 else 0)

theorem wt_swap (xs ys : List V) (f : V → V → Nat) :
    wt xs (fun v => wt ys (f v)) = wt ys (fun w => wt xs (fun v => f v w)) := by
  induction xs with
  | nil =>
    simp only [wt_nil]
    rw [wt_const]; simp
  | cons v xs ih =>
    rw [wt_cons, ih]
    have he : wt ys (fun w => wt (v :: xs) (fun u => f u w)) =
        wt ys (fun w => f v w + wt xs (fun u => f u w)) := rfl
    rw [he, wt_add]

theorem cross_degree_sum (xs ys : List V) {A : Adj V} (hs : Simple A) :
    wt xs (deg ys A) = wt ys (deg xs A) := by
  unfold deg
  rw [wt_swap]
  apply wt_congr
  intro w _
  apply wt_congr
  intro v _
  rw [hs.2 v w]

-- All vertices outside the root's closed neighborhood have at most one
-- neighbor in that same outside set in an ordinary tight graph.
theorem outside_degree_le_one {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    (ht : gamma xs A + gamma xs (comp A) = xs.length + 3)
    {r b : V} (hr : r ∈ xs) (hb : b ∈ xs.filter (comp A r)) :
    deg (xs.filter (comp A r)) A b ≤ 1 := by
  apply degree_le_one_of_unique (nodup_filter xs hn (comp A r))
  intro a ha c hc hba hbc
  by_cases he : a = c
  · exact he
  · have unpack : ∀ z ∈ xs.filter (comp A r), z ∈ xs ∧ z ≠ r ∧ A z r = false := by
      intro z hz
      have hm := List.mem_filter.mp hz
      by_cases hz' : z = r
      · subst z; simp [comp] at hm
      · refine ⟨hm.1, hz', ?_⟩
        have h := hm.2
        rw [comp, ite_eq_right (Ne.symm hz'), hs.2 r z] at h
        cases hAz : A z r <;> simp_all
    obtain ⟨hb0, hbr, hb1⟩ := unpack b hb
    obtain ⟨ha0, har, ha1⟩ := unpack a ha
    obtain ⟨hc0, hcr, hc1⟩ := unpack c hc
    have hab : a ≠ b := fun he' => by subst a; rw [hs.1] at hba; contradiction
    have hcb : c ≠ b := fun he' => by subst c; rw [hs.1] at hbc; contradiction
    exact False.elim (tight_outside_no_fork hn hs ht hr hb0 ha0 hc0 hbr har hcr hab hcb (Ne.symm he)
      hb1 ha1 hc1 ((hs.2 b a) ▸ hba) ((hs.2 b c) ▸ hbc))

def MatchingShape (xs : List V) (A : Adj V) : Prop := ∀ v ∈ xs, deg xs A v = 1

def CycleFiveShape (xs : List V) (A : Adj V) : Prop := xs.length = 5 ∧ ∀ v ∈ xs, deg xs A v = 2

def LargeShape (xs : List V) (A : Adj V) : Prop :=
  MatchingShape xs A ∨ MatchingShape xs (comp A) ∨ CycleFiveShape xs A

theorem tight_small_side {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    (ht : gamma xs A + gamma xs (comp A) = xs.length + 3)
    {r : V} (hr : r ∈ xs) (hd : deg xs A r ≤ deg xs (comp A) r) :
    MatchingShape xs A ∨ CycleFiveShape xs A := by
  let N := xs.filter (A r)
  let B := xs.filter (comp A r)
  let d := deg xs A r
  have hN : N.length = d := (degree_length xs A r).symm
  have hB : B.length = deg xs (comp A) r := (degree_length xs (comp A) r).symm
  have hsplit : N.length + B.length + 1 = xs.length := by
    rw [hN, hB]; exact degree_complement hn hs hr
  have hBN : N.length ≤ B.length := by rw [hN, hB]; exact hd
  have hdpos : 1 ≤ d := tight_nonzero_degree hn hs ht hr
  have hreg : ∀ v ∈ xs, deg xs A v = d := fun v hv => tight_regular hn hs ht hv hr
  have htcomp : gamma xs (comp A) + gamma xs (comp (comp A)) = xs.length + 3 := by
    rw [comp_comp hs]; omega
  have hNcomp : ∀ a ∈ N, deg N (comp A) a ≤ 1 := by
    intro a ha
    have h := outside_degree_le_one hn (comp_simple hs) htcomp hr (b := a)
    rw [comp_comp hs] at h
    exact h ha
  have hNtoB : ∀ a ∈ N, deg B A a ≤ 1 := by
    intro a ha
    have hm := List.mem_filter.mp ha
    have hde := degree_complement (nodup_filter xs hn (A r)) hs ha
    have hdec := degree_root_split hn hs hr a
    rw [hs.2 a r, hm.2] at hdec
    have hd' := hreg a hm.1
    have hd'' := hNcomp a ha
    change deg N A a + deg N (comp A) a + 1 = N.length at hde
    change deg xs A a = 1 + deg N A a + deg B A a at hdec
    omega
  have hBtoN : ∀ b ∈ B, d ≤ deg N A b + 1 := by
    intro b hb
    have hm := List.mem_filter.mp hb
    have hA : A b r = false := by
      have h := hm.2
      by_cases he : r = b
      · subst b; simp [comp] at h
      · rw [comp, ite_eq_right he, hs.2 r b] at h
        cases hA : A b r <;> simp_all
    have hdec := degree_root_split hn hs hr b
    rw [hA] at hdec
    have hd' := hreg b hm.1
    have hb' := outside_degree_le_one hn hs ht hr hb
    change deg B A b ≤ 1 at hb'
    change deg xs A b = 0 + deg N A b + deg B A b at hdec
    omega
  have hupper := wt_mono (xs := N) (f := deg B A) (g := fun _ => 1) hNtoB
  rw [wt_const, Nat.mul_one] at hupper
  have hcross := cross_degree_sum N B hs
  by_cases h1 : d = 1
  · left
    intro v hv
    rw [hreg v hv, h1]
  · have hd2 : 2 ≤ d := by omega
    have hlo := wt_mono (xs := B) (f := fun _ => 1) (g := deg N A) (fun b hb => by have h := hBtoN b hb; omega)
    rw [wt_const, Nat.mul_one] at hlo
    have hNB : B.length ≤ N.length := by omega
    have heq : B.length = N.length := by omega
    have hdle : d ≤ 2 := by
      by_cases h : d ≤ 2
      · exact h
      · have hlo2 := wt_mono (xs := B) (f := fun _ => 2) (g := deg N A) (fun b hb => by have hp := hBtoN b hb; omega)
        rw [wt_const] at hlo2
        omega
    have hd' : d = 2 := by omega
    right
    refine ⟨by omega, fun v hv => ?_⟩
    rw [hreg v hv, hd']

theorem ordinary_tight_shape {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    (hne : xs ≠ []) (ht : gamma xs A + gamma xs (comp A) = xs.length + 3) : LargeShape xs A := by
  cases xs with
  | nil => contradiction
  | cons r ys =>
    have hr : r ∈ r :: ys := by simp
    by_cases hd : deg (r :: ys) A r ≤ deg (r :: ys) (comp A) r
    · rcases tight_small_side hn hs ht hr hd with h | h
      · exact Or.inl h
      · exact Or.inr (Or.inr h)
    · have hcc := comp_comp hs
      have ht' : gamma (r :: ys) (comp A) + gamma (r :: ys) (comp (comp A)) = (r :: ys).length + 3 := by
        rw [hcc]; omega
      have hd' : deg (r :: ys) (comp A) r ≤ deg (r :: ys) (comp (comp A)) r := by
        rw [hcc]; omega
      rcases tight_small_side hn (comp_simple hs) ht' hr hd' with h | h
      · exact Or.inr (Or.inl h)
      · right; right
        refine ⟨h.1, fun v hv => ?_⟩
        have he := degree_complement hn hs hv
        have hd2 := h.2 v hv
        have hlen : (r :: ys).length = 5 := h.1
        omega


theorem wt_ge_single {xs : List V} (f : V → Nat) {v : V} (hv : v ∈ xs) : f v ≤ wt xs f := by
  rw [wt_perm (List.perm_cons_erase hv) f, wt_cons]
  omega

theorem wt_ge_two {xs : List V} (f : V → Nat) {v w : V} (hv : v ∈ xs) (hw : w ∈ xs)
    (hne : w ≠ v) : f v + f w ≤ wt xs f := by
  rw [wt_perm (List.perm_cons_erase hv) f, wt_cons]
  have h := wt_ge_single f ((List.mem_erase_of_ne hne).mpr hw)
  omega

theorem wt_mul_const (xs : List V) (f : V → Nat) (c : Nat) :
    wt xs (fun v => f v * c) = wt xs f * c := by
  induction xs with
  | nil => simp [wt]
  | cons v xs ih => rw [wt_cons, wt_cons, ih, Nat.add_mul]

def neighborWeight (xs : List V) (A : Adj V) (f : V → Nat) (v : V) : Nat :=
    wt (xs.filter (A v)) f

theorem neighborWeight_sum (xs : List V) {A : Adj V} (hs : Simple A) (f : V → Nat) :
    wt xs (neighborWeight xs A f) = wt xs (fun v => deg xs A v * f v) := by
  have h : ∀ v ∈ xs, neighborWeight xs A f v = wt xs (fun w => if A v w then f w else 0) := by
    intro v _
    exact wt_filter xs (A v) f
  rw [wt_congr h, wt_swap]
  apply wt_congr
  intro w _
  unfold deg
  rw [← wt_mul_const]
  apply wt_congr
  intro v _
  rw [hs.2 v w]
  cases hA : A w v <;> simp

theorem gamma_maxdegree_one {xs : List V} {A : Adj V} (hs : Simple A)
    (hd : ∀ v ∈ xs, deg xs A v ≤ 1) : gamma xs A = xs.length := by
  have hf := opt_rdf xs A
  let f := opt xs A
  let z : V → Nat := fun v => if f v = 0 then 1 else 0
  let t : V → Nat := fun v => if f v = 2 then 1 else 0
  have hlocal : ∀ v ∈ xs, z v ≤ neighborWeight xs A t v := by
    intro v hv
    by_cases hz : f v = 0
    · obtain ⟨w, hw, hA, ht⟩ := (hf v hv).2 hz
      have hm : w ∈ xs.filter (A v) := List.mem_filter.mpr ⟨hw, hA⟩
      have h := wt_ge_single t hm
      have ht' : t w = 1 := by
        change f w = 2 at ht
        simp [t, ht]
      have hz' : z v = 1 := by simp [z, hz]
      unfold neighborWeight
      omega
    · simp [z, hz]
  have hsum := wt_mono hlocal
  rw [neighborWeight_sum xs hs] at hsum
  have hcomp : ∀ v ∈ xs, deg xs A v * t v ≤ t v := by
    intro v hv
    have hvd := hd v hv
    exact Nat.le_trans (Nat.mul_le_mul_right (t v) hvd) (by simp)
  have hle := wt_mono hcomp
  have hzero := Nat.le_trans hsum hle
  have he : ∀ v ∈ xs, f v + z v = 1 + t v := by
    intro v hv
    have h := (hf v hv).1
    change f v ≤ 2 at h
    have hf' : f v = 0 ∨ f v = 1 ∨ f v = 2 := by omega
    rcases hf' with h0 | h1 | h2
    · simp [z, t, h0]
    · simp [z, t, h1]
    · simp [z, t, h2]
  have he' := wt_congr he
  rw [wt_add, wt_add, wt_const, Nat.mul_one] at he'
  have hg := gamma_ones xs A
  change wt xs f ≤ xs.length at hg
  change wt xs f = xs.length
  omega

theorem rdf_weight_lt_four {xs : List V} {A : Adj V} {f : V → Nat}
    (hf : RDF xs A f) (hw : wt xs f < 4) :
    xs.length ≤ wt xs f ∨ ∃ v ∈ xs, wt xs (star A v) ≤ wt xs f := by
  by_cases he : ∃ v ∈ xs, f v = 2
  · obtain ⟨v, hv, hfv⟩ := he
    right
    refine ⟨v, hv, wt_mono ?_⟩
    intro u hu
    by_cases huv : u = v
    · subst u; simp [star, hfv]
    · have hnot : f u ≠ 2 := by
        intro hu2
        have h := wt_ge_two f hv hu huv
        omega
      by_cases hA : A u v = true
      · simp [star, huv, hA]
      · have hpos : f u ≥ 1 := by
          by_cases h0 : f u = 0
          · obtain ⟨w, hw', hAw, hf2⟩ := (hf u hu).2 h0
            by_cases hwv : w = v
            · subst w; contradiction
            · have h := wt_ge_two f hv hw' hwv
              omega
          · omega
        simp [star, huv, hA, hpos]
  · left
    have h : ∀ v ∈ xs, 1 ≤ f v := by
      intro v hv
      by_cases h0 : f v = 0
      · obtain ⟨w, hw, _, h2⟩ := (hf v hv).2 h0
        exact False.elim (he ⟨w, hw, h2⟩)
      · omega
    have hm := wt_mono (f := fun _ => 1) h
    rw [wt_const, Nat.mul_one] at hm
    exact hm

theorem gamma_regular_small_star {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    {c : Nat} (hc : c ≤ 4) (hlen : c ≤ xs.length) (hne : xs ≠ [])
    (hdeg : ∀ v ∈ xs, deg xs A v + c = xs.length + 1) : gamma xs A = c := by
  have hupper : gamma xs A ≤ c := by
    cases xs with
    | nil => contradiction
    | cons v vs =>
      have hv : v ∈ v :: vs := by simp
      have h := star_min_bound hn hs hv
      have hd := hdeg v hv
      omega
  by_cases h : c ≤ gamma xs A
  · omega
  · have hlt : wt xs (opt xs A) < 4 := by
      change gamma xs A < 4
      omega
    rcases rdf_weight_lt_four (opt_rdf xs A) hlt with hl | ⟨v, hv, hl⟩
    · change xs.length ≤ gamma xs A at hl
      omega
    · have he := star_weight hn hs hv
      have hd := hdeg v hv
      change wt xs (star A v) ≤ gamma xs A at hl
      omega

theorem large_shape_tight {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    (hlen : 3 ≤ xs.length) (h : LargeShape xs A) :
    gamma xs A + gamma xs (comp A) = xs.length + 3 := by
  have hne : xs ≠ [] := by intro he; simp [he] at hlen
  rcases h with h | h | h
  · have h1 := gamma_maxdegree_one hs (fun v hv => by rw [h v hv]; omega)
    have h2 := gamma_regular_small_star hn (comp_simple hs) (c := 3) (by omega) hlen hne
      (fun v hv => by have hdc := degree_complement hn hs hv; have hd := h v hv; omega)
    omega
  · have h1 := gamma_maxdegree_one (comp_simple hs) (fun v hv => by rw [h v hv]; omega)
    have h2 := gamma_regular_small_star hn hs (c := 3) (by omega) hlen hne
      (fun v hv => by have hdc := degree_complement hn hs hv; have hd := h v hv; omega)
    omega
  · have h5 : xs.length = 5 := h.1
    have h1 := gamma_regular_small_star hn hs (c := 4) (by omega) (by omega) hne
      (fun v hv => by have hd := h.2 v hv; omega)
    have h2 := gamma_regular_small_star hn (comp_simple hs) (c := 4) (by omega) (by omega) hne
      (fun v hv => by have hd := h.2 v hv; have hc := degree_complement hn hs hv; omega)
    omega

theorem ordinary_tight_iff {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    (hlen : 3 ≤ xs.length) :
    gamma xs A + gamma xs (comp A) = xs.length + 3 ↔ LargeShape xs A := by
  constructor
  · exact ordinary_tight_shape hn hs (by intro h; simp [h] at hlen)
  · exact large_shape_tight hn hs hlen


-- Local tightness and flexible optimal labels, including orders one and two.
def budget (xs : List V) : Nat := if xs.length ≤ 2 then 2 * xs.length else xs.length + 3

theorem degree_small_le_one {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    (hl : xs.length ≤ 2) {v : V} (hv : v ∈ xs) : deg xs A v ≤ 1 := by
  have h := degree_complement hn hs hv
  omega

theorem small_gamma {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    (hl : xs.length ≤ 2) : gamma xs A = xs.length :=
  gamma_maxdegree_one hs (fun _v hv => degree_small_le_one hn hs hl hv)

theorem local_bound {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    (hne : xs ≠ []) : gamma xs A + gamma xs (comp A) ≤ budget xs := by
  by_cases h : xs.length ≤ 2
  · have h1 := small_gamma hn hs h
    have h2 := small_gamma hn (comp_simple hs) h
    simp [budget, h, h1, h2]; omega
  · have hb := ordinary_bound hn hs hne
    simpa [budget, h] using hb

theorem local_tight_iff {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A) :
    gamma xs A + gamma xs (comp A) = budget xs ↔ (xs.length ≤ 2 ∨ LargeShape xs A) := by
  by_cases h : xs.length ≤ 2
  · have h1 := small_gamma hn hs h
    have h2 := small_gamma hn (comp_simple hs) h
    simp [budget, h, h1, h2]; omega
  · have h3 : 3 ≤ xs.length := by omega
    simpa [budget, h] using ordinary_tight_iff hn hs h3

def MinLabel (xs : List V) (A : Adj V) (f : V → Nat) : Prop := RDF xs A f ∧ wt xs f = gamma xs A

theorem minlabel_opt (xs : List V) (A : Adj V) : MinLabel xs A (opt xs A) := ⟨opt_rdf xs A, rfl⟩

theorem degree_pos_neighbor {xs : List V} {A : Adj V} {v : V} (h : 1 ≤ deg xs A v) :
    ∃ w ∈ xs, A v w = true := by
  rw [degree_length] at h
  generalize he : xs.filter (A v) = l at h
  cases l with
  | nil => simp at h
  | cons w ws =>
    have hm : w ∈ xs.filter (A v) := by rw [he]; simp
    exact ⟨w, (List.mem_filter.mp hm).1, (List.mem_filter.mp hm).2⟩

theorem local_flex_one {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    (ht : gamma xs A + gamma xs (comp A) = budget xs) {v : V} (hv : v ∈ xs) :
    ∃ f, MinLabel xs A f ∧ f v = 1 := by
  by_cases h : xs.length ≤ 2
  · refine ⟨fun _ => 1, ⟨rdf_ones xs A, ?_⟩, rfl⟩
    rw [small_gamma hn hs h, wt_const, Nat.mul_one]
  · have ht' : gamma xs A + gamma xs (comp A) = xs.length + 3 := by simpa [budget, h] using ht
    have htc : gamma xs (comp A) + gamma xs (comp (comp A)) = xs.length + 3 := by
      rw [comp_comp hs]; omega
    have hd := tight_nonzero_degree hn (comp_simple hs) htc hv
    obtain ⟨r, hr, hvr⟩ := degree_pos_neighbor hd
    have hne : v ≠ r := by
      intro he; subst r; simp [comp] at hvr
    have hA : A v r = false := by
      rw [comp, ite_eq_right hne] at hvr
      cases hA : A v r <;> simp_all
    exact ⟨star A r, ⟨star_rdf hr, (tight_star hn hs ht' hr).1.symm⟩, by simp [star, hne, hA]⟩

theorem local_flex_two {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A)
    (ht : gamma xs A + gamma xs (comp A) = budget xs) (hl : 2 ≤ xs.length)
    {v : V} (hv : v ∈ xs) :
    (∃ f, MinLabel xs A f ∧ f v = 2) ∨ (∃ f, MinLabel xs (comp A) f ∧ f v = 2) := by
  by_cases h : xs.length ≤ 2
  · have he := degree_complement hn hs hv
    have hp : deg xs A v = 1 ∨ deg xs (comp A) v = 1 := by omega
    rcases hp with h1 | h2
    · left
      refine ⟨star A v, ⟨star_rdf hv, ?_⟩, by simp [star]⟩
      have hw := star_weight hn hs hv
      have hg := small_gamma hn hs h
      omega
    · right
      refine ⟨star (comp A) v, ⟨star_rdf hv, ?_⟩, by simp [star]⟩
      have hw := star_weight hn (comp_simple hs) hv
      have hg := small_gamma hn (comp_simple hs) h
      omega
  · have ht' : gamma xs A + gamma xs (comp A) = xs.length + 3 := by simpa [budget, h] using ht
    exact Or.inl ⟨star A v, ⟨star_rdf hv, (tight_star hn hs ht' hv).1.symm⟩, by simp [star]⟩

-- Finite partitions: the flattened vertex list has no duplicates;
-- no block is empty. The block list need not be sorted.
def PartOK (bs : List (List V)) : Prop := bs.flatten.Nodup ∧ ∀ b ∈ bs, b ≠ []

theorem block_nodup {bs : List (List V)} (hn : bs.flatten.Nodup) {b : List V} (hb : b ∈ bs) : b.Nodup := by
  induction bs with
  | nil => simp at hb
  | cons a bs ih =>
    rw [List.flatten_cons, List.nodup_append] at hn
    rcases List.mem_cons.mp hb with rfl | hb
    · exact hn.1
    · exact ih hn.2.1 hb

theorem block_unique {bs : List (List V)} (hn : bs.flatten.Nodup)
    {b c : List V} (hb : b ∈ bs) (hc : c ∈ bs) {v : V} (hvb : v ∈ b) (hvc : v ∈ c) : b = c := by
  induction bs with
  | nil => simp at hb
  | cons a bs ih =>
    rw [List.flatten_cons, List.nodup_append] at hn
    rcases List.mem_cons.mp hb with hba | hbt
    · rcases List.mem_cons.mp hc with hca | hct
      · exact hba.trans hca.symm
      · have hv : v ∈ bs.flatten := List.mem_flatten.mpr ⟨c, hct, hvc⟩
        have hva : v ∈ a := hba ▸ hvb
        exact False.elim (hn.2.2 v hva v hv rfl)
    · rcases List.mem_cons.mp hc with hca | hct
      · have hv : v ∈ bs.flatten := List.mem_flatten.mpr ⟨b, hbt, hvb⟩
        have hva : v ∈ a := hca ▸ hvc
        exact False.elim (hn.2.2 v hva v hv rfl)
      · exact ih hn.2.1 hbt hct

theorem in_flatten {bs : List (List V)} {b : List V} {v : V} (hb : b ∈ bs) (hv : v ∈ b) : v ∈ bs.flatten :=
  List.mem_flatten.mpr ⟨b, hb, hv⟩

def join (bs : List (List V)) (F : List V → V → Nat) (v : V) : Nat :=
  match bs with
  | [] => 1
  | b :: rest => if v ∈ b then F b v else join rest F v

theorem join_on {bs : List (List V)} (hn : bs.flatten.Nodup) (F : List V → V → Nat)
    {b : List V} (hb : b ∈ bs) {v : V} (hv : v ∈ b) : join bs F v = F b v := by
  induction bs with
  | nil => simp at hb
  | cons a bs ih =>
    rw [List.flatten_cons, List.nodup_append] at hn
    rcases List.mem_cons.mp hb with rfl | hb
    · simp [join, hv]
    · have hno : v ∉ a := fun h => hn.2.2 v h v (in_flatten hb hv) rfl
      simp [join, hno, ih hn.2.1 hb]

theorem wt_flatten (bs : List (List V)) (f : V → Nat) :
    wt bs.flatten f = wt bs (fun b => wt b f) := by
  induction bs with
  | nil => rfl
  | cons b bs ih => rw [List.flatten_cons, wt_append, ih, wt_cons]

theorem wt_join {bs : List (List V)} (hn : bs.flatten.Nodup) (F : List V → V → Nat) :
    wt bs.flatten (join bs F) = wt bs (fun b => wt b (F b)) := by
  rw [wt_flatten]
  apply wt_congr
  intro b hb
  exact wt_congr (fun v hv => join_on hn F hb hv)

-- Local adjacency agreement is only required inside each block.
def InsideEq (bs : List (List V)) (A B : Adj V) : Prop :=
  ∀ b ∈ bs, ∀ u ∈ b, ∀ v ∈ b, A u v = B u v

def CrossEq (bs : List (List V)) (A B : Adj V) : Prop :=
  ∀ b ∈ bs, ∀ c ∈ bs, b ≠ c → ∀ u ∈ b, ∀ v ∈ c, A u v = B u v

theorem join_rdf {bs : List (List V)} (hn : bs.flatten.Nodup) {A B : Adj V}
    (he : InsideEq bs A B) (F : List V → V → Nat)
    (hf : ∀ b ∈ bs, RDF b A (F b)) : RDF bs.flatten B (join bs F) := by
  intro v hv
  obtain ⟨b, hb, hvb⟩ := List.mem_flatten.mp hv
  rw [join_on hn F hb hvb]
  have hd := hf b hb v hvb
  refine ⟨hd.1, ?_⟩
  intro hz
  obtain ⟨w, hw, hA, h2⟩ := hd.2 hz
  exact ⟨w, in_flatten hb hw, (he b hb v hvb w hw) ▸ hA, by rw [join_on hn F hb hw, h2]⟩

noncomputable def localSum (bs : List (List V)) (A : Adj V) : Nat := wt bs (fun b => gamma b A)
def totalBudget (bs : List (List V)) : Nat := wt bs budget

theorem join_optimal_cost {bs : List (List V)} (hn : bs.flatten.Nodup) {A B : Adj V}
    (he : InsideEq bs A B) {F : List V → V → Nat} (hf : ∀ b ∈ bs, MinLabel b A (F b)) :
    RDF bs.flatten B (join bs F) ∧ wt bs.flatten (join bs F) = localSum bs A := by
  refine ⟨join_rdf hn he F (fun b hb => (hf b hb).1), ?_⟩
  rw [wt_join hn F]
  exact wt_congr (fun b hb => (hf b hb).2)

theorem gamma_le_locals {bs : List (List V)} (hn : bs.flatten.Nodup) {A B : Adj V}
    (he : InsideEq bs A B) : gamma bs.flatten B ≤ localSum bs A := by
  have h := join_optimal_cost hn he (F := fun b => opt b A) (fun b _ => minlabel_opt b A)
  exact h.2 ▸ gamma_le h.1

theorem wt_strict_of_one {xs : List V} {f g : V → Nat}
    (hm : ∀ v ∈ xs, f v ≤ g v) {w : V} (hw : w ∈ xs) (hs : f w + 1 ≤ g w) :
    wt xs f + 1 ≤ wt xs g := by
  induction xs with
  | nil => simp at hw
  | cons v xs ih =>
    rw [wt_cons, wt_cons]
    have hv := hm v (by simp)
    have ht : ∀ u ∈ xs, f u ≤ g u := fun u hu => hm u (by simp [hu])
    rcases List.mem_cons.mp hw with rfl | hw
    · have he := wt_mono ht
      omega
    · have he := ih ht hw
      omega

theorem localSum_bound {bs : List (List V)} (hp : PartOK bs) {A : Adj V} (hs : Simple A) :
    localSum bs A + localSum bs (comp A) ≤ totalBudget bs := by
  unfold localSum totalBudget
  rw [← wt_add]
  exact wt_mono (fun b hb => local_bound (block_nodup hp.1 hb) hs (hp.2 b hb))

theorem partition_bound {bs : List (List V)} (hp : PartOK bs) {A B : Adj V} (hs : Simple A)
    (he : InsideEq bs (comp A) B) : gamma bs.flatten A + gamma bs.flatten B ≤ totalBudget bs := by
  have h1 := gamma_le_locals hp.1 (A := A) (B := A) (fun _ _ _ _ _ _ => rfl)
  have h2 := gamma_le_locals hp.1 he
  have h3 := localSum_bound hp hs
  omega

theorem partition_eq_local {bs : List (List V)} (hp : PartOK bs) {A B : Adj V} (hs : Simple A)
    (he : InsideEq bs (comp A) B)
    (ht : gamma bs.flatten A + gamma bs.flatten B = totalBudget bs) :
    gamma bs.flatten A = localSum bs A ∧ gamma bs.flatten B = localSum bs (comp A) ∧
      ∀ b ∈ bs, gamma b A + gamma b (comp A) = budget b := by
  have h1 := gamma_le_locals hp.1 (A := A) (B := A) (fun _ _ _ _ _ _ => rfl)
  have h2 := gamma_le_locals hp.1 he
  have h3 := localSum_bound hp hs
  refine ⟨by omega, by omega, ?_⟩
  intro b hb
  have hm : ∀ c ∈ bs, gamma c A + gamma c (comp A) ≤ budget c :=
    fun c hc => local_bound (block_nodup hp.1 hc) hs (hp.2 c hc)
  have hle := hm b hb
  by_cases h : gamma b A + gamma b (comp A) = budget b
  · exact h
  · have hstrict := wt_strict_of_one hm hb (by omega : gamma b A + gamma b (comp A) + 1 ≤ budget b)
    rw [wt_add] at hstrict
    change localSum bs A + localSum bs (comp A) + 1 ≤ totalBudget bs at hstrict
    omega

-- A tight pair of blocks cannot have an edge from a 2 to a 1
-- in any chosen pair of local optima on the same side.
theorem localSum_save_cross {bs : List (List V)} (hn : bs.flatten.Nodup) {A B : Adj V}
    (he : InsideEq bs A B) {b c : List V} (hb : b ∈ bs) (hc : c ∈ bs) (hne : b ≠ c)
    {u v : V} (hu : u ∈ b) (hv : v ∈ c) (ha : B v u = true)
    {f g : V → Nat} (hf : MinLabel b A f) (hg : MinLabel c A g)
    (h2 : f u = 2) (h1 : g v = 1) : gamma bs.flatten B + 1 ≤ localSum bs A := by
  let F : List V → V → Nat := fun d => if d = b then f else if d = c then g else opt d A
  have hF : ∀ d ∈ bs, MinLabel d A (F d) := by
    intro d _hd
    by_cases hdb : d = b
    · subst d; simpa [F] using hf
    · by_cases hdc : d = c
      · subst d; simpa [F, hdb] using hg
      · simpa [F, hdb, hdc] using minlabel_opt d A
  obtain ⟨hr, hw⟩ := join_optimal_cost hn he hF
  have fu : join bs F u = 2 := by rw [join_on hn F hb hu]; simp [F, h2]
  have fv : join bs F v = 1 := by rw [join_on hn F hc hv]; simp [F, Ne.symm hne, h1]
  have hh := gamma_strict_from_cross hn hr (in_flatten hc hv) (in_flatten hb hu) ha fv fu
  omega

def NoLargeCross (bs : List (List V)) (A : Adj V) : Prop :=
  ∀ b ∈ bs, ∀ c ∈ bs, b ≠ c → 2 ≤ b.length → ∀ u ∈ b, ∀ v ∈ c, A u v = false

def NoCross (bs : List (List V)) (A : Adj V) : Prop :=
  ∀ b ∈ bs, ∀ c ∈ bs, b ≠ c → ∀ u ∈ b, ∀ v ∈ c, A u v = false

theorem partition_eq_no_large_cross {bs : List (List V)} (hp : PartOK bs) {A B : Adj V}
    (hs : Simple A) (he : InsideEq bs (comp A) B) (hc : CrossEq bs A B)
    (ht : gamma bs.flatten A + gamma bs.flatten B = totalBudget bs) : NoLargeCross bs A := by
  obtain ⟨hga, hgb, hlocal⟩ := partition_eq_local hp hs he ht
  intro b hb c hcm hne hl u hu v hv
  cases hA : A u v with
  | false => rfl
  | true =>
    exfalso
    have hvu : A v u = true := (hs.2 u v).symm.trans hA
    rcases local_flex_two (block_nodup hp.1 hb) hs (hlocal b hb) hl hu with ⟨f, hf, h2⟩ | ⟨f, hf, h2⟩
    · obtain ⟨g, hg, h1⟩ := local_flex_one (block_nodup hp.1 hcm) hs (hlocal c hcm) hv
      have hh := localSum_save_cross hp.1 (A := A) (B := A) (fun _ _ _ _ _ _ => rfl) hb hcm hne hu hv hvu hf hg h2 h1
      omega
    · have htc : gamma c (comp A) + gamma c (comp (comp A)) = budget c := by
        rw [comp_comp hs]; have hlc := hlocal c hcm; omega
      obtain ⟨g, hg, h1⟩ := local_flex_one (block_nodup hp.1 hcm) (comp_simple hs) htc hv
      have hvub : B v u = true := (hc c hcm b hb (Ne.symm hne) v hv u hu).symm.trans hvu
      have hh := localSum_save_cross hp.1 he hb hcm hne hu hv hvub hf hg h2 h1
      omega

def Singleton (bs : List (List V)) (u : V) : Prop := ∃ b ∈ bs, b.length = 1 ∧ u ∈ b

def SingletonNoFork (bs : List (List V)) (A : Adj V) : Prop :=
  ∀ u v w, Singleton bs u → Singleton bs v → Singleton bs w →
    A v u = true → A w u = true → v = w

theorem singleton_opt_one {b : List V} {A : Adj V} (hs : Simple A) {u : V}
    (hl : b.length = 1) (hu : u ∈ b) : opt b A u = 1 := by
  obtain ⟨x, hx⟩ := List.length_eq_one_iff.mp hl
  subst b
  have he : u = x := List.eq_of_mem_singleton hu
  subst x
  have hg := small_gamma (xs := [u]) (by simp) hs (by simp)
  change wt [u] (opt [u] A) = [u].length at hg
  simpa [wt] using hg

theorem partition_eq_singleton_no_fork {bs : List (List V)} (hp : PartOK bs) {A B : Adj V}
    (hs : Simple A) (he : InsideEq bs (comp A) B)
    (ht : gamma bs.flatten A + gamma bs.flatten B = totalBudget bs) : SingletonNoFork bs A := by
  obtain ⟨hga, _hgb, _hlocal⟩ := partition_eq_local hp hs he ht
  intro u v w su sv sw av aw
  by_cases hne : v = w
  · exact hne
  · exfalso
    obtain ⟨b, hb, hbl, hu⟩ := su
    obtain ⟨c, hc, hcl, hv⟩ := sv
    obtain ⟨d, hd, hdl, hw⟩ := sw
    let F : List V → V → Nat := fun b => opt b A
    obtain ⟨hr, hwt⟩ := join_optimal_cost hp.1 (A := A) (B := A) (fun _ _ _ _ _ _ => rfl) (F := F) (fun b _ => minlabel_opt b A)
    have fu : join bs F u = 1 := (join_on hp.1 F hb hu).trans (singleton_opt_one hs hbl hu)
    have fv : join bs F v = 1 := (join_on hp.1 F hc hv).trans (singleton_opt_one hs hcl hv)
    have fw : join bs F w = 1 := (join_on hp.1 F hd hw).trans (singleton_opt_one hs hdl hw)
    have hvu : v ≠ u := by intro e; subst v; simp [hs.1] at av
    have hwu : w ≠ u := by intro e; subst w; simp [hs.1] at aw
    have hsave := three_ones_save hp.1 hr (in_flatten hb hu) (in_flatten hc hv) (in_flatten hd hw) hvu hwu (Ne.symm hne) av aw fu fv fw
    omega

def DegreePartition (bs : List (List V)) (A : Adj V) : Prop :=
  ∀ b ∈ bs, ∀ c ∈ bs, ∀ u ∈ b, ∀ v ∈ c,
    (b = c ↔ deg bs.flatten A u = deg bs.flatten A v)

theorem singleton_neighbor_singleton {bs : List (List V)} {A : Adj V}
    (hs : Simple A) (hl : NoLargeCross bs A) {u v : V}
    (su : Singleton bs u) (hv : v ∈ bs.flatten) (ha : A u v = true) : Singleton bs v := by
  obtain ⟨b, hb, hbl, hu⟩ := su
  obtain ⟨c, hc, hvc⟩ := List.mem_flatten.mp hv
  have hne : c ≠ b := by
    intro e; subst c
    obtain ⟨x, hx⟩ := List.length_eq_one_iff.mp hbl
    rw [hx] at hu hvc
    have heu := List.eq_of_mem_singleton hu
    have hev := List.eq_of_mem_singleton hvc
    have h := heu.trans hev.symm
    rw [h, hs.1] at ha; contradiction
  have hcl : c.length = 1 := by
    have hn0 : c.length ≠ 0 := by intro h; have he := List.length_eq_zero_iff.mp h; simp [he] at hvc
    by_cases h : c.length = 1
    · exact h
    · have hfalse := hl c hc b hb hne (by omega) v hvc u hu
      rw [hs.2, ha] at hfalse
      contradiction
  exact ⟨c, hc, hcl, hvc⟩

theorem singleton_adj_degree_one {bs : List (List V)} (hp : PartOK bs) {A : Adj V}
    (hs : Simple A) (hl : NoLargeCross bs A) (hf : SingletonNoFork bs A)
    {u v : V} (su : Singleton bs u) (hv : v ∈ bs.flatten) (ha : A u v = true) : deg bs.flatten A u = 1 := by
  have hle : deg bs.flatten A u ≤ 1 := degree_le_one_of_unique hp.1 (fun a hma b hmb hua hub =>
    hf u a b su (singleton_neighbor_singleton hs hl su hma hua) (singleton_neighbor_singleton hs hl su hmb hub)
      ((hs.2 a u).trans hua) ((hs.2 b u).trans hub))
  have hpos := wt_ge_single (fun w => if A u w then 1 else 0) hv
  rw [ha] at hpos
  simp at hpos
  change 1 ≤ deg bs.flatten A u at hpos
  omega

theorem degree_partition_no_cross {bs : List (List V)} (hp : PartOK bs) {A : Adj V}
    (hs : Simple A) (hd : DegreePartition bs A) (hl : NoLargeCross bs A)
    (hf : SingletonNoFork bs A) : NoCross bs A := by
  intro b hb c hc hne u hu v hv
  cases ha : A u v with
  | false => rfl
  | true =>
    exfalso
    have hbl : b.length = 1 := by
      have h0 : b.length ≠ 0 := by intro h; simp [List.length_eq_zero_iff.mp h] at hu
      by_cases h : b.length = 1
      · exact h
      · have hfalse := hl b hb c hc hne (by omega) u hu v hv
        rw [ha] at hfalse; contradiction
    have hvu := (hs.2 v u).trans ha
    have su : Singleton bs u := ⟨b, hb, hbl, hu⟩
    have sv := singleton_neighbor_singleton hs hl su (in_flatten hc hv) ha
    have hdu := singleton_adj_degree_one hp hs hl hf su (in_flatten hc hv) ha
    have hdv := singleton_adj_degree_one hp hs hl hf sv (in_flatten hb hu) hvu
    exact hne ((hd b hb c hc u hu v hv).mpr (hdu.trans hdv.symm))

-- A canonical degree complement, rather than a freely chosen second graph.
def deltaComp (xs : List V) (A : Adj V) : Adj V := fun u v =>
  if u = v then false else if deg xs A u = deg xs A v then !A u v else A u v

theorem delta_simple {xs : List V} {A : Adj V} (hs : Simple A) : Simple (deltaComp xs A) := by
  refine ⟨fun v => by simp [deltaComp], ?_⟩
  intro u v
  by_cases huv : u = v
  · subst v; rfl
  · by_cases hd : deg xs A u = deg xs A v
    · have hdu := hd.symm
      simp only [deltaComp, ite_eq_right huv, ite_eq_right (Ne.symm huv), ite_eq_left hd, ite_eq_left hdu, hs.2 u v]
    · have hdu := Ne.symm hd
      simp only [deltaComp, ite_eq_right huv, ite_eq_right (Ne.symm huv), ite_eq_right hd, ite_eq_right hdu, hs.2 u v]

theorem delta_inside {bs : List (List V)} {A : Adj V} (hd : DegreePartition bs A) :
    InsideEq bs (comp A) (deltaComp bs.flatten A) := by
  intro b hb u hu v hv
  have he := (hd b hb b hb u hu v hv).mp rfl
  simp [comp, deltaComp, he]

theorem delta_cross {bs : List (List V)} {A : Adj V} (hp : PartOK bs) (hd : DegreePartition bs A) :
    CrossEq bs A (deltaComp bs.flatten A) := by
  intro b hb c hc hne u hu v hv
  have huv : u ≠ v := by
    intro h; subst v; exact hne (block_unique hp.1 hb hc hu hv)
  have he : deg bs.flatten A u ≠ deg bs.flatten A v := fun h => hne ((hd b hb c hc u hu v hv).mpr h)
  simp [deltaComp, huv, he]

theorem gamma_eq_locals {bs : List (List V)} (hn : bs.flatten.Nodup) {A B : Adj V}
    (he : InsideEq bs A B) (hc : NoCross bs B) : gamma bs.flatten B = localSum bs A := by
  apply Nat.le_antisymm (gamma_le_locals hn he)
  let f := opt bs.flatten B
  have hf : RDF bs.flatten B f := opt_rdf bs.flatten B
  have hl : ∀ b ∈ bs, RDF b A f := by
    intro b hb u hu
    obtain ⟨h2, hd⟩ := hf u (in_flatten hb hu)
    refine ⟨h2, ?_⟩
    intro hz
    obtain ⟨v, hv, hav, hfv⟩ := hd hz
    obtain ⟨c, hcm, hvc⟩ := List.mem_flatten.mp hv
    have hbc : b = c := by
      by_cases h : b = c
      · exact h
      · have hh := hc b hb c hcm h u hu v hvc
        rw [hav] at hh; contradiction
    subst c
    exact ⟨v, hvc, (he b hb u hu v hvc).trans hav, hfv⟩
  have hm := wt_mono (fun b hb => gamma_le (hl b hb))
  rw [← wt_flatten] at hm
  exact hm

def LargeBlocksShape (bs : List (List V)) (A : Adj V) : Prop :=
  ∀ b ∈ bs, 3 ≤ b.length → LargeShape b A

theorem all_local_tight_iff {bs : List (List V)} (hp : PartOK bs) {A : Adj V} (hs : Simple A) :
    (∀ b ∈ bs, gamma b A + gamma b (comp A) = budget b) ↔ LargeBlocksShape bs A := by
  constructor
  · intro h b hb hl
    rcases (local_tight_iff (block_nodup hp.1 hb) hs).mp (h b hb) with hs | hs
    · omega
    · exact hs
  · intro h b hb
    apply (local_tight_iff (block_nodup hp.1 hb) hs).mpr
    by_cases hl : b.length ≤ 2
    · exact Or.inl hl
    · exact Or.inr (h b hb (by omega))

theorem degree_partition_equality {bs : List (List V)} (hp : PartOK bs) {A : Adj V} (hs : Simple A)
    (hd : DegreePartition bs A) :
    gamma bs.flatten A + gamma bs.flatten (deltaComp bs.flatten A) = totalBudget bs ↔
    NoCross bs A ∧ LargeBlocksShape bs A := by
  let B := deltaComp bs.flatten A
  have he : InsideEq bs (comp A) B := delta_inside hd
  have hc : CrossEq bs A B := delta_cross hp hd
  change gamma bs.flatten A + gamma bs.flatten B = totalBudget bs ↔ _
  constructor
  · intro ht
    have hl := partition_eq_no_large_cross hp hs he hc ht
    have hf := partition_eq_singleton_no_fork hp hs he ht
    exact ⟨degree_partition_no_cross hp hs hd hl hf,
      (all_local_tight_iff hp hs).mp (partition_eq_local hp hs he ht).2.2⟩
  · intro ⟨hnc, hshape⟩
    have hnb : NoCross bs B := fun b hb c hcm hne u hu v hv =>
      (hc b hb c hcm hne u hu v hv).symm.trans (hnc b hb c hcm hne u hu v hv)
    rw [gamma_eq_locals hp.1 (A := A) (B := A) (fun _ _ _ _ _ _ => rfl) hnc,
      gamma_eq_locals hp.1 he hnb]
    unfold localSum totalBudget
    rw [← wt_add]
    exact wt_congr ((all_local_tight_iff hp hs).mpr hshape)

-- The literal size-class correction in Chen's Theorem 3.
def classCount (bs : List (List V)) (m : Nat) : Nat := (bs.filter (fun b => b.length == m)).length

theorem budget_identity {bs : List (List V)} (hne : ∀ b ∈ bs, b ≠ []) :
    totalBudget bs + 2 * classCount bs 1 + classCount bs 2 = bs.flatten.length + 3 * bs.length := by
  induction bs with
  | nil => simp [totalBudget, wt, classCount]
  | cons b bs ih =>
    have he := ih (fun c hc => hne c (by simp [hc]))
    have hpos : 0 < b.length := by
      cases b with
      | nil => exact False.elim (hne [] (by simp) rfl)
      | cons a xs => simp
    change wt (b :: bs) budget + 2 * classCount (b :: bs) 1 + classCount (b :: bs) 2 = _
    rw [wt_cons, List.flatten_cons, List.length_append, List.length_cons]
    change budget b + totalBudget bs + 2 * classCount (b :: bs) 1 + classCount (b :: bs) 2 = _
    have hcc (m : Nat) : classCount (b :: bs) m = (if b.length = m then 1 else 0) + classCount bs m := by
      by_cases h : b.length = m <;> simp [classCount, h, Nat.add_comm]
    rw [hcc 1, hcc 2]
    by_cases h1 : b.length = 1
    · have h2 : b.length ≠ 2 := by omega
      simp only [ite_eq_left h1, ite_eq_right h2, budget, ite_eq_left (by omega : b.length ≤ 2)]
      omega
    · by_cases h2 : b.length = 2
      · simp only [ite_eq_right h1, ite_eq_left h2, budget, ite_eq_left (by omega : b.length ≤ 2)]
        omega
      · have h3 : ¬ b.length ≤ 2 := by omega
        simp only [ite_eq_right h1, ite_eq_right h2, budget, ite_eq_right h3]
        omega

-- Construct the actual degree partition for every finite simple graph.
def fiber (xs : List V) (key : V → Nat) (d : Nat) : List V := xs.filter (fun v => key v == d)

def groupKeys (xs : List V) (key : V → Nat) (ds : List Nat) : List (List V) := ds.map (fiber xs key)

theorem mem_fiber {xs : List V} {key : V → Nat} {d : Nat} {v : V} :
    v ∈ fiber xs key d ↔ v ∈ xs ∧ key v = d := by simp [fiber]

theorem mem_groupKeys {xs : List V} {key : V → Nat} {ds : List Nat} {v : V} :
    v ∈ (groupKeys xs key ds).flatten ↔ v ∈ xs ∧ key v ∈ ds := by
  constructor
  · intro h
    obtain ⟨b, hb, hvb⟩ := List.mem_flatten.mp h
    obtain ⟨d, hd, he⟩ := List.mem_map.mp hb
    have hv := mem_fiber.mp (he.symm ▸ hvb)
    exact ⟨hv.1, hv.2.symm ▸ hd⟩
  · intro ⟨hv, hd⟩
    refine List.mem_flatten.mpr ⟨fiber xs key (key v), List.mem_map.mpr ⟨key v, hd, rfl⟩, ?_⟩
    exact mem_fiber.mpr ⟨hv, rfl⟩

theorem groupKeys_nodup {xs : List V} (hn : xs.Nodup) (key : V → Nat) {ds : List Nat}
    (hd : ds.Nodup) : (groupKeys xs key ds).flatten.Nodup := by
  induction ds with
  | nil => simp [groupKeys]
  | cons d ds ih =>
    rw [List.nodup_cons] at hd
    change (fiber xs key d ++ (groupKeys xs key ds).flatten).Nodup
    rw [List.nodup_append]
    refine ⟨nodup_filter xs hn _, ih hd.2, ?_⟩
    intro u hu v hv he
    subst v
    have h1 := (mem_fiber.mp hu).2
    have h2 := (mem_groupKeys.mp hv).2
    exact hd.1 (h1 ▸ h2)

theorem count_of_nodup {xs : List V} (hn : xs.Nodup) (v : V) :
    xs.count v = if v ∈ xs then 1 else 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at hn
    by_cases h : a = v
    · subst a
      rw [List.count_cons_self, (List.count_eq_zero).mpr hn.1]
      simp
    · rw [List.count_cons_of_ne h, ih hn.2]
      simp [Ne.symm h]

theorem perm_of_nodup_mem {xs ys : List V} (hx : xs.Nodup) (hy : ys.Nodup)
    (he : ∀ v, v ∈ xs ↔ v ∈ ys) : xs.Perm ys := by
  apply List.perm_iff_count.mpr
  intro v
  rw [count_of_nodup hx, count_of_nodup hy]
  by_cases hv : v ∈ xs
  · simp [hv, (he v).mp hv]
  · have hnv : v ∉ ys := fun h => hv ((he v).mpr h)
    simp [hv, hnv]

def activeDegrees (xs : List V) (A : Adj V) : List Nat :=
  (List.range (xs.length + 1)).filter (fun d => !(fiber xs (deg xs A) d).isEmpty)

def degreeClasses (xs : List V) (A : Adj V) : List (List V) := groupKeys xs (deg xs A) (activeDegrees xs A)

theorem activeDegrees_nodup (xs : List V) (A : Adj V) : (activeDegrees xs A).Nodup :=
  nodup_filter _ List.nodup_range _

theorem degree_active {xs : List V} {A : Adj V} {v : V} (hv : v ∈ xs) : deg xs A v ∈ activeDegrees xs A := by
  have hd := List.length_filter_le (A v) xs
  rw [← degree_length] at hd
  have hf : v ∈ fiber xs (deg xs A) (deg xs A v) := mem_fiber.mpr ⟨hv, rfl⟩
  have hfn : fiber xs (deg xs A) (deg xs A v) ≠ [] := by intro h; rw [h] at hf; simp at hf
  have hi : !(fiber xs (deg xs A) (deg xs A v)).isEmpty = true := by
    generalize he : fiber xs (deg xs A) (deg xs A v) = l at hfn ⊢
    cases l with
    | nil => contradiction
    | cons a l => rfl
  exact List.mem_filter.mpr ⟨List.mem_range.mpr (by omega), hi⟩

theorem degreeClasses_mem {xs : List V} {A : Adj V} {v : V} :
    v ∈ (degreeClasses xs A).flatten ↔ v ∈ xs := by
  change v ∈ (groupKeys xs (deg xs A) (activeDegrees xs A)).flatten ↔ v ∈ xs
  rw [mem_groupKeys]
  exact ⟨And.left, fun hv => ⟨hv, degree_active hv⟩⟩

theorem degreeClasses_ok {xs : List V} (hn : xs.Nodup) (A : Adj V) : PartOK (degreeClasses xs A) := by
  refine ⟨groupKeys_nodup hn _ (activeDegrees_nodup xs A), ?_⟩
  intro b hb he
  obtain ⟨d, hd, hdb⟩ := List.mem_map.mp hb
  have ha := (List.mem_filter.mp hd).2
  rw [← hdb] at he
  rw [he] at ha
  contradiction

theorem degreeClasses_perm {xs : List V} (hn : xs.Nodup) (A : Adj V) :
    (degreeClasses xs A).flatten.Perm xs :=
  perm_of_nodup_mem (degreeClasses_ok hn A).1 hn (fun _ => degreeClasses_mem)

theorem degreeClasses_degree_partition {xs : List V} (hn : xs.Nodup) (A : Adj V) :
    DegreePartition (degreeClasses xs A) A := by
  have hp := degreeClasses_perm hn A
  intro b hb c hc u hu v hv
  obtain ⟨d, hd, hdb⟩ := List.mem_map.mp hb
  obtain ⟨e, he, hec⟩ := List.mem_map.mp hc
  have hu' := (mem_fiber.mp (hdb.symm ▸ hu)).2
  have hv' := (mem_fiber.mp (hec.symm ▸ hv)).2
  have hdeg (w : V) : deg (degreeClasses xs A).flatten A w = deg xs A w := wt_perm hp _
  rw [hdeg u, hdeg v]
  constructor
  · intro h
    have hvb : v ∈ b := h.symm ▸ hv
    have hvf : v ∈ fiber xs (deg xs A) d := hdb.symm ▸ hvb
    exact hu'.trans (mem_fiber.mp hvf).2.symm
  · intro h
    have hde : d = e := hu'.symm.trans (h.trans hv')
    rw [← hde] at hec
    exact hdb.symm.trans hec

theorem gamma_perm {xs ys : List V} (hp : xs.Perm ys) (A : Adj V) : gamma xs A = gamma ys A := by
  apply Nat.le_antisymm
  · have hr : RDF xs A (opt ys A) := by
      intro u hu
      obtain ⟨h2, hd⟩ := opt_rdf ys A u (hp.mem_iff.mp hu)
      refine ⟨h2, ?_⟩
      intro hz
      obtain ⟨v, hv, hav, hfv⟩ := hd hz
      exact ⟨v, hp.mem_iff.mpr hv, hav, hfv⟩
    have he := gamma_le hr
    rw [wt_perm hp] at he
    exact he
  · have hr : RDF ys A (opt xs A) := by
      intro u hu
      obtain ⟨h2, hd⟩ := opt_rdf xs A u (hp.mem_iff.mpr hu)
      refine ⟨h2, ?_⟩
      intro hz
      obtain ⟨v, hv, hav, hfv⟩ := hd hz
      exact ⟨v, hp.mem_iff.mp hv, hav, hfv⟩
    have he := gamma_le hr
    rw [← wt_perm hp] at he
    exact he

theorem delta_perm {xs ys : List V} (hp : xs.Perm ys) (A : Adj V) : deltaComp xs A = deltaComp ys A := by
  funext u v
  unfold deltaComp deg
  rw [wt_perm hp, wt_perm hp]

-- Complete characterization with a literal equality-of-degrees condition.
def EqualDegreeEdges (xs : List V) (A : Adj V) : Prop :=
  ∀ u ∈ xs, ∀ v ∈ xs, A u v = true → deg xs A u = deg xs A v

theorem no_cross_iff_edges {bs : List (List V)} {A : Adj V} (hd : DegreePartition bs A) :
    NoCross bs A ↔ EqualDegreeEdges bs.flatten A := by
  constructor
  · intro h u hu v hv ha
    obtain ⟨b, hb, hub⟩ := List.mem_flatten.mp hu
    obtain ⟨c, hc, hvc⟩ := List.mem_flatten.mp hv
    apply (hd b hb c hc u hub v hvc).mp
    by_cases hbc : b = c
    · exact hbc
    · have hfalse := h b hb c hc hbc u hub v hvc
      rw [ha] at hfalse; contradiction
  · intro h b hb c hc hbc u hu v hv
    cases ha : A u v with
    | false => rfl
    | true => exact False.elim (hbc ((hd b hb c hc u hu v hv).mpr (h u (in_flatten hb hu) v (in_flatten hc hv) ha)))

theorem equalDegreeEdges_perm {xs ys : List V} (hp : xs.Perm ys) (A : Adj V) :
    EqualDegreeEdges xs A ↔ EqualDegreeEdges ys A := by
  have hdeg (v : V) : deg xs A v = deg ys A v := wt_perm hp _
  constructor
  · intro h u hu v hv ha
    rw [← hdeg u, ← hdeg v]
    exact h u (hp.mem_iff.mpr hu) v (hp.mem_iff.mpr hv) ha
  · intro h u hu v hv ha
    rw [hdeg u, hdeg v]
    exact h u (hp.mem_iff.mp hu) v (hp.mem_iff.mp hv) ha

def chenBound (xs : List V) (A : Adj V) : Nat :=
  let bs := degreeClasses xs A
  xs.length + 3 * bs.length - 2 * classCount bs 1 - classCount bs 2

theorem chenBound_budget {xs : List V} (hn : xs.Nodup) (A : Adj V) :
    chenBound xs A = totalBudget (degreeClasses xs A) := by
  have hb := budget_identity (degreeClasses_ok hn A).2
  rw [(degreeClasses_perm hn A).length_eq] at hb
  change xs.length + 3 * (degreeClasses xs A).length - 2 * classCount (degreeClasses xs A) 1 - classCount (degreeClasses xs A) 2 = _
  omega

theorem chen_original_bound {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A) :
    gamma xs A + gamma xs (deltaComp xs A) ≤ chenBound xs A := by
  let bs := degreeClasses xs A
  have hp : PartOK bs := degreeClasses_ok hn A
  have hd := degreeClasses_degree_partition hn A
  have hperm := degreeClasses_perm hn A
  have h := partition_bound hp hs (delta_inside hd)
  rw [delta_perm hperm, gamma_perm hperm, gamma_perm hperm] at h
  rw [chenBound_budget hn A]
  exact h

-- The statement contains only a duplicate-free enumeration and simple graph
-- assumptions. The partition and delta complement are defined, not assumed.
theorem chen_original_equality {xs : List V} (hn : xs.Nodup) {A : Adj V} (hs : Simple A) :
    gamma xs A + gamma xs (deltaComp xs A) = chenBound xs A ↔
    EqualDegreeEdges xs A ∧ LargeBlocksShape (degreeClasses xs A) A := by
  let bs := degreeClasses xs A
  have hp : PartOK bs := degreeClasses_ok hn A
  have hd := degreeClasses_degree_partition hn A
  have hperm := degreeClasses_perm hn A
  have h := degree_partition_equality hp hs hd
  rw [no_cross_iff_edges hd, equalDegreeEdges_perm hperm A] at h
  rw [delta_perm hperm, gamma_perm hperm, gamma_perm hperm] at h
  rw [chenBound_budget hn A]
  exact h

end RomanPartition9

#print axioms RomanPartition9.ordinary_tight_iff
#print axioms RomanPartition9.chen_original_bound
#print axioms RomanPartition9.chen_original_equality
