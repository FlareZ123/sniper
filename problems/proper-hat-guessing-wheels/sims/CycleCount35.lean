import Std

namespace CycleCount35

abbrev Word (n q : Nat) := Fin n → Fin q

def words : (n q : Nat) → List (Word n q)
  | 0, _ => [fun i => Fin.elim0 i]
  | n+1, q => (List.finRange q).flatMap (fun x => (words n q).map (fun c => Fin.cases x c))

theorem words_complete (n q : Nat) (c : Word n q) : c ∈ words n q := by
  induction n with
  | zero =>
    simp only [words, List.mem_singleton]
    funext i
    exact Fin.elim0 i
  | succ n ih =>
    simp only [words, List.mem_flatMap, List.mem_map]
    refine ⟨c 0, List.mem_finRange _, (fun i => c i.succ), ih _, ?_⟩
    funext i
    refine Fin.cases ?_ (fun j => ?_) i
    · simp
    · simp

theorem words_nodup (n q : Nat) : (words n q).Nodup := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    rw [words, List.Nodup, List.pairwise_flatMap]
    constructor
    · intro a ha
      rw [List.pairwise_map]
      apply List.Pairwise.imp _ ih
      intro c d h hcd
      apply h
      funext i
      have hh := congrFun hcd i.succ
      simpa using hh
    · apply List.Pairwise.imp _ (List.nodup_finRange q)
      intro a b hab x hx y hy hxy
      obtain ⟨c, hc, rfl⟩ := List.mem_map.mp hx
      obtain ⟨d, hd, rfl⟩ := List.mem_map.mp hy
      apply hab
      simpa using congrFun hxy 0

def recolor {n q : Nat} (c : Word n q) (i : Fin n) (x : Fin q) : Word n q :=
  fun j => if j = i then x else c j

@[simp] theorem recolor_self {n q} (c : Word n q) (i : Fin n) (x : Fin q) : recolor c i x i = x := by simp [recolor]

theorem recolor_other {n q} (c : Word n q) (i j : Fin n) (x : Fin q) (h : j ≠ i) : recolor c i x j = c j := by simp [recolor, h]

def bases {n q : Nat} (i : Fin n) (z : Fin q) : List (Word n q) :=
  (words n q).filter (fun c => c i == z)

def fibers {n q : Nat} (i : Fin n) (z : Fin q) : List (Word n q) :=
  (bases i z).flatMap (fun c => (List.finRange q).map (recolor c i))

theorem fibers_complete {n q} (i : Fin n) (z : Fin q) (c : Word n q) : c ∈ fibers i z := by
  simp only [fibers, bases, List.mem_flatMap, List.mem_filter, List.mem_map, beq_iff_eq]
  refine ⟨recolor c i z, ⟨words_complete n q _, recolor_self c i z⟩, c i, List.mem_finRange _, ?_⟩
  funext j
  by_cases h : j = i
  · subst j; simp
  · simp [recolor, h]

theorem fibers_nodup {n q} (i : Fin n) (z : Fin q) : (fibers i z).Nodup := by
  rw [fibers, List.Nodup, List.pairwise_flatMap]
  constructor
  · intro c hc
    rw [List.pairwise_map]
    apply List.Pairwise.imp _ (List.nodup_finRange q)
    intro x y h hxy
    exact h (by simpa using congrFun hxy i)
  · -- Different bases cannot generate the same word.
    have hb : (bases i z).Nodup := List.Pairwise.filter _ (words_nodup n q)
    have hw : ∀ c ∈ bases i z, c i = z := by
      intro c hc
      exact beq_iff_eq.mp (List.mem_filter.mp hc).2
    -- Include base membership in the pairwise relation.
    have aux : ∀ (l : List (Word n q)), l.Nodup → (∀ c ∈ l, c i = z) →
        l.Pairwise (fun a b => ∀ x ∈ (List.finRange q).map (recolor a i),
          ∀ y ∈ (List.finRange q).map (recolor b i), x ≠ y) := by
      intro l hn hz
      induction l with
      | nil => exact List.Pairwise.nil
      | cons a t ih =>
        rw [List.pairwise_cons]
        rw [List.nodup_cons] at hn
        constructor
        · intro b hbt x hx y hy hxy
          obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hx
          obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hy
          apply hn.1
          have hab : a = b := by
            funext j
            by_cases h : j = i
            · subst j; exact (hz a (by simp)).trans (hz b (by simp [hbt])).symm
            · have hh := congrFun hxy j
              simpa [recolor, h] using hh
          exact hab.symm ▸ hbt
        · apply ih hn.2
          intro c hc
          exact hz c (by simp [hc])
    exact aux _ hb hw

theorem fiber_perm {n q} (i : Fin n) (z : Fin q) : (words n q).Perm (fibers i z) := by
  apply (List.perm_ext_iff_of_nodup (words_nodup n q) (fibers_nodup i z)).mpr
  intro c
  exact ⟨fun _ => fibers_complete i z c, fun _ => words_complete n q c⟩

theorem sum_bound {α : Type} (l : List α) (a b : α → Nat) (k : Nat)
    (h : ∀ x ∈ l, k * a x ≤ b x) : k * (l.map a).sum ≤ (l.map b).sum := by
  induction l with
  | nil => simp
  | cons x t ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [Nat.mul_add]
    omega

-- A finite family of fibers, each with at most one hit and either zero or at least k allowed words.
theorem fiber_count_bound {n q} (i : Fin n) (z : Fin q) (k : Nat)
    (hit allowed : Word n q → Bool)
    (h : ∀ c ∈ bases i z,
      k * ((List.finRange q).countP (fun x => hit (recolor c i x))) ≤
        (List.finRange q).countP (fun x => allowed (recolor c i x))) :
    k * (words n q).countP hit ≤ (words n q).countP allowed := by
  have p := fiber_perm i z
  rw [p.countP_eq hit, p.countP_eq allowed, fibers, List.countP_flatMap, List.countP_flatMap]
  apply sum_bound
  intro c hc
  simp only [Function.comp_apply, List.countP_map]
  exact h c hc


-- Seven-cycle with precisely the usual adjacency and one guess per player.
abbrev Colorings (q : Nat) := Word 7 q
abbrev Rule (q : Nat) := Fin 7 → Fin q → Fin q → Fin q

def next (i : Fin 7) : Fin 7 := i + 1
def prev (i : Fin 7) : Fin 7 := i + 6

