import Std

namespace CarryMonoid66

-- All finite-state lemmas below apply to total backwards transition maps.
def prod (p : Nat → α → α) (i : Nat) : Nat → α → α
  | 0 => id
  | n+1 => fun x => prod p i n (p (i+n) x)

theorem prod_add (p : Nat → α → α) (i n m : Nat) (x : α) :
    prod p i (n+m) x = prod p i n (prod p (i+n) m x) := by
  induction m generalizing x with
  | zero => rfl
  | succ m ih =>
    change prod p i (n+m) (p (i+(n+m)) x) = prod p i n (prod p (i+n) m (p (i+n+m) x))
    rw [ih, Nat.add_assoc]

def reachable (p : Nat → α → α) (i n : Nat) (x : α) : Prop :=
  ∃ y, prod p i n y = x

def live (p : Nat → α → α) (i : Nat) (x : α) : Prop :=
  ∀ n, reachable p i n x

theorem reach_mono (p : Nat → α → α) (i n m : Nat) (h : n ≤ m) (x : α) :
    reachable p i m x → reachable p i n x := by
  rintro ⟨y,hy⟩
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le h
  rw [hk,prod_add] at hy
  exact ⟨_,hy⟩

-- A finite family of thresholds has one common upper bound.
theorem uniform_bound (S : List α) (P : α → Nat → Prop)
    (hm : ∀ a n m, n ≤ m → P a n → P a m)
    (h : ∀ a ∈ S, ∃ n, P a n) :
    ∃ n, ∀ a ∈ S, P a n := by
  induction S with
  | nil => exact ⟨0, by simp⟩
  | cons a S ih =>
    obtain ⟨n,hn⟩ := h a (by simp)
    obtain ⟨m,hm'⟩ := ih (fun b hb => h b (by simp [hb]))
    refine ⟨max n m, ?_⟩
    intro b hb
    rcases List.mem_cons.mp hb with rfl | hb
    · exact hm _ _ _ (Nat.le_max_left _ _) hn
    · exact hm _ _ _ (Nat.le_max_right _ _) (hm' b hb)

-- For a fixed starting depth, the nested image sets stabilize after a
-- finite lookahead.  No uniform bound on lookahead across input words.
theorem live_finite_lookahead (S : List α) (all : ∀ x : α, x ∈ S)
    (p : Nat → α → α) (i : Nat) :
    ∃ n, ∀ x, reachable p i n x ↔ live p i x := by
  classical
  have h : ∀ a ∈ S, ∃ n, reachable p i n a → live p i a := by
    intro a ha
    by_cases hl : live p i a
    · exact ⟨0,fun _ => hl⟩
    · unfold live at hl
      obtain ⟨n,hn⟩ := Classical.not_forall.mp hl
      exact ⟨n,fun hr => False.elim (hn hr)⟩
  obtain ⟨n,hn⟩ := uniform_bound S (fun a n => reachable p i n a → live p i a)
    (fun a n m hnm hh hr => hh (reach_mono p i n m hnm a hr)) h
  exact ⟨n, fun x => ⟨hn x (all x), fun hl => hl n⟩⟩

theorem live_step (S : List α) (all : ∀ x : α, x ∈ S)
    (p : Nat → α → α) (i : Nat) (x : α) :
    live p i x ↔ ∃ y, live p (i+1) y ∧ p i y = x := by
  obtain ⟨n,hn⟩ := live_finite_lookahead S all p (i+1)
  constructor
  · intro hx
    obtain ⟨z,hz⟩ := hx (1+n)
    rw [prod_add] at hz
    exact ⟨prod p (i+1) n z, (hn _).mp ⟨z,rfl⟩, hz⟩
  · rintro ⟨y,hy,rfl⟩ n
    cases n with
    | zero => exact ⟨p i y,rfl⟩
    | succ n =>
      obtain ⟨z,hz⟩ := hy n
      refine ⟨z,?_⟩
      rw [show n+1 = 1+n by omega,prod_add,hz]
      rfl

-- A live state is precisely the value at depth zero of an infinite path.
noncomputable def successor (S : List α) (all : ∀ x : α, x ∈ S)
    (p : Nat → α → α) (i : Nat) (x : {x : α // live p i x}) :
    {y : α // live p (i+1) y} :=
  ⟨Classical.choose ((live_step S all p i x.val).mp x.property),
    (Classical.choose_spec ((live_step S all p i x.val).mp x.property)).1⟩

theorem successor_eq (S : List α) (all : ∀ x : α, x ∈ S)
    (p : Nat → α → α) (i : Nat) (x : {x : α // live p i x}) :
    p i (successor S all p i x).val = x.val :=
  (Classical.choose_spec ((live_step S all p i x.val).mp x.property)).2

noncomputable def live_path (S : List α) (all : ∀ x : α, x ∈ S)
    (p : Nat → α → α) (i : Nat) (x : {x : α // live p i x}) :
    (n : Nat) → {y : α // live p (i+n) y}
  | 0 => x
  | n+1 => successor S all p (i+n) (live_path S all p i x n)

theorem live_path_step (S : List α) (all : ∀ x : α, x ∈ S)
    (p : Nat → α → α) (i : Nat) (x : {x : α // live p i x}) (n : Nat) :
    p (i+n) (live_path S all p i x (n+1)).val = (live_path S all p i x n).val :=
  successor_eq S all p (i+n) _

theorem path_reach (p : Nat → α → α) (i : Nat) (a : Nat → α)
    (ha : ∀ n, p (i+n) (a (n+1)) = a n) (n : Nat) :
    prod p i n (a n) = a 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [prod, ha, ih]

theorem live_iff_path (S : List α) (all : ∀ x : α, x ∈ S)
    (p : Nat → α → α) (i : Nat) (x : α) :
    live p i x ↔ ∃ a : Nat → α, a 0 = x ∧ ∀ n, p (i+n) (a (n+1)) = a n := by
  constructor
  · intro hx
    exact ⟨fun n => (live_path S all p i ⟨x,hx⟩ n).val,rfl,live_path_step S all p i ⟨x,hx⟩⟩
  · rintro ⟨a,rfl,ha⟩ n
    exact ⟨a n,path_reach p i a ha n⟩

-- List of live states in the fixed ambient order.
noncomputable def liveList (S : List α) (p : Nat → α → α) (i : Nat) : List α :=
  S.filter (fun x => @decide (live p i x) (Classical.propDecidable _))

theorem mem_liveList (S : List α) (p : Nat → α → α) (i : Nat) (x : α) :
    x ∈ liveList S p i ↔ x ∈ S ∧ live p i x := by
  simp [liveList]

theorem live_length_mono (S : List α) (all : ∀ x : α, x ∈ S) (nd : S.Nodup)
    (p : Nat → α → α) (i : Nat) :
    (liveList S p i).length ≤ (liveList S p (i+1)).length := by
  have hn : (liveList S p i).Nodup := List.Nodup.sublist List.filter_sublist nd
  have hs : liveList S p i ⊆ (liveList S p (i+1)).map (p i) := by
    intro x hx
    obtain ⟨y,hy,hxy⟩ := (live_step S all p i x).mp ((mem_liveList S p i x).mp hx).2
    exact List.mem_map.mpr ⟨y,(mem_liveList S p (i+1) y).mpr ⟨all y,hy⟩,hxy⟩
  simpa using hn.length_le_of_subset hs

-- A bounded nondecreasing natural sequence is eventually constant.
theorem monotone_stable (f : Nat → Nat) (B : Nat)
    (hb : ∀ i, f i ≤ B) (hm : ∀ i, f i ≤ f (i+1)) :
    ∃ N, ∀ i, N ≤ i → f i = f N := by
  have mono : ∀ i k, f i ≤ f (i+k) := by
    intro i k
    induction k with
    | zero => simp
    | succ k ih => exact Nat.le_trans ih (hm (i+k))
  induction B with
  | zero => exact ⟨0,fun i _ => by have h := hb i; have h0 := hb 0; omega⟩
  | succ B ih =>
    by_cases h : ∃ N, f N = B+1
    · obtain ⟨N,hN⟩ := h
      refine ⟨N,fun i hi => ?_⟩
      obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hi
      have hm' := mono N k
      have hb' := hb (N+k)
      omega
    · apply ih
      intro i
      have hbi := hb i
      have hi : f i ≠ B+1 := fun e => h ⟨i,e⟩
      omega

-- A surjection between finite lists of equal cardinality cannot merge
-- distinct elements of its source (provided the target has no repeats).
theorem equal_card_no_merge {A B : List α} {f : α → α}
    (hA : A.Nodup) (hcard : A.length = B.length)
    (hs : A ⊆ B.map f) :
    ∀ x ∈ B, ∀ y ∈ B, f x = f y → x = y := by
  classical
  intro x hx y hy he
  by_cases hxy : x = y
  · exact hxy
  exfalso
  have hne := hxy
  have hsub : A ⊆ (B.filter (fun z => decide (z ≠ y))).map f := by
    intro a ha
    obtain ⟨z,hz,hza⟩ := List.mem_map.mp (hs ha)
    by_cases hzy : z = y
    · subst z
      exact List.mem_map.mpr ⟨x,List.mem_filter.mpr ⟨hx,by simpa using hne⟩,he.trans hza⟩
    · exact List.mem_map.mpr ⟨z,List.mem_filter.mpr ⟨hz,by simpa using hzy⟩,hza⟩
  have hlen := hA.length_le_of_subset hsub
  rw [List.length_map] at hlen
  have hlt : (B.filter (fun z => decide (z ≠ y))).length < B.length := by
    apply List.length_filter_lt_length_iff_exists.mpr
    exact ⟨y,hy,by simp⟩
  omega

-- A finite universe yields an eventually bijective live-state system.
theorem eventual_injective (S : List α) (all : ∀ x : α, x ∈ S) (nd : S.Nodup)
    (p : Nat → α → α) :
    ∃ N, ∀ i, N ≤ i → ∀ x y, live p (i+1) x → live p (i+1) y →
      p i x = p i y → x = y := by
  obtain ⟨N,hN⟩ := monotone_stable (fun i => (liveList S p i).length) S.length
    (fun _ => List.filter_sublist.length_le) (live_length_mono S all nd p)
  refine ⟨N,?_⟩
  intro i hi x y hx hy he
  have hcard := (hN i hi).trans (hN (i+1) (by omega)).symm
  have hsub : liveList S p i ⊆ (liveList S p (i+1)).map (p i) := by
    intro z hz
    obtain ⟨v,hv,heq⟩ := (live_step S all p i z).mp ((mem_liveList S p i z).mp hz).2
    exact List.mem_map.mpr ⟨v,(mem_liveList S p (i+1) v).mpr ⟨all v,hv⟩,heq⟩
  exact equal_card_no_merge (List.Nodup.sublist List.filter_sublist nd) hcard hsub
    x ((mem_liveList S p (i+1) x).mpr ⟨all x,hx⟩)
    y ((mem_liveList S p (i+1) y).mpr ⟨all y,hy⟩) he

theorem path_live_at (S : List α) (all : ∀ x : α, x ∈ S)
    (p : Nat → α → α) (i : Nat) (a : Nat → α)
    (ha : ∀ n, p (i+n) (a (n+1)) = a n) (n : Nat) :
    live p (i+n) (a n) := by
  apply (live_iff_path S all p (i+n) (a n)).mpr
  refine ⟨fun k => a (n+k),by simp,?_⟩
  intro k
  simpa only [Nat.add_assoc] using ha (n+k)

theorem unique_live_path (S : List α) (all : ∀ x : α, x ∈ S)
    (p : Nat → α → α) (i : Nat)
    (hinj : ∀ k, i ≤ k → ∀ x y, live p (k+1) x → live p (k+1) y →
      p k x = p k y → x = y)
    (a b : Nat → α) (ha : ∀ n, p (i+n) (a (n+1)) = a n)
    (hb : ∀ n, p (i+n) (b (n+1)) = b n) (h0 : a 0 = b 0) : a = b := by
  funext n
  induction n with
  | zero => exact h0
  | succ n ih =>
    apply hinj (i+n) (by omega)
    · exact path_live_at S all p i a ha (n+1)
    · exact path_live_at S all p i b hb (n+1)
    · rw [ha n,hb n,ih]

theorem live_product (S : List α) (all : ∀ x : α, x ∈ S)
    (p : Nat → α → α) (i n : Nat) (x : α) :
    live p i x ↔ ∃ y, live p (i+n) y ∧ prod p i n y = x := by
  induction n with
  | zero =>
    constructor
    · intro h; exact ⟨x,h,rfl⟩
    · rintro ⟨y,h,hy⟩; exact hy ▸ h
  | succ n ih =>
    rw [ih]
    constructor
    · rintro ⟨y,hy,hyx⟩
      obtain ⟨z,hz,hzy⟩ := (live_step S all p (i+n) y).mp hy
      refine ⟨z,hz,?_⟩
      simp only [prod,hzy,hyx]
    · rintro ⟨z,hz,hzx⟩
      exact ⟨p (i+n) z,(live_step S all p (i+n) _).mpr ⟨z,hz,rfl⟩,hzx⟩

-- All possible filters of a finite list form a finite list.
def allFilters : List α → List (List α)
  | [] => [[]]
  | a::S => allFilters S ++ (allFilters S).map (fun l => a::l)

theorem filter_mem_allFilters (S : List α) (f : α → Bool) :
    S.filter f ∈ allFilters S := by
  induction S with
  | nil => simp [allFilters]
  | cons a S ih =>
    simp only [allFilters,List.filter_cons,List.mem_append,List.mem_map]
    split
    · exact Or.inr ⟨_,ih,rfl⟩
    · exact Or.inl ih

theorem finite_repeat (L : List α) (f : Nat → α) (h : ∀ n, f n ∈ L) :
    ∃ i j, i < j ∧ f i = f j := by
  classical
  by_cases hrep : ∃ i j, i < j ∧ f i = f j
  · exact hrep
  exfalso
  have hinj : Function.Injective f := by
    intro i j he
    by_cases hij : i = j
    · exact hij
    by_cases hlt : i < j
    · exact False.elim (hrep ⟨i,j,hlt,he⟩)
    · exact False.elim (hrep ⟨j,i,by omega,he.symm⟩)
  let A := List.ofFn (fun k : Fin (L.length+1) => f k.val)
  have hA : A.Nodup := by
    apply List.nodup_iff_eq_of_getElem_eq.mpr
    intro i j hi hj he
    simp only [A,List.getElem_ofFn] at he
    exact hinj he
  have hsub : A ⊆ L := by
    intro a ha
    obtain ⟨i,hi⟩ := List.mem_ofFn.mp ha
    exact hi ▸ h i.val
  have hlen := hA.length_le_of_subset hsub
  simp [A] at hlen
  omega

-- A long enough block has image exactly the live states, and can be
-- chosen to include a good symbol (e.g. not the maximal base-b digit).
theorem exists_cut (S : List α) (all : ∀ x : α, x ∈ S)
    (p : Nat → α → α) (good : Nat → Prop)
    (hg : ∀ i, ∃ k, i ≤ k ∧ good k) (i : Nat) :
    ∃ j, i < j ∧ (∃ k, i ≤ k ∧ k < j ∧ good k) ∧
      ∀ x, reachable p i (j-i) x ↔ live p i x := by
  obtain ⟨n,hn⟩ := live_finite_lookahead S all p i
  obtain ⟨k,hk,hgk⟩ := hg (i+n)
  refine ⟨k+1,by omega,⟨k,by omega,by omega,hgk⟩,?_⟩
  intro x
  exact ⟨fun h => (hn x).mp (reach_mono p i n (k+1-i) (by omega) x h),fun h => h _⟩

noncomputable def nextCut (S : List α) (all : ∀ x : α, x ∈ S)
    (p : Nat → α → α) (good : Nat → Prop)
    (hg : ∀ i, ∃ k, i ≤ k ∧ good k) (i : Nat) : Nat :=
  Classical.choose (exists_cut S all p good hg i)

theorem nextCut_spec (S : List α) (all : ∀ x : α, x ∈ S)
    (p : Nat → α → α) (good : Nat → Prop)
    (hg : ∀ i, ∃ k, i ≤ k ∧ good k) (i : Nat) :
    let j := nextCut S all p good hg i
    i < j ∧ (∃ k, i ≤ k ∧ k < j ∧ good k) ∧
      ∀ x, reachable p i (j-i) x ↔ live p i x :=
  Classical.choose_spec (exists_cut S all p good hg i)

def cutSeq (f : Nat → Nat) (N : Nat) : Nat → Nat
  | 0 => N
  | n+1 => f (cutSeq f N n)

theorem cutSeq_strict (f : Nat → Nat) (hf : ∀ i, i < f i) (N a b : Nat)
    (hab : a < b) : cutSeq f N a < cutSeq f N b := by
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (Nat.succ_le_of_lt hab)
  subst b
  clear hab
  induction k with
  | zero => exact hf _
  | succ k ih => exact Nat.lt_trans ih (hf _)

-- Main finite-state pumping lemma. The repeat block maps the entire
-- universe onto the common live set and permutes that set. Every true
-- continuation from the cut is unique. The good-symbol condition
-- ensures a canonical fractional expansion when applying this lemma.
theorem periodic_cut (S : List α) (all : ∀ x : α, x ∈ S) (nd : S.Nodup)
    (p : Nat → α → α) (good : Nat → Prop)
    (hg : ∀ i, ∃ k, i ≤ k ∧ good k) :
    ∃ i j, i < j ∧ (∃ k, i ≤ k ∧ k < j ∧ good k) ∧
      (∀ x, reachable p i (j-i) x ↔ live p i x) ∧
      (∀ x, live p i x ↔ live p j x) ∧
      (∀ k, i ≤ k → ∀ x y, live p (k+1) x → live p (k+1) y → p k x = p k y → x = y) := by
  obtain ⟨N,hN⟩ := eventual_injective S all nd p
  let f := nextCut S all p good hg
  let z := cutSeq f N
  have hf : ∀ k, k < f k := fun k => (nextCut_spec S all p good hg k).1
  have hz : ∀ a b, a < b → z a < z b := cutSeq_strict f hf N
  have hmem : ∀ n, liveList S p (z n) ∈ allFilters S :=
    fun _ => filter_mem_allFilters _ _
  obtain ⟨a,b,hab,he⟩ := finite_repeat (allFilters S) (fun n => liveList S p (z n)) hmem
  have hlt := hz a b hab
  have hnext : z (a+1) ≤ z b := by
    by_cases h : a+1 = b
    · exact h ▸ Nat.le_refl _
    · exact Nat.le_of_lt (hz _ _ (by omega))
  have hcut := nextCut_spec S all p good hg (z a)
  change z a < z (a+1) ∧ (∃ k, z a ≤ k ∧ k < z (a+1) ∧ good k) ∧ (∀ x, reachable p (z a) (z (a+1)-z a) x ↔ live p (z a) x) at hcut
  have hge : N ≤ z a := by
    cases a with
    | zero => exact Nat.le_refl _
    | succ a => exact Nat.le_of_lt (hz 0 (a+1) (by omega))
  refine ⟨z a,z b,hlt,?_,?_,?_,?_⟩
  · obtain ⟨k,hka,hkb,hgk⟩ := hcut.2.1
    exact ⟨k,hka,by omega,hgk⟩
  · intro x
    exact ⟨fun hr => (hcut.2.2 x).mp (reach_mono p (z a) (z (a+1)-z a) (z b-z a) (by omega) x hr),fun hl => hl _⟩
  · intro x
    have h1 := mem_liveList S p (z a) x
    have h2 := mem_liveList S p (z b) x
    rw [he] at h1
    exact ⟨fun h => (h2.mp (h1.mpr ⟨all x,h⟩)).2,fun h => (h1.mp (h2.mpr ⟨all x,h⟩)).2⟩
  · intro k hk
    exact hN k (Nat.le_trans hge hk)

-- A backwards path's earlier values are determined by any later value.
theorem path_between (p : Nat → α → α) (a : Nat → α)
    (ha : ∀ n, p n (a (n+1)) = a n) (i j : Nat) (hij : i ≤ j) :
    prod p i (j-i) (a j) = a i := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hij
  rw [show i+k-i = k by omega]
  exact path_reach p i (fun n => a (i+n)) (fun n => ha (i+n)) k

-- Extend a tail path by the uniquely determined finite prefix.
def extend (p : Nat → α → α) (i : Nat) (a : Nat → α) (n : Nat) : α :=
  if n < i then prod p n (i-n) (a 0) else a (n-i)

theorem extend_step (p : Nat → α → α) (i : Nat) (a : Nat → α)
    (ha : ∀ n, p (i+n) (a (n+1)) = a n) :
    ∀ n, p n (extend p i a (n+1)) = extend p i a n := by
  intro n
  by_cases hn : n < i
  · have hi : i-n = 1+(i-(n+1)) := by omega
    by_cases hn1 : n+1 < i
    · simp only [extend,ite_eq_left hn,ite_eq_left hn1]
      rw [hi,prod_add]
      rfl
    · have h1 : i = n+1 := by omega
      subst i
      simp only [extend,ite_eq_left hn,ite_eq_right hn1,Nat.sub_self]
      rw [show n+1-n = 1 by omega]
      rfl
  · simp only [extend,ite_eq_right hn,ite_eq_right (show ¬ n+1 < i by omega)]
    have he : n+1-i = n-i+1 := by omega
    rw [he]
    simpa only [show i+(n-i)=n by omega] using ha (n-i)

def Paths (p : Nat → α → α) := {a : Nat → α // ∀ n, p n (a (n+1)) = a n}

-- Evaluation at a sufficiently late cut is a bijection from all infinite
-- paths to the finite live set, preserving the initial state by prod.
theorem evaluate_paths (S : List α) (all : ∀ x : α, x ∈ S)
    (p : Nat → α → α) (i : Nat)
    (hinj : ∀ k, i ≤ k → ∀ x y, live p (k+1) x → live p (k+1) y →
      p k x = p k y → x = y) :
    (∀ a : Paths p, live p i (a.val i) ∧ prod p 0 i (a.val i) = a.val 0) ∧
    (∀ x, live p i x → ∃ a : Paths p, a.val i = x) ∧
    Function.Injective (fun a : Paths p => a.val i) := by
  refine ⟨?_,?_,?_⟩
  · intro a
    exact ⟨by simpa using path_live_at S all p 0 a.val (fun n => by simpa using a.property n) i,
      by simpa using path_between p a.val a.property 0 i (Nat.zero_le i)⟩
  · intro x hx
    obtain ⟨a,h0,ha⟩ := (live_iff_path S all p i x).mp hx
    refine ⟨⟨extend p i a,extend_step p i a ha⟩,?_⟩
    simpa [extend] using h0
  · intro a b he
    change a.val i = b.val i at he
    apply Subtype.ext
    have ht : (fun n => a.val (i+n)) = (fun n => b.val (i+n)) :=
      unique_live_path S all p i hinj _ _ (fun n => a.property (i+n))
        (fun n => b.property (i+n)) (by simpa using he)
    funext n
    by_cases hn : i ≤ n
    · obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hn
      exact congrFun ht k
    · rw [← path_between p a.val a.property n i (by omega),
          ← path_between p b.val b.property n i (by omega), he]

-- The block chosen by periodic_cut has image T and is a bijection on T.
theorem periodic_block (S : List α) (all : ∀ x : α, x ∈ S) (nd : S.Nodup)
    (p : Nat → α → α) (good : Nat → Prop)
    (hg : ∀ i, ∃ k, i ≤ k ∧ good k) :
    ∃ i j, i < j ∧ (∃ k, i ≤ k ∧ k < j ∧ good k) ∧
      (∀ x, live p i x ↔ ∃ y, prod p i (j-i) y = x) ∧
      (∀ x, live p i x ↔ ∃ y, live p i y ∧ prod p i (j-i) y = x) ∧
      (∀ x y, live p i x → live p i y → prod p i (j-i) x = prod p i (j-i) y → x = y) ∧
      (∀ a : Paths p, live p i (a.val i) ∧ prod p 0 i (a.val i) = a.val 0) ∧
      (∀ x, live p i x → ∃ a : Paths p, a.val i = x) ∧
      Function.Injective (fun a : Paths p => a.val i) := by
  obtain ⟨i,j,hij,hgood,himage,hsame,hinj⟩ := periodic_cut S all nd p good hg
  let G := prod p i (j-i)
  have honto : ∀ x, live p i x ↔ ∃ y, live p i y ∧ G y = x := by
    intro x
    rw [live_product S all p i (j-i) x]
    have hlen : i+(j-i)=j := by omega
    simp only [hlen,G]
    constructor
    · rintro ⟨y,hy,he⟩; exact ⟨y,(hsame y).mpr hy,he⟩
    · rintro ⟨y,hy,he⟩; exact ⟨y,(hsame y).mp hy,he⟩
  have hsub : liveList S p i ⊆ (liveList S p i).map G := by
    intro x hx
    obtain ⟨y,hy,he⟩ := (honto x).mp ((mem_liveList S p i x).mp hx).2
    exact List.mem_map.mpr ⟨y,(mem_liveList S p i y).mpr ⟨all y,hy⟩,he⟩
  have hGinj : ∀ x y, live p i x → live p i y → G x = G y → x = y := by
    intro x y hx hy he
    exact equal_card_no_merge (List.Nodup.sublist List.filter_sublist nd) rfl hsub
      x ((mem_liveList S p i x).mpr ⟨all x,hx⟩)
      y ((mem_liveList S p i y).mpr ⟨all y,hy⟩) he
  obtain ⟨hstart,hsurj,heval⟩ := evaluate_paths S all p i hinj
  exact ⟨i,j,hij,hgood,fun x => (himage x).symm,honto,hGinj,hstart,hsurj,heval⟩

-- For the repeated block, each live boundary state gives exactly one
-- infinite boundary path. This is the finite algebraic justification
-- for replacing the original suffix by a periodic one.
theorem repeated_block_paths (S : List α) (all : ∀ x : α, x ∈ S)
    (G : α → α) (T : α → Prop)
    (himage : ∀ x, T x ↔ ∃ y, G y = x)
    (honto : ∀ x, T x ↔ ∃ y, T y ∧ G y = x)
    (hinj : ∀ x y, T x → T y → G x = G y → x = y) :
    (∀ a : Paths (fun _ => G), T (a.val 0)) ∧
    (∀ x, T x → ∃ a : Paths (fun _ => G), a.val 0 = x) ∧
    Function.Injective (fun a : Paths (fun _ => G) => a.val 0) := by
  have hT : ∀ i x, live (fun _ => G) i x ↔ T x := by
    intro i x
    constructor
    · intro h
      obtain ⟨y,hy⟩ := h 1
      exact (himage x).mpr ⟨y,hy⟩
    · intro hx n
      induction n generalizing x with
      | zero => exact ⟨x,rfl⟩
      | succ n ih =>
        obtain ⟨y,hy,he⟩ := (honto x).mp hx
        obtain ⟨z,hz⟩ := ih y hy
        refine ⟨z,?_⟩
        rw [show n+1=1+n by omega,prod_add]
        have hprod : ∀ m k l (u : α), prod (fun _ => G) k m u = prod (fun _ => G) l m u := by
          intro m k l u
          induction m generalizing u with
          | zero => rfl
          | succ m ih' => exact ih' (G u)
        rw [hprod n (i+1) i, hz]
        exact he
  obtain ⟨ha,hb,hc⟩ := evaluate_paths S all (fun _ => G) 0
    (fun k _ x y hx hy he => hinj x y ((hT _ _).mp hx) ((hT _ _).mp hy) he)
  exact ⟨fun a => (hT 0 _).mp (ha a).1,fun x hx => hb x ((hT 0 _).mpr hx),hc⟩

#print axioms prod_add
#print axioms reach_mono
#print axioms uniform_bound
#print axioms live_finite_lookahead
#print axioms live_step
#print axioms live_iff_path
#print axioms live_length_mono
#print axioms monotone_stable
#print axioms equal_card_no_merge
#print axioms eventual_injective
#print axioms unique_live_path
#print axioms live_product
#print axioms finite_repeat
#print axioms exists_cut
#print axioms periodic_cut
#print axioms extend_step
#print axioms evaluate_paths
#print axioms periodic_block
#print axioms repeated_block_paths
end CarryMonoid66
