import Std

/-! Finite complement-matching obstruction and the parity core of the
triangle-free matching-augmentation theorem. No Mathlib is required. -/
namespace TriangleFreeMatchingAgent54

variable {V : Type}

-- Ordered endpoint pairs represent undirected edges; orientation is arbitrary.
def ends : List (V × V) → List V
  | [] => []
  | e :: M => e.1 :: e.2 :: ends M

theorem ends_append (M N : List (V × V)) : ends (M ++ N) = ends M ++ ends N := by
  induction M with
  | nil => rfl
  | cons e M ih => simp [ends, ih]

theorem ends_length (M : List (V × V)) : (ends M).length = 2 * M.length := by
  induction M with
  | nil => rfl
  | cons e M ih => simp [ends, ih]; omega

theorem ends_mem {v : V} {M : List (V × V)} :
    v ∈ ends M ↔ ∃ e ∈ M, v = e.1 ∨ v = e.2 := by
  induction M with
  | nil => simp [ends]
  | cons e M ih => simp [ends, ih]; grind

theorem ends_perm {M N : List (V × V)} (h : M.Perm N) : (ends M).Perm (ends N) := by
  induction h with
  | nil => exact .nil
  | cons e h ih => exact (ih.cons e.2).cons e.1
  | swap e f M =>
    simpa [ends] using (List.Perm.append_right (ends M)
      (List.perm_append_comm (l₁ := [f.1,f.2]) (l₂ := [e.1,e.2])))
  | trans p q ih₁ ih₂ => exact ih₁.trans ih₂

def Matching (H : V → V → Prop) (W : List V) (M : List (V × V)) : Prop :=
  (ends M).Nodup ∧ (ends M ⊆ W) ∧ ∀ e ∈ M, H e.1 e.2

def Perfect (H : V → V → Prop) (W : List V) (M : List (V × V)) : Prop :=
  Matching H W M ∧ W ⊆ ends M

def Maximum (H : V → V → Prop) (W : List V) (M : List (V × V)) : Prop :=
  Matching H W M ∧ ∀ N, Matching H W N → N.length ≤ M.length

private theorem bounded_max {α : Type} (P : α → Prop) (f : α → Nat) (B : Nat)
    (hne : ∃ a, P a) (hb : ∀ a, P a → f a ≤ B) :
    ∃ a, P a ∧ ∀ b, P b → f b ≤ f a := by
  classical
  induction B with
  | zero =>
    obtain ⟨a,ha⟩ := hne
    exact ⟨a,ha,fun b hb' => by have h := hb b hb'; omega⟩
  | succ B ih =>
    by_cases h : ∃ a, P a ∧ f a = B+1
    · obtain ⟨a,ha,he⟩ := h
      exact ⟨a,ha,fun b hb' => by have h := hb b hb'; omega⟩
    · apply ih
      intro b hP
      have hle := hb b hP
      have hne' : f b ≠ B+1 := fun hh => h ⟨b,hP,hh⟩
      omega

theorem maximum_exists (H : V → V → Prop) (W : List V) : ∃ M, Maximum H W M := by
  apply bounded_max (Matching H W) List.length W.length
  · exact ⟨[], by simp [Matching, ends]⟩
  · intro M hM
    have hl := hM.1.length_le_of_subset hM.2.1
    rw [ends_length] at hl
    omega

private theorem matching_from_perm {H : V → V → Prop} {W : List V}
    {M : List (V × V)} (hw : W.Nodup) (hp : W.Perm (ends M))
    (he : ∀ e ∈ M, H e.1 e.2) : Matching H W M :=
  ⟨hp.nodup hw, hp.symm.subset, he⟩

-- An unmatched pair of adjacent vertices can always be inserted.
theorem no_edge_between_unmatched {H : V → V → Prop} {W : List V}
    {M : List (V × V)} (hm : Maximum H W M) {x y : V}
    (hx : x ∈ W) (hy : y ∈ W) (hxy : x ≠ y)
    (hxm : x ∉ ends M) (hym : y ∉ ends M) : ¬ H x y := by
  intro h
  have hn : Matching H W ((x,y)::M) := by
    constructor
    · simp [ends, List.nodup_cons, hxy, hxm, hym, hm.1.1]
    · constructor
      · intro z hz
        simp [ends] at hz
        rcases hz with rfl | rfl | hz
        · exact hx
        · exact hy
        · exact hm.1.2.1 hz
      · intro e he
        simp only [List.mem_cons] at he
        rcases he with rfl | he
        · exact h
        · exact hm.1.2.2 e he
  have hl := hm.2 _ hn
  simp at hl
  omega

