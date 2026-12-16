import Std

/-! Independent global-label proof of the quadratic capped-graph cover.
All edges are oriented from their smaller endpoint to their larger endpoint.
No external libraries. -/
namespace GlobalCappedAgent60

structure Block where
  h : Nat
  q : Nat
  deriving DecidableEq, Repr

def Block.lo (b : Block) : Nat := b.q * 2^b.h
def Block.hi (b : Block) : Nat := b.lo + 2^b.h
def Block.has (b : Block) (v : Nat) : Prop := b.lo ≤ v ∧ v < b.hi
instance (b : Block) (v : Nat) : Decidable (b.has v) := by unfold Block.has; infer_instance

def blockAt (v h : Nat) : Block := ⟨h, v / 2^h⟩

theorem block_has (v h : Nat) : (blockAt v h).has v := by
  have p : 0 < 2^h := Nat.pow_pos (by decide)
  have he := Nat.div_add_mod' v (2^h)
  have hm := Nat.mod_lt v p
  unfold Block.has Block.hi Block.lo
  simp [blockAt]
  omega

theorem block_unique {b : Block} {v : Nat} (hv : b.has v) : blockAt v b.h = b := by
  cases b with
  | mk h q =>
    have hp : 0 < 2^h := Nat.pow_pos (by decide)
    have he : v / 2^h = q := (Nat.div_eq_iff hp).2 (by
      unfold Block.has Block.hi Block.lo at hv
      simp at hv
      omega)
    simp [blockAt, he]

structure Cut where
  h : Nat -- height of each child
  q : Nat
  deriving DecidableEq, Repr

def Cut.span (d : Cut) : Block := ⟨d.h+1,d.q⟩
def Cut.left (d : Cut) : Block := ⟨d.h,2*d.q⟩
def Cut.right (d : Cut) : Block := ⟨d.h,2*d.q+1⟩
def cutAt (v h : Nat) : Cut := ⟨h,v / 2^(h+1)⟩

theorem cut_bounds (d : Cut) : d.left.lo = d.span.lo ∧
    d.left.hi = d.right.lo ∧ d.right.hi = d.span.hi := by
  cases d with
  | mk h q =>
    simp [Cut.left,Cut.right,Cut.span,Block.lo,Block.hi,Nat.pow_succ,
      Nat.add_mul,Nat.mul_assoc,Nat.mul_comm 2 q,Nat.mul_comm 2 (2^h)]
    omega

theorem span_cases {d : Cut} {v : Nat} (h : d.span.has v) : d.left.has v ∨ d.right.has v := by
  have hb := cut_bounds d
  unfold Block.has at *
  omega

theorem left_span {d : Cut} {v : Nat} (h : d.left.has v) : d.span.has v := by
  have hb := cut_bounds d
  have hp : 0 < 2^d.h := Nat.pow_pos (by decide)
  have hh : d.right.lo < d.right.hi := by simp [Block.hi,Cut.right,hp]
  unfold Block.has at *
  omega

theorem right_span {d : Cut} {v : Nat} (h : d.right.has v) : d.span.has v := by
  have hb := cut_bounds d
  have hp : 0 < 2^d.h := Nat.pow_pos (by decide)
  have hh : d.left.lo < d.left.hi := by simp [Block.hi,Cut.left,hp]
  unfold Block.has at *
  omega

theorem cut_unique {d : Cut} {v : Nat} (hv : d.span.has v) : cutAt v d.h = d := by
  have he := block_unique hv
  cases d with
  | mk h q =>
    simp [Cut.span,blockAt] at he
    simp [cutAt,he]

theorem cut_at_has (v h : Nat) : (cutAt v h).span.has v := block_has v (h+1)

theorem child_at (v h : Nat) : blockAt v h = (cutAt v h).left ∨ blockAt v h = (cutAt v h).right := by
  rcases span_cases (cut_at_has v h) with hl | hr
  · exact Or.inl (block_unique hl)
  · exact Or.inr (block_unique hr)

theorem nested (v : Nat) {h k : Nat} (hk : h ≤ k) :
    (blockAt v k).lo ≤ (blockAt v h).lo ∧ (blockAt v h).hi ≤ (blockAt v k).hi := by
  induction hk with
  | refl => exact ⟨Nat.le_refl _,Nat.le_refl _⟩
  | @step k hk ih =>
    have hb := cut_bounds (cutAt v k)
    have hp : 0 < 2^k := Nat.pow_pos (by decide)
    have hL : (cutAt v k).left.lo < (cutAt v k).left.hi := by simp [Block.hi,Cut.left,cutAt,hp]
    have hR : (cutAt v k).right.lo < (cutAt v k).right.hi := by simp [Block.hi,Cut.right,cutAt,hp]
    change (blockAt v (k+1)).lo ≤ (blockAt v h).lo ∧ (blockAt v h).hi ≤ (blockAt v (k+1)).hi
    have he : (cutAt v k).span = blockAt v (k+1) := rfl
    rcases child_at v k with hl | hr
    · rw [← hl,he] at hb
      omega
    · rw [← hr,he] at hb
      omega

theorem split_exists (H : Nat) {x y : Nat} (hxy : x < y) (hs : blockAt x H = blockAt y H) :
    ∃ d : Cut, d.h < H ∧ d.left.has x ∧ d.right.has y := by
  induction H with
  | zero => simp [blockAt] at hs; omega
  | succ H ih =>
    by_cases hsame : blockAt x H = blockAt y H
    · obtain ⟨d,hd,hx,hy⟩ := ih hsame
      exact ⟨d,by omega,hx,hy⟩
    · let d := cutAt x H
      have hx : d.span.has x := cut_at_has x H
      have hy : d.span.has y := by
        change (blockAt x (H+1)).has y
        rw [hs]; exact block_has y (H+1)
      have hb := cut_bounds d
      rcases span_cases hx with hxL | hxR <;> rcases span_cases hy with hyL | hyR
      · have h1 := block_unique hxL
        have h2 := block_unique hyL
        exact False.elim (hsame (h1.trans h2.symm))
      · exact ⟨d,by simp [d,cutAt],hxL,hyR⟩
      · unfold Block.has at hxR hyL
        omega
      · have h1 := block_unique hxR
        have h2 := block_unique hyR
        exact False.elim (hsame (h1.trans h2.symm))

theorem root_eq (H : Nat) {v : Nat} (hv : v < 2^H) : blockAt v H = ⟨H,0⟩ := by
  simp [blockAt,Nat.div_eq_of_lt hv]

theorem split_in {b : Block} {x y : Nat} (hx : b.has x) (hy : b.has y) (hxy : x < y) :
    ∃ d : Cut, d.h < b.h ∧ d.left.has x ∧ d.right.has y ∧
      b.lo ≤ d.span.lo ∧ d.span.hi ≤ b.hi := by
  obtain ⟨d,hd,hxL,hyR⟩ := split_exists b.h hxy ((block_unique hx).trans (block_unique hy).symm)
  have hspan := block_unique (left_span hxL)
  have hnest := nested x (show d.h+1 ≤ b.h by omega)
  have htop := block_unique hx
  change (blockAt x (d.h+1)) = d.span at hspan
  rw [hspan,htop] at hnest
  exact ⟨d,hd,hxL,hyR,hnest⟩