theorem next_prev : ∀ i : Fin 7, next (prev i) = i := by decide
theorem prev_next : ∀ i : Fin 7, prev (next i) = i := by decide
theorem next_ne : ∀ i : Fin 7, next i ≠ i := by decide
theorem prev_ne : ∀ i : Fin 7, prev i ≠ i := by decide

def proper {q : Nat} (c : Colorings q) : Bool :=
  (List.finRange 7).all (fun i => c i != c (next i))

theorem proper_iff {q} (c : Colorings q) : proper c = true ↔ ∀ i, c i ≠ c (next i) := by
  simp [proper, List.all_eq_true, List.mem_finRange]

def hit {q} (r : Rule q) (c : Colorings q) (i : Fin 7) : Bool :=
  r i (c (prev i)) (c (next i)) == c i

def noHit {q} (r : Rule q) (S : List (Fin 7)) (c : Colorings q) : Bool :=
  S.all (fun j => !hit r c j)

def avoid {q} (r : Rule q) (S : List (Fin 7)) (c : Colorings q) : Bool :=
  proper c && noHit r S c

def F {q} (r : Rule q) (S : List (Fin 7)) : Nat :=
  (words 7 q).countP (avoid r S)

theorem proper_recolor {q} (c : Colorings q) (i : Fin 7) (x y : Fin q)
    (hp : proper (recolor c i x) = true)
    (hl : y ≠ c (prev i)) (hr : y ≠ c (next i)) : proper (recolor c i y) = true := by
  rw [proper_iff] at hp ⊢
  intro j
  by_cases hj : j = i
  · subst j
    simpa [recolor, next_ne] using hr
  · by_cases hk : next j = i
    · have hji : j = prev i := by rw [← hk, prev_next]
      simpa [recolor, hji, prev_ne, next_prev] using hl.symm
    · simpa [recolor, hj, hk] using hp j

theorem hit_recolor_remote {q} (r : Rule q) (c : Colorings q) (i j : Fin 7) (x : Fin q)
    (h : j ≠ i ∧ prev j ≠ i ∧ next j ≠ i) : hit r (recolor c i x) j = hit r c j := by
  simp [hit, recolor, h.1, h.2.1, h.2.2]

theorem noHit_recolor_remote {q} (r : Rule q) (c : Colorings q) (i : Fin 7) (x : Fin q)
    (S : List (Fin 7)) (h : ∀ j ∈ S, j ≠ i ∧ prev j ≠ i ∧ next j ≠ i) :
    noHit r S (recolor c i x) = noHit r S c := by
  apply Bool.eq_iff_iff.mpr
  simp only [noHit, List.all_eq_true]
  constructor <;> intro ha j hj
  · simpa [hit_recolor_remote r c i j x (h j hj)] using ha j hj
  · simpa [hit_recolor_remote r c i j x (h j hj)] using ha j hj

theorem hit_fiber_eq {q} (r : Rule q) (c : Colorings q) (i : Fin 7) (x : Fin q) :
    hit r (recolor c i x) i = (r i (c (prev i)) (c (next i)) == x) := by
  simp [hit, recolor, prev_ne, next_ne]

theorem one_hit_fiber {q} (r : Rule q) (c : Colorings q) (i : Fin 7) :
    (List.finRange q).countP (fun x => hit r (recolor c i x) i) ≤ 1 := by
  rw [List.countP_eq_length_filter]
  have hn := List.Pairwise.filter (fun x => hit r (recolor c i x) i) (List.nodup_finRange q)
  have hs : (List.finRange q).filter (fun x => hit r (recolor c i x) i) ⊆
      [r i (c (prev i)) (c (next i))] := by
    intro x hx
    have h := (List.mem_filter.mp hx).2
    rw [hit_fiber_eq, beq_iff_eq] at h
    simp [h]
  exact List.Nodup.length_le_of_subset hn hs

theorem legal7 : ∀ a b : Fin 7,
    5 ≤ (List.finRange 7).countP (fun x => x != a && x != b) := by decide

theorem legal8 : ∀ a b : Fin 8,
    6 ≤ (List.finRange 8).countP (fun x => x != a && x != b) := by decide

theorem remote_count {q} (r : Rule q) (i : Fin 7) (z : Fin q) (T : List (Fin 7)) (k : Nat)
    (hr : ∀ j ∈ T, j ≠ i ∧ prev j ≠ i ∧ next j ≠ i)
    (hl : ∀ a b : Fin q, k ≤ (List.finRange q).countP (fun x => x != a && x != b)) :
    k * (words 7 q).countP (fun c => avoid r T c && hit r c i) ≤ F r T := by
  unfold F
  apply fiber_count_bound i z k
  intro c hc
  let p := fun x => avoid r T (recolor c i x) && hit r (recolor c i x) i
  change k * (List.finRange q).countP p ≤ _
  by_cases h : (List.finRange q).countP p = 0
  · simp [h]
  · have hpos : 0 < (List.finRange q).countP p := Nat.pos_of_ne_zero h
    obtain ⟨x, hx, hpx⟩ := List.countP_pos_iff.mp hpos
    have ha : avoid r T (recolor c i x) = true := (Bool.and_eq_true_iff.mp hpx).1
    have hap := Bool.and_eq_true_iff.mp ha
    have hn : (List.finRange q).countP p ≤ 1 := by
      apply Nat.le_trans _ (one_hit_fiber r c i)
      apply List.countP_mono_left
      intro y hy hp
      exact (Bool.and_eq_true_iff.mp hp).2
    have hg : k ≤ (List.finRange q).countP (fun y => avoid r T (recolor c i y)) := by
      apply Nat.le_trans (hl (c (prev i)) (c (next i)))
      apply List.countP_mono_left
      intro y hy hp
      have hp' := Bool.and_eq_true_iff.mp hp
      have hy1 : y ≠ c (prev i) := by simpa using hp'.1
      have hy2 : y ≠ c (next i) := by simpa using hp'.2
      apply Bool.and_eq_true_iff.mpr
      refine ⟨proper_recolor c i x y hap.1 hy1 hy2, ?_⟩
      rw [noHit_recolor_remote r c i y T hr]
      simpa [noHit_recolor_remote r c i x T hr] using hap.2
    calc k * (List.finRange q).countP p ≤ k * 1 := Nat.mul_le_mul_left k hn
      _ = k := Nat.mul_one k
      _ ≤ _ := hg

theorem count_split {α : Type} (l : List α) (p h : α → Bool) :
    l.countP p = l.countP (fun x => p x && h x) + l.countP (fun x => p x && !h x) := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.countP_cons]
    cases hp : p a <;> cases hh : h a <;> simp_all <;> omega

