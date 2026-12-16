import Std

namespace MarkedForest29

abbrev Parent := Nat → Option Nat

/-- A directed parent path, including both endpoints.  The terminal vertex
    is an actual root, not merely an arbitrary endpoint. -/
inductive RootPath (p : Parent) : Nat → Nat → List Nat → Prop where
  | root {v : Nat} (h : p v = none) : RootPath p v v [v]
  | next {v u r : Nat} {xs : List Nat} (h : p v = some u)
      (tail : RootPath p u r xs) : RootPath p v r (v :: xs)

/-- A path segment up to, but not including, its terminal endpoint. -/
inductive Segment (p : Parent) : Nat → Nat → List Nat → Prop where
  | stop (v : Nat) : Segment p v v []
  | next {v u r : Nat} {xs : List Nat} (h : p v = some u)
      (tail : Segment p u r xs) : Segment p v r (v :: xs)

def labelMax : List Nat → Nat
  | [] => 0
  | v :: xs => max v (labelMax xs)

theorem labelMax_le_iff {xs : List Nat} {i : Nat} :
    labelMax xs ≤ i ↔ ∀ v ∈ xs, v ≤ i := by
  induction xs with
  | nil => simp [labelMax]
  | cons v xs ih => simp [labelMax, Nat.max_le, ih]

theorem le_labelMax_of_mem {xs : List Nat} {v : Nat} (h : v ∈ xs) :
    v ≤ labelMax xs :=
  (labelMax_le_iff.mp (Nat.le_refl _)) v h

theorem labelMax_mem {xs : List Nat} (h : xs ≠ []) : labelMax xs ∈ xs := by
  induction xs with
  | nil => contradiction
  | cons v xs ih =>
    by_cases hle : labelMax xs ≤ v
    · simp [labelMax, Nat.max_eq_left hle]
    · have hlt : v < labelMax xs := by omega
      have hn : xs ≠ [] := by intro he; simp [he, labelMax] at hlt
      simpa [labelMax, Nat.max_eq_right (Nat.le_of_lt hlt)] using
        (List.mem_cons_of_mem v (ih hn))

theorem labelMax_append (xs ys : List Nat) :
    labelMax (xs ++ ys) = max (labelMax xs) (labelMax ys) := by
  induction xs with
  | nil => simp [labelMax]
  | cons x xs ih => simp [labelMax, ih, Nat.max_assoc]