-- A finite interval cover, using just the children of endpoint ancestors.
def candidateBlocks (l r h : Nat) : List Block :=
  [(cutAt l h).right,(cutAt r h).left]

def intervalBlocks (H l r : Nat) : List Block :=
  (List.range (H+1)).flatMap fun h => (candidateBlocks l r h).filter
    fun b => decide (l ≤ b.lo ∧ b.hi ≤ r+1)

def pointBlocks (H x : Nat) : List Block := (List.range (H+1)).map (blockAt x)

theorem list_flat_bound {α β : Type} (xs : List α) (f : α → List β) (M : Nat)
    (hf : ∀ x ∈ xs, (f x).length ≤ M) : (xs.flatMap f).length ≤ xs.length * M := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := hf x (by simp)
    have ht := ih (fun y hy => hf y (by simp [hy]))
    simp only [List.flatMap_cons,List.length_append,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

theorem interval_len (H l r : Nat) : (intervalBlocks H l r).length ≤ (H+1)*2 := by
  unfold intervalBlocks
  have h := list_flat_bound (List.range (H+1)) (fun h => (candidateBlocks l r h).filter
    fun b => decide (l ≤ b.lo ∧ b.hi ≤ r+1)) 2 (by
      intro h _
      have z := List.length_filter_le (fun b => decide (l ≤ b.lo ∧ b.hi ≤ r+1)) (candidateBlocks l r h)
      simpa [candidateBlocks] using z)
  simpa using h

theorem point_len (H x : Nat) : (pointBlocks H x).length = H+1 := by simp [pointBlocks]

theorem interval_sound {H l r : Nat} {b : Block} (hb : b ∈ intervalBlocks H l r) :
    l ≤ b.lo ∧ b.hi ≤ r+1 := by
  obtain ⟨h,_,hf⟩ := List.mem_flatMap.mp hb
  exact of_decide_eq_true (List.mem_filter.mp hf).2

theorem point_sound {H x : Nat} {b : Block} (hb : b ∈ pointBlocks H x) : b.has x := by
  obtain ⟨h,_,rfl⟩ := List.mem_map.mp hb
  exact block_has x h

theorem boundary_transition (P : Nat → Prop) [DecidablePred P] (H : Nat)
    (h0 : P 0) (hn : ¬P (H+1)) : ∃ h ≤ H, P h ∧ ¬P (h+1) := by
  induction H with
  | zero => exact ⟨0,by omega,h0,hn⟩
  | succ H ih =>
    by_cases h : P (H+1)
    · exact ⟨H+1,by omega,h,hn⟩
    · obtain ⟨k,hk,hp,hq⟩ := ih h
      exact ⟨k,by omega,hp,hq⟩

theorem interval_complete (H : Nat) {l r x : Nat} (hl : l ≤ x) (hr : x ≤ r) (ht : r+1 ≤ l+2^H) :
    ∃ b, b ∈ intervalBlocks H l r ∧ b ∈ pointBlocks H x := by
  let P := fun h => l ≤ (blockAt x h).lo ∧ (blockAt x h).hi ≤ r+1
  have h0 : P 0 := by simp [P,blockAt,Block.lo,Block.hi]; omega
  have hn : ¬P (H+1) := by
    have hpow : 2^H < 2^(H+1) := Nat.pow_lt_pow_right (by decide) (by omega)
    intro h
    unfold P at h
    have hb : (blockAt x (H+1)).hi = (blockAt x (H+1)).lo + 2^(H+1) := rfl
    omega
  obtain ⟨h,hh,hp,hn⟩ := boundary_transition P H h0 hn
  let d := cutAt x h
  have hx : d.span.has x := cut_at_has x h
  have hnot : ¬(l ≤ d.span.lo ∧ d.span.hi ≤ r+1) := hn
  have hb := cut_bounds d
  have hmem : blockAt x h ∈ candidateBlocks l r h := by
    by_cases hL : d.span.lo < l
    · have he : d.span.has l := by unfold Block.has at *; omega
      have eq := cut_unique he
      change cutAt l h = d at eq
      rcases child_at x h with hleft | hright
      · change blockAt x h = d.left at hleft
        unfold P at hp
        rw [hleft] at hp
        omega
      · change blockAt x h = d.right at hright
        simp [candidateBlocks,hright,eq]
    · have he : d.span.has r := by unfold Block.has at *; omega
      have eq := cut_unique he
      change cutAt r h = d at eq
      rcases child_at x h with hleft | hright
      · change blockAt x h = d.left at hleft
        simp [candidateBlocks,hleft,eq]
      · change blockAt x h = d.right at hright
        unfold P at hp
        rw [hright] at hp
        omega
  refine ⟨blockAt x h,List.mem_flatMap.mpr ⟨h,List.mem_range.mpr (by omega),List.mem_filter.mpr ⟨hmem,decide_eq_true hp⟩⟩,?_⟩
  exact List.mem_map.mpr ⟨h,List.mem_range.mpr (by omega),rfl⟩

-- Exhaustive finite extremum functions; no extra hypotheses on the graph.
def first (P : Nat → Bool) : Nat → Option Nat
  | 0 => none
  | k+1 => match first P k with
    | some t => some t
    | none => if P k then some k else none

def last (P : Nat → Bool) : Nat → Option Nat
  | 0 => none
  | k+1 => if P k then some k else last P k

theorem first_spec (P : Nat → Bool) (N : Nat) :
    match first P N with
    | none => ∀ t < N, P t = false
    | some t => t < N ∧ P t = true ∧ ∀ s < t, P s = false := by
  induction N with
  | zero => simp [first]
  | succ N ih =>
    cases h : first P N with
    | none =>
      rw [h] at ih
      by_cases hp : P N = true
      · simp [first,h,hp]
        exact ih
      · have hp' : P N = false := by cases hq : P N <;> simp_all
        simp [first,h,hp']
        intro t ht
        by_cases he : t = N
        · simpa [he] using hp'
        · exact ih t (by omega)
    | some a =>
      rw [h] at ih
      simp [first,h]
      exact ⟨by omega,ih.2⟩

theorem last_spec (P : Nat → Bool) (N : Nat) :
    match last P N with
    | none => ∀ t < N, P t = false
    | some t => t < N ∧ P t = true ∧ ∀ s, t < s → s < N → P s = false := by
  induction N with
  | zero => simp [last]
  | succ N ih =>
    by_cases hp : P N = true
    · simp [last,hp]
      omega
    · have hp' : P N = false := by cases hq : P N <;> simp_all
      cases h : last P N with
      | none =>
        rw [h] at ih
        simp [last,hp',h]
        intro t ht
        by_cases he : t = N
        · simpa [he] using hp'
        · exact ih t (by omega)
      | some a =>
        rw [h] at ih
        simp [last,hp',h]
        refine ⟨by omega,ih.2.1,?_⟩
        intro s hs ht
        by_cases he : s = N
        · simpa [he] using hp'
        · exact ih.2.2 s hs (by omega)

def inPred (P : Nat → Bool) (a b : Nat) (t : Nat) : Bool :=
  decide (a ≤ t ∧ t < b) && P t

def firstIn (P : Nat → Bool) (N a b : Nat) : Option Nat := first (inPred P a b) N
def lastIn (P : Nat → Bool) (N a b : Nat) : Option Nat := last (inPred P a b) N

def Witness (P : Nat → Bool) (N a b t : Nat) : Prop := t < N ∧ a ≤ t ∧ t < b ∧ P t = true

theorem witness_iff (P : Nat → Bool) (N a b t : Nat) :
    Witness P N a b t ↔ t < N ∧ inPred P a b t = true := by simp [Witness,inPred,and_assoc]

theorem firstIn_spec {P : Nat → Bool} {N a b t : Nat} (h : firstIn P N a b = some t) :
    Witness P N a b t ∧ ∀ s, Witness P N a b s → t ≤ s := by
  have z := first_spec (inPred P a b) N
  unfold firstIn at h
  rw [h] at z
  refine ⟨(witness_iff ..).2 ⟨z.1,z.2.1⟩,?_⟩
  intro s hs
  have hw := (witness_iff ..).1 hs
  by_cases hn : t ≤ s
  · exact hn
  · have hf := z.2.2 s (by omega)
    simp_all

theorem lastIn_spec {P : Nat → Bool} {N a b t : Nat} (h : lastIn P N a b = some t) :
    Witness P N a b t ∧ ∀ s, Witness P N a b s → s ≤ t := by
  have z := last_spec (inPred P a b) N
  unfold lastIn at h
  rw [h] at z
  refine ⟨(witness_iff ..).2 ⟨z.1,z.2.1⟩,?_⟩
  intro s hs
  have hw := (witness_iff ..).1 hs
  by_cases hn : s ≤ t
  · exact hn
  · have hf := z.2.2 s (by omega) hw.1
    simp_all

theorem firstIn_exists {P : Nat → Bool} {N a b t : Nat} (h : Witness P N a b t) :
    ∃ f, firstIn P N a b = some f := by
  cases he : firstIn P N a b with
  | none =>
    have z := first_spec (inPred P a b) N
    unfold firstIn at he
    rw [he] at z
    have hw := (witness_iff ..).1 h
    have hf := z t hw.1
    simp_all
  | some f => exact ⟨f,rfl⟩

theorem lastIn_exists {P : Nat → Bool} {N a b t : Nat} (h : Witness P N a b t) :
    ∃ r, lastIn P N a b = some r := by
  cases he : lastIn P N a b with
  | none =>
    have z := last_spec (inPred P a b) N
    unfold lastIn at he
    rw [he] at z
    have hw := (witness_iff ..).1 h
    have hf := z t hw.1
    simp_all
  | some r => exact ⟨r,rfl⟩

theorem firstIn_eq {P : Nat → Bool} {N a b t : Nat} (h : Witness P N a b t)
    (hm : ∀ s, Witness P N a b s → t ≤ s) : firstIn P N a b = some t := by
  obtain ⟨f,hf⟩ := firstIn_exists h
  have z := firstIn_spec hf
  have h1 := z.2 t h
  have h2 := hm f z.1
  have he : f = t := by omega
  simpa [he] using hf

theorem lastIn_eq {P : Nat → Bool} {N a b t : Nat} (h : Witness P N a b t)
    (hm : ∀ s, Witness P N a b s → s ≤ t) : lastIn P N a b = some t := by
  obtain ⟨f,hf⟩ := lastIn_exists h
  have z := lastIn_spec hf
  have h1 := z.2 t h
  have h2 := hm f z.1
  have he : f = t := by omega
  simpa [he] using hf

abbrev Edge := Nat → Nat → Bool

def Capped (E : Edge) (N : Nat) : Prop :=
  ∀ i r t j, i < r → r < t → t < j → j < N → E i t = true → E r j = true → E i j = true

def F (E : Edge) (N : Nat) (d : Cut) (i : Nat) : Option Nat :=
  firstIn (E i) N d.right.lo d.right.hi

def R (E : Edge) (N : Nat) (d : Cut) (j : Nat) : Option Nat :=
  lastIn (fun t => E t j) N d.left.lo d.left.hi

def ell (E : Edge) (N : Nat) (d : Cut) (i : Nat) : Nat :=
  match lastIn (E i) N (i+1) d.left.hi with
  | none => i
  | some t => t-1

def p (E : Edge) (N : Nat) (d : Cut) (j : Nat) : Nat :=
  match firstIn (fun t => E t j) N d.right.lo j with
  | none => j
  | some t => t+1

theorem ell_spec (E : Edge) (N : Nat) (d : Cut) (i : Nat) (hi : d.left.has i) (hin : i < N) :
    i ≤ ell E N d i ∧ ell E N d i < d.left.hi ∧ ell E N d i < N ∧
    (i < ell E N d i → E i (ell E N d i + 1) = true ∧ ell E N d i+1 < d.left.hi) ∧
    ∀ t, i < t → t < d.left.hi → t < N → E i t = true → t ≤ ell E N d i + 1 := by
  unfold Block.has at hi
  cases he : lastIn (E i) N (i+1) d.left.hi with
  | none =>
    have z := last_spec (inPred (E i) (i+1) d.left.hi) N
    have he' := he
    unfold lastIn at he'
    rw [he'] at z
    simp only [ell,he]
    refine ⟨by omega,by omega,by omega,by omega,?_⟩
    intro t ht htm htn hte
    have zz := z t htn
    have hti : i+1 ≤ t := by omega
    simp [inPred,hti,htm,hte] at zz
  | some t =>
    have z := lastIn_spec he
    unfold Witness at z
    simp only [ell,he]
    refine ⟨by omega,by omega,by omega,?_,?_⟩
    · intro h
      have eq : t-1+1 = t := by omega
      rw [eq]; exact ⟨z.1.2.2.2,z.1.2.2.1⟩
    · intro s hs hsm hsn hse
      have hz := z.2 s ⟨hsn,by omega,hsm,hse⟩
      omega

theorem p_spec (E : Edge) (N : Nat) (d : Cut) (j : Nat) (hj : d.right.has j) (hjn : j < N) :
    d.right.lo ≤ p E N d j ∧ p E N d j ≤ j ∧
    (p E N d j < j → ∃ t, d.right.lo ≤ t ∧ t+1 = p E N d j ∧ E t j = true) ∧
    ∀ t, d.right.lo ≤ t → t < j → E t j = true → p E N d j ≤ t+1 := by
  unfold Block.has at hj
  cases he : firstIn (fun t => E t j) N d.right.lo j with
  | none =>
    have z := first_spec (inPred (fun t => E t j) d.right.lo j) N
    have he' := he
    unfold firstIn at he'
    rw [he'] at z
    simp only [p,he]
    refine ⟨hj.1,Nat.le_refl _,by omega,?_⟩
    intro t ht htj het
    have zz := z t (by omega)
    simp [inPred,ht,htj,het] at zz
  | some t =>
    have z := firstIn_spec he
    unfold Witness at z
    simp only [p,he]
    refine ⟨by omega,by omega,?_,?_⟩
    · intro _
      exact ⟨t,z.1.2.1,rfl,z.1.2.2.2⟩
    · intro s hs hsj hse
      have hz := z.2 s ⟨by omega,hs,hsj,hse⟩
      omega


def next (E : Edge) (N : Nat) (B : Cut) (i : Nat) : Option Nat :=
  firstIn (E i) N B.span.hi N

def prev (E : Edge) (N : Nat) (C : Cut) (j : Nat) : Option Nat :=
  lastIn (fun t => E t j) N 0 C.span.lo

def someHas (o : Option Nat) (b : Block) : Prop :=
  match o with
  | none => False
  | some x => b.has x

instance (o : Option Nat) (b : Block) : Decidable (someHas o b) := by
  cases o <;> unfold someHas <;> infer_instance

theorem someHas_iff {o : Option Nat} {b : Block} :
    someHas o b ↔ ∃ x, o = some x ∧ b.has x := by
  cases o <;> simp [someHas]

inductive Key where
  | fl (d : Cut) (b : Block)
  | fr (d : Cut) (b : Block)
  | res (B C : Cut)
  deriving DecidableEq, Repr

def rowValid (E : Edge) (N i : Nat) : Key → Prop
  | .fl d b => d.left.has i ∧ i ≤ b.lo ∧ b.hi ≤ ell E N d i+1
  | .fr d b => d.left.has i ∧ someHas (F E N d i) b
  | .res B C => B.left.has i ∧ B.span.hi ≤ C.span.lo ∧ someHas (next E N B i) C.left

def colValid (E : Edge) (N j : Nat) : Key → Prop
  | .fl d b => d.right.has j ∧ someHas (R E N d j) b
  | .fr d b => d.right.has j ∧ p E N d j ≤ b.lo ∧ b.hi ≤ j+1
  | .res B C => C.right.has j ∧ B.span.hi ≤ C.span.lo ∧ someHas (prev E N C j) B.right

instance (E : Edge) (N i : Nat) (k : Key) : Decidable (rowValid E N i k) := by
  cases k <;> unfold rowValid <;> infer_instance
instance (E : Edge) (N j : Nat) (k : Key) : Decidable (colValid E N j k) := by
  cases k <;> unfold colValid <;> infer_instance

theorem valid_sound {E : Edge} {N i j : Nat} {k : Key} (hc : Capped E N)
    (hin : i<N) (hjn : j<N) (hr : rowValid E N i k) (hs : colValid E N j k) :
    i<j ∧ E i j = true := by
  cases k with
  | fl d b =>
    rcases hr with ⟨hi,hil,hir⟩
    rcases hs with ⟨hj,hh⟩
    obtain ⟨r,he,hrb⟩ := someHas_iff.mp hh
    unfold R at he
    have hz := lastIn_spec he
    have hp := ell_spec E N d i hi hin
    have hd := cut_bounds d
    unfold Witness at hz
    unfold Block.has at hi hj hrb
    have hij : i<j := by omega
    refine ⟨hij,?_⟩
    by_cases h : i=r
    · simpa [h] using hz.1.2.2.2
    · have hq := hp.2.2.2.1 (by omega)
      exact hc i r (ell E N d i+1) j (by omega) (by omega) (by omega) hjn hq.1 hz.1.2.2.2
  | fr d b =>
    rcases hr with ⟨hi,hh⟩
    rcases hs with ⟨hj,hjl,hjr⟩
    obtain ⟨f,he,hfb⟩ := someHas_iff.mp hh
    unfold F at he
    have hz := firstIn_spec he
    have hp := p_spec E N d j hj hjn
    have hd := cut_bounds d
    unfold Witness at hz
    unfold Block.has at hi hj hfb
    refine ⟨by omega,?_⟩
    by_cases h : f=j
    · simpa [h] using hz.1.2.2.2
    · obtain ⟨t,ht,htp,hte⟩ := hp.2.2.1 (by omega)
      exact hc i t f j (by omega) (by omega) (by omega) hjn hz.1.2.2.2 hte
  | res B C =>
    rcases hr with ⟨hi,hBC,hf⟩
    rcases hs with ⟨hj,_,hh⟩
    obtain ⟨f,hef,hfb⟩ := someHas_iff.mp hf
    obtain ⟨r,her,hrb⟩ := someHas_iff.mp hh
    unfold next at hef; unfold prev at her
    have zf := firstIn_spec hef
    have zr := lastIn_spec her
    have hb := cut_bounds B; have hc' := cut_bounds C
    have hB := right_span hrb; have hC := left_span hfb
    unfold Block.has at hi hj hfb hrb hB hC
    unfold Witness at zf zr
    exact ⟨by omega,hc i r f j (by omega) (by omega) (by omega) hjn zf.1.2.2.2 zr.1.2.2.2⟩


def forceRowAt (E : Edge) (N v h : Nat) : List Key :=
  let d := cutAt v h
  if d.left.has v then
    (intervalBlocks h v (ell E N d v)).map (Key.fl d) ++
    (match F E N d v with | none => [] | some f => (pointBlocks h f).map (Key.fr d))
  else []

def forceColAt (E : Edge) (N v h : Nat) : List Key :=
  let d := cutAt v h
  if d.right.has v then
    (match R E N d v with | none => [] | some r => (pointBlocks h r).map (Key.fl d)) ++
    (intervalBlocks h (p E N d v) v).map (Key.fr d)
  else []

def resRowAt (E : Edge) (N H v h : Nat) : List Key :=
  let B := cutAt v h
  if B.left.has v then
    match next E N B v with
    | none => []
    | some f => (List.range H).map fun k => Key.res B (cutAt f k)
  else []

def resColAt (E : Edge) (N H v h : Nat) : List Key :=
  let C := cutAt v h
  if C.right.has v then
    match prev E N C v with
    | none => []
    | some r => (List.range H).map fun k => Key.res (cutAt r k) C
  else []

def rowCandidates (E : Edge) (N H v : Nat) : List Key :=
  (List.range H).flatMap (forceRowAt E N v) ++ (List.range H).flatMap (resRowAt E N H v)

def colCandidates (E : Edge) (N H v : Nat) : List Key :=
  (List.range H).flatMap (forceColAt E N v) ++ (List.range H).flatMap (resColAt E N H v)

def rowLabels (E : Edge) (N H v : Nat) : List Key :=
  (rowCandidates E N H v).filter fun k => decide (rowValid E N v k)

def colLabels (E : Edge) (N H v : Nat) : List Key :=
  (colCandidates E N H v).filter fun k => decide (colValid E N v k)

theorem not_both {d : Cut} {v : Nat} (hl : d.left.has v) (hr : d.right.has v) : False := by
  have h := cut_bounds d
  unfold Block.has at hl hr
  omega

theorem force_len (E : Edge) (N v h : Nat) :
    (forceRowAt E N v h).length + (forceColAt E N v h).length ≤ 3*(h+1) := by
  let d := cutAt v h
  have cases' := span_cases (cut_at_has v h)
  rcases cases' with hl | hr
  · have hnot : ¬d.right.has v := fun h => not_both hl h
    change d.left.has v at hl
    unfold forceRowAt forceColAt
    change (if d.left.has v then (intervalBlocks h v (ell E N d v)).map (Key.fl d) ++
      (match F E N d v with | none => [] | some f => (pointBlocks h f).map (Key.fr d)) else []).length +
      (if d.right.has v then _ else []).length ≤ _
    simp only [ite_eq_left hl,ite_eq_right hnot,List.length_append,List.length_map,List.length_nil,Nat.add_zero]
    have hb := interval_len h v (ell E N d v)
    cases hf : F E N d v <;> simp [point_len] <;> omega
  · have hnot : ¬d.left.has v := fun h => not_both h hr
    change d.right.has v at hr
    unfold forceRowAt forceColAt
    change (if d.left.has v then _ else []).length + (if d.right.has v then
      (match R E N d v with | none => [] | some r => (pointBlocks h r).map (Key.fl d)) ++
      (intervalBlocks h (p E N d v) v).map (Key.fr d) else []).length ≤ _
    simp only [ite_eq_right hnot,ite_eq_left hr,List.length_append,List.length_map,List.length_nil,Nat.zero_add]
    have hb := interval_len h (p E N d v) v
    cases hf : R E N d v <;> simp [point_len] <;> omega

theorem res_len (E : Edge) (N H v h : Nat) :
    (resRowAt E N H v h).length + (resColAt E N H v h).length ≤ H := by
  let d := cutAt v h
  rcases span_cases (cut_at_has v h) with hl | hr
  · have hnot : ¬d.right.has v := fun h => not_both hl h
    change d.left.has v at hl
    unfold resRowAt resColAt
    change (if d.left.has v then _ else []).length + (if d.right.has v then _ else []).length ≤ _
    simp only [ite_eq_left hl,ite_eq_right hnot,List.length_nil,Nat.add_zero]
    cases hf : next E N d v <;> simp [d] at hf ⊢ <;> simp [hf]
  · have hnot : ¬d.left.has v := fun h => not_both h hr
    change d.right.has v at hr
    unfold resRowAt resColAt
    change (if d.left.has v then _ else []).length + (if d.right.has v then _ else []).length ≤ _
    simp only [ite_eq_right hnot,ite_eq_left hr,List.length_nil,Nat.zero_add]
    cases hf : prev E N d v <;> simp [d] at hf ⊢ <;> simp [hf]

theorem list_flat_pair {α β γ : Type} (xs : List α) (f : α → List β) (g : α → List γ) (M : Nat)
    (hf : ∀ x ∈ xs, (f x).length + (g x).length ≤ M) :
    (xs.flatMap f).length + (xs.flatMap g).length ≤ xs.length * M := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := hf x (by simp)
    have ht := ih (fun y hy => hf y (by simp [hy]))
    simp only [List.flatMap_cons,List.length_append,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

theorem label_len (E : Edge) (N H v : Nat) :
    (rowLabels E N H v).length + (colLabels E N H v).length ≤ 4*H*H := by
  have hR := List.length_filter_le (fun k => decide (rowValid E N v k)) (rowCandidates E N H v)
  have hC := List.length_filter_le (fun k => decide (colValid E N v k)) (colCandidates E N H v)
  have hf := list_flat_pair (List.range H) (forceRowAt E N v) (forceColAt E N v) (3*H) (by
    intro h hh
    have hb := force_len E N v h
    have hn := List.mem_range.mp hh
    omega)
  have hr := list_flat_pair (List.range H) (resRowAt E N H v) (resColAt E N H v) H (by
    intro h _; exact res_len E N H v h)
  simp only [List.length_range] at hf hr
  unfold rowLabels colLabels
  unfold rowCandidates at hR ⊢
  unfold colCandidates at hC ⊢
  simp only [List.length_append] at hR hC ⊢
  have h1 : H * (3*H) = 3*H*H := by rw [Nat.mul_comm H (3*H)]
  have h2 : 4*H*H = 3*H*H + H*H := by rw [show 4*H = 3*H+H by omega,Nat.add_mul]
  omega


theorem row_mem {E : Edge} {N H v : Nat} {k : Key} (hm : k ∈ rowCandidates E N H v) (hv : rowValid E N v k) :
    k ∈ rowLabels E N H v := List.mem_filter.mpr ⟨hm,decide_eq_true hv⟩
theorem col_mem {E : Edge} {N H v : Nat} {k : Key} (hm : k ∈ colCandidates E N H v) (hv : colValid E N v k) :
    k ∈ colLabels E N H v := List.mem_filter.mpr ⟨hm,decide_eq_true hv⟩

theorem labels_sound {E : Edge} {N H i j : Nat} {k : Key} (hc : Capped E N)
    (hin : i<N) (hjn : j<N) (hr : k ∈ rowLabels E N H i) (hs : k ∈ colLabels E N H j) :
    i<j ∧ E i j = true :=
  valid_sound hc hin hjn (of_decide_eq_true (List.mem_filter.mp hr).2)
    (of_decide_eq_true (List.mem_filter.mp hs).2)

theorem forceRow_mem {E : Edge} {N H v h : Nat} {k : Key} (hh : h<H)
    (hm : k ∈ forceRowAt E N v h) : k ∈ rowCandidates E N H v := by
  apply List.mem_append_left
  exact List.mem_flatMap.mpr ⟨h,List.mem_range.mpr hh,hm⟩

theorem forceCol_mem {E : Edge} {N H v h : Nat} {k : Key} (hh : h<H)
    (hm : k ∈ forceColAt E N v h) : k ∈ colCandidates E N H v := by
  apply List.mem_append_left
  exact List.mem_flatMap.mpr ⟨h,List.mem_range.mpr hh,hm⟩

theorem resRow_mem {E : Edge} {N H v h : Nat} {k : Key} (hh : h<H)
    (hm : k ∈ resRowAt E N H v h) : k ∈ rowCandidates E N H v := by
  apply List.mem_append_right
  exact List.mem_flatMap.mpr ⟨h,List.mem_range.mpr hh,hm⟩

theorem resCol_mem {E : Edge} {N H v h : Nat} {k : Key} (hh : h<H)
    (hm : k ∈ resColAt E N H v h) : k ∈ colCandidates E N H v := by
  apply List.mem_append_right
  exact List.mem_flatMap.mpr ⟨h,List.mem_range.mpr hh,hm⟩

theorem forced_left_complete {E : Edge} {N H i j : Nat} {d : Cut} {r : Nat}
    (hd : d.h<H) (hi : d.left.has i) (hj : d.right.has j) (hin : i<N)
    (hr : R E N d j = some r) (hir : i≤r) (hre : r≤ell E N d i) :
    ∃ k, k ∈ rowLabels E N H i ∧ k ∈ colLabels E N H j := by
  have z := ell_spec E N d i hi hin
  have hl := hi.1
  have hh : d.left.hi = d.left.lo+2^d.h := rfl
  obtain ⟨b,hb,hp⟩ := interval_complete d.h hir hre (by omega)
  have ei := cut_unique (left_span hi)
  have ej := cut_unique (right_span hj)
  have hs := interval_sound hb
  refine ⟨Key.fl d b,row_mem (forceRow_mem hd ?_) ⟨hi,hs⟩,
    col_mem (forceCol_mem hd ?_) ⟨hj,someHas_iff.mpr ⟨r,hr,point_sound hp⟩⟩⟩
  · unfold forceRowAt
    simp only [ei,ite_eq_left hi]
    exact List.mem_append_left _ (List.mem_map.mpr ⟨b,hb,rfl⟩)
  · unfold forceColAt
    simp only [ej,ite_eq_left hj,hr]
    exact List.mem_append_left _ (List.mem_map.mpr ⟨b,hp,rfl⟩)

theorem forced_right_complete {E : Edge} {N H i j : Nat} {d : Cut} {f : Nat}
    (hd : d.h<H) (hi : d.left.has i) (hj : d.right.has j) (hjn : j<N)
    (hf : F E N d i = some f) (hpf : p E N d j≤f) (hfj : f≤j) :
    ∃ k, k ∈ rowLabels E N H i ∧ k ∈ colLabels E N H j := by
  have z := p_spec E N d j hj hjn
  have hu := hj.2
  have hh : d.right.hi = d.right.lo+2^d.h := rfl
  obtain ⟨b,hb,hp⟩ := interval_complete d.h hpf hfj (by omega)
  have ei := cut_unique (left_span hi)
  have ej := cut_unique (right_span hj)
  have hs := interval_sound hb
  refine ⟨Key.fr d b,row_mem (forceRow_mem hd ?_) ⟨hi,someHas_iff.mpr ⟨f,hf,point_sound hp⟩⟩,
    col_mem (forceCol_mem hd ?_) ⟨hj,hs⟩⟩
  · unfold forceRowAt
    simp only [ei,ite_eq_left hi,hf]
    exact List.mem_append_right _ (List.mem_map.mpr ⟨b,hp,rfl⟩)
  · unfold forceColAt
    simp only [ej,ite_eq_left hj]
    exact List.mem_append_right _ (List.mem_map.mpr ⟨b,hb,rfl⟩)

theorem residual_complete {E : Edge} {N H i j f r : Nat} {d : Cut}
    (hd : d.h<H) (hi : d.left.has i) (hj : d.right.has j) (hin : i<N) (hjn : j<N)
    (hf : F E N d i = some f) (hr : R E N d j = some r)
    (hel : ell E N d i<r) (hpr : f<p E N d j) :
    ∃ k, k ∈ rowLabels E N H i ∧ k ∈ colLabels E N H j := by
  have ze := ell_spec E N d i hi hin
  have zp := p_spec E N d j hj hjn
  have hd' := cut_bounds d
  have hf' := hf; have hr' := hr
  unfold F at hf'; unfold R at hr'
  have zf := firstIn_spec hf'; have zr := lastIn_spec hr'
  have hfmem : d.right.has f := ⟨zf.1.2.1,zf.1.2.2.1⟩
  have hrmem : d.left.has r := ⟨zr.1.2.1,zr.1.2.2.1⟩
  obtain ⟨B,hBh,hiB,hrB,hBlo,hBhi⟩ := split_in hi hrmem (by omega)
  obtain ⟨C,hCh,hfC,hjC,hClo,hChi⟩ := split_in hfmem hj (by omega)
  change B.h<d.h at hBh
  change C.h<d.h at hCh
  have hBC : B.span.hi≤C.span.lo := by omega
  have hb := cut_bounds B; have hc := cut_bounds C
  have hrB' := hrB; have hfC' := hfC
  unfold Block.has at hrB' hfC' hi hj
  have hBreach : ell E N d i+1<B.span.hi := by omega
  have hCreach : C.span.lo<p E N d j := by omega
  have hnext : next E N B i = some f := by
    apply firstIn_eq
    · exact ⟨zf.1.1,by omega,zf.1.1,zf.1.2.2.2⟩
    · intro t ht
      rcases ht with ⟨htn,htlo,_,hte⟩
      by_cases h : d.right.lo≤t
      · by_cases htf : f≤t
        · exact htf
        · apply zf.2 t
          exact ⟨htn,h,by have := zf.1.2.2.1; omega,hte⟩
      · have ht' := ze.2.2.2.2 t (by omega) (by omega) htn hte
        omega
  have hprev : prev E N C j = some r := by
    apply lastIn_eq
    · exact ⟨zr.1.1,by omega,by omega,zr.1.2.2.2⟩
    · intro t ht
      rcases ht with ⟨htn,_,hthi,hte⟩
      by_cases h : t<d.left.hi
      · by_cases htr : t≤r
        · exact htr
        · apply zr.2 t
          exact ⟨htn,by have := zr.1.2.1; omega,h,hte⟩
      · have ht' := zp.2.2.2 t (by omega) (by omega) hte
        omega
  have ei := cut_unique (left_span hiB)
  have ej := cut_unique (right_span hjC)
  have ef := cut_unique (left_span hfC)
  have er := cut_unique (right_span hrB)
  refine ⟨Key.res B C,row_mem (resRow_mem (show B.h<H by omega) ?_) ⟨hiB,hBC,someHas_iff.mpr ⟨f,hnext,hfC⟩⟩,
    col_mem (resCol_mem (show C.h<H by omega) ?_) ⟨hjC,hBC,someHas_iff.mpr ⟨r,hprev,hrB⟩⟩⟩
  · unfold resRowAt
    simp only [ei,ite_eq_left hiB,hnext]
    exact List.mem_map.mpr ⟨C.h,List.mem_range.mpr (by omega),by rw [ef]⟩
  · unfold resColAt
    simp only [ej,ite_eq_left hjC,hprev]
    exact List.mem_map.mpr ⟨B.h,List.mem_range.mpr (by omega),by rw [er]⟩

theorem labels_complete {E : Edge} {N H i j : Nat} (hN : N≤2^H)
    (hij : i<j) (hjn : j<N) (he : E i j = true) :
    ∃ k, k ∈ rowLabels E N H i ∧ k ∈ colLabels E N H j := by
  have hin : i<N := by omega
  obtain ⟨d,hd,hi,hj⟩ := split_exists H hij ((root_eq H (by omega : i<2^H)).trans (root_eq H (by omega : j<2^H)).symm)
  have wi : Witness (E i) N d.right.lo d.right.hi j := ⟨hjn,hj.1,hj.2,he⟩
  have wj : Witness (fun t => E t j) N d.left.lo d.left.hi i := ⟨hin,hi.1,hi.2,he⟩
  obtain ⟨f,hf⟩ := firstIn_exists wi
  obtain ⟨r,hr⟩ := lastIn_exists wj
  have hfj := (firstIn_spec hf).2 j wi
  have hir := (lastIn_spec hr).2 i wj
  by_cases hel : r≤ell E N d i
  · exact forced_left_complete hd hi hj hin hr hir hel
  · by_cases hpr : p E N d j≤f
    · exact forced_right_complete hd hi hj hjn hf hpr hfj
    · exact residual_complete hd hi hj hin hjn hf hr (by omega) (by omega)

theorem capped_label_theorem {E : Edge} {N H : Nat} (hN : N≤2^H) (hc : Capped E N) :
    (∀ v<N, (rowLabels E N H v).length+(colLabels E N H v).length≤4*H*H) ∧
    (∀ i<N, ∀ j<N, (i<j ∧ E i j=true) ↔ ∃ k, k∈rowLabels E N H i ∧ k∈colLabels E N H j) := by
  refine ⟨fun v _ => label_len E N H v,?_⟩
  intro i hi j hj
  constructor
  · exact fun h => labels_complete hN h.1 hj h.2
  · rintro ⟨k,hr,hs⟩; exact labels_sound hc hi hj hr hs


-- Turn labels into an actual finite biclique family.  Duplicated labels
-- in the generating lists do not count as repeated memberships.
def uniq {α : Type} [DecidableEq α] : List α → List α
  | [] => []
  | x::xs => if x ∈ uniq xs then uniq xs else x::uniq xs

theorem mem_uniq {α : Type} [DecidableEq α] (xs : List α) (x : α) : x∈uniq xs ↔ x∈xs := by
  induction xs generalizing x with
  | nil => simp [uniq]
  | cons y ys ih =>
    by_cases h : y∈uniq ys
    · have h' := (ih y).1 h
      rw [uniq,ite_eq_left h,ih]
      simp only [List.mem_cons]
      constructor
      · exact Or.inr
      · rintro (rfl | hx)
        · exact h'
        · exact hx
    · rw [uniq,ite_eq_right h]
      simp [ih]

theorem nodup_uniq {α : Type} [DecidableEq α] (xs : List α) : (uniq xs).Nodup := by
  induction xs with
  | nil => simp [uniq]
  | cons x xs ih =>
    by_cases h : x ∈ uniq xs
    · simpa [uniq,h] using ih
    · simp [uniq,h,List.nodup_cons,ih]

def allKeys (E : Edge) (N H : Nat) : List Key :=
  uniq ((List.range N).flatMap fun v => rowLabels E N H v ++ colLabels E N H v)

def leftSide (E : Edge) (N H : Nat) (k : Key) : List Nat :=
  (List.range N).filter fun v => decide (k ∈ rowLabels E N H v)

def rightSide (E : Edge) (N H : Nat) (k : Key) : List Nat :=
  (List.range N).filter fun v => decide (k ∈ colLabels E N H v)

structure Biclique where
  L : List Nat
  R : List Nat

def family (E : Edge) (N H : Nat) : List Biclique :=
  (allKeys E N H).map fun k => ⟨leftSide E N H k,rightSide E N H k⟩

def IsBiclique (E : Edge) (N : Nat) (b : Biclique) : Prop :=
  b.L.Nodup ∧ b.R.Nodup ∧ (∀ i∈b.L, i<N) ∧ (∀ j∈b.R, j<N) ∧
  ∀ i∈b.L, ∀ j∈b.R, i<j ∧ E i j=true

def weight (bs : List Biclique) : Nat := (bs.map fun b => b.L.length+b.R.length).sum

def localWeight (bs : List Biclique) (v : Nat) : Nat :=
  (bs.filter fun b => decide (v∈b.L)).length + (bs.filter fun b => decide (v∈b.R)).length

theorem family_sound {E : Edge} {N H : Nat} (hc : Capped E N) :
    ∀ b∈family E N H, IsBiclique E N b := by
  intro b hb
  obtain ⟨k,_,rfl⟩ := List.mem_map.mp hb
  refine ⟨List.Nodup.sublist List.filter_sublist List.nodup_range,
    List.Nodup.sublist List.filter_sublist List.nodup_range,?_,?_,?_⟩
  · intro i hi; exact List.mem_range.mp (List.mem_filter.mp hi).1
  · intro j hj; exact List.mem_range.mp (List.mem_filter.mp hj).1
  · intro i hi j hj
    have hi' := List.mem_filter.mp hi
    have hj' := List.mem_filter.mp hj
    exact labels_sound hc (List.mem_range.mp hi'.1) (List.mem_range.mp hj'.1)
      (of_decide_eq_true hi'.2) (of_decide_eq_true hj'.2)

theorem family_complete {E : Edge} {N H i j : Nat} (hN : N≤2^H) (hij : i<j) (hjn : j<N)
    (he : E i j=true) : ∃ b∈family E N H, i∈b.L ∧ j∈b.R := by
  obtain ⟨k,hr,hs⟩ := labels_complete hN hij hjn he
  have hki : k∈allKeys E N H := (mem_uniq _ _).mpr (List.mem_flatMap.mpr
    ⟨i,List.mem_range.mpr (by omega),List.mem_append_left _ hr⟩)
  exact ⟨⟨leftSide E N H k,rightSide E N H k⟩,List.mem_map.mpr ⟨k,hki,rfl⟩,
    List.mem_filter.mpr ⟨List.mem_range.mpr (by omega),decide_eq_true hr⟩,
    List.mem_filter.mpr ⟨List.mem_range.mpr hjn,decide_eq_true hs⟩⟩

theorem filter_map_length {α β : Type} (xs : List α) (f : α → β) (P : β → Bool) :
    ((xs.map f).filter P).length = (xs.filter (P ∘ f)).length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons,List.filter_cons,Function.comp_apply]
    by_cases h : P (f x) = true <;> simp [h,ih]

theorem count_labels {α : Type} [DecidableEq α] (ks ls : List α) (h : ks.Nodup) :
    (ks.filter fun k => decide (k∈ls)).length ≤ ls.length := by
  apply List.Nodup.length_le_of_subset (List.Nodup.sublist List.filter_sublist h)
  intro x hx
  exact of_decide_eq_true (List.mem_filter.mp hx).2

theorem family_local {E : Edge} {N H v : Nat} (hv : v<N) :
    localWeight (family E N H) v ≤ 4*H*H := by
  unfold localWeight family
  rw [filter_map_length,filter_map_length]
  have heL : (fun k : Key => decide (v ∈ leftSide E N H k)) = fun k => decide (k ∈ rowLabels E N H v) := by
    funext k
    simp [leftSide,List.mem_filter,hv]
  have heR : (fun k : Key => decide (v ∈ rightSide E N H k)) = fun k => decide (k ∈ colLabels E N H v) := by
    funext k
    simp [rightSide,List.mem_filter,hv]
  change ((allKeys E N H).filter (fun k => decide (v∈leftSide E N H k))).length +
    ((allKeys E N H).filter (fun k => decide (v∈rightSide E N H k))).length ≤ _
  rw [heL,heR]
  have hnodup : (allKeys E N H).Nodup := nodup_uniq _
  have h1 := count_labels (allKeys E N H) (rowLabels E N H v) hnodup
  have h2 := count_labels (allKeys E N H) (colLabels E N H v) hnodup
  have h3 := label_len E N H v
  omega

theorem sum_map_pair {α : Type} (xs : List α) (f g : α → Nat) :
    (xs.map (fun x => f x+g x)).sum = (xs.map f).sum+(xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_map_bound {α : Type} (xs : List α) (f : α → Nat) (M : Nat)
    (hf : ∀ x∈xs, f x≤M) : (xs.map f).sum≤xs.length*M := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := hf x (by simp)
    have ht := ih (fun y hy => hf y (by simp [hy]))
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

theorem filter_count_swap {α β : Type} (xs : List α) (ys : List β) (P : α → β → Bool) :
    (xs.map fun x => (ys.filter (P x)).length).sum =
      (ys.map fun y => (xs.filter fun x => P x y).length).sum := by
  induction xs with
  | nil =>
    simp only [List.map_nil,List.sum_nil,List.filter_nil,List.length_nil]
    have h := sum_map_bound ys (fun _ => 0) 0 (by simp)
    simpa using Nat.eq_zero_of_le_zero h |>.symm
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons,ih]
    have he : (ys.map fun y => ((x::xs).filter fun z => P z y).length) =
        ys.map (fun y => (if P x y then 1 else 0)+(xs.filter fun z => P z y).length) := by
      apply List.map_congr_left
      intro y _
      cases h : P x y <;> simp [h,Nat.add_comm]
    rw [he,sum_map_pair]
    have hlen : ∀ zs : List β, (zs.filter (P x)).length = (zs.map fun y => if P x y then 1 else 0).sum := by
      intro zs
      induction zs with
      | nil => simp
      | cons y zs ihy =>
        by_cases hy : P x y = true <;> simp [hy,ihy,Nat.add_comm]
    rw [hlen]

theorem family_weight {E : Edge} {N H : Nat} : weight (family E N H)≤N*(4*H*H) := by
  unfold weight family
  simp only [List.map_map]
  change ((allKeys E N H).map fun k => (leftSide E N H k).length+(rightSide E N H k).length).sum≤_
  rw [sum_map_pair]
  unfold leftSide rightSide
  rw [filter_count_swap (allKeys E N H) (List.range N) (fun k v => decide (k∈rowLabels E N H v)),
    filter_count_swap (allKeys E N H) (List.range N) (fun k v => decide (k∈colLabels E N H v)),←sum_map_pair]
  have hf := sum_map_bound (List.range N) (fun v =>
    ((allKeys E N H).filter fun k => decide (k∈rowLabels E N H v)).length+
    ((allKeys E N H).filter fun k => decide (k∈colLabels E N H v)).length) (4*H*H) (by
      intro v _
      have hn : (allKeys E N H).Nodup := nodup_uniq _
      have h1 := count_labels (allKeys E N H) (rowLabels E N H v) hn
      have h2 := count_labels (allKeys E N H) (colLabels E N H v) hn
      have h3 := label_len E N H v
      omega)
  simpa using hf

-- Exact finite counterpart of the original asymptotic question.
theorem capped_biclique_cover (E : Edge) (N H : Nat) (hN : N≤2^H) (hc : Capped E N) :
    ∃ bs : List Biclique, (∀ b∈bs, IsBiclique E N b) ∧
      (∀ i j, i<j → j<N → E i j=true → ∃ b∈bs, i∈b.L ∧ j∈b.R) ∧
      (∀ v<N, localWeight bs v≤4*H*H) ∧ weight bs≤N*(4*H*H) :=
  ⟨family E N H,family_sound hc,fun _ _ hij hjn he => family_complete hN hij hjn he,
    fun _ hv => family_local hv,family_weight⟩

theorem capped_biclique_cover_log (E : Edge) (N : Nat) (hc : Capped E N) :
    ∃ bs : List Biclique, (∀ b∈bs, IsBiclique E N b) ∧
      (∀ i j, i<j → j<N → E i j=true → ∃ b∈bs, i∈b.L ∧ j∈b.R) ∧
      (∀ v<N, localWeight bs v≤4*(N.log2+1)*(N.log2+1)) ∧
      weight bs≤N*(4*(N.log2+1)*(N.log2+1)) := by
  have hN : N≤2^(N.log2+1) := by
    by_cases h : N=0
    · simp [h]
    · exact Nat.le_of_lt ((Nat.log2_lt h).1 (by omega))
  exact capped_biclique_cover E N (N.log2+1) hN hc

#print axioms capped_label_theorem
#print axioms capped_biclique_cover
#print axioms capped_biclique_cover_log

end GlobalCappedAgent60

namespace GlobalCappedAgent60

def nonemptyFamily (E : Edge) (N H : Nat) : List Biclique :=
  (family E N H).filter fun b => decide (b.L ≠ [] ∧ b.R ≠ [])

theorem weight_mono_filter (bs : List Biclique) (P : Biclique → Bool) :
    weight (bs.filter P)≤weight bs := by
  induction bs with
  | nil => simp [weight]
  | cons b bs ih =>
    by_cases h : P b = true <;> simp [weight,h] at ih ⊢ <;> omega

theorem local_mono_filter (bs : List Biclique) (P : Biclique → Bool) (v : Nat) :
    localWeight (bs.filter P) v≤localWeight bs v := by
  unfold localWeight
  have hL : ((bs.filter P).filter fun b => decide (v∈b.L)).length≤
      (bs.filter fun b => decide (v∈b.L)).length := by
    exact (List.filter_sublist (p := P) (l := bs)).filter _ |>.length_le
  have hR : ((bs.filter P).filter fun b => decide (v∈b.R)).length≤
      (bs.filter fun b => decide (v∈b.R)).length := by
    exact (List.filter_sublist (p := P) (l := bs)).filter _ |>.length_le
  omega

theorem nonempty_complete {E : Edge} {N H i j : Nat} (hN : N≤2^H) (hij : i<j) (hjn : j<N)
    (he : E i j=true) : ∃ b∈nonemptyFamily E N H, i∈b.L ∧ j∈b.R := by
  obtain ⟨b,hb,hi,hj⟩ := family_complete hN hij hjn he
  have hnL : b.L≠[] := by intro h; rw [h] at hi; exact List.not_mem_nil hi
  have hnR : b.R≠[] := by intro h; rw [h] at hj; exact List.not_mem_nil hj
  exact ⟨b,List.mem_filter.mpr ⟨hb,decide_eq_true ⟨hnL,hnR⟩⟩,hi,hj⟩

-- Nonempty, disjoint sides, exactly the paper's notion of a biclique cover.
theorem capped_nonempty_biclique_cover (E : Edge) (N H : Nat) (hN : N≤2^H) (hc : Capped E N) :
    ∃ bs : List Biclique,
      (∀ b∈bs, IsBiclique E N b ∧ b.L≠[] ∧ b.R≠[] ∧ (∀ v∈b.L, v∉b.R)) ∧
      (∀ i j, i<j → j<N → E i j=true → ∃ b∈bs, i∈b.L ∧ j∈b.R) ∧
      (∀ v<N, localWeight bs v≤4*H*H) ∧ weight bs≤N*(4*H*H) := by
  refine ⟨nonemptyFamily E N H,?_,fun _ _ hij hjn he => nonempty_complete hN hij hjn he,?_,?_⟩
  · intro b hb
    have hb' := List.mem_filter.mp hb
    have hs := family_sound hc b hb'.1
    have hn : b.L≠[] ∧ b.R≠[] := of_decide_eq_true hb'.2
    exact ⟨hs,hn.1,hn.2,fun v hv hvr => Nat.lt_irrefl v (hs.2.2.2.2 v hv v hvr).1⟩
  · intro v hv
    exact Nat.le_trans (local_mono_filter _ _ _) (family_local hv)
  · exact Nat.le_trans (weight_mono_filter _ _) family_weight

theorem capped_nonempty_biclique_cover_log (E : Edge) (N : Nat) (hc : Capped E N) :
    ∃ bs : List Biclique,
      (∀ b∈bs, IsBiclique E N b ∧ b.L≠[] ∧ b.R≠[] ∧ (∀ v∈b.L, v∉b.R)) ∧
      (∀ i j, i<j → j<N → E i j=true → ∃ b∈bs, i∈b.L ∧ j∈b.R) ∧
      (∀ v<N, localWeight bs v≤4*(N.log2+1)*(N.log2+1)) ∧
      weight bs≤N*(4*(N.log2+1)*(N.log2+1)) := by
  have hN : N≤2^(N.log2+1) := by
    by_cases h : N=0
    · simp [h]
    · exact Nat.le_of_lt ((Nat.log2_lt h).1 (by omega))
  exact capped_nonempty_biclique_cover E N (N.log2+1) hN hc

#print axioms capped_nonempty_biclique_cover
#print axioms capped_nonempty_biclique_cover_log

end GlobalCappedAgent60