theorem avoid_subset {q} (r : Rule q) (S T : List (Fin 7))
    (hst : T ⊆ S) (c : Colorings q) (h : avoid r S c = true) : avoid r T c = true := by
  obtain ⟨hp, hs⟩ := Bool.and_eq_true_iff.mp h
  apply Bool.and_eq_true_iff.mpr
  refine ⟨hp, ?_⟩
  apply List.all_eq_true.mpr
  intro j hj
  exact List.all_eq_true.mp hs j (hst hj)

theorem fail_recurrence {q} (r : Rule q) (i : Fin 7) (z : Fin q) (S T U : List (Fin 7)) (k : Nat)
    (hst : T ⊆ S) (hu : ∀ j, j ∈ U ↔ j = i ∨ j ∈ S)
    (hr : ∀ j ∈ T, j ≠ i ∧ prev j ≠ i ∧ next j ≠ i)
    (hl : ∀ a b : Fin q, k ≤ (List.finRange q).countP (fun x => x != a && x != b)) :
    k * F r S ≤ k * F r U + F r T := by
  have hsplit := count_split (words 7 q) (avoid r S) (fun c => hit r c i)
  have hmiss : (words 7 q).countP (fun c => avoid r S c && !hit r c i) = F r U := by
    unfold F
    apply List.countP_congr
    intro c hc
    simp only [avoid, noHit, Bool.and_eq_true, List.all_eq_true, hu]
    constructor
    · rintro ⟨⟨hp, hs⟩, hi⟩
      refine ⟨hp, ?_⟩
      intro j hj
      rcases hj with rfl | hj
      · exact hi
      · exact hs j hj
    · rintro ⟨hp, hu'⟩
      exact ⟨⟨hp, fun j hj => hu' j (Or.inr hj)⟩, hu' i (Or.inl rfl)⟩
  rw [hmiss] at hsplit
  have hsub : (words 7 q).countP (fun c => avoid r S c && hit r c i) ≤
      (words 7 q).countP (fun c => avoid r T c && hit r c i) := by
    apply List.countP_mono_left
    intro c hc h
    obtain ⟨ha, hi⟩ := Bool.and_eq_true_iff.mp h
    exact Bool.and_eq_true_iff.mpr ⟨avoid_subset r S T hst c ha, hi⟩
  have hm := Nat.mul_le_mul_left k hsub
  have hb := remote_count r i z T k hr hl
  change F r S = _ + F r U at hsplit
  rw [hsplit, Nat.mul_add]
  exact Nat.le_trans (Nat.add_le_add_right (Nat.le_trans hm hb) _) (by omega)


theorem cycle_ratio7 (r : Rule 7) : 100 * F r [0,1,2,3,4,5,6] ≥ 13 * F r [0] := by
  have ah1 := fail_recurrence r 0 0 [] [] [0] 5 (by decide) (by decide) (by decide) legal7
  have ar1 : 5 * F r [0] ≥ 4 * F r [] := by omega
  have ah2 := fail_recurrence r 1 0 [0] [] [0,1] 5 (by decide) (by decide) (by decide) legal7
  have ar2 : 4 * F r [0,1] ≥ 3 * F r [0] := by omega
  have ap2 : 4 * F r [0,1] ≥ 3 * F r [0] := by omega
  have ah3 := fail_recurrence r 2 0 [0,1] [0] [0,1,2] 5 (by decide) (by decide) (by decide) legal7
  have ar3 : 15 * F r [0,1,2] ≥ 11 * F r [0,1] := by omega
  have ap3 : 20 * F r [0,1,2] ≥ 11 * F r [0] := by omega
  have ah4 := fail_recurrence r 3 0 [0,1,2] [0,1] [0,1,2,3] 5 (by decide) (by decide) (by decide) legal7
  have ar4 : 11 * F r [0,1,2,3] ≥ 8 * F r [0,1,2] := by omega
  have ap4 : 5 * F r [0,1,2,3] ≥ 2 * F r [0] := by omega
  have ah5 := fail_recurrence r 4 0 [0,1,2,3] [0,1,2] [0,1,2,3,4] 5 (by decide) (by decide) (by decide) legal7
  have ar5 : 40 * F r [0,1,2,3,4] ≥ 29 * F r [0,1,2,3] := by omega
  have ap5 : 100 * F r [0,1,2,3,4] ≥ 29 * F r [0] := by omega
  have ah6 := fail_recurrence r 5 0 [0,1,2,3,4] [0,1,2,3] [0,1,2,3,4,5] 5 (by decide) (by decide) (by decide) legal7
  have ar6 : 29 * F r [0,1,2,3,4,5] ≥ 21 * F r [0,1,2,3,4] := by omega
  have ap6 : 100 * F r [0,1,2,3,4,5] ≥ 21 * F r [0] := by omega
  have bh1 := fail_recurrence r 4 0 [] [] [4] 5 (by decide) (by decide) (by decide) legal7
  have br1 : 5 * F r [4] ≥ 4 * F r [] := by omega
  have bh2 := fail_recurrence r 3 0 [4] [] [3,4] 5 (by decide) (by decide) (by decide) legal7
  have br2 : 4 * F r [3,4] ≥ 3 * F r [4] := by omega
  have bp2 : 4 * F r [3,4] ≥ 3 * F r [4] := by omega
  have bh3 := fail_recurrence r 2 0 [3,4] [4] [2,3,4] 5 (by decide) (by decide) (by decide) legal7
  have br3 : 15 * F r [2,3,4] ≥ 11 * F r [3,4] := by omega
  have bp3 : 20 * F r [2,3,4] ≥ 11 * F r [4] := by omega
  have bh4 := fail_recurrence r 1 0 [2,3,4] [3,4] [1,2,3,4] 5 (by decide) (by decide) (by decide) legal7
  have br4 : 11 * F r [1,2,3,4] ≥ 8 * F r [2,3,4] := by omega
  have bp4 : 5 * F r [1,2,3,4] ≥ 2 * F r [4] := by omega
  have bh5 := fail_recurrence r 0 0 [1,2,3,4] [2,3,4] [0,1,2,3,4] 5 (by decide) (by decide) (by decide) legal7
  have br5 : 40 * F r [0,1,2,3,4] ≥ 29 * F r [1,2,3,4] := by omega
  have bp5 : 100 * F r [0,1,2,3,4] ≥ 29 * F r [4] := by omega
  have ch := fail_recurrence r 6 0 [0,1,2,3,4,5] [1,2,3,4] [0,1,2,3,4,5,6] 5 (by decide) (by decide) (by decide) legal7
  have cm : 40 * F r [0,1,2,3,4,5] ≥ 21 * F r [1,2,3,4] := by omega
  have cr : 21 * F r [0,1,2,3,4,5,6] ≥ 13 * F r [0,1,2,3,4,5] := by omega
  omega