theorem path_unique {p : Parent} {v r s : Nat} {xs ys : List Nat}
    (hx : RootPath p v r xs) (hy : RootPath p v s ys) : r = s ∧ xs = ys := by
  induction hx generalizing s ys with
  | root h =>
    cases hy with
    | root _ => exact ⟨rfl, rfl⟩
    | next h' _ => simp [h] at h'
  | next h tail ih =>
    cases hy with
    | root h' => simp [h] at h'
    | next h' tail' =>
      have he := Option.some.inj (h.symm.trans h')
      subst he
      obtain ⟨hroot, hlist⟩ := ih tail'
      exact ⟨hroot, congrArg (List.cons _) hlist⟩

theorem path_head_mem {p : Parent} {v r : Nat} {xs : List Nat}
    (h : RootPath p v r xs) : v ∈ xs := by
  cases h <;> simp

theorem path_root_mem {p : Parent} {v r : Nat} {xs : List Nat}
    (h : RootPath p v r xs) : r ∈ xs := by
  induction h with
  | root _ => simp
  | next _ _ ih => exact List.mem_cons_of_mem _ ih

theorem path_suffix {p : Parent} {v r u : Nat} {xs : List Nat}
    (h : RootPath p v r xs) (hm : u ∈ xs) :
    ∃ pre suf, xs = pre ++ suf ∧ Segment p v u pre ∧ RootPath p u r suf := by
  induction h with
  | root hr =>
    simp at hm
    subst u
    exact ⟨[], [_], rfl, .stop _, .root hr⟩
  | @next v w r xs he tail ih =>
    rw [List.mem_cons] at hm
    rcases hm with heq | hm
    · subst u
      exact ⟨[], v :: xs, rfl, .stop _, .next he tail⟩
    · obtain ⟨pre, suf, hxs, hs, hp⟩ := ih hm
      exact ⟨v :: pre, suf, by simp [hxs], .next he hs, hp⟩

theorem path_nodup {p : Parent} {v r : Nat} {xs : List Nat}
    (h : RootPath p v r xs) : xs.Nodup := by
  induction h with
  | root _ => simp
  | @next v u r xs hp tail ih =>
    apply List.nodup_cons.mpr
    refine ⟨?_, ih⟩
    intro hm
    obtain ⟨pre, suf, he, _, hs⟩ := path_suffix tail hm
    have hEq := (path_unique (.next hp tail) hs).2
    have hlen := congrArg List.length hEq
    have hlen' := congrArg List.length he
    simp at hlen hlen'
    omega

theorem segment_append_path {p : Parent} {v i r : Nat} {pre suf : List Nat}
    (hs : Segment p v i pre) (ht : RootPath p i r suf) :
    RootPath p v r (pre ++ suf) := by
  induction hs with
  | stop _ => exact ht
  | next h _ ih => exact .next h (ih ht)

/-- Every path has a canonical block: its largest label.  Its prefix up to
    that label is contained in the block, and the suffix still has that max. -/
theorem path_block_decomposition {p : Parent} {v r : Nat} {xs : List Nat}
    (h : RootPath p v r xs) :
    ∃ pre suf, xs = pre ++ suf ∧ Segment p v (labelMax xs) pre ∧
      RootPath p (labelMax xs) r suf ∧ labelMax suf = labelMax xs ∧
      labelMax pre ≤ labelMax xs := by
  have hm := labelMax_mem (show xs ≠ [] from fun he => by
    have hv := path_head_mem h
    simp [he] at hv)
  obtain ⟨pre, suf, he, hs, ht⟩ := path_suffix h hm
  have hmax := labelMax_append pre suf
  have he' : labelMax xs = max (labelMax pre) (labelMax suf) := by rw [he, hmax]
  have hle : labelMax xs ≤ labelMax suf := le_labelMax_of_mem (path_head_mem ht)
  exact ⟨pre, suf, he, hs, ht, by omega, by omega⟩

/-- Every internal block edge preserves the largest label. -/
theorem internal_edge_same_block {p : Parent} {v u r : Nat} {xs : List Nat}
    (_hp : p v = some u) (_ht : RootPath p u r xs)
    (hv : v ≠ labelMax (v :: xs)) : labelMax (v :: xs) = labelMax xs := by
  simp [labelMax] at hv ⊢
  omega

/-- A block maximum's outgoing edge must go to a strictly smaller block;
    equality would force that maximum to occur twice in its root path. -/
theorem block_root_edge_strict {p : Parent} {v u r : Nat} {xs : List Nat}
    (hp : p v = some u) (ht : RootPath p u r xs)
    (hv : v = labelMax (v :: xs)) : labelMax xs < v := by
  have hn := (List.nodup_cons.mp (path_nodup (.next hp ht))).1
  have hne : xs ≠ [] := by intro he; have hm := path_head_mem ht; simp [he] at hm
  have hm := labelMax_mem hne
  have hle : labelMax xs ≤ v := by simp [labelMax] at hv; omega
  by_cases h : labelMax xs < v
  · exact h
  · have he : labelMax xs = v := by omega
    exact False.elim (hn (he ▸ hm))

/-- A bounded directed segment into a max-labelled suffix puts every
    vertex of that segment in the same max block. -/
theorem segment_common_block {p : Parent} {v i r : Nat} {pre suf : List Nat}
    (hs : Segment p v i pre) (ht : RootPath p i r suf)
    (hpre : labelMax pre ≤ i) (hsuf : labelMax suf = i) :
    ∀ x ∈ pre, ∃ ys, RootPath p x r ys ∧ labelMax ys = i := by
  induction hs with
  | stop _ => simp
  | @next v u i pre hp htail ih =>
    intro x hx
    have hb : labelMax pre ≤ i := by simp [labelMax] at hpre; omega
    rw [List.mem_cons] at hx
    rcases hx with he | hm
    · subst x
      refine ⟨(v :: pre) ++ suf, segment_append_path (.next hp htail) ht, ?_⟩
      rw [labelMax_append, hsuf]
      omega
    · exact ih ht hb hsuf x hm

/-- All block-labelled vertices can be joined to their assigned maximum by
    same-block segments.  These are the rooted internal block trees. -/
theorem path_to_own_max_block {p : Parent} {v r : Nat} {xs : List Nat}
    (h : RootPath p v r xs) :
    ∃ pre suf, Segment p v (labelMax xs) pre ∧
      RootPath p (labelMax xs) r suf ∧ labelMax suf = labelMax xs ∧
      (∀ x ∈ pre, ∃ ys, RootPath p x r ys ∧ labelMax ys = labelMax xs) := by
  obtain ⟨pre, suf, _, hs, ht, hsuf, hpre⟩ := path_block_decomposition h
  exact ⟨pre, suf, hs, ht, hsuf, segment_common_block hs ht hpre hsuf⟩

/-- Converse gluing: if each vertex has a bounded segment to its assigned
    max, and maxima are roots or point strictly down in block order, then
    every vertex has a finite root path with exactly that assigned max. -/
theorem glue_blocks (p : Parent) (b : Nat → Nat) (n : Nat)
    (_hb : ∀ v ≤ n, b v ≤ n)
    (hseg : ∀ v ≤ n, ∃ pre, Segment p v (b v) pre ∧ labelMax pre ≤ b v)
    (hattach : ∀ v ≤ n, p (b v) = none ∨
      ∃ u ≤ n, p (b v) = some u ∧ b u < b v) :
    ∀ v ≤ n, ∃ r xs, RootPath p v r xs ∧ labelMax xs = b v := by
  have aux : ∀ i, ∀ v ≤ n, b v = i → ∃ r xs, RootPath p v r xs ∧ labelMax xs = i := by
    intro i
    induction i using Nat.strongRecOn with
    | ind i ih =>
      intro v hv hvi
      obtain ⟨pre, hs, hpre⟩ := hseg v hv
      rcases hattach v hv with hn | ⟨u, hu, hp, hlt⟩
      · refine ⟨b v, pre ++ [b v], segment_append_path hs (.root hn), ?_⟩
        rw [labelMax_append]
        simp [labelMax]
        omega
      · obtain ⟨r, xs, ht, hmax⟩ := ih (b u) (by omega) u hu rfl
        refine ⟨r, pre ++ (b v :: xs), segment_append_path hs (.next hp ht), ?_⟩
        rw [labelMax_append]
        simp [labelMax, hmax]
        omega
  exact fun v hv => aux (b v) v hv rfl

/-- Connectivity to a designated vertex in the induced low-label
    undirected graph. Edges may be traversed with or against orientation. -/
inductive LowConnected (p : Parent) (r : Nat) : Nat → Prop where
  | root : LowConnected p r r
  | down {u v : Nat} (hc : LowConnected p r u) (hv : v ≤ r)
      (he : p v = some u) : LowConnected p r v
  | up {u v : Nat} (hc : LowConnected p r u) (hv : v ≤ r)
      (he : p u = some v) : LowConnected p r v

theorem low_connected_path {p : Parent} {r v : Nat}
    (hr : p r = none) (hc : LowConnected p r v) :
    ∃ xs, RootPath p v r xs ∧ labelMax xs ≤ r := by
  induction hc with
  | root => exact ⟨[r], .root hr, by simp [labelMax]⟩
  | @down u v hc hv he ih =>
    obtain ⟨xs, ht, hm⟩ := ih
    exact ⟨v :: xs, .next he ht, by simp [labelMax, Nat.max_le, hv, hm]⟩
  | @up u v hc hv he ih =>
    obtain ⟨xs, ht, hm⟩ := ih
    cases ht with
    | root hn => simp [hn] at he
    | next he' ht' =>
      have heq := Option.some.inj (he.symm.trans he')
      subst heq
      exact ⟨_, ht', by simp [labelMax] at hm; omega⟩

theorem path_low_connected {p : Parent} {r v : Nat} {xs : List Nat}
    (hp : RootPath p v r xs) (hm : labelMax xs ≤ r) : LowConnected p r v := by
  induction hp with
  | root _ => exact .root
  | next he ht ih =>
    have hb : _ := labelMax_le_iff.mp hm
    apply LowConnected.down (ih (by simp [labelMax] at hm; omega))
    · exact hb _ (by simp)
    · exact he

/-- The actual low-label component of a root is exactly its max-label
    block, with no restriction on the number of vertices or roots. -/
theorem root_core_iff_block {p : Parent} {r v : Nat} (hr : p r = none) :
    LowConnected p r v ↔ ∃ xs, RootPath p v r xs ∧ labelMax xs = r := by
  constructor
  · intro hc
    obtain ⟨xs, hp, hm⟩ := low_connected_path hr hc
    have hle := le_labelMax_of_mem (path_root_mem hp)
    exact ⟨xs, hp, by omega⟩
  · rintro ⟨xs, hp, hm⟩
    exact path_low_connected hp (Nat.le_of_eq hm)

/-- A root-label block cannot belong to another actual root.  This makes
    the mixed-colour threshold/core identification literal. -/
theorem block_of_actual_root {p : Parent} {r v s : Nat} {xs : List Nat}
    (hr : p r = none) (hp : RootPath p v s xs) (hm : labelMax xs = r) :
    s = r ∧ LowConnected p r v := by
  have hne : xs ≠ [] := by intro he; have hv := path_head_mem hp; simp [he] at hv
  have hmem : r ∈ xs := hm ▸ labelMax_mem hne
  obtain ⟨_, suf, _, _, hs⟩ := path_suffix hp hmem
  have he := (path_unique hs (.root hr)).1
  subst s
  exact ⟨rfl, path_low_connected hp (Nat.le_of_eq hm)⟩


/-- The actual core is characterized by its internal rooted paths and the
    exact exclusion of incoming edges whose tails have low enough labels. -/
theorem exact_core_boundary {p : Parent} {r : Nat} (hr : p r = none)
    (C : Nat → Prop) :
    (∀ v, C v ↔ LowConnected p r v) ↔
    (C r ∧ (∀ v, C v → v ≤ r) ∧
      (∀ v, C v → ∃ xs, RootPath p v r xs ∧ ∀ x ∈ xs, C x) ∧
      (∀ v u, v ≤ r → p v = some u → C u → C v)) := by
  constructor
  · intro he
    refine ⟨(he r).mpr .root, ?_, ?_, ?_⟩
    · intro v hv
      obtain ⟨xs, hp, hm⟩ := low_connected_path hr ((he v).mp hv)
      exact Nat.le_trans (le_labelMax_of_mem (path_head_mem hp)) hm
    · intro v hv
      obtain ⟨xs, hp, hm⟩ := low_connected_path hr ((he v).mp hv)
      refine ⟨xs, hp, ?_⟩
      intro x hx
      obtain ⟨pre, suf, hxs, _, ht⟩ := path_suffix hp hx
      rw [hxs, labelMax_append] at hm
      exact (he x).mpr (path_low_connected ht (by omega))
    · intro v u hv hp hu
      exact (he v).mpr (.down ((he u).mp hu) hv hp)
  · rintro ⟨hc, hlabels, hpaths, hin⟩ v
    constructor
    · intro hv
      obtain ⟨xs, hp, hx⟩ := hpaths v hv
      exact path_low_connected hp (labelMax_le_iff.mpr (fun x hx' => hlabels x (hx x hx')))
    · intro hv
      induction hv with
      | root => exact hc
      | @down u v hu hv he ih => exact hin v u hv he ih
      | @up u v hu hv he ih =>
        obtain ⟨xs, hp, hx⟩ := hpaths u ih
        cases hp with
        | root hn => simp [hn] at he
        | next he' ht =>
          have heq := Option.some.inj (he.symm.trans he')
          subst heq
          exact hx _ (List.mem_cons_of_mem _ (path_head_mem ht))

/-- A nontrivial low core is equivalent to an eligible adjacent child,
    the precise event used by the binary inclusion-exclusion algorithm. -/
theorem core_nontrivial_iff_child {p : Parent} {r : Nat} (hr : p r = none) :
    (∃ v, v ≠ r ∧ LowConnected p r v) ↔ ∃ u, u < r ∧ p u = some r := by
  constructor
  · rintro ⟨v, hv, hc⟩
    have help : ∀ {v}, LowConnected p r v → v = r ∨ ∃ u, u < r ∧ p u = some r := by
      intro v hp
      induction hp with
      | root => exact Or.inl rfl
      | @down u v hu hv he ih =>
        rcases ih with h | h
        · subst u
          have hne : v ≠ r := by intro h; subst v; simp [hr] at he
          exact Or.inr ⟨v, by omega, he⟩
        · exact Or.inr h
      | @up u v hu hv he ih =>
        rcases ih with h | h
        · subst u; simp [hr] at he
        · exact Or.inr h
    rcases help hc with he | he
    · exact False.elim (hv he)
    · exact he
  · rintro ⟨u, hu, he⟩
    exact ⟨u, by omega, .down .root (Nat.le_of_lt hu) he⟩

/-- One-sided product error, used to compare falling-factorial core-set
    counts with their independent powers. Each pair is (factor, offset). -/
def upperProduct : List (Nat × Nat) → Nat
  | [] => 1
  | (x, _) :: xs => x * upperProduct xs

def lowerProduct : List (Nat × Nat) → Nat
  | [] => 1
  | (x, d) :: xs => (x - d) * lowerProduct xs

def omissionSum : List (Nat × Nat) → Nat
  | [] => 0
  | (x, _) :: xs => upperProduct xs + x * omissionSum xs

theorem lowerProduct_le_upper (xs : List (Nat × Nat)) :
    lowerProduct xs ≤ upperProduct xs := by
  induction xs with
  | nil => simp [lowerProduct, upperProduct]
  | cons z xs ih =>
    rcases z with ⟨x,d⟩
    exact Nat.mul_le_mul (Nat.sub_le _ _) ih

theorem product_loss_bound (xs : List (Nat × Nat)) (D : Nat)
    (hD : ∀ z ∈ xs, z.2 ≤ D) :
    upperProduct xs ≤ lowerProduct xs + D * omissionSum xs := by
  induction xs with
  | nil => simp [upperProduct, lowerProduct, omissionSum]
  | cons z xs ih =>
    rcases z with ⟨x,d⟩
    have hd : d ≤ D := hD (x,d) (by simp)
    have ht := ih (fun z hz => hD z (List.mem_cons_of_mem _ hz))
    simp only [upperProduct, lowerProduct, omissionSum]
    have hsplit : x ≤ (x - d) + D := by omega
    calc
      x * upperProduct xs ≤ ((x - d) + D) * upperProduct xs :=
        Nat.mul_le_mul_right _ hsplit
      _ = (x - d) * upperProduct xs + D * upperProduct xs := by
        rw [Nat.add_mul]
      _ ≤ (x - d) * (lowerProduct xs + D * omissionSum xs) + D * upperProduct xs :=
        Nat.add_le_add_right (Nat.mul_le_mul_left _ ht) _
      _ = (x - d) * lowerProduct xs + ((x - d) * (D * omissionSum xs) + D * upperProduct xs) := by
        rw [Nat.mul_add, Nat.add_assoc]
      _ ≤ (x - d) * lowerProduct xs + (x * (D * omissionSum xs) + D * upperProduct xs) :=
        Nat.add_le_add_left (Nat.add_le_add_right (Nat.mul_le_mul_right _ (Nat.sub_le x d)) _) _
      _ = (x - d) * lowerProduct xs + D * (upperProduct xs + x * omissionSum xs) := by
        rw [Nat.mul_add, Nat.mul_left_comm x D, Nat.add_comm (D * (x * omissionSum xs))]

#print axioms exact_core_boundary
#print axioms core_nontrivial_iff_child
#print axioms lowerProduct_le_upper
#print axioms product_loss_bound

#print axioms labelMax_le_iff
#print axioms path_unique
#print axioms path_suffix
#print axioms path_nodup
#print axioms path_block_decomposition
#print axioms internal_edge_same_block
#print axioms block_root_edge_strict
#print axioms segment_common_block
#print axioms path_to_own_max_block
#print axioms glue_blocks
#print axioms root_core_iff_block
#print axioms block_of_actual_root

end MarkedForest29
