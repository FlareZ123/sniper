import Std

namespace MatroidPivot57

variable {V : Type}
abbrev Rel (V : Type) := V → V → Prop

def Diag (R : Rel V) : Prop := ∀ x, R x x

def Matching (R : Rel V) (f : V → V) : Prop :=
  Function.Injective f ∧ Function.Surjective f ∧ ∀ x, R x (f x)

def SymMatching (A B : Rel V) (f : V → V) : Prop :=
  Matching B f ∧ ∀ x, A (f x) x

def UniqueSym (A B : Rel V) : Prop :=
  ∀ x y z, B x y → A y x → B x z → A z x → y = z

/-- The diagonal incidence of a pair of mutually exchangeable bases is
    retained at the pivot, and the rank-two support rules govern other cells.
    These conditions include no assumption of representability. -/
structure Pivot (R R' : Rel V) (i : V) : Prop where
  diag : R' i i
  row : ∀ y, y ≠ i → (R' i y ↔ R i y)
  col : ∀ x, x ≠ i → (R' x i ↔ R x i)
  unchanged : ∀ x y, x ≠ i → y ≠ i → ¬ R x i → (R' x y ↔ R x y)
  xorRule : ∀ x y, x ≠ i → y ≠ i → R x i →
    ((R x y ∧ ¬ R i y) ∨ (¬ R x y ∧ R i y)) → R' x y

/-- A nonempty walk from x to z with exactly the listed intermediate vertices. -/
def WalkTo (R : Rel V) (x : V) : List V → V → Prop
  | [], z => R x z
  | y :: ys, z => R x y ∧ WalkTo R y ys z

def Cycle (R : Rel V) (x : V) (xs : List V) : Prop :=
  xs ≠ [] ∧ (x :: xs).Nodup ∧ WalkTo R x xs x

def MatchedRel (R : Rel V) (f : V → V) : Rel V := fun x y => R x (f y)

/-- Good means that some genuine support perfect matching admits a simple
    even directed cycle. In a tight atom this is equivalent to binary splitting. -/
def Good (R : Rel V) : Prop :=
  ∃ f : V → V, Matching R f ∧ ∃ x xs, Cycle (MatchedRel R f) x xs ∧ (xs.length+1)%2=0

def NoTwo (R : Rel V) : Prop := ∀ x y, x ≠ y → R x y → R y x → False

theorem id_matching {R : Rel V} (hd : Diag R) : Matching R id :=
  ⟨fun _ _ h => h, fun x => ⟨x,rfl⟩, hd⟩

theorem good_id_even {R : Rel V} (hd : Diag R) {x : V} {xs : List V}
    (hc : Cycle R x xs) (he : (xs.length+1)%2=0) : Good R :=
  ⟨id,id_matching hd,x,xs,hc,he⟩

theorem good_matched_two {R : Rel V} {f : V → V} (hm : Matching R f)
    {x y : V} (hne : x ≠ y) (hxy : R x (f y)) (hyx : R y (f x)) : Good R := by
  refine ⟨f,hm,x,[y],?_,by simp⟩
  simp [Cycle,WalkTo,MatchedRel,hne,hxy,hyx]

theorem bad_no_two {R : Rel V} (hd : Diag R) (hb : ¬ Good R) : NoTwo R := by
  intro x y hne hxy hyx
  exact hb (good_matched_two (id_matching hd) hne hxy hyx)

theorem pivot_preserves_diag_of_bad {R R' : Rel V} {i : V}
    (p : Pivot R R' i) (hd : Diag R) (hb : ¬ Good R) : Diag R' := by
  intro x
  by_cases hx : x=i
  · subst x; exact p.diag
  · by_cases hxi : R x i
    · have hix : ¬ R i x := fun h => bad_no_two hd hb x i hx hxi h
      exact p.xorRule x x hx hx hxi (Or.inl ⟨hd x,hix⟩)
    · exact (p.unchanged x x hx hx hxi).2 (hd x)

/-- If an old diagonal support edge is lost, both reciprocal support edges
    involving the pivot must have existed and survive at the new state. -/
theorem lost_diag_reciprocal {R R' : Rel V} {i q : V}
    (p : Pivot R R' i) (hd : Diag R) (hlost : ¬ R' q q) :
    q ≠ i ∧ R' q i ∧ R' i q := by
  classical
  have hqi : q ≠ i := fun h => hlost (h.symm ▸ p.diag)
  have h1 : R q i := by
    apply Classical.byContradiction
    intro hn
    exact hlost ((p.unchanged q q hqi hqi hn).2 (hd q))
  have h2 : R i q := by
    apply Classical.byContradiction
    intro hn
    exact hlost (p.xorRule q q hqi hqi h1 (Or.inl ⟨hd q,hn⟩))
  exact ⟨hqi,(p.col q hqi).2 h1,(p.row q hqi).2 h2⟩

/-- Central new stability lemma. If A is bad before a symmetric pivot and B'
    is bad after it, and the new symmetric partners are unique, then the old
    matching remains valid on BOTH sides. The putative lost diagonals would
    create a two-cycle relative to the new symmetric perfect matching of B'. -/
theorem stable_matching {A B A' B' : Rel V} {i : V} {f : V → V}
    (pA : Pivot A A' i) (pB : Pivot B B' i)
    (dA : Diag A) (dB : Diag B) (badA : ¬ Good A) (badB' : ¬ Good B')
    (hm : SymMatching A' B' f) (hu : UniqueSym A' B') :
    Diag A' ∧ Diag B' ∧ ∀ x, f x = x := by
  classical
  have dA' := pivot_preserves_diag_of_bad pA dA badA
  have fixed : ∀ q, B' q q → f q = q := by
    intro q hq
    exact hu q (f q) q (hm.1.2.2 q) (hm.2 q) hq (dA' q)
  have fi : f i = i := fixed i pB.diag
  have dB' : Diag B' := by
    intro q
    apply Classical.byContradiction
    intro hq
    have hqrec := lost_diag_reciprocal pB dB hq
    have hfqne : f q ≠ q := by
      intro he
      have h := hm.1.2.2 q
      rw [he] at h
      exact hq h
    have hk : ¬ B' (f q) (f q) := by
      intro hk'
      have hfix := fixed (f q) hk'
      exact hfqne (hm.1.1 hfix)
    have hkrec := lost_diag_reciprocal pB dB hk
    have hcross : B' q (f i) := fi.symm ▸ hqrec.2.1
    exact badB' (good_matched_two hm.1 hqrec.1 hcross hkrec.2.2)
  exact ⟨dA',dB',fun x => fixed x (dB' x)⟩

/-- Both incident edges of a two-cycle persist in the old labeling. -/
theorem two_cycle_persists {R R' : Rel V} {i j : V}
    (p : Pivot R R' i) (hne : j ≠ i) (hij : R i j) (hji : R j i) :
    R' i j ∧ R' j i := ⟨(p.row j hne).2 hij,(p.col j hne).2 hji⟩

/-- Exactly the elementary triangle obstruction for a bad-side indicator. -/
theorem triangle_no_alternation (a b c : Bool)
    (hab : a ≠ b) (hbc : b ≠ c) (hca : c ≠ a) : False := by
  cases a <;> cases b <;> cases c <;> simp_all

-- The directed cycle-shortening proof follows. The walk representation is
-- literal: an edge at every consecutive pair, no repeated cycle vertices.
def lastV (x : V) : List V → V
  | [] => x
  | y :: ys => lastV y ys

def NoEarlyReturn (R : Rel V) (i : V) (x : V) : List V → Prop
  | [] => True
  | y :: ys => ¬ R x i ∧ NoEarlyReturn R i y ys

theorem walk_extend {R : Rel V} {x y z : V} {pre : List V}
    (h : WalkTo R x pre y) (hyz : R y z) : WalkTo R x (pre ++ [y]) z := by
  induction pre generalizing x with
  | nil => exact ⟨h,hyz⟩
  | cons u us ih => exact ⟨h.1,ih h.2⟩

theorem replace_end {R : Rel V} {x old new : V} {xs : List V}
    (h : WalkTo R x xs old) (hn : R (lastV x xs) new) : WalkTo R x xs new := by
  induction xs generalizing x with
  | nil => exact hn
  | cons u us ih => exact ⟨h.1,ih h.2 hn⟩

theorem no_early_return_of_min {R : Rel V} {i cur : V} {pre rest : List V}
    (hn : (i :: (pre ++ cur :: rest)).Nodup)
    (hp : WalkTo R i pre cur) (hr : WalkTo R cur rest i)
    (hm : ∀ ys, Cycle R i ys → (pre ++ cur :: rest).length ≤ ys.length) :
    NoEarlyReturn R i cur rest := by
  induction rest generalizing pre cur with
  | nil => trivial
  | cons next tail ih =>
    change ¬ R cur i ∧ NoEarlyReturn R i next tail
    constructor
    · intro hc
      have hs : (i :: (pre ++ [cur])).Sublist (i :: (pre ++ cur :: next :: tail)) := by
        simpa [List.append_assoc] using (List.sublist_append_left (i :: (pre ++ [cur])) (next :: tail))
      have hn' := hs.nodup hn
      have hcy : Cycle R i (pre ++ [cur]) := by
        refine ⟨by simp,hn',walk_extend hp hc⟩
      have hh := hm _ hcy
      simp at hh
    · apply ih (pre := pre ++ [cur]) (cur := next)
      · simpa [List.append_assoc] using hn
      · exact walk_extend hp hr.1
      · exact hr.2
      · intro ys hy
        simpa [List.append_assoc] using hm ys hy

/-- A local pivot shortcuts a cycle under the two absence conditions. -/
theorem shorten_walk {R R' : Rel V} {i first cur : V} {rest : List V}
    (p : Pivot R R' i) (hfirst : first ≠ i) (hif : R i first)
    (hne : ∀ v ∈ cur :: rest, v ≠ i)
    (hw : WalkTo R cur rest i) (he : NoEarlyReturn R i cur rest)
    (hshort : ¬ R (lastV cur rest) first) : WalkTo R' cur rest first := by
  induction rest generalizing cur with
  | nil =>
    exact p.xorRule cur first (hne cur (by simp)) hfirst hw (Or.inr ⟨hshort,hif⟩)
  | cons next tail ih =>
    change R' cur next ∧ WalkTo R' next tail first
    constructor
    · exact (p.unchanged cur next (hne cur (by simp)) (hne next (by simp)) he.1).2 hw.1
    · exact ih (fun v hv => hne v (by simp [hv])) hw.2 he.2 hshort

theorem tail_cycle_of_shortcut {R : Rel V} {i j : V} {xs : List V}
    (hc : Cycle R i (j :: xs)) (hx : xs ≠ []) (hs : R (lastV j xs) j) :
    Cycle R j xs := ⟨hx,(List.nodup_cons.mp hc.2.1).2,replace_end hc.2.2.2 hs⟩

theorem pivot_shortens_cycle {R R' : Rel V} {i j : V} {xs : List V}
    (p : Pivot R R' i) (hc : Cycle R i (j :: xs)) (hx : xs ≠ [])
    (hm : ∀ ys, Cycle R i ys → (j :: xs).length ≤ ys.length)
    (hshort : ¬ R (lastV j xs) j) : Cycle R' j xs := by
  have hnd := List.nodup_cons.mp hc.2.1
  have hne : ∀ v ∈ j :: xs, v ≠ i := fun v hv heq => hnd.1 (heq ▸ hv)
  have he : NoEarlyReturn R i j xs := by
    apply no_early_return_of_min (pre := [])
    · exact hc.2.1
    · exact hc.2.2.1
    · exact hc.2.2.2
    · exact hm
  exact ⟨hx,hnd.2,shorten_walk p (hne j (by simp)) hc.2.2.1 hne hc.2.2.2 he hshort⟩

/-- Elementary minimum principle, no finite search or trusted tactic oracle. -/
theorem exists_min_nat (P : Nat → Prop) (h : ∃ n, P n) :
    ∃ n, P n ∧ ∀ m, P m → n ≤ m := by
  classical
  obtain ⟨n,hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hmin : ∀ m, P m → n ≤ m
    · exact ⟨n,hn,hmin⟩
    · have hsmall : ∃ m, P m ∧ m<n := by
        apply Classical.byContradiction
        intro hn'
        apply hmin
        intro m hm
        by_cases hlt : m<n
        · exact False.elim (hn' ⟨m,hm,hlt⟩)
        · omega
      obtain ⟨m,hm,hmn⟩ := hsmall
      exact ih m hmn hm

theorem shortest_cycle_through {R : Rel V} {i : V}
    (h : ∃ xs, Cycle R i xs) : ∃ xs, Cycle R i xs ∧
      ∀ ys, Cycle R i ys → xs.length ≤ ys.length := by
  obtain ⟨xs,hx⟩ := h
  let P := fun n => ∃ zs, Cycle R i zs ∧ zs.length = n
  obtain ⟨n,⟨ys,hy,hlen⟩,hm⟩ := exists_min_nat P ⟨xs.length,xs,hx,rfl⟩
  refine ⟨ys,hy,?_⟩
  intro zs hz
  rw [hlen]
  exact hm zs.length ⟨zs,hz,rfl⟩

/-- Independent reconstruction of the Critic's bad-side repair lemma. -/
theorem bad_pivot_repairs {R R' : Rel V} {i : V}
    (p : Pivot R R' i) (hd : Diag R) (hb : ¬ Good R)
    (hcycle : ∃ xs, Cycle R i xs) : Good R' := by
  obtain ⟨tail,hcy,hmin⟩ := shortest_cycle_through hcycle
  cases tail with
  | nil => exact False.elim (hcy.1 rfl)
  | cons j xs =>
    have hodd : ¬ ((j :: xs).length+1)%2=0 := fun h => hb (good_id_even hd hcy h)
    have hx : xs ≠ [] := by
      intro h; subst xs; exact hodd (by simp)
    have he : (xs.length+1)%2=0 := by simp at hodd; omega
    have hshort : ¬ R (lastV j xs) j := fun h => hb (good_id_even hd (tail_cycle_of_shortcut hcy hx h) he)
    have hc' := pivot_shortens_cycle p hcy hx hmin hshort
    exact good_id_even (pivot_preserves_diag_of_bad p hd hb) hc' he

/-- A shortest cycle across all states is shortened, regardless of its parity. -/
theorem global_min_cycle_shortens {R R' : Rel V} {i j : V} {xs : List V}
    (p : Pivot R R' i) (hc : Cycle R i (j :: xs)) (hx : xs ≠ [])
    (hm : ∀ y ys, Cycle R y ys → (j :: xs).length ≤ ys.length) :
    Cycle R' j xs := by
  have hs : ¬ R (lastV j xs) j := by
    intro hh
    have h := hm j xs (tail_cycle_of_shortcut hc hx hh)
    simp at h
    omega
  exact pivot_shortens_cycle p hc hx (hm i) hs

/-- A fully abstract, stable-pivot family with no two-cycles and at least one
    nontrivial directed cycle cannot exist. The minimum is over all states. -/
theorem no_stable_pivot_obstruction {State : Type} (R : State → Rel V)
    (hno : ∀ s, NoTwo (R s))
    (hp : ∀ s i, ∃ t, Pivot (R s) (R t) i)
    (hex : ∃ s i xs, Cycle (R s) i xs) : False := by
  obtain ⟨s0,i0,xs0,h0⟩ := hex
  let P := fun n => ∃ s i xs, Cycle (R s) i xs ∧ xs.length=n
  obtain ⟨n,⟨s,i,tail,hc,hlen⟩,hmin⟩ := exists_min_nat P ⟨xs0.length,s0,i0,xs0,h0,rfl⟩
  cases tail with
  | nil => exact hc.1 rfl
  | cons j xs =>
    have hx : xs ≠ [] := by
      intro h; subst xs
      have hne : i ≠ j := by
        intro he; exact (List.nodup_cons.mp hc.2.1).1 (by simp [he])
      exact hno s i j hne hc.2.2.1 hc.2.2.2
    obtain ⟨t,p⟩ := hp s i
    have hm : ∀ y ys, Cycle (R s) y ys → (j :: xs).length ≤ ys.length := by
      intro y ys hy
      rw [hlen]
      exact hmin ys.length ⟨s,y,ys,hy,rfl⟩
    have hc' := global_min_cycle_shortens p hc hx hm
    have hn := hmin xs.length ⟨t,j,xs,hc',rfl⟩
    simp at hlen
    omega

/-- A labeled frame records the two complementary-basis support relations.
    Raw pivot frames need not a priori preserve the common diagonal. -/
structure Frame (V : Type) where
  A : Rel V
  B : Rel V

def StableFrame (P : Frame V → Prop) :=
  {s : Frame V // P s ∧ Diag s.A ∧ Diag s.B}

/-- The matching-stability argument makes the realized, diagonally labeled
    frames closed under every pivot. Both orientations of the symmetric
    matching interface are supplied by symmetric basis exchange and uniqueness. -/
theorem stable_step (P : Frame V → Prop)
    (hnogood : ∀ s, P s → ¬ (Good s.A ∧ Good s.B))
    (hmatch : ∀ s, P s → (∃ f, SymMatching s.A s.B f) ∧ (∃ f, SymMatching s.B s.A f))
    (huniq : ∀ s, P s → UniqueSym s.A s.B ∧ UniqueSym s.B s.A)
    (hcy : ∀ s : StableFrame P, ∀ i, (∃ xs, Cycle s.val.A i xs) ∧ (∃ xs, Cycle s.val.B i xs))
    (hpiv : ∀ s : StableFrame P, ∀ i, ∃ t, P t ∧ Pivot s.val.A t.A i ∧ Pivot s.val.B t.B i)
    (s : StableFrame P) (i : V) : ∃ t : StableFrame P,
      Pivot s.val.A t.val.A i ∧ Pivot s.val.B t.val.B i := by
  obtain ⟨t,ht,pA,pB⟩ := hpiv s i
  have dA := s.property.2.1
  have dB := s.property.2.2
  by_cases ha : Good s.val.A
  · have hb : ¬ Good s.val.B := fun h => hnogood s.val s.property.1 ⟨ha,h⟩
    have hb' := bad_pivot_repairs pB dB hb (hcy s i).2
    have ha' : ¬ Good t.A := fun h => hnogood t ht ⟨h,hb'⟩
    obtain ⟨f,hf⟩ := (hmatch t ht).2
    have hs := stable_matching pB pA dB dA hb ha' hf (huniq t ht).2
    exact ⟨⟨t,ht,hs.2.1,hs.1⟩,pA,pB⟩
  · have ha' := bad_pivot_repairs pA dA ha (hcy s i).1
    have hb' : ¬ Good t.B := fun h => hnogood t ht ⟨ha',h⟩
    obtain ⟨f,hf⟩ := (hmatch t ht).1
    have hs := stable_matching pA pB dA dB ha hb' hf (huniq t ht).1
    exact ⟨⟨t,ht,hs.1,hs.2.1⟩,pA,pB⟩

/-- The full abstract contradiction: no good pair, unique symmetric partners,
    actual perfect symmetric matchings, pivot rank-two rules and a cycle through
    each label are inconsistent. No claim that all matroid ranks are modeled
    here is made: the manuscript proves the matroid-to-interface bridge. -/
theorem no_matched_pivot_obstruction (P : Frame V → Prop)
    (hnogood : ∀ s, P s → ¬ (Good s.A ∧ Good s.B))
    (hmatch : ∀ s, P s → (∃ f, SymMatching s.A s.B f) ∧ (∃ f, SymMatching s.B s.A f))
    (huniq : ∀ s, P s → UniqueSym s.A s.B ∧ UniqueSym s.B s.A)
    (hcy : ∀ s : StableFrame P, ∀ i, (∃ xs, Cycle s.val.A i xs) ∧ (∃ xs, Cycle s.val.B i xs))
    (hpiv : ∀ s : StableFrame P, ∀ i, ∃ t, P t ∧ Pivot s.val.A t.A i ∧ Pivot s.val.B t.B i)
    (s0 : StableFrame P) (i0 : V) : False := by
  have hstep := stable_step P hnogood hmatch huniq hcy hpiv
  have hno : ∀ s : StableFrame P, NoTwo s.val.A := by
    intro s i j hne hij hji
    have ha := good_matched_two (id_matching s.property.2.1) hne hij hji
    have hb : ¬ Good s.val.B := fun h => hnogood s.val s.property.1 ⟨ha,h⟩
    obtain ⟨t,pA,pB⟩ := hstep s i
    have hb' := bad_pivot_repairs pB s.property.2.2 hb (hcy s i).2
    have ht := two_cycle_persists pA (Ne.symm hne) hij hji
    have ha' := good_matched_two (id_matching t.property.2.1) hne ht.1 ht.2
    exact hnogood t.val t.property.1 ⟨ha',hb'⟩
  have hp : ∀ s : StableFrame P, ∀ i, ∃ t : StableFrame P, Pivot s.val.A t.val.A i := by
    intro s i
    obtain ⟨t,hA,_⟩ := hstep s i
    exact ⟨t,hA⟩
  obtain ⟨xs,hxs⟩ := (hcy s0 i0).1
  exact no_stable_pivot_obstruction (fun s : StableFrame P => s.val.A) hno hp ⟨s0,i0,xs,hxs⟩

#print axioms good_matched_two
#print axioms pivot_preserves_diag_of_bad
#print axioms lost_diag_reciprocal
#print axioms stable_matching
#print axioms two_cycle_persists
#print axioms triangle_no_alternation
#print axioms no_early_return_of_min
#print axioms pivot_shortens_cycle
#print axioms shortest_cycle_through
#print axioms bad_pivot_repairs
#print axioms global_min_cycle_shortens
#print axioms no_stable_pivot_obstruction
#print axioms stable_step
#print axioms no_matched_pivot_obstruction

end MatroidPivot57