theorem cycle_ratio8 (r : Rule 8) : 180 * F r [0,1,2,3,4,5,6] ≥ 41 * F r [0] := by
  have ah1 := fail_recurrence r 0 0 [] [] [0] 6 (by decide) (by decide) (by decide) legal8
  have ar1 : 6 * F r [0] ≥ 5 * F r [] := by omega
  have ah2 := fail_recurrence r 1 0 [0] [] [0,1] 6 (by decide) (by decide) (by decide) legal8
  have ar2 : 5 * F r [0,1] ≥ 4 * F r [0] := by omega
  have ap2 : 5 * F r [0,1] ≥ 4 * F r [0] := by omega
  have ah3 := fail_recurrence r 2 0 [0,1] [0] [0,1,2] 6 (by decide) (by decide) (by decide) legal8
  have ar3 : 24 * F r [0,1,2] ≥ 19 * F r [0,1] := by omega
  have ap3 : 30 * F r [0,1,2] ≥ 19 * F r [0] := by omega
  have ah4 := fail_recurrence r 3 0 [0,1,2] [0,1] [0,1,2,3] 6 (by decide) (by decide) (by decide) legal8
  have ar4 : 19 * F r [0,1,2,3] ≥ 15 * F r [0,1,2] := by omega
  have ap4 : 2 * F r [0,1,2,3] ≥ 1 * F r [0] := by omega
  have ah5 := fail_recurrence r 4 0 [0,1,2,3] [0,1,2] [0,1,2,3,4] 6 (by decide) (by decide) (by decide) legal8
  have ar5 : 90 * F r [0,1,2,3,4] ≥ 71 * F r [0,1,2,3] := by omega
  have ap5 : 180 * F r [0,1,2,3,4] ≥ 71 * F r [0] := by omega
  have ah6 := fail_recurrence r 5 0 [0,1,2,3,4] [0,1,2,3] [0,1,2,3,4,5] 6 (by decide) (by decide) (by decide) legal8
  have ar6 : 71 * F r [0,1,2,3,4,5] ≥ 56 * F r [0,1,2,3,4] := by omega
  have ap6 : 45 * F r [0,1,2,3,4,5] ≥ 14 * F r [0] := by omega
  have bh1 := fail_recurrence r 4 0 [] [] [4] 6 (by decide) (by decide) (by decide) legal8
  have br1 : 6 * F r [4] ≥ 5 * F r [] := by omega
  have bh2 := fail_recurrence r 3 0 [4] [] [3,4] 6 (by decide) (by decide) (by decide) legal8
  have br2 : 5 * F r [3,4] ≥ 4 * F r [4] := by omega
  have bp2 : 5 * F r [3,4] ≥ 4 * F r [4] := by omega
  have bh3 := fail_recurrence r 2 0 [3,4] [4] [2,3,4] 6 (by decide) (by decide) (by decide) legal8
  have br3 : 24 * F r [2,3,4] ≥ 19 * F r [3,4] := by omega
  have bp3 : 30 * F r [2,3,4] ≥ 19 * F r [4] := by omega
  have bh4 := fail_recurrence r 1 0 [2,3,4] [3,4] [1,2,3,4] 6 (by decide) (by decide) (by decide) legal8
  have br4 : 19 * F r [1,2,3,4] ≥ 15 * F r [2,3,4] := by omega
  have bp4 : 2 * F r [1,2,3,4] ≥ 1 * F r [4] := by omega
  have bh5 := fail_recurrence r 0 0 [1,2,3,4] [2,3,4] [0,1,2,3,4] 6 (by decide) (by decide) (by decide) legal8
  have br5 : 90 * F r [0,1,2,3,4] ≥ 71 * F r [1,2,3,4] := by omega
  have bp5 : 180 * F r [0,1,2,3,4] ≥ 71 * F r [4] := by omega
  have ch := fail_recurrence r 6 0 [0,1,2,3,4,5] [1,2,3,4] [0,1,2,3,4,5,6] 6 (by decide) (by decide) (by decide) legal8
  have cm : 45 * F r [0,1,2,3,4,5] ≥ 28 * F r [1,2,3,4] := by omega
  have cr : 56 * F r [0,1,2,3,4,5,6] ≥ 41 * F r [0,1,2,3,4,5] := by omega
  omega


-- Count proper walks by dynamic programming, rather than reducing q^7 explicit words.
def walk {q : Nat} : (n : Nat) → Fin q → Fin q → Word n q → Bool
  | 0, a, b, _ => a != b
  | n+1, a, b, c => (a != c 0) && walk n (c 0) b (fun j => c j.succ)

def W {q : Nat} (n : Nat) (a b : Fin q) : Nat := (words n q).countP (walk n a b)

theorem walk_cases {q n : Nat} (a b x : Fin q) (c : Word n q) :
    walk (n+1) a b (Fin.cases x c) = (a != x && walk n x b c) := by
  simp [walk]

theorem W_zero {q} (a b : Fin q) : W 0 a b = if a = b then 0 else 1 := by
  by_cases h : a = b <;> simp [W, words, walk, h]

theorem W_succ {q n} (a b : Fin q) :
    W (n+1) a b = ((List.finRange q).map (fun x => if x = a then 0 else W n x b)).sum := by
  unfold W
  rw [words, List.countP_flatMap]
  congr 1
  apply List.map_congr_left
  intro x hx
  simp only [Function.comp_apply, List.countP_map]
  by_cases h : x = a
  · subst x
    simp only [ite_eq_left rfl]
    apply List.countP_eq_zero.mpr
    intro c hc
    simp [walk_cases]
  · simp only [ite_eq_right h]
    apply List.countP_congr
    intro c hc
    simp [walk_cases, Ne.symm h]

-- Count walks with prescribed endpoints: same A, different B.
def AB (q : Nat) : Nat → Nat × Nat
  | 0 => (0,1)
  | n+1 => let (A,B) := AB q n; ((q-1)*B, A+(q-2)*B)

theorem sum_weighted {α : Type} (l : List α) (p : α → Bool) (a b : Nat) :
    (l.map (fun x => if p x then a else b)).sum = l.countP p * a + l.countP (fun x => !p x) * b := by
  induction l with
  | nil => simp
  | cons x t ih =>
    simp only [List.map_cons, List.sum_cons, List.countP_cons]
    cases h : p x <;> simp [h, ih, Nat.add_mul] <;> omega

