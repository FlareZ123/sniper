import Std

/-! Independent verification of the outerplanar priority-queue obstruction.
The literal F.1 predicate is formalized through a common integer rank cut.
No mathlib, external solver, `sorry`, or native decision procedure. -/
namespace PQCactus26

private theorem map_nodup_on {α β : Type} (f : α → β) (xs : List α)
    (hn : xs.Nodup) (hi : ∀ a ∈ xs, ∀ b ∈ xs, f a = f b → a = b) :
    (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at hn
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih hn.2 (fun x hx y hy => hi x (List.mem_cons_of_mem _ hx) y (List.mem_cons_of_mem _ hy))⟩
    intro h
    obtain ⟨b,hb,hfb⟩ := List.mem_map.mp h
    have he := hi b (List.mem_cons_of_mem _ hb) a (by simp) hfb
    exact hn.1 (he ▸ hb)

theorem bounded_code {α : Type} (xs : List α) (f : α → Nat) (N : Nat)
    (hn : xs.Nodup) (hb : ∀ a ∈ xs, f a < N)
    (hi : ∀ a ∈ xs, ∀ b ∈ xs, f a = f b → a = b) : xs.length ≤ N := by
  have hm := map_nodup_on f xs hn hi
  have hs : xs.map f ⊆ List.range N := by
    intro x hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
    exact List.mem_range.mpr (hb a ha)
  simpa using List.Nodup.length_le_of_subset hm hs

private theorem max_witness (P : Nat → Prop) (q : Nat)
    (hex : ∃ n, P n) (hb : ∀ n, P n → n ≤ q) :
    ∃ n, P n ∧ ∀ m, P m → m ≤ n := by
  classical
  induction q with
  | zero =>
    obtain ⟨n,hn⟩ := hex
    exact ⟨n, hn, fun m hm => by have := hb m hm; omega⟩
  | succ q ih =>
    by_cases h : P (q+1)
    · exact ⟨q+1,h,hb⟩
    · exact ih (fun n hn => by have := hb n hn; have hne : n ≠ q+1 := fun e => h (e ▸ hn); omega)

/-- The generic longest-chain partition, with a chain represented by a literal
ordered list of elements. Labels start at zero. -/
theorem rank_partition {α : Type} (A : α → Prop) (R : α → α → Prop) (q : Nat)
    (trans : ∀ a b c, R a b → R b c → R a c)
    (bound : ∀ xs : List α, (∀ a ∈ xs, A a) → xs.Pairwise R → xs.length ≤ q) :
    ∃ lab : α → Nat, (∀ a, A a → lab a < q) ∧
       (∀ a b, A a → A b → R a b → lab a < lab b) := by
  classical
  let P (a : α) (n : Nat) : Prop := ∃ xs : List α,
    (∀ x ∈ xs ++ [a], A x) ∧ (xs ++ [a]).Pairwise R ∧ xs.length = n
  have ex (a : α) (ha : A a) : ∃ n, P a n := by
    refine ⟨0, [], ?_, ?_, rfl⟩
    · simpa using ha
    · simp
  have bnd (a : α) (n : Nat) (h : P a n) : n < q := by
    obtain ⟨xs, hx, hp, hn⟩ := h
    have hh := bound (xs ++ [a]) hx hp
    simp at hh
    omega
  have maxP (a : α) (ha : A a) : ∃ n, P a n ∧ ∀ m, P a m → m ≤ n :=
    max_witness (P a) q (ex a ha) (fun n h => Nat.le_of_lt (bnd a n h))
  let lab (a : α) : Nat := if ha : A a then Classical.choose (maxP a ha) else 0
  have spec (a : α) (ha : A a) : P a (lab a) ∧ ∀ m, P a m → m ≤ lab a := by
    simpa [lab, ha] using Classical.choose_spec (maxP a ha)
  refine ⟨lab, fun a ha => bnd a _ (spec a ha).1, ?_⟩
  intro a b ha hb hr
  obtain ⟨xs, hx, hp, hn⟩ := (spec a ha).1
  have longer : P b (lab a + 1) := by
    refine ⟨xs ++ [a], ?_, ?_, by simp [hn]⟩
    · intro x h
      rcases List.mem_append.mp h with h | h
      · exact hx x h
      · simpa using (List.mem_singleton.mp h ▸ hb)
    · rw [List.pairwise_append]
      refine ⟨hp, by simp, ?_⟩
      intro x hx' y hy'
      have hy : y = b := List.mem_singleton.mp hy'
      subst y
      rcases List.mem_append.mp hx' with h | h
      · have hxa := (List.pairwise_append.mp hp).2.2 x h a (by simp)
        exact trans x a b hxa hr
      · have hxa : x = a := List.mem_singleton.mp h
        simpa [hxa] using hr
  have hh := (spec b hb).2 _ longer
  omega

private theorem count_filter_partition {α : Type} (xs : List α) (p : α → Bool) :
    (xs.filter p).length + (xs.filter (fun x => !p x)).length = xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih => cases h : p x <;> simp [h,ih] <;> omega

/-- Mixed-radix encoding: no assumptions about decidability of labels. -/
def code2 (a b M : Nat) : Nat := M*a+b

theorem code2_bound {a b N M : Nat} (ha : a < N) (hb : b < M) :
    code2 a b M < N*M := by
  have h := Nat.mul_le_mul_left M (show a+1 ≤ N by omega)
  simp [code2, Nat.mul_add, Nat.mul_comm M N] at *
  omega

theorem code2_inj {a b c d M : Nat} (hb : b < M) (hd : d < M)
    (he : code2 a b M = code2 c d M) : a = c ∧ b = d := by
  have hM : 0 < M := by omega
  have hm := congrArg (· % M) he
  have hv := congrArg (· / M) he
  simp [code2, Nat.mul_add_mod, Nat.mod_eq_of_lt hb, Nat.mod_eq_of_lt hd] at hm
  simp [code2, Nat.mul_add_div hM, Nat.div_eq_of_lt hb, Nat.div_eq_of_lt hd] at hv
  exact ⟨hv,hm⟩

structure Edge where
  u : Nat
  v : Nat
  w : Nat
  deriving DecidableEq, Repr, Inhabited

def left (pos : Nat → Nat) (e : Edge) : Nat := min (pos e.u) (pos e.v)
def right (pos : Nat → Nat) (e : Edge) : Nat := max (pos e.u) (pos e.v)
def active (pos : Nat → Nat) (c : Nat) (e : Edge) : Prop := left pos e ≤ c ∧ c < right pos e

def desc (pos : Nat → Nat) (e f : Edge) : Prop := right pos e < right pos f ∧ f.w < e.w

def F1 (pos : Nat → Nat) (e f : Edge) : Prop :=
  left pos e < right pos e ∧ left pos f < right pos e ∧ desc pos e f

def inversion (G : List Edge) (pos : Nat → Nat) (xs : List Edge) : Prop :=
  (∀ e ∈ xs, e ∈ G) ∧ (∃ c, ∀ e ∈ xs, active pos c e) ∧ xs.Pairwise (desc pos)

def bounded (G : List Edge) (pos : Nat → Nat) (q : Nat) : Prop :=
  ∀ xs, inversion G pos xs → xs.length ≤ q

theorem cut_pair_F1 {pos : Nat → Nat} {c : Nat} {e f : Edge}
    (he : active pos c e) (hf : active pos c f) (h : desc pos e f) : F1 pos e f := by
  exact ⟨Nat.lt_of_le_of_lt he.1 he.2, Nat.lt_of_le_of_lt hf.1 he.2, h⟩

theorem inversion_F1 {G : List Edge} {pos : Nat → Nat} {xs : List Edge}
    (h : inversion G pos xs) : xs.Pairwise (F1 pos) := by
  obtain ⟨hm, ⟨c, hc⟩, hp⟩ := h
  rw [List.pairwise_iff_getElem] at hp ⊢
  intro i j hi hj hij
  exact cut_pair_F1 (hc _ (List.getElem_mem hi)) (hc _ (List.getElem_mem hj)) (hp i j hi hj hij)

theorem bounded_of_pages (G : List Edge) (pos : Nat → Nat) (q : Nat)
    (page : Edge → Nat) (hpage : ∀ e ∈ G, page e < q)
    (hgood : ∀ e ∈ G, ∀ f ∈ G, F1 pos e f → page e ≠ page f) : bounded G pos q := by
  intro xs h
  have hp := inversion_F1 h
  have hcolor : (xs.map page).Nodup := by
    rw [List.nodup_iff_pairwise_ne, List.pairwise_map, List.pairwise_iff_getElem]
    rw [List.pairwise_iff_getElem] at hp
    intro i j hi hj hij
    exact hgood _ (h.1 _ (List.getElem_mem hi)) _ (h.1 _ (List.getElem_mem hj)) (hp i j hi hj hij)
  have hs : xs.map page ⊆ List.range q := by
    intro x hx
    obtain ⟨e,he,rfl⟩ := List.mem_map.mp hx
    exact List.mem_range.mpr (hpage e (h.1 e he))
  simpa using List.Nodup.length_le_of_subset hcolor hs

/-- Every cut has a rank assignment to active edges under the absence of a
long inversion. No assumption of a global page-coloring is made. -/
theorem cut_ranks {G : List Edge} {pos : Nat → Nat} {q : Nat} (h : bounded G pos q) (c : Nat) :
    ∃ lab : Edge → Nat, (∀ e ∈ G, active pos c e → lab e < q) ∧
      ∀ e ∈ G, ∀ f ∈ G, active pos c e → active pos c f → desc pos e f → lab e < lab f := by
  obtain ⟨lab,hb,hr⟩ := rank_partition (fun e => e ∈ G ∧ active pos c e) (desc pos) q
    (fun _ _ _ a b => ⟨Nat.lt_trans a.1 b.1,Nat.lt_trans b.2 a.2⟩)
    (fun xs hx hp => h xs ⟨fun e he => (hx e he).1, ⟨c,fun e he => (hx e he).2⟩,hp⟩)
  exact ⟨lab,fun e he ha => hb e ⟨he,ha⟩,fun e he f hf hae haf hdesc => hr e f ⟨he,hae⟩ ⟨hf,haf⟩ hdesc⟩


/-- The block-reversed permutation, zero-based. -/
def zig (L i : Nat) : Nat := L*(i/L)+(L-1-i%L)

theorem zig_bound {L i : Nat} (hL : 0 < L) (hi : i < L*L) : zig L i < L*L := by
  have hd : i/L < L := (Nat.div_lt_iff_lt_mul hL).2 hi
  have hr : L-1-i%L < L := by omega
  exact code2_bound hd hr

theorem zig_same_block {L i j : Nat} (hL : 0 < L) (hij : i < j)
    (he : i/L = j/L) : zig L j < zig L i := by
  have hi := Nat.div_add_mod i L
  have hj := Nat.div_add_mod j L
  have hi' := Nat.mod_lt i hL
  have hj' := Nat.mod_lt j hL
  rw [he] at hi
  unfold zig
  rw [he]
  omega

theorem zig_same_residue {L i j : Nat} (hL : 0 < L) (hij : i < j)
    (he : i%L = j%L) : zig L i < zig L j := by
  have hi := Nat.div_add_mod i L
  have hj := Nat.div_add_mod j L
  have hd : i/L < j/L := by
    by_cases hp : i/L < j/L
    · exact hp
    · have hh := Nat.mul_le_mul_left L (show j/L ≤ i/L by omega)
      omega
  have hm := Nat.mul_lt_mul_of_pos_left hd hL
  unfold zig
  rw [he]
  omega

private theorem count_by_code2 {α : Type} (xs : List α) (f g : α → Nat) (N M : Nat)
    (hn : xs.Nodup) (hf : ∀ a ∈ xs, f a < N) (hg : ∀ a ∈ xs, g a < M)
    (hi : ∀ a ∈ xs, ∀ b ∈ xs, f a = f b → g a = g b → a = b) : xs.length ≤ N*M := by
  apply bounded_code xs (fun a => code2 (f a) (g a) M) (N*M) hn
  · intro a ha
    exact code2_bound (hf a ha) (hg a ha)
  · intro a ha b hb he
    obtain ⟨e1,e2⟩ := code2_inj (hg a ha) (hg b hb) he
    exact hi a ha b hb e1 e2

/-- The local rank lemma implies monotonicity of weight in endpoint order for
any two edges receiving the same label at their shared cut. -/
theorem same_rank_weight {G : List Edge} {pos : Nat → Nat} {c : Nat}
    {lab : Edge → Nat}
    (hr : ∀ e ∈ G, ∀ f ∈ G, active pos c e → active pos c f → desc pos e f → lab e < lab f)
    {e f : Edge} (he : e ∈ G) (hf : f ∈ G) (hae : active pos c e) (haf : active pos c f)
    (hlabel : lab e = lab f) (hord : right pos e < right pos f) : e.w ≤ f.w := by
  by_cases hh : e.w ≤ f.w
  · exact hh
  · have h := hr e he f hf hae haf ⟨hord, by omega⟩
    omega

/-- A common cut exists for any nonempty finite family of edges whose intervals
have pairwise strict overlap. We select the maximum left endpoint. -/
theorem family_cut {α : Type} (xs : List α) (l r : α → Nat)
    (h : ∀ a ∈ xs, ∀ b ∈ xs, l a < r b) :
    ∃ c, ∀ a ∈ xs, l a ≤ c ∧ c < r a := by
  cases he : (xs.map l).max? with
  | none =>
    have hnil := List.max?_eq_none_iff.mp he
    refine ⟨0,fun a ha => ?_⟩
    have hh := List.mem_map_of_mem (f:=l) ha
    rw [hnil] at hh
    simp at hh
  | some c =>
    have hm := List.max?_eq_some_iff.mp he
    obtain ⟨b,hb,hbl⟩ := List.mem_map.mp hm.1
    exact ⟨c,fun a ha => ⟨hm.2 _ (List.mem_map_of_mem ha),hbl ▸ h b hb a ha⟩⟩

-- Concrete windmill. Every triangle has two new consecutive vertices.
def aVert (s i : Nat) : Nat := s+2*i
def bVert (s i : Nat) : Nat := s+2*i+1
def eA (r s w i : Nat) : Edge := ⟨r,aVert s i,w+1+i⟩
def eB (r s w d i : Nat) : Edge := ⟨r,bVert s i,w+1+d+(d-1-i)⟩
def eC (s w L i : Nat) : Edge := ⟨aVert s i,bVert s i,w+1+2*(L*L)+zig L i⟩

def leftLeft (pos : Nat → Nat) (r s i : Nat) : Prop := pos (aVert s i) < pos r ∧ pos (bVert s i) < pos r

def windIndices (L : Nat) : List Nat := List.range (L*L)

def llIndices (pos : Nat → Nat) (r s L : Nat) : List Nat :=
  (windIndices L).filter (fun i => decide (pos (aVert s i) < pos r ∧ pos (bVert s i) < pos r))

private theorem rootA_active {pos : Nat → Nat} {r s w i : Nat} (h : pos r < pos (aVert s i)) :
    active pos (pos r) (eA r s w i) ∧ right pos (eA r s w i) = pos (aVert s i) := by
  simp [active,left,right,eA,Nat.min_eq_left (Nat.le_of_lt h),Nat.max_eq_right (Nat.le_of_lt h),h]

private theorem rootB_active {pos : Nat → Nat} {r s w d i : Nat} (h : pos r < pos (bVert s i)) :
    active pos (pos r) (eB r s w d i) ∧ right pos (eB r s w d i) = pos (bVert s i) := by
  simp [active,left,right,eB,Nat.min_eq_left (Nat.le_of_lt h),Nat.max_eq_right (Nat.le_of_lt h),h]

private theorem internal_ab {pos : Nat → Nat} {s w L i : Nat} (h : pos (aVert s i) < pos (bVert s i)) :
    left pos (eC s w L i) = pos (aVert s i) ∧ right pos (eC s w L i) = pos (bVert s i) := by
  simp [left,right,eC,Nat.min_eq_left (Nat.le_of_lt h),Nat.max_eq_right (Nat.le_of_lt h)]

private theorem internal_ba {pos : Nat → Nat} {s w L i : Nat} (h : pos (bVert s i) < pos (aVert s i)) :
    left pos (eC s w L i) = pos (bVert s i) ∧ right pos (eC s w L i) = pos (aVert s i) := by
  simp [left,right,eC,Nat.min_eq_right (Nat.le_of_lt h),Nat.max_eq_left (Nat.le_of_lt h)]

private theorem a_pos_ne {pos : Nat → Nat} (hpos : Function.Injective pos) {s i j : Nat} (h : i ≠ j) :
    pos (aVert s i) ≠ pos (aVert s j) := by
  intro he
  have he' := hpos he
  unfold aVert at he'
  omega

private theorem b_pos_ne {pos : Nat → Nat} (hpos : Function.Injective pos) {s i j : Nat} (h : i ≠ j) :
    pos (bVert s i) ≠ pos (bVert s j) := by
  intro he
  have he' := hpos he
  unfold bVert at he'
  omega

private theorem rootA_order {G : List Edge} {pos : Nat → Nat} {r s w i j : Nat} {lab : Edge → Nat}
    (hpos : Function.Injective pos)
    (hr : ∀ e ∈ G, ∀ f ∈ G, active pos (pos r) e → active pos (pos r) f → desc pos e f → lab e < lab f)
    (hi : eA r s w i ∈ G) (hj : eA r s w j ∈ G)
    (hai : pos r < pos (aVert s i)) (haj : pos r < pos (aVert s j))
    (hij : i < j) (he : lab (eA r s w i) = lab (eA r s w j)) : pos (aVert s i) < pos (aVert s j) := by
  have hne := a_pos_ne hpos (s:=s) (show i ≠ j by omega)
  by_cases hn : pos (aVert s i) < pos (aVert s j)
  · exact hn
  · have hp : pos (aVert s j) < pos (aVert s i) := by omega
    obtain ⟨hactI,hri⟩ := rootA_active (w:=w) hai
    obtain ⟨hactJ,hrj⟩ := rootA_active (w:=w) haj
    have hw := same_rank_weight hr hj hi hactJ hactI he.symm (by simpa [hri,hrj] using hp)
    simp [eA] at hw
    omega

private theorem rootB_order {G : List Edge} {pos : Nat → Nat} {r s w d i j : Nat} {lab : Edge → Nat}
    (hpos : Function.Injective pos)
    (hr : ∀ e ∈ G, ∀ f ∈ G, active pos (pos r) e → active pos (pos r) f → desc pos e f → lab e < lab f)
    (hi : eB r s w d i ∈ G) (hj : eB r s w d j ∈ G)
    (hbi : pos r < pos (bVert s i)) (hbj : pos r < pos (bVert s j))
    (hij : i < j) (hjd : j < d) (he : lab (eB r s w d i) = lab (eB r s w d j)) : pos (bVert s j) < pos (bVert s i) := by
  have hne := b_pos_ne hpos (s:=s) (show i ≠ j by omega)
  by_cases hn : pos (bVert s j) < pos (bVert s i)
  · exact hn
  · have hp : pos (bVert s i) < pos (bVert s j) := by omega
    obtain ⟨hactI,hri⟩ := rootB_active (w:=w) (d:=d) hbi
    obtain ⟨hactJ,hrj⟩ := rootB_active (w:=w) (d:=d) hbj
    have hw := same_rank_weight hr hi hj hactI hactJ he (by simpa [hri,hrj] using hp)
    simp [eB] at hw
    omega


private theorem mem_filter_nat {xs : List Nat} {f : Nat → Nat} {k i : Nat} :
    i ∈ xs.filter (fun j => decide (f j = k)) ↔ i ∈ xs ∧ f i = k := by simp

private theorem fiber_bound (xs : List Nat) (f : Nat → Nat) (N M : Nat)
    (hb : ∀ i ∈ xs, f i < N)
    (hf : ∀ k < N, (xs.filter (fun i => decide (f i = k))).length ≤ M) :
    xs.length ≤ N*M := by
  induction N generalizing xs with
  | zero =>
    cases xs with
    | nil => simp
    | cons i xs => have h := hb i (by simp); omega
  | succ N ih =>
    let lo := xs.filter (fun i => !decide (f i = N))
    let hi := xs.filter (fun i => decide (f i = N))
    have hp : hi.length + lo.length = xs.length := count_filter_partition xs _
    have hhi : hi.length ≤ M := hf N (by omega)
    have hlow : ∀ i ∈ lo, f i < N := by
      intro i hm
      have hh := List.mem_filter.mp hm
      have hb' := hb i hh.1
      simp at hh
      omega
    have hl : lo.length ≤ N*M := by
      apply ih lo hlow
      intro k hk
      have heq : lo.filter (fun i => decide (f i = k)) = xs.filter (fun i => decide (f i = k)) := by
        unfold lo
        rw [List.filter_filter]
        apply List.filter_congr
        intro i hi
        by_cases he : f i = k
        · have hn : k ≠ N := by omega
          simp [he,hn]
        · simp [he]
      rw [heq]
      exact hf k (by omega)
    simp [Nat.succ_mul]
    omega

private theorem ndup_filter {α : Type} {xs : List α} (h : xs.Nodup) (p : α → Bool) :
    (xs.filter p).Nodup := List.Pairwise.filter p h

def windIncluded (G : List Edge) (r s w L : Nat) : Prop :=
    ∀ i < L*L, eA r s w i ∈ G ∧ eB r s w (L*L) i ∈ G ∧ eC s w L i ∈ G

/-- The two mixed orientations use q^2 labels and a single permutation digit. -/
theorem mixedAB_bound {G : List Edge} {pos : Nat → Nat} {q r s w L : Nat}
    (hL : 0 < L) (hpos : Function.Injective pos) (hbounded : bounded G pos q)
    (hw : windIncluded G r s w L) (xs : List Nat) (hn : xs.Nodup)
    (hx : ∀ i ∈ xs, i < L*L ∧ pos (aVert s i) < pos r ∧ pos r < pos (bVert s i)) :
    xs.length ≤ q*q*L := by
  obtain ⟨lab,hb,hr⟩ := cut_ranks hbounded (pos r)
  have facts (i : Nat) (hi : i ∈ xs) :
      active pos (pos r) (eB r s w (L*L) i) ∧ active pos (pos r) (eC s w L i) ∧
      right pos (eC s w L i) = pos (bVert s i) := by
    obtain ⟨hd,ha,hb'⟩ := hx i hi
    obtain ⟨hl,hh⟩ := internal_ab (w:=w) (L:=L) (Nat.lt_trans ha hb')
    refine ⟨(rootB_active (w:=w) (d:=L*L) hb').1,⟨?_,?_⟩,hh⟩
    · rw [hl]; omega
    · rw [hh]; exact hb'
  apply count_by_code2 xs (fun i => code2 (lab (eB r s w (L*L) i)) (lab (eC s w L i)) q)
    (fun i => i%L) (q*q) L hn
  · intro i hi
    have hm := hw i (hx i hi).1
    have hfact := facts i hi
    exact code2_bound (hb _ hm.2.1 hfact.1) (hb _ hm.2.2 hfact.2.1)
  · intro i hi; exact Nat.mod_lt i hL
  · have inj_lt (i : Nat) (hi : i ∈ xs) (j : Nat) (hj : j ∈ xs) (hij : i < j)
        (he : code2 (lab (eB r s w (L*L) i)) (lab (eC s w L i)) q =
              code2 (lab (eB r s w (L*L) j)) (lab (eC s w L j)) q)
        (hm : i%L = j%L) : False := by
      have hi' := hw i (hx i hi).1
      have hj' := hw j (hx j hj).1
      have hiF := facts i hi
      have hjF := facts j hj
      obtain ⟨e1,e2⟩ := code2_inj (hb _ hi'.2.2 hiF.2.1) (hb _ hj'.2.2 hjF.2.1) he
      have hord := rootB_order hpos hr hi'.2.1 hj'.2.1 (hx i hi).2.2 (hx j hj).2.2 hij (hx j hj).1 e1
      have hw' := same_rank_weight hr hj'.2.2 hi'.2.2 hjF.2.1 hiF.2.1 e2.symm (by simpa [hiF.2.2,hjF.2.2] using hord)
      have hz := zig_same_residue hL hij hm
      simp [eC] at hw'
      omega
    intro i hi j hj he hm
    rcases Nat.lt_trichotomy i j with hij | hij | hij
    · exact False.elim (inj_lt i hi j hj hij he hm)
    · exact hij
    · exact False.elim (inj_lt j hj i hi hij he.symm hm.symm)

theorem mixedBA_bound {G : List Edge} {pos : Nat → Nat} {q r s w L : Nat}
    (hL : 0 < L) (hpos : Function.Injective pos) (hbounded : bounded G pos q)
    (hw : windIncluded G r s w L) (xs : List Nat) (hn : xs.Nodup)
    (hx : ∀ i ∈ xs, i < L*L ∧ pos (bVert s i) < pos r ∧ pos r < pos (aVert s i)) :
    xs.length ≤ q*q*L := by
  obtain ⟨lab,hb,hr⟩ := cut_ranks hbounded (pos r)
  have facts (i : Nat) (hi : i ∈ xs) :
      active pos (pos r) (eA r s w i) ∧ active pos (pos r) (eC s w L i) ∧
      right pos (eC s w L i) = pos (aVert s i) := by
    obtain ⟨hd,hb',ha⟩ := hx i hi
    obtain ⟨hl,hh⟩ := internal_ba (w:=w) (L:=L) (Nat.lt_trans hb' ha)
    refine ⟨(rootA_active (w:=w) ha).1,⟨?_,?_⟩,hh⟩
    · rw [hl]; omega
    · rw [hh]; exact ha
  apply count_by_code2 xs (fun i => code2 (lab (eA r s w i)) (lab (eC s w L i)) q)
    (fun i => i/L) (q*q) L hn
  · intro i hi
    have hm := hw i (hx i hi).1
    have hfact := facts i hi
    exact code2_bound (hb _ hm.1 hfact.1) (hb _ hm.2.2 hfact.2.1)
  · intro i hi; exact (Nat.div_lt_iff_lt_mul hL).2 (hx i hi).1
  · have inj_lt (i : Nat) (hi : i ∈ xs) (j : Nat) (hj : j ∈ xs) (hij : i < j)
        (he : code2 (lab (eA r s w i)) (lab (eC s w L i)) q =
              code2 (lab (eA r s w j)) (lab (eC s w L j)) q)
        (hm : i/L = j/L) : False := by
      have hi' := hw i (hx i hi).1
      have hj' := hw j (hx j hj).1
      have hiF := facts i hi
      have hjF := facts j hj
      obtain ⟨e1,e2⟩ := code2_inj (hb _ hi'.2.2 hiF.2.1) (hb _ hj'.2.2 hjF.2.1) he
      have hord := rootA_order hpos hr hi'.1 hj'.1 (hx i hi).2.2 (hx j hj).2.2 hij e1
      have hw' := same_rank_weight hr hi'.2.2 hj'.2.2 hiF.2.1 hjF.2.1 e2 (by simpa [hiF.2.2,hjF.2.2] using hord)
      have hz := zig_same_block hL hij hm
      simp [eC] at hw'
      omega
    intro i hi j hj he hm
    rcases Nat.lt_trichotomy i j with hij | hij | hij
    · exact False.elim (inj_lt i hi j hj hij he hm)
    · exact hij
    · exact False.elim (inj_lt j hj i hi hij he.symm hm.symm)

/-- The nested internal edges in a single two-root-rank/orientation group
have a literal common cut. The internal-rank code and one permutation digit
are injective, so each group contains at most q L triangles. -/
theorem nested_group_bound {G : List Edge} {pos : Nat → Nat} {q s w L : Nat}
    (hL : 0 < L) (hbnd : bounded G pos q) (xs : List Nat) (hn : xs.Nodup) (ab : Bool)
    (hx : ∀ i ∈ xs, i < L*L ∧ eC s w L i ∈ G ∧
      if ab then pos (aVert s i) < pos (bVert s i) else pos (bVert s i) < pos (aVert s i))
    (hord : ∀ i ∈ xs, ∀ j ∈ xs, i < j →
       pos (aVert s i) < pos (aVert s j) ∧ pos (bVert s j) < pos (bVert s i)) :
    xs.length ≤ q*L := by
  have interval (i : Nat) (hi : i ∈ xs) :
      if ab then left pos (eC s w L i) = pos (aVert s i) ∧ right pos (eC s w L i) = pos (bVert s i)
      else left pos (eC s w L i) = pos (bVert s i) ∧ right pos (eC s w L i) = pos (aVert s i) := by
    cases ab <;> simp at *
    · exact internal_ba (hx i hi).2.2
    · exact internal_ab (hx i hi).2.2
  have overlap : ∀ i ∈ xs, ∀ j ∈ xs, left pos (eC s w L i) < right pos (eC s w L j) := by
    intro i hi j hj
    have hI := interval i hi
    have hJ := interval j hj
    have hI' := (hx i hi).2.2
    have hJ' := (hx j hj).2.2
    rcases Nat.lt_trichotomy i j with hij | he | hji
    · have h := hord i hi j hj hij
      cases ab <;> simp at * <;> omega
    · subst j
      cases ab <;> simp at * <;> omega
    · have h := hord j hj i hi hji
      cases ab <;> simp at * <;> omega
  obtain ⟨c,hc⟩ := family_cut xs (fun i => left pos (eC s w L i)) (fun i => right pos (eC s w L i)) overlap
  obtain ⟨lab,hlab,hrank⟩ := cut_ranks hbnd c
  apply count_by_code2 xs (fun i => lab (eC s w L i)) (fun i => if ab then i%L else i/L) q L hn
  · intro i hi
    exact hlab _ (hx i hi).2.1 (hc i hi)
  · intro i hi
    cases ab <;> simp
    · exact (Nat.div_lt_iff_lt_mul hL).2 (hx i hi).1
    · exact Nat.mod_lt _ hL
  · have inj_lt (i : Nat) (hi : i ∈ xs) (j : Nat) (hj : j ∈ xs) (hij : i < j)
        (he : lab (eC s w L i) = lab (eC s w L j))
        (hm : (if ab then i%L else i/L) = (if ab then j%L else j/L)) : False := by
      have h := hord i hi j hj hij
      have hI := interval i hi
      have hJ := interval j hj
      cases ab <;> simp at hI hJ hm
      · have ho : right pos (eC s w L i) < right pos (eC s w L j) := by rw [hI.2,hJ.2]; exact h.1
        have hw := same_rank_weight hrank (hx i hi).2.1 (hx j hj).2.1 (hc i hi) (hc j hj) he ho
        have hz := zig_same_block hL hij hm
        simp [eC] at hw
        omega
      · have ho : right pos (eC s w L j) < right pos (eC s w L i) := by rw [hI.2,hJ.2]; exact h.2
        have hw := same_rank_weight hrank (hx j hj).2.1 (hx i hi).2.1 (hc j hj) (hc i hi) he.symm ho
        have hz := zig_same_residue hL hij hm
        simp [eC] at hw
        omega
    intro i hi j hj he hm
    rcases Nat.lt_trichotomy i j with hij | hij | hij
    · exact False.elim (inj_lt i hi j hj hij he hm)
    · exact hij
    · exact False.elim (inj_lt j hj i hi hij he.symm hm.symm)

/-- Both-after, one fixed orientation. Root-rank pairs partition into q^2
fibres; the nested-group lemma bounds each by q L. -/
theorem both_after_bound {G : List Edge} {pos : Nat → Nat} {q r s w L : Nat}
    (hL : 0 < L) (hpos : Function.Injective pos) (hbnd : bounded G pos q)
    (hw : windIncluded G r s w L) (xs : List Nat) (hn : xs.Nodup) (ab : Bool)
    (hx : ∀ i ∈ xs, i < L*L ∧ pos r < pos (aVert s i) ∧ pos r < pos (bVert s i) ∧
       if ab then pos (aVert s i) < pos (bVert s i) else pos (bVert s i) < pos (aVert s i)) :
    xs.length ≤ q*q*(q*L) := by
  obtain ⟨lab,hb,hr⟩ := cut_ranks hbnd (pos r)
  let f (i : Nat) := code2 (lab (eA r s w i)) (lab (eB r s w (L*L) i)) q
  have labelB (i : Nat) (hi : i ∈ xs) : lab (eB r s w (L*L) i) < q :=
    hb _ (hw i (hx i hi).1).2.1 (rootB_active (hx i hi).2.2.1).1
  apply fiber_bound xs f (q*q) (q*L)
  · intro i hi
    exact code2_bound (hb _ (hw i (hx i hi).1).1 (rootA_active (hx i hi).2.1).1) (labelB i hi)
  · intro k hk
    let ys := xs.filter (fun i => decide (f i = k))
    apply nested_group_bound hL hbnd ys (ndup_filter hn _) ab
    · intro i hi
      have hm := (mem_filter_nat.mp hi).1
      have h := hx i hm
      exact ⟨h.1,(hw i h.1).2.2,h.2.2.2⟩
    · intro i hi j hj hij
      obtain ⟨hi',hfi⟩ := mem_filter_nat.mp hi
      obtain ⟨hj',hfj⟩ := mem_filter_nat.mp hj
      have he : f i = f j := hfi.trans hfj.symm
      obtain ⟨e1,e2⟩ := code2_inj (labelB i hi') (labelB j hj') he
      have hI := hx i hi'; have hJ := hx j hj'
      have hmI := hw i hI.1; have hmJ := hw j hJ.1
      exact ⟨rootA_order hpos hr hmI.1 hmJ.1 hI.2.1 hJ.2.1 hij e1,
        rootB_order hpos hr hmI.2.1 hmJ.2.1 hI.2.2.1 hJ.2.2.1 hij hJ.1 e2⟩


private theorem five_partition (xs : List Nat) (f : Nat → Nat) (hf : ∀ i ∈ xs, f i < 5) :
    (xs.filter (fun i => decide (f i = 0))).length +
    (xs.filter (fun i => decide (f i = 1))).length +
    (xs.filter (fun i => decide (f i = 2))).length +
    (xs.filter (fun i => decide (f i = 3))).length +
    (xs.filter (fun i => decide (f i = 4))).length = xs.length := by
  induction xs with
  | nil => simp
  | cons i xs ih =>
    have hb := hf i (by simp)
    have h := ih (fun j hj => hf j (List.mem_cons_of_mem _ hj))
    have hcases : f i = 0 ∨ f i = 1 ∨ f i = 2 ∨ f i = 3 ∨ f i = 4 := by omega
    rcases hcases with he | he | he | he | he <;> simp [he] <;> omega

def windCase (pos : Nat → Nat) (r s i : Nat) : Nat :=
    if pos (aVert s i) < pos r then
      if pos (bVert s i) < pos r then 0 else 1
    else if pos (bVert s i) < pos r then 2
    else if pos (aVert s i) < pos (bVert s i) then 3 else 4

def windGroup (pos : Nat → Nat) (r s L k : Nat) : List Nat :=
  (windIndices L).filter (fun i => decide (windCase pos r s i = k))

private theorem windCase_spec {pos : Nat → Nat} {r s i : Nat} (hpos : Function.Injective pos) (hrs : r < s) :
    (windCase pos r s i = 0 ↔ leftLeft pos r s i) ∧
    (windCase pos r s i = 1 ↔ pos (aVert s i) < pos r ∧ pos r < pos (bVert s i)) ∧
    (windCase pos r s i = 2 ↔ pos (bVert s i) < pos r ∧ pos r < pos (aVert s i)) ∧
    (windCase pos r s i = 3 ↔ pos r < pos (aVert s i) ∧ pos r < pos (bVert s i) ∧ pos (aVert s i) < pos (bVert s i)) ∧
    (windCase pos r s i = 4 ↔ pos r < pos (aVert s i) ∧ pos r < pos (bVert s i) ∧ pos (bVert s i) < pos (aVert s i)) := by
  have ha : pos (aVert s i) ≠ pos r := by
    intro h; have h' := hpos h; unfold aVert at h'; omega
  have hb : pos (bVert s i) ≠ pos r := by
    intro h; have h' := hpos h; unfold bVert at h'; omega
  have hc : pos (aVert s i) ≠ pos (bVert s i) := by
    intro h; have h' := hpos h; unfold aVert bVert at h'; omega
  by_cases h1 : pos (aVert s i) < pos r <;> by_cases h2 : pos (bVert s i) < pos r <;> by_cases h3 : pos (aVert s i) < pos (bVert s i) <;> simp [windCase,leftLeft,h1,h2,h3] <;> omega

private theorem windCase_lt (pos : Nat → Nat) (r s i : Nat) : windCase pos r s i < 5 := by
  by_cases h1 : pos (aVert s i) < pos r <;> by_cases h2 : pos (bVert s i) < pos r <;> by_cases h3 : pos (aVert s i) < pos (bVert s i) <;> simp [windCase,h1,h2,h3]

private theorem mem_windGroup {pos : Nat → Nat} {r s L k i : Nat} :
    i ∈ windGroup pos r s L k ↔ i < L*L ∧ windCase pos r s i = k := by
  simp [windGroup,windIndices]

private theorem windGroup_nodup (pos : Nat → Nat) (r s L k : Nat) : (windGroup pos r s L k).Nodup :=
    ndup_filter List.nodup_range _

/-- The complete root-late forcing lemma with the exact Director constant.
All five orientation cases and the common-cut ranking are checked above. -/
theorem windmill_forcing {G : List Edge} {pos : Nat → Nat} {q r s w L : Nat}
    (hpos : Function.Injective pos) (hrs : r < s) (hbounded : bounded G pos q)
    (hw : windIncluded G r s w L) (hL : L = 2*(q*q+q*q*q)+1) :
    L ≤ (llIndices pos r s L).length := by
  have hLpos : 0 < L := by omega
  have hl (k : Nat) : (windGroup pos r s L k).Nodup := windGroup_nodup _ _ _ _ _
  have h1 := mixedAB_bound hLpos hpos hbounded hw (windGroup pos r s L 1) (hl 1) (fun i hi =>
    let h := mem_windGroup.mp hi
    ⟨h.1,(windCase_spec hpos hrs).2.1.mp h.2⟩)
  have h2 := mixedBA_bound hLpos hpos hbounded hw (windGroup pos r s L 2) (hl 2) (fun i hi =>
    let h := mem_windGroup.mp hi
    ⟨h.1,(windCase_spec hpos hrs).2.2.1.mp h.2⟩)
  have h3 := both_after_bound hLpos hpos hbounded hw (windGroup pos r s L 3) (hl 3) true (fun i hi =>
    let h := mem_windGroup.mp hi
    ⟨h.1,(windCase_spec hpos hrs).2.2.2.1.mp h.2⟩)
  have h4 := both_after_bound hLpos hpos hbounded hw (windGroup pos r s L 4) (hl 4) false (fun i hi =>
    let h := mem_windGroup.mp hi
    ⟨h.1,(windCase_spec hpos hrs).2.2.2.2.mp h.2⟩)
  have hpart : (windGroup pos r s L 0).length + (windGroup pos r s L 1).length +
      (windGroup pos r s L 2).length + (windGroup pos r s L 3).length +
      (windGroup pos r s L 4).length = L*L := by
    have h := five_partition (windIndices L) (windCase pos r s) (fun i _ => windCase_lt pos r s i)
    simpa [windGroup,windIndices] using h
  have heq : windGroup pos r s L 0 = llIndices pos r s L := by
    unfold windGroup llIndices
    apply List.filter_congr
    intro i hi
    have h := (windCase_spec hpos hrs (i:=i)).1
    unfold leftLeft at h
    by_cases h' : pos (aVert s i) < pos r ∧ pos (bVert s i) < pos r
    · have h'' := h.mpr h'
      simp [h',h'']
    · have h'' : windCase pos r s i ≠ 0 := fun h'' => h' (h.mp h'')
      simp [h',h'']
  have harith : L*L = L + (q*q*L) + (q*q*L) + (q*q*(q*L)) + (q*q*(q*L)) := by
    calc
      L*L = (2*(q*q+q*q*q)+1)*L := congrArg (· * L) hL
      _ = L + (q*q*L) + (q*q*L) + (q*q*(q*L)) + (q*q*(q*L)) := by
        simp [Nat.add_mul,Nat.mul_add,Nat.mul_assoc,show 2=1+1 by rfl]
        omega
  rw [← heq]
  omega

private theorem ll_mem {pos : Nat → Nat} {r s L i : Nat} :
    i ∈ llIndices pos r s L ↔ i < L*L ∧ leftLeft pos r s i := by
  simp [llIndices,windIndices,leftLeft]

/-- A monotone selection of the left-left indices. A two-rank injection proves
Erdos--Szekeres without assuming a sorted list or a permutation oracle. -/
theorem monotone_selection {xs : List Nat} (hn : xs.Nodup) (posA : Nat → Nat)
    (hinj : ∀ i ∈ xs, ∀ j ∈ xs, posA i = posA j → i = j) (k : Nat)
    (hcard : k*k < xs.length) :
    ∃ ys : List Nat, (∀ i ∈ ys, i ∈ xs) ∧ k < ys.length ∧
      (ys.Pairwise (fun i j => posA i < posA j ∧ i < j) ∨
       ys.Pairwise (fun i j => posA i < posA j ∧ j < i)) := by
  classical
  by_cases h : ∃ ys : List Nat, (∀ i ∈ ys, i ∈ xs) ∧ k < ys.length ∧
      (ys.Pairwise (fun i j => posA i < posA j ∧ i < j) ∨
       ys.Pairwise (fun i j => posA i < posA j ∧ j < i))
  · exact h
  · have hb1 : ∀ ys : List Nat, (∀ i ∈ ys, i ∈ xs) → ys.Pairwise (fun i j => posA i < posA j ∧ i < j) → ys.length ≤ k := by
      intro ys hy hp
      by_cases hh : ys.length ≤ k
      · exact hh
      · exact False.elim (h ⟨ys,hy,by omega,Or.inl hp⟩)
    have hb2 : ∀ ys : List Nat, (∀ i ∈ ys, i ∈ xs) → ys.Pairwise (fun i j => posA i < posA j ∧ j < i) → ys.length ≤ k := by
      intro ys hy hp
      by_cases hh : ys.length ≤ k
      · exact hh
      · exact False.elim (h ⟨ys,hy,by omega,Or.inr hp⟩)
    obtain ⟨f,hf,hrf⟩ := rank_partition (fun i => i ∈ xs) (fun i j => posA i < posA j ∧ i < j) k
      (fun a b c h1 h2 => ⟨Nat.lt_trans h1.1 h2.1,Nat.lt_trans h1.2 h2.2⟩) hb1
    obtain ⟨g,hg,hrg⟩ := rank_partition (fun i => i ∈ xs) (fun i j => posA i < posA j ∧ j < i) k
      (fun a b c h1 h2 => ⟨Nat.lt_trans h1.1 h2.1,Nat.lt_trans h2.2 h1.2⟩) hb2
    have hlen := count_by_code2 xs f g k k hn hf hg (by
      intro i hi j hj ef eg
      rcases Nat.lt_trichotomy (posA i) (posA j) with hp | hp | hp
      · rcases Nat.lt_trichotomy i j with hij | hij | hij
        · have hh := hrf i j hi hj ⟨hp,hij⟩; omega
        · exact hij
        · have hh := hrg i j hi hj ⟨hp,hij⟩; omega
      · exact hinj i hi j hj hp
      · rcases Nat.lt_trichotomy j i with hij | hij | hij
        · have hh := hrf j i hj hi ⟨hp,hij⟩; omega
        · exact hij.symm
        · have hh := hrg j i hj hi ⟨hp,hij⟩; omega)
    omega

structure ChildData where
  initEdges : List Edge
  last : Edge
  cut : Nat
  deriving Inhabited

def childEdges (d : ChildData) : List Edge := d.initEdges ++ [d.last]
def validChild (G : List Edge) (pos : Nat → Nat) (k : Nat) (d : ChildData) : Prop :=
  (∀ e ∈ childEdges d, e ∈ G) ∧ (∀ e ∈ childEdges d, active pos d.cut e) ∧
  (childEdges d).Pairwise (desc pos) ∧ (childEdges d).length = k

def anchored (G : List Edge) (pos : Nat → Nat) (k r : Nat) : Prop :=
  ∃ d : ChildData, validChild G pos k d ∧ right pos d.last = pos r

private theorem last_mem_child (d : ChildData) : d.last ∈ childEdges d := by simp [childEdges]

private theorem child_right_le {G : List Edge} {pos : Nat → Nat} {k : Nat} {d : ChildData}
    (hv : validChild G pos k d) (e : Edge) (he : e ∈ childEdges d) : right pos e ≤ right pos d.last := by
  rcases List.mem_append.mp he with h | h
  · have hh := (List.pairwise_append.mp hv.2.2.1).2.2 e h d.last (by simp)
    exact Nat.le_of_lt hh.1
  · have hh : e = d.last := List.mem_singleton.mp h
    simp [hh]

/-- The anchor argument can use any common cut of each child inversion, not
necessarily the earliest right endpoint. Either one child cut is at/after the
anchor's left endpoint, or all last edges are active at that endpoint. -/
theorem anchor_combine {G : List Edge} {pos : Nat → Nat} {k r : Nat}
    (anchor : Edge) (ha : anchor ∈ G) (hr : right pos anchor = pos r)
    (hvalid : left pos anchor < right pos anchor)
    (ds : List ChildData) (hlen : ds.length = k)
    (hv : ∀ d ∈ ds, validChild G pos k d ∧
       left pos anchor < right pos d.last ∧ right pos d.last < right pos anchor ∧
       ∀ e ∈ childEdges d, anchor.w < e.w)
    (hp : (ds.map ChildData.last).Pairwise (desc pos)) : anchored G pos (k+1) r := by
  classical
  by_cases h : ∃ d ∈ ds, left pos anchor ≤ d.cut
  · obtain ⟨d,hd,hcut⟩ := h
    have hh := hv d hd
    refine ⟨⟨childEdges d,anchor,d.cut⟩, ?_, hr⟩
    unfold validChild childEdges at *
    refine ⟨?_,?_,?_,by have hh' := hh.1.2.2.2; simp at hh' ⊢; omega⟩
    · intro e he
      rcases List.mem_append.mp he with hm | hm
      · exact hh.1.1 e hm
      · simpa using (List.mem_singleton.mp hm ▸ ha)
    · intro e he
      rcases List.mem_append.mp he with hm | hm
      · exact hh.1.2.1 e hm
      · have heq : e = anchor := List.mem_singleton.mp hm
        subst e
        have hca := (hh.1.2.1 d.last (by simp)).2
        exact ⟨hcut,Nat.lt_trans hca hh.2.2.1⟩
    · rw [List.pairwise_append]
      refine ⟨hh.1.2.2.1,by simp,?_⟩
      intro e he f hf
      have heq : f = anchor := List.mem_singleton.mp hf
      subst f
      exact ⟨Nat.lt_of_le_of_lt (child_right_le (G:=G) (k:=k) (d:=d) hh.1 e he) hh.2.2.1,hh.2.2.2 e he⟩
  · refine ⟨⟨ds.map ChildData.last,anchor,left pos anchor⟩, ?_, hr⟩
    unfold validChild childEdges
    refine ⟨?_,?_,?_,by simp [hlen]⟩
    · intro e he
      rcases List.mem_append.mp he with hm | hm
      · obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hm
        exact (hv d hd).1.1 _ (last_mem_child d)
      · simpa using (List.mem_singleton.mp hm ▸ ha)
    · intro e he
      rcases List.mem_append.mp he with hm | hm
      · obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hm
        have hh := hv d hd
        have hcut : d.cut < left pos anchor := by
          by_cases hle : left pos anchor ≤ d.cut
          · exact False.elim (h ⟨d,hd,hle⟩)
          · omega
        have hactive := hh.1.2.1 _ (last_mem_child d)
        exact ⟨Nat.le_trans hactive.1 (Nat.le_of_lt hcut),hh.2.1⟩
      · have heq : e = anchor := List.mem_singleton.mp hm
        subst e
        exact ⟨Nat.le_refl _,hvalid⟩
    · rw [List.pairwise_append]
      refine ⟨hp,by simp,?_⟩
      intro e he f hf
      have heq : f = anchor := List.mem_singleton.mp hf
      subst f
      obtain ⟨d,hd,rfl⟩ := List.mem_map.mp he
      exact ⟨(hv d hd).2.2.1,(hv d hd).2.2.2 _ (last_mem_child d)⟩


private theorem ll_nodup (pos : Nat → Nat) (r s L : Nat) : (llIndices pos r s L).Nodup :=
  ndup_filter List.nodup_range _

private theorem rootA_left {pos : Nat → Nat} {r s w i : Nat} (h : pos (aVert s i) < pos r) :
    left pos (eA r s w i) = pos (aVert s i) ∧ right pos (eA r s w i) = pos r := by
  simp [left,right,eA,Nat.min_eq_right (Nat.le_of_lt h),Nat.max_eq_left (Nat.le_of_lt h)]

private theorem rootB_left {pos : Nat → Nat} {r s w d i : Nat} (h : pos (bVert s i) < pos r) :
    left pos (eB r s w d i) = pos (bVert s i) ∧ right pos (eB r s w d i) = pos r := by
  simp [left,right,eB,Nat.min_eq_right (Nat.le_of_lt h),Nat.max_eq_left (Nat.le_of_lt h)]

private theorem internal_heavierA {L s r w i : Nat} (hi : i < L*L) :
    (eA r s w i).w < (eC s w L i).w := by simp [eA,eC]; omega
private theorem internal_heavierB {L s r w i : Nat} (hi : i < L*L) :
    (eB r s w (L*L) i).w < (eC s w L i).w := by simp [eB,eC]; omega

theorem base_anchor {G : List Edge} {pos : Nat → Nat} {q r s w L : Nat}
    (hpos : Function.Injective pos) (hrs : r < s) (hbounded : bounded G pos q)
    (hw : windIncluded G r s w L) (hL : L = 2*(q*q+q*q*q)+1) : anchored G pos 2 r := by
  have hll := windmill_forcing hpos hrs hbounded hw hL
  have hex : ∃ i, i ∈ llIndices pos r s L := by
    cases he : llIndices pos r s L with
    | nil => rw [he] at hll; simp at hll; omega
    | cons i is => exact ⟨i,by simp [he]⟩
  obtain ⟨i,hi⟩ := hex
  obtain ⟨hid,ha,hb⟩ := ll_mem.mp hi
  have hne : pos (aVert s i) ≠ pos (bVert s i) := by
    intro h; have h' := hpos h; unfold aVert bVert at h'; omega
  have hm := hw i hid
  by_cases hab : pos (aVert s i) < pos (bVert s i)
  · have hc := internal_ab (w:=w) (L:=L) hab
    have hA := rootA_left (w:=w) ha
    refine ⟨⟨[eC s w L i],eA r s w i,pos (aVert s i)⟩, ?_, hA.2⟩
    unfold validChild childEdges
    simp only [List.singleton_append,List.mem_cons,List.mem_nil_iff,or_false,List.length_cons,List.length_nil]
    refine ⟨?_,?_,?_,by trivial⟩
    · intro e he; rcases he with he | he <;> subst e
      · exact hm.2.2
      · exact hm.1
    · intro e he; rcases he with he | he <;> subst e
      · exact ⟨by simp [hc.1],by rw [hc.2]; exact hab⟩
      · exact ⟨by simp [hA.1],by rw [hA.2]; exact ha⟩
    · simp [List.pairwise_cons,desc,hc.2,hA.2,hb,internal_heavierA (s:=s) (r:=r) (w:=w) hid]
  · have hba : pos (bVert s i) < pos (aVert s i) := by omega
    have hc := internal_ba (w:=w) (L:=L) hba
    have hB := rootB_left (w:=w) (d:=L*L) hb
    refine ⟨⟨[eC s w L i],eB r s w (L*L) i,pos (bVert s i)⟩, ?_, hB.2⟩
    unfold validChild childEdges
    simp only [List.singleton_append,List.mem_cons,List.mem_nil_iff,or_false,List.length_cons,List.length_nil]
    refine ⟨?_,?_,?_,by trivial⟩
    · intro e he; rcases he with he | he <;> subst e
      · exact hm.2.2
      · exact hm.2.1
    · intro e he; rcases he with he | he <;> subst e
      · exact ⟨by simp [hc.1],by rw [hc.2]; exact hba⟩
      · exact ⟨by simp [hB.1],by rw [hB.2]; exact hb⟩
    · simp [List.pairwise_cons,desc,hc.2,hB.2,ha,internal_heavierB (s:=s) (r:=r) (w:=w) hid]

def bandIndex (d i : Nat) (rev : Bool) : Nat := if rev then 2*d-1-i else i

def bandLow (w L span i : Nat) (rev : Bool) : Nat := w+3*(L*L)+bandIndex (L*L) i rev*span

theorem bandIndex_bound {d i : Nat} (hi : i < d) (rev : Bool) : bandIndex d i rev < 2*d := by
  cases rev <;> simp [bandIndex] <;> omega

private theorem band_separated {w L span i j : Nat} {rev : Bool}
    (h : bandIndex (L*L) j rev < bandIndex (L*L) i rev) :
    bandLow w L span j rev + span ≤ bandLow w L span i rev := by
  have hh := Nat.mul_le_mul_right span (show bandIndex (L*L) j rev+1 ≤ bandIndex (L*L) i rev by omega)
  simp [bandLow,Nat.add_mul] at *
  omega

private theorem exact_monotone_selection {pos : Nat → Nat} {r s L k : Nat}
    (hpos : Function.Injective pos) (hcard : k*k < (llIndices pos r s L).length) :
    ∃ (rev : Bool) (ys : List Nat), ys.length = k+1 ∧ (∀ i ∈ ys, i ∈ llIndices pos r s L) ∧
      ys.Pairwise (fun i j => pos (aVert s i) < pos (aVert s j) ∧ bandIndex (L*L) j rev < bandIndex (L*L) i rev) := by
  obtain ⟨ys,hy,hyl,hp⟩ := monotone_selection (ll_nodup pos r s L) (fun i => pos (aVert s i))
    (fun i hi j hj he => by have h := hpos he; unfold aVert at h; omega) k hcard
  let zs := ys.take (k+1)
  have hzlen : zs.length = k+1 := by simp [zs,List.length_take,Nat.min_eq_left (show k+1 ≤ ys.length by omega)]
  have hmem : ∀ i ∈ zs, i ∈ llIndices pos r s L := fun i hi => hy i (List.mem_of_mem_take hi)
  rcases hp with hp | hp
  · refine ⟨true,zs,hzlen,hmem,?_⟩
    have hp' : zs.Pairwise (fun i j => pos (aVert s i) < pos (aVert s j) ∧ i < j) := hp.sublist (List.take_sublist (k+1) ys)
    rw [List.pairwise_iff_getElem] at hp' ⊢
    intro i j hi hj hij
    have h := hp' i j hi hj hij
    have hb := (ll_mem.mp (hmem _ (List.getElem_mem hj))).1
    exact ⟨h.1,by simp [bandIndex]; omega⟩
  · refine ⟨false,zs,hzlen,hmem,?_⟩
    exact (hp.sublist (List.take_sublist (k+1) ys)).imp (fun h => ⟨h.1,by simpa [bandIndex] using h.2⟩)

/-- The full recursive amplification step: both lanes are required, one is
selected from the monotone anchor list. Child certificates can be restricted
from any larger graph, and all their edge weights must lie in their assigned
integer band. -/
theorem recursive_anchor {G : List Edge} {pos : Nat → Nat} {q r s w L k span : Nat}
    (hpos : Function.Injective pos) (hrs : r < s) (hbounded : bounded G pos q)
    (hw : windIncluded G r s w L) (hL : L = 2*(q*q+q*q*q)+1) (hk : k ≤ q)
    (hchild : ∀ i < L*L, ∀ rev : Bool, ∃ d : ChildData,
      validChild G pos k d ∧ right pos d.last = pos (aVert s i) ∧
      ∀ e ∈ childEdges d, bandLow w L span i rev < e.w ∧ e.w ≤ bandLow w L span i rev + span) :
    anchored G pos (k+1) r := by
  classical
  have hll := windmill_forcing hpos hrs hbounded hw hL
  have hk2 := Nat.mul_le_mul hk hk
  have hcard : k*k < (llIndices pos r s L).length := by omega
  obtain ⟨rev,ys,hylen,hymem,hyp⟩ := exact_monotone_selection hpos hcard
  cases ys with
  | nil => simp at hylen
  | cons i0 is =>
    have htail : is.length = k := by simp at hylen; omega
    have hp := List.pairwise_cons.mp hyp
    obtain ⟨hi0,ha0,hb0⟩ := ll_mem.mp (hymem i0 (by simp))
    have hA := rootA_left (w:=w) ha0
    let chooseD (i : Nat) : ChildData := if h : i ∈ is then Classical.choose (hchild i (ll_mem.mp (hymem i (by simp [h]))).1 rev) else default
    have spec (i : Nat) (hi : i ∈ is) : validChild G pos k (chooseD i) ∧
        right pos (chooseD i).last = pos (aVert s i) ∧
        ∀ e ∈ childEdges (chooseD i), bandLow w L span i rev < e.w ∧ e.w ≤ bandLow w L span i rev + span := by
      simpa [chooseD,hi] using Classical.choose_spec (hchild i (ll_mem.mp (hymem i (by simp [hi]))).1 rev)
    apply anchor_combine (eA r s w i0) (hw i0 hi0).1 hA.2 (by rw [hA.1,hA.2]; exact ha0) (is.map chooseD) (by simp [htail])
    · intro d hd
      obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hd
      have h := spec i hi
      have hpos' := (hp.1 i hi).1
      have hleft := (ll_mem.mp (hymem i (by simp [hi]))).2.1
      refine ⟨h.1,by rw [hA.1,h.2.1]; exact hpos',by rw [hA.2,h.2.1]; exact hleft,?_⟩
      intro e he
      have hband := (h.2.2 e he).1
      simp [eA,bandLow] at *
      omega
    · rw [List.map_map,List.pairwise_map,List.pairwise_iff_getElem]
      rw [List.pairwise_iff_getElem] at hp
      -- hp has both the head relation and the tail relation; use its latter.
      intro i j hi hj hij
      have htailpair := (List.pairwise_cons.mp hyp).2
      rw [List.pairwise_iff_getElem] at htailpair
      have h := htailpair i j hi hj hij
      have hsI := spec is[i] (List.getElem_mem hi)
      have hsJ := spec is[j] (List.getElem_mem hj)
      refine ⟨by simp [Function.comp_def,hsI.2.1,hsJ.2.1,h.1],?_⟩
      have hbI := (hsI.2.2 (chooseD is[i]).last (last_mem_child _)).1
      have hbJ := (hsJ.2.2 (chooseD is[j]).last (last_mem_child _)).2
      have hsep := band_separated (w:=w) (span:=span) h.2
      simp only [Function.comp_apply]
      omega


/-- An explicit finite graph encoded as a sequence of triangle attachments.
Each triangle adds exactly two fresh vertices and joins them to one old vertex. -/
structure Triangle where
  r : Nat
  a : Nat
  b : Nat
  wa : Nat
  wb : Nat
  wc : Nat
  deriving Repr

def triEdges (t : Triangle) : List Edge := [⟨t.r,t.a,t.wa⟩,⟨t.r,t.b,t.wb⟩,⟨t.a,t.b,t.wc⟩]
def graph (ts : List Triangle) : List Edge := ts.flatMap triEdges

inductive AttachSeq : Nat → List Triangle → Nat → Prop where
  | nil (s : Nat) : AttachSeq s [] s
  | cons {s n : Nat} {t : Triangle} {ts : List Triangle} :
      t.r < s → t.a = s → t.b = s+1 → AttachSeq (s+2) ts n → AttachSeq s (t::ts) n

theorem attach_append {s m n : Nat} {xs ys : List Triangle}
    (hx : AttachSeq s xs m) (hy : AttachSeq m ys n) : AttachSeq s (xs++ys) n := by
  induction hx with
  | nil => exact hy
  | cons hr ha hb _ ih => exact AttachSeq.cons hr ha hb (ih hy)

theorem attach_length {s n : Nat} {ts : List Triangle} (h : AttachSeq s ts n) : n = s+2*ts.length := by
  induction h with
  | nil => simp
  | cons hr ha hb _ ih => simp; omega

theorem attach_vertices {s n : Nat} {ts : List Triangle} (h : AttachSeq s ts n) :
    ∀ e ∈ graph ts, e.u < n ∧ e.v < n ∧ e.u ≠ e.v := by
  induction h with
  | nil => simp [graph]
  | @cons s n t ts hr ha hb h ih =>
    intro e he
    simp only [graph,List.flatMap_cons,List.mem_append] at he
    rcases he with he | he
    · have hlen := attach_length h
      simp [triEdges] at he
      rcases he with he | he | he <;> subst e <;> simp [ha,hb] <;> omega
    · exact ih e he

def unorderedKey (e : Edge) : Nat × Nat := (min e.u e.v,max e.u e.v)

theorem attach_new_endpoint {s n : Nat} {ts : List Triangle} (h : AttachSeq s ts n) :
    ∀ e ∈ graph ts, s ≤ max e.u e.v := by
  induction h with
  | nil => simp [graph]
  | @cons s n t ts hr ha hb h ih =>
    intro e he
    simp only [graph,List.flatMap_cons,List.mem_append] at he
    rcases he with he | he
    · simp [triEdges] at he
      rcases he with he | he | he <;> subst e <;> simp [ha,hb] <;> omega
    · have hh := ih e he
      omega

theorem attach_simple {s n : Nat} {ts : List Triangle} (h : AttachSeq s ts n) :
    ((graph ts).map unorderedKey).Nodup := by
  induction h with
  | nil => simp [graph]
  | @cons s n t ts hr ha hb h ih =>
    simp only [graph,List.flatMap_cons,List.map_append,List.nodup_append]
    have ht : t.r < t.a := by omega
    have ht' : t.r < t.b := by omega
    have hab : t.a < t.b := by omega
    have hkeys : (triEdges t).map unorderedKey = [(t.r,t.a),(t.r,t.b),(t.a,t.b)] := by
      simp [triEdges,unorderedKey,Nat.min_eq_left (Nat.le_of_lt ht),Nat.max_eq_right (Nat.le_of_lt ht),
        Nat.min_eq_left (Nat.le_of_lt ht'),Nat.max_eq_right (Nat.le_of_lt ht'),
        Nat.min_eq_left (Nat.le_of_lt hab),Nat.max_eq_right (Nat.le_of_lt hab)]
    refine ⟨?_,ih,?_⟩
    · rw [hkeys]
      simp [List.nodup_cons]
      omega
    · intro a hma b hmb he
      obtain ⟨e,he',rfl⟩ := List.mem_map.mp hmb
      have hm := attach_new_endpoint h e he'
      subst a
      rw [hkeys] at hma
      simp at hma
      rcases hma with hm' | hm' | hm' <;> have heq := congrArg Prod.snd hm' <;> simp [unorderedKey,ha,hb] at heq <;> omega

theorem graph_append (xs ys : List Triangle) : graph (xs++ys) = graph xs ++ graph ys := by
  simp [graph,List.flatMap_append]

def windTriangle (r s w L i : Nat) : Triangle :=
  ⟨r,aVert s i,bVert s i,(eA r s w i).w,(eB r s w (L*L) i).w,(eC s w L i).w⟩
def windTriangles (r s w L : Nat) : List Triangle := (List.range (L*L)).map (windTriangle r s w L)

private theorem wind_tri_edges (r s w L i : Nat) :
    triEdges (windTriangle r s w L i) = [eA r s w i,eB r s w (L*L) i,eC s w L i] := rfl

private theorem wind_prefix_attach (r s w L N : Nat) (hrs : r < s) :
    AttachSeq s ((List.range N).map (windTriangle r s w L)) (s+2*N) := by
  induction N with
  | zero => simp; exact AttachSeq.nil s
  | succ N ih =>
    rw [List.range_succ,List.map_append]
    have ht : AttachSeq (s+2*N) [windTriangle r s w L N] (s+2*N+2) := by
      apply AttachSeq.cons (by simp [windTriangle]; omega) (by rfl) (by rfl)
      exact AttachSeq.nil _
    have hh := attach_append ih ht
    simpa [Nat.mul_succ,Nat.add_assoc] using hh

theorem wind_attach (r s w L : Nat) (hrs : r < s) :
    AttachSeq s (windTriangles r s w L) (s+2*(L*L)) := wind_prefix_attach r s w L _ hrs

theorem wind_graph_included (r s w L : Nat) : windIncluded (graph (windTriangles r s w L)) r s w L := by
  intro i hi
  have hmem : windTriangle r s w L i ∈ windTriangles r s w L := by
    apply List.mem_map.mpr; exact ⟨i,List.mem_range.mpr hi,rfl⟩
  have sub : ∀ e ∈ triEdges (windTriangle r s w L i), e ∈ graph (windTriangles r s w L) := by
    intro e he; exact List.mem_flatMap.mpr ⟨_,hmem,he⟩
  rw [wind_tri_edges] at sub
  exact ⟨sub _ (by simp),sub _ (by simp),sub _ (by simp)⟩

def WeightRange (G : List Edge) (w span : Nat) : Prop := ∀ e ∈ G, w < e.w ∧ e.w ≤ w+span

theorem wind_range (r s w L : Nat) : WeightRange (graph (windTriangles r s w L)) w (3*(L*L)) := by
  intro e he
  obtain ⟨t,ht,he⟩ := List.mem_flatMap.mp he
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp ht
  have hid := List.mem_range.mp hi
  have hL : 0 < L := by cases L with | zero => simp at hid | succ L => omega
  have hz := zig_bound hL hid
  rw [wind_tri_edges] at he
  simp at he
  rcases he with he | he | he <;> subst e <;> simp [eA,eB,eC] <;> omega

def WeightDistinct (G : List Edge) : Prop := (G.map Edge.w).Nodup

private theorem zig_injective {L i j : Nat} (hL : 0 < L) (he : zig L i = zig L j) : i = j := by
  have hi := Nat.mod_lt i hL
  have hj := Nat.mod_lt j hL
  have hh : code2 (i/L) (L-1-i%L) L = code2 (j/L) (L-1-j%L) L := he
  obtain ⟨hd,hr⟩ := code2_inj (M:=L) (by omega) (by omega) hh
  have hres : i%L = j%L := by omega
  have h1 := Nat.div_add_mod i L
  have h2 := Nat.div_add_mod j L
  rw [hd,hres] at h1
  omega

private theorem wind_prefix_distinct (r s w L N : Nat) (hN : N ≤ L*L) :
    WeightDistinct (graph ((List.range N).map (windTriangle r s w L))) := by
  induction N with
  | zero => simp [WeightDistinct,graph]
  | succ N ih =>
    rw [List.range_succ,List.map_append,graph_append]
    unfold WeightDistinct
    rw [List.map_append,List.nodup_append]
    have hL : 0 < L := by cases L with | zero => simp at hN | succ L => omega
    have hz := zig_bound hL (show N < L*L by omega)
    refine ⟨ih (by omega),?_,?_⟩
    · simp [graph,wind_tri_edges,eA,eB,eC,List.nodup_cons]
      omega
    · intro a ha b hb he
      subst b
      obtain ⟨e,he,rfl⟩ := List.mem_map.mp ha
      obtain ⟨f,hf,hef⟩ := List.mem_map.mp hb
      obtain ⟨tr,htr,hme⟩ := List.mem_flatMap.mp he
      obtain ⟨i,hi,rfl⟩ := List.mem_map.mp htr
      have hil := List.mem_range.mp hi
      have hzi := zig_bound hL (show i < L*L by omega)
      rw [wind_tri_edges] at hme
      simp only [graph,List.map_cons,List.map_nil,List.flatMap_cons,List.flatMap_nil,List.append_nil,wind_tri_edges] at hf
      simp at hme hf
      rcases hme with h | h | h <;> subst e <;> rcases hf with h | h | h <;> subst f <;> simp [eA,eB,eC] at hef
      all_goals try omega
      have hzz : zig L N = zig L i := by omega
      have hni := zig_injective hL hzz
      omega

theorem wind_distinct (r s w L : Nat) : WeightDistinct (graph (windTriangles r s w L)) :=
  wind_prefix_distinct r s w L _ (Nat.le_refl _)

private theorem separated_distinct {xs ys : List Edge} {w m span : Nat}
    (hx : WeightDistinct xs) (hy : WeightDistinct ys)
    (rx : WeightRange xs w m) (ry : WeightRange ys (w+m) span) : WeightDistinct (xs++ys) := by
  unfold WeightDistinct at *
  rw [List.map_append,List.nodup_append]
  refine ⟨hx,hy,?_⟩
  intro a ha b hb he
  obtain ⟨e,he',rfl⟩ := List.mem_map.mp ha
  obtain ⟨f,hf',rfl⟩ := List.mem_map.mp hb
  have h1 := (rx e he').2
  have h2 := (ry f hf').1
  omega

private theorem weight_mono {G H : List Edge} {pos : Nat → Nat} {q : Nat} (hsub : G ⊆ H)
    (h : bounded H pos q) : bounded G pos q := by
  intro xs hxs; exact h xs ⟨fun e he => hsub (hxs.1 e he),hxs.2⟩

private theorem anchored_mono {G H : List Edge} {pos : Nat → Nat} {k r : Nat} (hsub : G ⊆ H)
    (h : anchored G pos k r) : anchored H pos k r := by
  obtain ⟨d,hd,hr⟩ := h
  exact ⟨d,⟨fun e he => hsub (hd.1 e he),hd.2⟩,hr⟩

private theorem attach_blocks (f : Nat → List Triangle) (s step N : Nat)
    (h : ∀ i < N, AttachSeq (s+i*step) (f i) (s+(i+1)*step)) :
    AttachSeq s ((List.range N).flatMap f) (s+N*step) := by
  induction N with
  | zero => simp; exact AttachSeq.nil s
  | succ N ih =>
    rw [List.range_succ,List.flatMap_append]
    simp only [List.flatMap_cons,List.flatMap_nil,List.append_nil]
    exact attach_append (ih (fun i hi => h i (by omega))) (h N (by omega))

private theorem graph_mem_blocks {f : Nat → List Triangle} {N i : Nat} (hi : i < N) :
    graph (f i) ⊆ graph ((List.range N).flatMap f) := by
  intro e he
  obtain ⟨t,ht,he⟩ := List.mem_flatMap.mp he
  exact List.mem_flatMap.mpr ⟨t,List.mem_flatMap.mpr ⟨i,List.mem_range.mpr hi,ht⟩,he⟩

private theorem graph_blocks_range (f : Nat → List Triangle) (N w span : Nat)
    (h : ∀ i < N, WeightRange (graph (f i)) (w+i*span) span) :
    WeightRange (graph ((List.range N).flatMap f)) w (N*span) := by
  intro e he
  obtain ⟨t,ht,he⟩ := List.mem_flatMap.mp he
  obtain ⟨i,hi,ht⟩ := List.mem_flatMap.mp ht
  have hi' := List.mem_range.mp hi
  have hw := h i hi' e (List.mem_flatMap.mpr ⟨t,ht,he⟩)
  have hle := Nat.mul_le_mul_right span (show i+1 ≤ N by omega)
  simp [Nat.add_mul] at hle
  omega

private theorem graph_blocks_distinct (f : Nat → List Triangle) (N w span : Nat)
    (h : ∀ i < N, WeightRange (graph (f i)) (w+i*span) span ∧ WeightDistinct (graph (f i))) :
    WeightDistinct (graph ((List.range N).flatMap f)) := by
  induction N with
  | zero => simp [graph,WeightDistinct]
  | succ N ih =>
    rw [List.range_succ,List.flatMap_append]
    simp only [List.flatMap_cons,List.flatMap_nil,List.append_nil,graph_append]
    exact separated_distinct (ih (fun i hi => h i (by omega))) (h N (by omega)).2
      (graph_blocks_range f N w span (fun i hi => (h i (by omega)).1)) (h N (by omega)).1

private def band_root_index (d : Nat) (b : Nat) : Nat := if b < d then b else 2*d-1-b

private theorem band_root_lt {d b : Nat} (hb : b < 2*d) : band_root_index d b < d := by
  unfold band_root_index; split <;> omega

private theorem band_root_inverse {d i : Nat} (hi : i < d) (rev : Bool) :
    band_root_index d (bandIndex d i rev) = i := by
  cases rev
  · simp [bandIndex,band_root_index,hi]
  · simp only [bandIndex,if_true,band_root_index]
    split <;> omega

def windL (q : Nat) : Nat := 2*(q*q+q*q*q)+1
def windD (q : Nat) : Nat := windL q * windL q

def newVertices (q : Nat) : Nat → Nat
  | 0 => 2*windD q
  | t+1 => 2*windD q+2*windD q*newVertices q t

def weightSpan (q : Nat) : Nat → Nat
  | 0 => 3*windD q
  | t+1 => 3*windD q+2*windD q*weightSpan q t

/-- Strong constructive induction. t=0 is the windmill; the recursive step
uses two children per a-vertex, in distinct increasing/decreasing bands. -/
theorem exists_anchored_cactus (q t r s w : Nat) (hrs : r < s) (ht : t+1 ≤ q) :
    ∃ ts : List Triangle, AttachSeq s ts (s+newVertices q t) ∧
      WeightRange (graph ts) w (weightSpan q t) ∧ WeightDistinct (graph ts) ∧
      ∀ pos : Nat → Nat, Function.Injective pos → bounded (graph ts) pos q → anchored (graph ts) pos (t+2) r := by
  classical
  induction t generalizing r s w with
  | zero =>
    refine ⟨windTriangles r s w (windL q),wind_attach r s w (windL q) hrs,wind_range r s w (windL q),wind_distinct r s w (windL q),?_⟩
    intro pos hpos hbound
    exact base_anchor hpos hrs hbound (wind_graph_included r s w (windL q)) rfl
  | succ t ih =>
    let L := windL q
    let d := windD q
    let step := newVertices q t
    let span := weightSpan q t
    let s0 := s+2*d
    let w0 := w+3*d
    have hd : d = L*L := rfl
    have hroot (b : Nat) (hb : b < 2*d) : aVert s (band_root_index d b) < s0+b*step := by
      have hh := band_root_lt hb
      unfold aVert s0; omega
    let f (b : Nat) : List Triangle := if hb : b < 2*d then
      Classical.choose (ih (aVert s (band_root_index d b)) (s0+b*step) (w0+b*span) (hroot b hb) (by omega)) else []
    have hf (b : Nat) (hb : b < 2*d) :
        AttachSeq (s0+b*step) (f b) (s0+(b+1)*step) ∧
        WeightRange (graph (f b)) (w0+b*span) span ∧ WeightDistinct (graph (f b)) ∧
        ∀ pos : Nat → Nat, Function.Injective pos → bounded (graph (f b)) pos q →
          anchored (graph (f b)) pos (t+2) (aVert s (band_root_index d b)) := by
      simpa [f,hb,step,span,Nat.add_mul,Nat.add_assoc] using
        Classical.choose_spec (ih (aVert s (band_root_index d b)) (s0+b*step) (w0+b*span) (hroot b hb) (by omega))
    let xs := windTriangles r s w L
    let ys := (List.range (2*d)).flatMap f
    have hx : AttachSeq s xs s0 := wind_attach r s w L hrs
    have hy : AttachSeq s0 ys (s0+(2*d)*step) := attach_blocks f s0 step (2*d) (fun b hb => (hf b hb).1)
    have hrx : WeightRange (graph xs) w (3*d) := wind_range r s w L
    have hry : WeightRange (graph ys) w0 ((2*d)*span) := graph_blocks_range f (2*d) w0 span (fun b hb => (hf b hb).2.1)
    refine ⟨xs++ys,?_,?_,?_,?_⟩
    · have hh := attach_append hx hy
      simpa [s0,d,step,newVertices,Nat.add_assoc] using hh
    · intro e he
      rw [graph_append] at he
      rcases List.mem_append.mp he with he | he
      · have hh := hrx e he
        simp [weightSpan,← hd,← show d=windD q by rfl,← show span=weightSpan q t by rfl] at *
        omega
      · have hh := hry e he
        simp [w0,weightSpan,← show d=windD q by rfl,← show span=weightSpan q t by rfl] at *
        omega
    · rw [graph_append]
      exact separated_distinct (wind_distinct r s w L)
        (graph_blocks_distinct f (2*d) w0 span (fun b hb => ⟨(hf b hb).2.1,(hf b hb).2.2.1⟩)) hrx hry
    · intro pos hpos hbound
      have hwind : windIncluded (graph (xs++ys)) r s w L := by
        intro i hi; have hh := wind_graph_included r s w L i hi
        rw [graph_append]; exact ⟨List.mem_append_left _ hh.1,List.mem_append_left _ hh.2.1,List.mem_append_left _ hh.2.2⟩
      have hk : t+2 ≤ q := by omega
      apply recursive_anchor hpos hrs hbound hwind rfl hk (span:=span)
      intro i hi rev
      let b := bandIndex d i rev
      have hb : b < 2*d := bandIndex_bound (show i < d from hi) rev
      have hbi : band_root_index d b = i := band_root_inverse (show i < d from hi) rev
      have sub : graph (f b) ⊆ graph (xs++ys) := by
        intro e he; rw [graph_append]; exact List.mem_append_right _ (graph_mem_blocks hb he)
      obtain ⟨data,hdata,hend⟩ := (hf b hb).2.2.2 pos hpos (weight_mono sub hbound)
      refine ⟨data,⟨fun e he => sub (hdata.1 e he),hdata.2⟩,?_,?_⟩
      · simpa [hbi] using hend
      · intro e he
        exact (hf b hb).2.1 e (hdata.1 e he)


private theorem anchored_inversion {G : List Edge} {pos : Nat → Nat} {k r : Nat} (h : anchored G pos k r) :
    ∃ xs, inversion G pos xs ∧ xs.length = k := by
  obtain ⟨d,hd,_⟩ := h
  exact ⟨childEdges d,⟨hd.1,⟨d.cut,hd.2.1⟩,hd.2.2.1⟩,hd.2.2.2⟩

private theorem take_inversion {G : List Edge} {pos : Nat → Nat} {xs : List Edge} (h : inversion G pos xs) (k : Nat) :
    inversion G pos (xs.take k) := by
  obtain ⟨hm,⟨c,hc⟩,hp⟩ := h
  exact ⟨fun e he => hm e (List.mem_of_mem_take he),⟨c,fun e he => hc e (List.mem_of_mem_take he)⟩,
    hp.sublist (List.take_sublist k xs)⟩

/-- The witness has exactly q+1 pairwise conflicting edges for every injective
rank map, not merely a large chromatic number for a fixed order. -/
theorem cactus_inversion_obstruction (q : Nat) :
    ∃ (n : Nat) (ts : List Triangle), AttachSeq 1 ts n ∧ 0 < ts.length ∧
      (∀ e ∈ graph ts, 0 < e.w) ∧ WeightDistinct (graph ts) ∧
      ∀ pos : Nat → Nat, Function.Injective pos → ∃ xs, inversion (graph ts) pos xs ∧ xs.length = q+1 := by
  classical
  cases q with
  | zero =>
    let t : Triangle := ⟨0,1,2,1,2,3⟩
    refine ⟨3,[t],AttachSeq.cons (by decide) rfl rfl (AttachSeq.nil 3),by decide,?_,by simp [WeightDistinct,graph,triEdges,t],?_⟩
    · intro e he
      simp [graph,triEdges,t] at he
      rcases he with he | he | he <;> subst e <;> decide
    · intro pos hpos
      let e : Edge := ⟨0,1,1⟩
      have hn : pos 0 ≠ pos 1 := fun h => by have h' := hpos h; omega
      have hl : left pos e < right pos e := by simp [left,right,e]; omega
      refine ⟨[e],⟨?_,⟨left pos e,?_⟩,by simp [List.pairwise_cons]⟩,rfl⟩
      · intro f hf; have he := List.mem_singleton.mp hf; subst f; simp [graph,triEdges,e,t]
      · intro f hf; have he := List.mem_singleton.mp hf; subst f; exact ⟨Nat.le_refl _,hl⟩
  | succ q =>
    obtain ⟨ts,ha,hw,hwd,hi⟩ := exists_anchored_cactus (q+1) q 0 1 0 (by decide) (by omega)
    have hL : 0 < windL (q+1) := by unfold windL; omega
    have hd : 0 < windD (q+1) := Nat.mul_pos hL hL
    have hp : 0 < newVertices (q+1) q := by
      cases q <;> simp only [newVertices] at * <;> omega
    have hl := attach_length ha
    refine ⟨1+newVertices (q+1) q,ts,ha,by omega,fun e he => (hw e he).1,hwd,?_⟩
    intro pos hpos
    have hnb : ¬bounded (graph ts) pos (q+1) := by
      intro hb
      obtain ⟨xs,hxs,hlen⟩ := anchored_inversion (hi pos hpos hb)
      have h := hb xs hxs
      omega
    have hex : ∃ xs, inversion (graph ts) pos xs ∧ q+1 < xs.length := by
      by_cases h : ∃ xs, inversion (graph ts) pos xs ∧ q+1 < xs.length
      · exact h
      · exfalso; apply hnb; intro xs hxs
        by_cases hl : xs.length ≤ q+1
        · exact hl
        · exact False.elim (h ⟨xs,hxs,by omega⟩)
    obtain ⟨xs,hxs,hxl⟩ := hex
    refine ⟨xs.take (q+1+1),take_inversion hxs _,?_⟩
    simp [List.length_take,Nat.min_eq_left (show q+1+1 ≤ xs.length by omega)]

/-- A rank permutation of the finite vertex set extends to an injection on
all natural numbers; nothing about the ordering of unused vertices is assumed. -/
def liftOrder {n : Nat} (order : Fin n → Fin n) (v : Nat) : Nat :=
  if h : v < n then (order ⟨v,h⟩).val else v

theorem liftOrder_injective {n : Nat} {order : Fin n → Fin n} (h : Function.Injective order) :
    Function.Injective (liftOrder order) := by
  intro a b hab
  unfold liftOrder at hab
  split at hab <;> split at hab
  · have hh := h (Fin.ext hab)
    exact congrArg Fin.val hh
  · have hh := (order ⟨a,by assumption⟩).isLt
    omega
  · have hh := (order ⟨b,by assumption⟩).isLt
    omega
  · exact hab

def finiteRank {n : Nat} (order : Fin n → Fin n) (v : Nat) : Nat := liftOrder order v

def PQPageAssignment (G : List Edge) (pos : Nat → Nat) (q : Nat) (page : Edge → Fin q) : Prop :=
  ∀ e ∈ G, ∀ f ∈ G, F1 pos e f → page e ≠ page f

/-- Source-level impossibility: a finite connected graph constructed by adding
triangles at one vertex admits no q-page layout for its fixed positive weights,
under any permutation of its vertices. The triangle-attachment certificate is
an explicit combinatorial sufficient condition for outerplanarity. -/
theorem unbounded_outerplanar_PQ (q : Nat) :
    ∃ (n : Nat) (ts : List Triangle), AttachSeq 1 ts n ∧ 0 < ts.length ∧
      (∀ e ∈ graph ts, e.u < n ∧ e.v < n ∧ e.u ≠ e.v ∧ 0 < e.w) ∧
      ((graph ts).map unorderedKey).Nodup ∧ WeightDistinct (graph ts) ∧
      ∀ order : Fin n → Fin n, Function.Injective order →
        ¬∃ page : Edge → Fin q, PQPageAssignment (graph ts) (finiteRank order) q page := by
  obtain ⟨n,ts,ha,hlen,hw,hwd,hi⟩ := cactus_inversion_obstruction q
  refine ⟨n,ts,ha,hlen,?_,attach_simple ha,hwd,?_⟩
  · intro e he
    obtain ⟨hu,hv,hn⟩ := attach_vertices ha e he
    exact ⟨hu,hv,hn,hw e he⟩
  · intro order horder hpage
    obtain ⟨page,hp⟩ := hpage
    have hb := bounded_of_pages (graph ts) (finiteRank order) q (fun e => (page e).val)
      (fun e _ => (page e).isLt)
      (fun e he f hf hF1 hval => hp e he f hf hF1 (Fin.ext hval))
    obtain ⟨xs,hxs,hlen⟩ := hi (finiteRank order) (liftOrder_injective horder)
    have h := hb xs hxs
    omega

#print axioms windmill_forcing
#print axioms recursive_anchor
#print axioms cactus_inversion_obstruction
#print axioms unbounded_outerplanar_PQ

end PQCactus26