-- All subsequent augmentations use both unmatched vertices, so an endpoint
-- permutation plus edge validity suffices to obtain a longer matching.
theorem forbidden_augmentation {H : V → V → Prop} {W : List V}
    {M P R Q : List (V × V)} {x y : V}
    (hw : W.Nodup) (hm : Maximum H W M)
    (hall : W.Perm (x::y::ends M)) (hp : M.Perm (P++R))
    (hq : (ends Q).Perm (x::y::ends P))
    (he : ∀ e ∈ Q, H e.1 e.2) (hsize : P.length < Q.length) : False := by
  have h1 := (ends_perm hp).cons y |>.cons x
  rw [ends_append] at h1
  have h2 := hq.append_right (ends R)
  have h3 : W.Perm (ends (Q++R)) := by
    rw [ends_append]
    exact hall.trans (h1.trans h2.symm)
  have hv : Matching H W (Q++R) := matching_from_perm hw h3 (by
    intro e hh
    rcases List.mem_append.mp hh with hQ | hR
    · exact he e hQ
    · exact hm.1.2.2 e (hp.symm.subset (List.mem_append.mpr (Or.inr hR))))
  have hle := hm.2 _ hv
  have hlen := hp.length_eq
  simp only [List.length_append] at hle hlen
  omega

private theorem perm_four1 (x y a b : V) :
    [x,a,y,b].Perm [x,y,a,b] := by
  exact (List.Perm.swap y a [b]).cons x

private theorem perm_four2 (x y a b : V) :
    [x,b,y,a].Perm [x,y,a,b] := by
  let f : Nat → V := fun i => match i with | 0 => x | 1 => y | 2 => a | _ => b
  have h : ([0,3,1,2] : List Nat).Perm [0,1,2,3] := by decide
  simpa [f] using h.map f

-- Maximality excludes the two possible length-three augmenting paths.
theorem no_short_augment [DecidableEq V] {H : V → V → Prop} {W : List V}
    {M : List (V × V)} {x y a b : V} (hw : W.Nodup) (hm : Maximum H W M)
    (hall : W.Perm (x::y::ends M)) (he : (a,b) ∈ M) :
    (¬ (H x a ∧ H y b)) ∧ (¬ (H x b ∧ H y a)) := by
  have hp := List.perm_cons_erase he
  constructor
  · rintro ⟨ha,hb⟩
    exact forbidden_augmentation (P := [(a,b)]) (R := M.erase (a,b))
      (Q := [(x,a),(y,b)]) hw hm hall hp (perm_four1 x y a b)
      (by intro e h; simp at h; rcases h with rfl | rfl <;> assumption) (by simp)
  · rintro ⟨ha,hb⟩
    exact forbidden_augmentation (P := [(a,b)]) (R := M.erase (a,b))
      (Q := [(x,b),(y,a)]) hw hm hall hp (perm_four2 x y a b)
      (by intro e h; simp at h; rcases h with rfl | rfl <;> assumption) (by simp)

-- Every matched edge belongs wholly to one of the two unmatched-vertex sides.
theorem pair_orientation {H : V → V → Prop} {x y a b : V}
    (ha : H x a ∨ H y a) (hb : H x b ∨ H y b)
    (h1 : ¬ (H x a ∧ H y b)) (h2 : ¬ (H x b ∧ H y a)) :
    (H x a ∧ H x b ∧ ¬ H y a ∧ ¬ H y b) ∨
    (H y a ∧ H y b ∧ ¬ H x a ∧ ¬ H x b) := by
  rcases ha with ha | ha <;> rcases hb with hb | hb <;> grind

-- The fixed six-endpoint permutations describe all possible cross-side
-- length-five augmentations, independently of vertex labels.
private theorem perm_six1 (x y a b c d : V) : [x,b,a,c,y,d].Perm [x,y,a,b,c,d] := by
  let f : Nat → V := fun i => match i with | 0 => x | 1 => y | 2 => a | 3 => b | 4 => c | _ => d
  have h : ([0,3,2,4,1,5] : List Nat).Perm [0,1,2,3,4,5] := by decide
  simpa [f] using h.map f