theorem sum_two_filters {α : Type} (l : List α) (p t : α → Bool) (a b : Nat) :
    (l.map (fun x => if p x then 0 else if t x then a else b)).sum =
      l.countP (fun x => !p x && t x) * a + l.countP (fun x => !p x && !t x) * b := by
  induction l with
  | nil => simp
  | cons x u ih =>
    simp only [List.map_cons, List.sum_cons, List.countP_cons]
    cases hp : p x <;> cases ht : t x <;> simp [hp, ht, ih, Nat.add_mul] <;> omega

theorem W_formula {q} (_hq : 2 ≤ q)
    (hc1 : ∀ a b : Fin q, (List.finRange q).countP (fun x => !(x == a) && (x == b)) = if a = b then 0 else 1)
    (hc2 : ∀ a b : Fin q, (List.finRange q).countP (fun x => !(x == a) && !(x == b)) = if a = b then q-1 else q-2)
    (n : Nat) (a b : Fin q) : W n a b = if a = b then (AB q n).1 else (AB q n).2 := by
  induction n generalizing a b with
  | zero => simp [W_zero, AB]
  | succ n ih =>
    rw [W_succ]
    have he : ((List.finRange q).map (fun x => if x = a then 0 else W n x b)) =
        ((List.finRange q).map (fun x => if (x == a) then 0 else if (x == b) then (AB q n).1 else (AB q n).2)) := by
      apply List.map_congr_left
      intro x hx
      simp [ih]
    rw [he, sum_two_filters, hc1, hc2]
    by_cases h : a = b <;> simp [h, AB]

theorem proper_walk {q} (a : Fin q) (c : Word 6 q) : proper (Fin.cases a c) = walk 6 a a c := by
  apply Bool.eq_iff_iff.mpr
  rw [proper_iff]
  simp only [Fin.forall_fin_succ, Fin.cases_zero, Fin.cases_succ, walk, Bool.and_eq_true, bne_iff_ne]
  simp only [Fin.forall_fin_zero, and_true]
  -- Concrete cyclic successor values.
  rfl


-- This is the exact count in the literal coloring universe, not merely a separate DP.
theorem sum_const {α : Type} (l : List α) (a : Nat) : (l.map (fun _ => a)).sum = l.length * a := by
  induction l with
  | nil => simp
  | cons x t ih => simp [ih, Nat.add_mul, Nat.add_comm]

def P (q : Nat) : Nat := (words 7 q).countP proper

theorem P_formula {q} (hw : ∀ a : Fin q, W 6 a a = (AB q 6).1) : P q = q * (AB q 6).1 := by
  unfold P
  rw [words, List.countP_flatMap]
  have he : (List.finRange q).map (List.countP proper ∘ fun x => (words 6 q).map (fun c => Fin.cases x c)) =
      (List.finRange q).map (fun _ => (AB q 6).1) := by
    apply List.map_congr_left
    intro a ha
    simp only [Function.comp_apply, List.countP_map]
    rw [← hw a]
    unfold W
    apply List.countP_congr
    intro c hc
    simp [Function.comp_def, proper_walk]
  rw [he, sum_const, List.length_finRange]

theorem W7_formula (n : Nat) (a b : Fin 7) : W n a b = if a = b then (AB 7 n).1 else (AB 7 n).2 :=
  W_formula (by decide) (by decide) (by decide) n a b

theorem P7 : P 7 = 279930 := by
  rw [P_formula (fun a => by simp [W7_formula])]
  decide

theorem W8_formula (n : Nat) (a b : Fin 8) : W n a b = if a = b then (AB 8 n).1 else (AB 8 n).2 :=
  W_formula (by decide) (by decide) (by decide) n a b

theorem P8 : P 8 = 823536 := by
  rw [P_formula (fun a => by simp [W8_formula])]
  decide

theorem W9_formula (n : Nat) (a b : Fin 9) : W n a b = if a = b then (AB 9 n).1 else (AB 9 n).2 :=
  W_formula (by decide) (by decide) (by decide) n a b

theorem P9 : P 9 = 2097144 := by
  rw [P_formula (fun a => by simp [W9_formula])]
  decide

theorem W10_formula (n : Nat) (a b : Fin 10) : W n a b = if a = b then (AB 10 n).1 else (AB 10 n).2 :=
  W_formula (by decide) (by decide) (by decide) n a b

theorem P10 : P 10 = 4782960 := by
  rw [P_formula (fun a => by simp [W10_formula])]
  decide


def E (q : Nat) : Nat := (words 7 q).countP (fun c => proper c && (c (prev 0) == c (next 0)))

-- Walk with the final color explicitly present as the last coordinate.
def endWalk {q : Nat} : (n : Nat) → Fin q → Fin q → Word (n+1) q → Bool
  | 0, a, b, c => (a != b) && (c 0 == b)
  | n+1, a, b, c => (a != c 0) && endWalk n (c 0) b (fun j => c j.succ)

def EW {q : Nat} (n : Nat) (a b : Fin q) : Nat := (words (n+1) q).countP (endWalk n a b)

theorem EW_zero {q} (a b : Fin q) (hb : (List.finRange q).countP (fun x => x == b) = 1) : EW 0 a b = W 0 a b := by
  unfold EW
  rw [words, List.countP_flatMap, W_zero]
  have he : (List.finRange q).map (List.countP (endWalk 0 a b) ∘ fun x => (words 0 q).map (fun c => Fin.cases x c)) =
      (List.finRange q).map (fun x => if a != b && x == b then 1 else 0) := by
    apply List.map_congr_left
    intro x hx
    simp [words, endWalk]
  rw [he]
  by_cases h : a = b
  · simp [h, sum_const]
  · simp only [ite_eq_right h, bne_iff_ne.mpr h, Bool.true_and]
    rw [sum_weighted, hb]
    simp

theorem EW_succ {q n} (a b : Fin q) : EW (n+1) a b = ((List.finRange q).map (fun x => if x = a then 0 else EW n x b)).sum := by
  unfold EW
  rw [words, List.countP_flatMap]
  congr 1
  apply List.map_congr_left
  intro x hx
  simp only [Function.comp_apply, List.countP_map]
  by_cases h : x = a
  · subst x
    simp only [ite_eq_left rfl]
    apply List.countP_eq_zero.mpr
    intro c hc
    simp [endWalk, Function.comp_def]
  · simp only [ite_eq_right h]
    apply List.countP_congr
    intro c hc
    simp [endWalk, Ne.symm h, Function.comp_def]

theorem EW_eq_W {q} (hb : ∀ b : Fin q, (List.finRange q).countP (fun x => x == b) = 1) (n : Nat) (a b : Fin q) : EW n a b = W n a b := by
  induction n generalizing a b with
  | zero => exact EW_zero a b (hb b)
  | succ n ih => simp [EW_succ, W_succ, ih]

def wcons {n q : Nat} (a : Fin q) (c : Word n q) : Word (n+1) q := Fin.cases a c

theorem proper_equal_cases {q} (a b : Fin q) (c : Word 5 q) :
    (proper (wcons a (wcons b c)) && (wcons a (wcons b c) (prev 0) == wcons a (wcons b c) (next 0))) =
    (a != b && endWalk 4 b b c) := by
  have hp : proper (wcons a (wcons b c)) = walk 6 a a (wcons b c) := proper_walk a (wcons b c)
  rw [hp]
  apply Bool.eq_iff_iff.mpr
  simp only [wcons, Bool.and_eq_true, walk, endWalk, Fin.cases_zero, Fin.cases_succ, bne_iff_ne, beq_iff_eq]
  change ((a ≠ b ∧ (b ≠ c 0 ∧ c 0 ≠ c 1 ∧ c 1 ≠ c 2 ∧ c 2 ≠ c 3 ∧ c 3 ≠ c 4 ∧ c 4 ≠ a)) ∧ c 4 = b) ↔
    a ≠ b ∧ (b ≠ c 0 ∧ c 0 ≠ c 1 ∧ c 1 ≠ c 2 ∧ c 2 ≠ c 3 ∧ c 3 ≠ b ∧ c 4 = b)
  by_cases h : c 4 = b
  · simp [h]; grind
  · simp [h]

theorem E_formula {q} (hw : ∀ b : Fin q, EW 4 b b = (AB q 4).1)
    (hne : ∀ a : Fin q, (List.finRange q).countP (fun b => b != a) = q-1) : E q = q * (q-1) * (AB q 4).1 := by
  unfold E
  rw [words, List.countP_flatMap]
  have hinner : ∀ a : Fin q, (words 6 q).countP (fun c => proper (wcons a c) && (wcons a c (prev 0) == wcons a c (next 0))) = (q-1)*(AB q 4).1 := by
    intro a
    rw [words, List.countP_flatMap]
    have he : (List.finRange q).map (List.countP (fun c => proper (wcons a c) && (wcons a c (prev 0) == wcons a c (next 0))) ∘ fun b => (words 5 q).map (fun c => wcons b c)) =
        (List.finRange q).map (fun b => if b != a then (AB q 4).1 else 0) := by
      apply List.map_congr_left
      intro b hb
      simp only [Function.comp_apply, List.countP_map]
      by_cases h : b = a
      · subst b
        simp only [bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
        apply List.countP_eq_zero.mpr
        intro c hc
        simp [Function.comp_def, proper_equal_cases]
      · rw [← hw b]
        simp [h, EW]
        apply List.countP_congr
        intro c hc
        simp [Function.comp_def, proper_equal_cases, Ne.symm h]
    rw [show (List.finRange q).map (List.countP (fun c => proper (wcons a c) && (wcons a c (prev 0) == wcons a c (next 0))) ∘ fun x => (words 5 q).map (fun c => Fin.cases x c)) = _ from he, sum_weighted, hne]
    simp
  have he : (List.finRange q).map (List.countP (fun c => proper c && (c (prev 0) == c (next 0))) ∘ fun a => (words 6 q).map (fun c => wcons a c)) =
      (List.finRange q).map (fun _ => (q-1)*(AB q 4).1) := by
    apply List.map_congr_left
    intro a ha
    simp only [Function.comp_apply, List.countP_map]
    exact hinner a
  rw [show (List.finRange q).map (List.countP (fun c => proper c && (c (prev 0) == c (next 0))) ∘ fun x => (words 6 q).map (fun c => Fin.cases x c)) = _ from he, sum_const, List.length_finRange]
  simp [Nat.mul_assoc]

theorem E7 : E 7 = 46620 := by
  rw [E_formula (fun b => by rw [EW_eq_W (by decide), W7_formula]; simp) (by decide)]
  decide


-- A refined single-player bound on the equal-neighbor and unequal-neighbor strata.
theorem filtered_hit_bound {q} (r : Rule q) (i : Fin 7) (z : Fin q) (B : Colorings q → Bool) (k : Nat)
    (hinv : ∀ c x, B (recolor c i x) = B c)
    (hl : ∀ c, B c = true → k ≤ (List.finRange q).countP (fun x => x != c (prev i) && x != c (next i))) :
    k * (words 7 q).countP (fun c => (proper c && B c) && hit r c i) ≤ (words 7 q).countP (fun c => proper c && B c) := by
  apply fiber_count_bound i z k
  intro c hc
  let p := fun x => (proper (recolor c i x) && B (recolor c i x)) && hit r (recolor c i x) i
  change k * (List.finRange q).countP p ≤ _
  by_cases h : (List.finRange q).countP p = 0
  · simp [h]
  · obtain ⟨x, hx, hpx⟩ := List.countP_pos_iff.mp (Nat.pos_of_ne_zero h)
    have hp := Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp hpx).1
    have hb : B c = true := by simpa [hinv] using hp.2
    have hn : (List.finRange q).countP p ≤ 1 := by
      apply Nat.le_trans _ (one_hit_fiber r c i)
      apply List.countP_mono_left
      intro y hy hpy
      exact (Bool.and_eq_true_iff.mp hpy).2
    have hg : k ≤ (List.finRange q).countP (fun y => proper (recolor c i y) && B (recolor c i y)) := by
      apply Nat.le_trans (hl c hb)
      apply List.countP_mono_left
      intro y hy hpy
      have hy' := Bool.and_eq_true_iff.mp hpy
      have hy1 : y ≠ c (prev i) := by simpa using hy'.1
      have hy2 : y ≠ c (next i) := by simpa using hy'.2
      exact Bool.and_eq_true_iff.mpr ⟨proper_recolor c i x y hp.1 hy1 hy2, by simpa [hinv] using hb⟩
    exact Nat.le_trans (Nat.mul_le_mul_left k hn) (by simpa using hg)

def eqN {q} (c : Colorings q) : Bool := c (prev 0) == c (next 0)

theorem eqN_inv {q} (c : Colorings q) (x : Fin q) : eqN (recolor c 0 x) = eqN c := by simp [eqN, recolor, prev_ne, next_ne]

theorem legal7eq : ∀ a b : Fin 7, a = b → 6 ≤ (List.finRange 7).countP (fun x => x != a && x != b) := by decide