private theorem perm_six2 (x y a b c d : V) : [x,b,a,d,y,c].Perm [x,y,a,b,c,d] := by
  let f : Nat → V := fun i => match i with | 0 => x | 1 => y | 2 => a | 3 => b | 4 => c | _ => d
  have h : ([0,3,2,5,1,4] : List Nat).Perm [0,1,2,3,4,5] := by decide
  simpa [f] using h.map f
private theorem perm_six3 (x y a b c d : V) : [x,a,b,c,y,d].Perm [x,y,a,b,c,d] := by
  let f : Nat → V := fun i => match i with | 0 => x | 1 => y | 2 => a | 3 => b | 4 => c | _ => d
  have h : ([0,2,3,4,1,5] : List Nat).Perm [0,1,2,3,4,5] := by decide
  simpa [f] using h.map f
private theorem perm_six4 (x y a b c d : V) : [x,a,b,d,y,c].Perm [x,y,a,b,c,d] := by
  let f : Nat → V := fun i => match i with | 0 => x | 1 => y | 2 => a | 3 => b | 4 => c | _ => d
  have h : ([0,2,3,5,1,4] : List Nat).Perm [0,1,2,3,4,5] := by decide
  simpa [f] using h.map f

theorem no_cross_augment [DecidableEq V] {H : V → V → Prop} {W : List V}
    {M : List (V × V)} {x y a b c d : V} (hw : W.Nodup) (hm : Maximum H W M)
    (hall : W.Perm (x::y::ends M)) (he : (a,b) ∈ M) (hf : (c,d) ∈ M)
    (hne : (c,d) ≠ (a,b))
    (hxa : H x a) (hxb : H x b) (hyc : H y c) (hyd : H y d) :
    (¬ H a c) ∧ (¬ H a d) ∧ (¬ H b c) ∧ (¬ H b d) := by
  have hf' : (c,d) ∈ M.erase (a,b) := (List.mem_erase_of_ne hne).mpr hf
  let R := (M.erase (a,b)).erase (c,d)
  have hp : M.Perm ([(a,b),(c,d)] ++ R) :=
    (List.perm_cons_erase he).trans ((List.perm_cons_erase hf').cons (a,b))
  refine ⟨?_,?_,?_,?_⟩
  · intro h
    exact forbidden_augmentation (P := [(a,b),(c,d)]) (Q := [(x,b),(a,c),(y,d)])
      hw hm hall hp (perm_six1 x y a b c d)
      (by intro e h; simp at h; rcases h with rfl | rfl | rfl <;> assumption) (by simp)
  · intro h
    exact forbidden_augmentation (P := [(a,b),(c,d)]) (Q := [(x,b),(a,d),(y,c)])
      hw hm hall hp (perm_six2 x y a b c d)
      (by intro e h; simp at h; rcases h with rfl | rfl | rfl <;> assumption) (by simp)
  · intro h
    exact forbidden_augmentation (P := [(a,b),(c,d)]) (Q := [(x,a),(b,c),(y,d)])
      hw hm hall hp (perm_six3 x y a b c d)
      (by intro e h; simp at h; rcases h with rfl | rfl | rfl <;> assumption) (by simp)
  · intro h
    exact forbidden_augmentation (P := [(a,b),(c,d)]) (Q := [(x,a),(b,d),(y,c)])
      hw hm hall hp (perm_six4 x y a b c d)
      (by intro e h; simp at h; rcases h with rfl | rfl | rfl <;> assumption) (by simp)


-- The complement of a triangle-free graph has no independent triple.
def NoIndependentTriple (H : V → V → Prop) (W : List V) : Prop :=
  ∀ a b c, a ∈ W → b ∈ W → c ∈ W → a ≠ b → a ≠ c → b ≠ c →
    H a b ∨ H a c ∨ H b c

-- A partition into two odd, nonempty pieces with no cross edge in H.
def OddSplit (H : V → V → Prop) (W : List V) : Prop :=
  ∃ A B : List V, W.Perm (A++B) ∧ A.length % 2 = 1 ∧ B.length % 2 = 1 ∧
    ∀ a ∈ A, ∀ b ∈ B, ¬ H a b

private theorem unmatched_decompose [DecidableEq V] {H : V → V → Prop} {W : List V}
    {M : List (V × V)} (hw : W.Nodup) (hm : Matching H W M) :
    ∃ U : List V, W.Perm (U++ends M) ∧
      ∀ v, v ∈ U ↔ v ∈ W ∧ v ∉ ends M := by
  let U := W.filter (fun v => !(ends M).contains v)
  have hu : ∀ v, v ∈ U ↔ v ∈ W ∧ v ∉ ends M := by
    intro v
    simp [U, List.mem_filter]
  have hnd : (U++ends M).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨List.Nodup.sublist List.filter_sublist hw,hm.1,?_⟩
    intro a ha b hb hab
    exact (hu a).mp ha |>.2 (hab ▸ hb)
  refine ⟨U, (List.perm_ext_iff_of_nodup hw hnd).mpr ?_, hu⟩
  intro v
  rw [List.mem_append,hu]
  constructor
  · intro hv
    by_cases h : v ∈ ends M
    · exact Or.inr h
    · exact Or.inl ⟨hv,h⟩
  · intro h
    rcases h with h | h
    · exact h.1
    · exact hm.2.1 h

private theorem unmatched_at_most_two {H : V → V → Prop} {W U : List V}
    {M : List (V × V)} (hw : W.Nodup) (hm : Maximum H W M)
    (htri : NoIndependentTriple H W) (hp : W.Perm (U++ends M))
    (hu : ∀ v, v ∈ U ↔ v ∈ W ∧ v ∉ ends M) : U.length ≤ 2 := by
  have hnd := hp.nodup hw
  have hU := (List.nodup_append.mp hnd).1
  cases U with
  | nil => simp
  | cons a U =>
    cases U with
    | nil => simp
    | cons b U =>
      cases U with
      | nil => simp
      | cons c U =>
        have ha := (hu a).mp (by simp)
        have hb := (hu b).mp (by simp)
        have hc := (hu c).mp (by simp)
        have hab : a ≠ b := by intro h; subst b; simp at hU
        have hac : a ≠ c := by intro h; subst c; simp at hU
        have hbc : b ≠ c := by intro h; subst c; simp at hU
        rcases htri a b c ha.1 hb.1 hc.1 hab hac hbc with h | h | h
        · exact False.elim (no_edge_between_unmatched hm ha.1 hb.1 hab ha.2 hb.2 h)
        · exact False.elim (no_edge_between_unmatched hm ha.1 hc.1 hac ha.2 hc.2 h)
        · exact False.elim (no_edge_between_unmatched hm hb.1 hc.1 hbc hb.2 hc.2 h)

-- If a maximum matching leaves two vertices, short augmentations force
-- the odd split. All graph relations and list disjointness are explicit.
private theorem split_from_two [DecidableEq V] {H : V → V → Prop} {W : List V}
    {M : List (V × V)} {x y : V} (hw : W.Nodup) (hm : Maximum H W M)
    (hsym : ∀ a b, H a b → H b a) (htri : NoIndependentTriple H W)
    (hall : W.Perm (x::y::ends M)) : OddSplit H W := by
  classical
  have hnd := hall.nodup hw
  have hx : x ∈ W := hall.symm.subset (by simp)
  have hy : y ∈ W := hall.symm.subset (by simp)
  have hxy : x ≠ y := by intro h; subst y; simp at hnd
  have hxm : x ∉ ends M := by simp at hnd; exact hnd.1.2
  have hym : y ∉ ends M := by simp at hnd; exact hnd.2.1
  have hxy' := no_edge_between_unmatched hm hx hy hxy hxm hym
  have horient : ∀ e ∈ M,
      (H x e.1 ∧ H x e.2 ∧ ¬ H y e.1 ∧ ¬ H y e.2) ∨
      (H y e.1 ∧ H y e.2 ∧ ¬ H x e.1 ∧ ¬ H x e.2) := by
    intro e he
    obtain ⟨a,b⟩ := e
    have ha : a ∈ ends M := ends_mem.mpr ⟨(a,b),he,Or.inl rfl⟩
    have hb : b ∈ ends M := ends_mem.mpr ⟨(a,b),he,Or.inr rfl⟩
    have hxa : x ≠ a := fun h => hxm (h ▸ ha)
    have hya : y ≠ a := fun h => hym (h ▸ ha)
    have hxb : x ≠ b := fun h => hxm (h ▸ hb)
    have hyb : y ≠ b := fun h => hym (h ▸ hb)
    have h1 : H x a ∨ H y a := by
      rcases htri x y a hx hy (hm.1.2.1 ha) hxy hxa hya with h | h | h
      · exact False.elim (hxy' h)
      · exact Or.inl h
      · exact Or.inr h
    have h2 : H x b ∨ H y b := by
      rcases htri x y b hx hy (hm.1.2.1 hb) hxy hxb hyb with h | h | h
      · exact False.elim (hxy' h)
      · exact Or.inl h
      · exact Or.inr h
    have h := no_short_augment hw hm hall he
    exact pair_orientation h1 h2 h.1 h.2
  let p : V × V → Bool := fun e => decide (H x e.1)
  let Mx := M.filter p
  let My := M.filter (fun e => !p e)
  let A := x::ends Mx
  let B := y::ends My
  have hsplit : M.Perm (Mx++My) := (List.filter_append_perm p M).symm
  have hW : W.Perm (A++B) := by
    have he := (ends_perm hsplit).cons y |>.cons x
    rw [ends_append] at he
    have hyperm : (ends Mx ++ y :: ends My).Perm (y :: (ends Mx ++ ends My)) := List.perm_middle
    exact hall.trans (he.trans (hyperm.symm.cons x))
  have haodd : A.length % 2 = 1 := by simp [A,ends_length]
  have hbodd : B.length % 2 = 1 := by simp [B,ends_length]
  have hxside : ∀ e ∈ Mx, e ∈ M ∧ H x e.1 ∧ H x e.2 ∧ ¬ H y e.1 ∧ ¬ H y e.2 := by
    intro e he
    have hh : e ∈ M ∧ H x e.1 := by simpa [Mx,p] using he
    rcases horient e hh.1 with h | h
    · exact ⟨hh.1,h⟩
    · exact False.elim (h.2.2.1 hh.2)
  have hyside : ∀ e ∈ My, e ∈ M ∧ H y e.1 ∧ H y e.2 ∧ ¬ H x e.1 ∧ ¬ H x e.2 := by
    intro e he
    have hh : e ∈ M ∧ ¬ H x e.1 := by simpa [My,p] using he
    rcases horient e hh.1 with h | h
    · exact False.elim (hh.2 h.1)
    · exact ⟨hh.1,h⟩
  refine ⟨A,B,hW,haodd,hbodd,?_⟩
  intro a ha b hb
  change a ∈ x::ends Mx at ha
  change b ∈ y::ends My at hb
  rcases List.mem_cons.mp ha with rfl | ha
  · rcases List.mem_cons.mp hb with rfl | hb
    · exact hxy'
    · obtain ⟨f,hf,hb⟩ := ends_mem.mp hb
      have hh := hyside f hf
      rcases hb with rfl | rfl
      · exact hh.2.2.2.1
      · exact hh.2.2.2.2
  · rcases List.mem_cons.mp hb with rfl | hb
    · obtain ⟨e,he,ha⟩ := ends_mem.mp ha
      have hh := hxside e he
      rcases ha with rfl | rfl
      · intro h; exact hh.2.2.2.1 (hsym _ _ h)
      · intro h; exact hh.2.2.2.2 (hsym _ _ h)
    · obtain ⟨e,he,ha⟩ := ends_mem.mp ha
      obtain ⟨f,hf,hb⟩ := ends_mem.mp hb
      have hE := hxside e he
      have hF := hyside f hf
      have hne : f ≠ e := by intro h; subst f; exact hF.2.2.2.1 hE.2.1
      obtain ⟨ea,eb⟩ := e
      obtain ⟨fa,fb⟩ := f
      have hc := no_cross_augment hw hm hall hE.1 hF.1 hne hE.2.1 hE.2.2.1 hF.2.1 hF.2.2.1
      rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
      · exact hc.1
      · exact hc.2.1
      · exact hc.2.2.1
      · exact hc.2.2.2

-- This is the actual finite graph obstruction, not a bounded test.
theorem perfect_or_odd_split (H : V → V → Prop) (W : List V)
    (hw : W.Nodup) (heven : W.length % 2 = 0)
    (hsym : ∀ a b, H a b → H b a) (htri : NoIndependentTriple H W) :
    (∃ M, Perfect H W M) ∨ OddSplit H W := by
  classical
  obtain ⟨M,hm⟩ := maximum_exists H W
  obtain ⟨U,hp,hu⟩ := unmatched_decompose hw hm.1
  have hle := unmatched_at_most_two hw hm htri hp hu
  have hlen := hp.length_eq
  rw [List.length_append,ends_length] at hlen
  have hEven : U.length % 2 = 0 := by omega
  have hcases : U.length = 0 ∨ U.length = 2 := by omega
  rcases hcases with h0 | h2
  · left
    refine ⟨M,hm.1,?_⟩
    have hU : U = [] := List.length_eq_zero_iff.mp h0
    simpa [hU] using hp.subset
  · right
    cases U with
    | nil => simp at h2
    | cons x U =>
      cases U with
      | nil => simp at h2
      | cons y U =>
        have hz : U.length = 0 := by change U.length + 1 + 1 = 2 at h2; omega
        have hh : U = [] := List.length_eq_zero_iff.mp hz
        subst U
        exact split_from_two hw hm hsym htri hp


private theorem pair_count_even (p : V → Bool) (M : List (V × V))
    (h : ∀ e ∈ M, p e.1 = p e.2) : (ends M).countP p % 2 = 0 := by
  induction M with
  | nil => rfl
  | cons e M ih =>
    have he := h e (by simp)
    have ht := ih (fun f hf => h f (by simp [hf]))
    simp only [ends,List.countP_cons]
    rw [he]
    cases p e.2 <;> simp <;> omega

theorem odd_split_no_perfect [DecidableEq V] {H : V → V → Prop} {W : List V}
    (hw : W.Nodup) (hsym : ∀ a b, H a b → H b a) (hs : OddSplit H W) :
    ¬ ∃ M, Perfect H W M := by
  rintro ⟨M,hm⟩
  obtain ⟨A,B,hp,ha,hb,hcross⟩ := hs
  have hnd := List.nodup_append.mp (hp.nodup hw)
  have he : W.Perm (ends M) := (List.perm_ext_iff_of_nodup hw hm.1.1).mpr
    (fun _ => ⟨fun h => hm.2 h,fun h => hm.1.2.1 h⟩)
  have hpart : ∀ v ∈ ends M, v ∈ A ∨ v ∈ B := by
    intro v hv
    exact List.mem_append.mp (hp.subset (hm.1.2.1 hv))
  let p : V → Bool := fun v => A.contains v
  have hpair : ∀ e ∈ M, p e.1 = p e.2 := by
    intro e he'
    have hx : e.1 ∈ ends M := ends_mem.mpr ⟨e,he',Or.inl rfl⟩
    have hy : e.2 ∈ ends M := ends_mem.mpr ⟨e,he',Or.inr rfl⟩
    have hed := hm.1.2.2 e he'
    rcases hpart _ hx with hxa | hxb <;> rcases hpart _ hy with hya | hyb
    · simp [p,hxa,hya]
    · exact False.elim (hcross _ hxa _ hyb hed)
    · exact False.elim (hcross _ hya _ hxb (hsym _ _ hed))
    · have hnx : e.1 ∉ A := fun h => hnd.2.2 _ h _ hxb rfl
      have hny : e.2 ∉ A := fun h => hnd.2.2 _ h _ hyb rfl
      simp [p,hnx,hny]
  have hcnt := pair_count_even p M hpair
  have hcA : A.countP p = A.length := List.countP_eq_length.mpr (fun _ h => List.contains_iff_mem.mpr h)
  have hcB : B.countP p = 0 := List.countP_eq_zero.mpr (fun b hb' h =>
    hnd.2.2 b (List.contains_iff_mem.mp h) b hb' rfl)
  have hEq := (hp.symm.trans he).countP_eq p
  rw [List.countP_append,hcA,hcB,Nat.add_zero] at hEq
  omega

def Complement (G : V → V → Prop) (a b : V) : Prop := a ≠ b ∧ ¬ G a b

def TriangleFree (G : V → V → Prop) (W : List V) : Prop :=
  ∀ a b c, a ∈ W → b ∈ W → c ∈ W → a ≠ b → a ≠ c → b ≠ c →
    ¬ (G a b ∧ G a c ∧ G b c)

def OddCompleteBipartite (G : V → V → Prop) (W : List V) : Prop :=
  ∃ A B : List V, W.Perm (A++B) ∧ A.length % 2 = 1 ∧ B.length % 2 = 1 ∧
    (∀ a ∈ A, ∀ b ∈ B, G a b) ∧
    (∀ a ∈ A, ∀ a' ∈ A, ¬ G a a') ∧
    (∀ b ∈ B, ∀ b' ∈ B, ¬ G b b')

theorem complement_no_independent_triple {G : V → V → Prop} {W : List V}
    (htri : TriangleFree G W) : NoIndependentTriple (Complement G) W := by
  classical
  intro a b c ha hb hc hab hac hbc
  have h := htri a b c ha hb hc hab hac hbc
  simp only [Complement]
  
  grind

theorem no_complement_perfect_iff_odd_biclique (G : V → V → Prop) (W : List V)
    (hw : W.Nodup) (heven : W.length % 2 = 0)
    (hsym : ∀ a b, G a b → G b a) (hloop : ∀ a, ¬ G a a)
    (htri : TriangleFree G W) :
    (¬ ∃ M, Perfect (Complement G) W M) ↔ OddCompleteBipartite G W := by
  classical
  have hcsym : ∀ a b, Complement G a b → Complement G b a := by
    intro a b h
    exact ⟨Ne.symm h.1,fun hb => h.2 (hsym _ _ hb)⟩
  constructor
  · intro hn
    rcases perfect_or_odd_split (Complement G) W hw heven hcsym
      (complement_no_independent_triple htri) with h | h
    · exact False.elim (hn h)
    · obtain ⟨A,B,hp,ha,hb,hcross⟩ := h
      have hnd := List.nodup_append.mp (hp.nodup hw)
      have hAw : ∀ a ∈ A, a ∈ W := fun a hh => hp.symm.subset (List.mem_append.mpr (Or.inl hh))
      have hBw : ∀ b ∈ B, b ∈ W := fun b hh => hp.symm.subset (List.mem_append.mpr (Or.inr hh))
      have hG : ∀ a ∈ A, ∀ b ∈ B, G a b := by
        intro a ha' b hb'
        by_cases h' : G a b
        · exact h'
        · exact False.elim (hcross _ ha' _ hb' ⟨hnd.2.2 _ ha' _ hb',h'⟩)
      have hAne : A ≠ [] := by intro h; simp [h] at ha
      have hBne : B ≠ [] := by intro h; simp [h] at hb
      obtain ⟨a₀,ha₀⟩ : ∃ a₀, a₀ ∈ A := by cases A <;> simp_all
      obtain ⟨b₀,hb₀⟩ : ∃ b₀, b₀ ∈ B := by cases B <;> simp_all
      refine ⟨A,B,hp,ha,hb,hG,?_,?_⟩
      · intro a ha' a' ha'' hed
        by_cases heq : a = a'
        · subst a'; exact hloop _ hed
        · exact htri a a' b₀ (hAw _ ha') (hAw _ ha'') (hBw _ hb₀) heq
            (hnd.2.2 _ ha' _ hb₀) (hnd.2.2 _ ha'' _ hb₀) ⟨hed,hG _ ha' _ hb₀,hG _ ha'' _ hb₀⟩
      · intro b hb' b' hb'' hed
        by_cases heq : b = b'
        · subst b'; exact hloop _ hed
        · exact htri a₀ b b' (hAw _ ha₀) (hBw _ hb') (hBw _ hb'')
            (hnd.2.2 _ ha₀ _ hb') (hnd.2.2 _ ha₀ _ hb'') heq ⟨hG _ ha₀ _ hb',hG _ ha₀ _ hb'',hed⟩
  · intro hs
    obtain ⟨A,B,hp,ha,hb,hcross,_,_⟩ := hs
    exact odd_split_no_perfect hw hcsym ⟨A,B,hp,ha,hb,fun a ha' b hb' h => h.2 (hcross _ ha' _ hb')⟩

-- Exchanging two opposite types in a fixed-size subset changes its parity.
theorem opposite_type_swap (a k : Nat) (h : (a+k) % 2 = 1)
    (h' : (a+k+1) % 2 = 1) : False := by omega

theorem equal_parity_residual (s u r : Nat) (ht : u ≤ s)
    (hodd : (s-u) % 2 = 1) (hr : r % 2 = 1) :
    (s+u) % 2 = 1 ∧ (s+u+r) % 2 = 0 := by omega

#print axioms perfect_or_odd_split
#print axioms odd_split_no_perfect
#print axioms no_complement_perfect_iff_odd_biclique
#print axioms opposite_type_swap
#print axioms equal_parity_residual

end TriangleFreeMatchingAgent54