theorem F_empty {q} (r : Rule q) : F r [] = P q := by
  unfold F P
  apply List.countP_congr
  intro c hc
  simp [avoid, noHit]

theorem F_single_split {q} (r : Rule q) (i : Fin 7) :
    P q = (words 7 q).countP (fun c => proper c && hit r c i) + F r [i] := by
  have h := count_split (words 7 q) proper (fun c => hit r c i)
  unfold P F
  rw [h]
  congr 1
  apply List.countP_congr
  intro c hc
  simp [avoid, noHit]

theorem P_split_E (q : Nat) : P q = E q + (words 7 q).countP (fun c => proper c && !eqN c) := by
  unfold P E eqN
  exact count_split (words 7 q) proper _

theorem E_eqN (q : Nat) : (words 7 q).countP (fun c => proper c && eqN c) = E q := rfl

theorem single7 (r : Rule 7) : F r [0] ≥ 225498 := by
  have hs := F_single_split r 0
  have hP := P7
  have hE := E7
  have hEq := filtered_hit_bound r 0 0 eqN 6 eqN_inv (fun c hc => legal7eq _ _ (beq_iff_eq.mp hc))
  have hNe := filtered_hit_bound r 0 0 (fun c => !eqN c) 5 (fun c x => by rw [eqN_inv]) (fun c hc => legal7 _ _)
  have hp := P_split_E 7
  have hsplit := count_split (words 7 7) (fun c => proper c && hit r c 0) eqN
  have he : (words 7 7).countP (fun c => (proper c && hit r c 0) && eqN c) = (words 7 7).countP (fun c => (proper c && eqN c) && hit r c 0) := by
    apply List.countP_congr
    intro c hc
    simp only [Bool.and_eq_true]
    grind
  have hn : (words 7 7).countP (fun c => (proper c && hit r c 0) && !eqN c) = (words 7 7).countP (fun c => (proper c && !eqN c) && hit r c 0) := by
    apply List.countP_congr
    intro c hc
    simp only [Bool.and_eq_true]
    grind
  rw [he, hn] at hsplit
  rw [E_eqN] at hEq
  rw [hP, hsplit] at hs
  rw [hE] at hEq
  rw [hP,hE] at hp
  omega

theorem seven_lower (r : Rule 7) : F r [0,1,2,3,4,5,6] ≥ 29315 := by
  have h := cycle_ratio7 r
  have hs := single7 r
  omega

theorem legal9 : ∀ a b : Fin 9, 7 ≤ (List.finRange 9).countP (fun x => x != a && x != b) := by decide

theorem cycle_ratio9 (r : Rule 9) : 42 * F r [0,1,2,3,4,5,6] ≥ 13 * F r [0] := by
  have ah1 := fail_recurrence r 0 0 [] [] [0] 7 (by decide) (by decide) (by decide) legal9
  have ar1 : 7 * F r [0] ≥ 6 * F r [] := by omega
  have ah2 := fail_recurrence r 1 0 [0] [] [0,1] 7 (by decide) (by decide) (by decide) legal9
  have ar2 : 6 * F r [0,1] ≥ 5 * F r [0] := by omega
  have ap2 : 6 * F r [0,1] ≥ 5 * F r [0] := by omega
  have ah3 := fail_recurrence r 2 0 [0,1] [0] [0,1,2] 7 (by decide) (by decide) (by decide) legal9
  have ar3 : 35 * F r [0,1,2] ≥ 29 * F r [0,1] := by omega
  have ap3 : 42 * F r [0,1,2] ≥ 29 * F r [0] := by omega
  have ah4 := fail_recurrence r 3 0 [0,1,2] [0,1] [0,1,2,3] 7 (by decide) (by decide) (by decide) legal9
  have ar4 : 29 * F r [0,1,2,3] ≥ 24 * F r [0,1,2] := by omega
  have ap4 : 7 * F r [0,1,2,3] ≥ 4 * F r [0] := by omega
  have ah5 := fail_recurrence r 4 0 [0,1,2,3] [0,1,2] [0,1,2,3,4] 7 (by decide) (by decide) (by decide) legal9
  have ar5 : 168 * F r [0,1,2,3,4] ≥ 139 * F r [0,1,2,3] := by omega
  have ap5 : 294 * F r [0,1,2,3,4] ≥ 139 * F r [0] := by omega
  have ah6 := fail_recurrence r 5 0 [0,1,2,3,4] [0,1,2,3] [0,1,2,3,4,5] 7 (by decide) (by decide) (by decide) legal9
  have ar6 : 139 * F r [0,1,2,3,4,5] ≥ 115 * F r [0,1,2,3,4] := by omega
  have ap6 : 294 * F r [0,1,2,3,4,5] ≥ 115 * F r [0] := by omega
  have bh1 := fail_recurrence r 4 0 [] [] [4] 7 (by decide) (by decide) (by decide) legal9
  have br1 : 7 * F r [4] ≥ 6 * F r [] := by omega
  have bh2 := fail_recurrence r 3 0 [4] [] [3,4] 7 (by decide) (by decide) (by decide) legal9
  have br2 : 6 * F r [3,4] ≥ 5 * F r [4] := by omega
  have bp2 : 6 * F r [3,4] ≥ 5 * F r [4] := by omega
  have bh3 := fail_recurrence r 2 0 [3,4] [4] [2,3,4] 7 (by decide) (by decide) (by decide) legal9
  have br3 : 35 * F r [2,3,4] ≥ 29 * F r [3,4] := by omega
  have bp3 : 42 * F r [2,3,4] ≥ 29 * F r [4] := by omega
  have bh4 := fail_recurrence r 1 0 [2,3,4] [3,4] [1,2,3,4] 7 (by decide) (by decide) (by decide) legal9
  have br4 : 29 * F r [1,2,3,4] ≥ 24 * F r [2,3,4] := by omega
  have bp4 : 7 * F r [1,2,3,4] ≥ 4 * F r [4] := by omega
  have bh5 := fail_recurrence r 0 0 [1,2,3,4] [2,3,4] [0,1,2,3,4] 7 (by decide) (by decide) (by decide) legal9
  have br5 : 168 * F r [0,1,2,3,4] ≥ 139 * F r [1,2,3,4] := by omega
  have bp5 : 294 * F r [0,1,2,3,4] ≥ 139 * F r [4] := by omega
  have ch := fail_recurrence r 6 0 [0,1,2,3,4,5] [1,2,3,4] [0,1,2,3,4,5,6] 7 (by decide) (by decide) (by decide) legal9
  have cm : 168 * F r [0,1,2,3,4,5] ≥ 115 * F r [1,2,3,4] := by omega
  have cr : 115 * F r [0,1,2,3,4,5,6] ≥ 91 * F r [0,1,2,3,4,5] := by omega
  omega

theorem nine_lower (r : Rule 9) : F r [0,1,2,3,4,5,6] ≥ 556386 := by
  have h := cycle_ratio9 r
  have hs := fail_recurrence r 0 0 [] [] [0] 7 (by decide) (by decide) (by decide) legal9
  rw [F_empty, P9] at hs
  omega


-- Arbitrary ten-color wheel rules.  The hub observes the entire rim;
-- rim i observes exactly (hub, preceding rim, following rim).
abbrev RimRule10 := Fin 7 → Fin 10 → Fin 10 → Fin 10 → Fin 10
abbrev HubRule10 := Colorings 10 → Fin 10

def WheelWins10 (r : RimRule10) (g : HubRule10) : Prop :=
  ∀ c : Colorings 10, ∀ h : Fin 10, proper c = true → (∀ i, c i ≠ h) →
    g c = h ∨ ∃ i, r i h (c (prev i)) (c (next i)) = c i

-- The literal palette excluding h, with no assumption of color equivariance.
def emb (h : Fin 10) (x : Fin 9) : Fin 10 :=
  ⟨if x.val < h.val then x.val else x.val+1, by split <;> omega⟩

def unemb (h y : Fin 10) : Fin 9 :=
  if he : y = h then 0 else ⟨if y.val < h.val then y.val else y.val-1, by
    have hv : y.val ≠ h.val := fun H => he (Fin.ext H)
    split <;> omega⟩

theorem emb_ne : ∀ h : Fin 10, ∀ x : Fin 9, emb h x ≠ h := by decide
theorem unemb_emb : ∀ h : Fin 10, ∀ x : Fin 9, unemb h (emb h x) = x := by decide

theorem emb_inj (h : Fin 10) (x y : Fin 9) (he : emb h x = emb h y) : x = y := by
  have hh := congrArg (unemb h) he
  simpa [unemb_emb] using hh

def liftWord (h : Fin 10) (c : Colorings 9) : Colorings 10 := fun i => emb h (c i)

def restrictRule (r : RimRule10) (h : Fin 10) : Rule 9 := fun i a b => unemb h (r i h (emb h a) (emb h b))

def bad9 (r : RimRule10) (h : Fin 10) : List (Colorings 9) :=
  (words 7 9).filter (avoid (restrictRule r h) [0,1,2,3,4,5,6])

def badImage (r : RimRule10) (h : Fin 10) : List (Colorings 10) := (bad9 r h).map (liftWord h)

theorem badImage_length (r : RimRule10) (h : Fin 10) : (badImage r h).length ≥ 556386 := by
  unfold badImage bad9
  rw [List.length_map, ← List.countP_eq_length_filter]
  exact nine_lower (restrictRule r h)

theorem badImage_nodup (r : RimRule10) (h : Fin 10) : (badImage r h).Nodup := by
  unfold badImage bad9
  rw [List.Nodup, List.pairwise_map]
  apply List.Pairwise.imp _ (List.Pairwise.filter _ (words_nodup 7 9))
  intro c d hcd he
  apply hcd
  funext i
  exact emb_inj h _ _ (congrFun he i)

theorem badImage_semantics (r : RimRule10) (h : Fin 10) (c : Colorings 10) (hc : c ∈ badImage r h) :
    proper c = true ∧ (∀ i, c i ≠ h) ∧ (∀ i, r i h (c (prev i)) (c (next i)) ≠ c i) := by
  obtain ⟨d, hd, rfl⟩ := List.mem_map.mp hc
  have ha := Bool.and_eq_true_iff.mp (List.mem_filter.mp hd).2
  refine ⟨?_, ?_, ?_⟩
  · rw [proper_iff]
    intro i he
    exact (proper_iff d).mp ha.1 i (emb_inj h _ _ he)
  · intro i
    exact emb_ne h (d i)
  · intro i he
    have hmem : ∀ j : Fin 7, j ∈ ([0,1,2,3,4,5,6] : List (Fin 7)) := by decide
    have hf := List.all_eq_true.mp ha.2 i (hmem i)
    have he' := congrArg (unemb h) he
    have hh : hit (restrictRule r h) d i = true := by
      apply beq_iff_eq.mpr
      simpa [restrictRule, liftWord, unemb_emb] using he'
    rw [hh] at hf
    simp at hf

theorem badImage_hub (r : RimRule10) (g : HubRule10) (hw : WheelWins10 r g)
    (h : Fin 10) (c : Colorings 10) (hc : c ∈ badImage r h) : g c = h := by
  obtain ⟨hp, hn, hf⟩ := badImage_semantics r h c hc
  rcases hw c h hp hn with hg | ⟨i, hi⟩
  · exact hg
  · exact False.elim (hf i hi)

theorem wheel10_impossible (r : RimRule10) (g : HubRule10) : ¬ WheelWins10 r g := by
  intro hw
  let bad := (List.finRange 10).flatMap (badImage r)
  have hn : bad.Nodup := by
    unfold bad
    rw [List.Nodup, List.pairwise_flatMap]
    constructor
    · intro h hh
      exact badImage_nodup r h
    · apply List.Pairwise.imp _ (List.nodup_finRange 10)
      intro h k hne c hc d hd he
      apply hne
      exact (badImage_hub r g hw h c hc).symm.trans (he ▸ badImage_hub r g hw k d hd)
  have hsub : bad ⊆ (words 7 10).filter proper := by
    intro c hc
    obtain ⟨h, hh, hbad⟩ := List.mem_flatMap.mp hc
    exact List.mem_filter.mpr ⟨words_complete 7 10 c, (badImage_semantics r h c hbad).1⟩
  have hupper := List.Nodup.length_le_of_subset hn hsub
  rw [← List.countP_eq_length_filter] at hupper
  have hp : (words 7 10).countP proper = 4782960 := P10
  rw [hp] at hupper
  have hlower : 5563860 ≤ bad.length := by
    unfold bad
    rw [List.length_flatMap]
    have hs := sum_bound (List.finRange 10) (fun _ => 1) (fun h => (badImage r h).length) 556386 (fun h hh => by simpa using badImage_length r h)
    rw [sum_const, List.length_finRange] at hs
    exact hs
  omega

#print axioms seven_lower
#print axioms nine_lower
#print axioms wheel10_impossible
#print axioms P10
end CycleCount35
