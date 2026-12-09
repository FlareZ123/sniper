import IPWUpperAgent7

namespace IPW
universe u
variable {α : Type u} (G : Graph α)

/-- The generic source-style bag-sequence definition. -/
structure PathDecomp (V : VertSet α) where
  N : Nat
  bag : Nat → VertSet α
  inside : ∀ t x, t ≤ N → bag t x → V x
  cover : ∀ x, V x → ∃ t, t ≤ N ∧ bag t x
  edge : ∀ x y, V x → V y → G.adj x y → ∃ t, t ≤ N ∧ bag t x ∧ bag t y
  consecutive : ∀ x a b c, a ≤ b → b ≤ c → c ≤ N → bag a x → bag c x → bag b x

def Model.toDecomp {G : Graph α} {V : VertSet α} (I : Model G V) : PathDecomp G V where
  N := I.N
  bag := I.bag
  inside := fun _ _ _ h => h.1
  cover := by
    intro x hx
    have hv := I.valid x hx
    exact ⟨I.lo x,by omega,hx,Nat.le_refl _,hv.1⟩
  edge := by
    intro x y hx hy ha
    have hvx := I.valid x hx
    have hvy := I.valid y hy
    have he := I.edge x y hx hy ha
    refine ⟨max (I.lo x) (I.lo y),?_,⟨hx,?_,?_⟩,⟨hy,?_,?_⟩⟩ <;> omega
  consecutive := by
    intro x a b c hab hbc hc ha he
    exact ⟨ha.1,Nat.le_trans ha.2.1 hab,Nat.le_trans hbc he.2.2⟩

theorem PathDecomp.endpoints {G : Graph α} {V : VertSet α} (D : PathDecomp G V) (x : α) (hx : V x) :
    ∃ a b : Nat, a ≤ b ∧ b ≤ D.N ∧
      ∀ t, t ≤ D.N → (D.bag t x ↔ a ≤ t ∧ t ≤ b) := by
  obtain ⟨t,ht,htx⟩ := D.cover x hx
  obtain ⟨a,ha,hmin⟩ := Rook.exists_least (fun t => t ≤ D.N ∧ D.bag t x) t ⟨ht,htx⟩
  obtain ⟨c,hc,hmax⟩ := Rook.exists_least
    (fun c => c ≤ D.N ∧ D.bag (D.N-c) x) (D.N-t) ⟨by omega,by simpa [Nat.sub_sub_self ht]⟩
  let b := D.N-c
  have hb : D.bag b x := hc.2
  have hbn : b ≤ D.N := by dsimp [b]; omega
  have hall : ∀ t, t ≤ D.N → D.bag t x → a ≤ t ∧ t ≤ b := by
    intro t ht hv
    constructor
    · by_cases h : a ≤ t
      · exact h
      · exact False.elim (hmin t (by omega) ⟨ht,hv⟩)
    · by_cases h : t ≤ b
      · exact h
      · exfalso
        apply hmax (D.N-t) (by dsimp [b] at h; omega)
        exact ⟨by omega,by simpa [Nat.sub_sub_self ht] using hv⟩
  refine ⟨a,b,(hall a ha.1 ha.2).2,hbn,?_⟩
  intro t ht
  exact ⟨hall t ht,fun h => D.consecutive x a t b h.1 h.2 hbn ha.2 hb⟩

theorem PathDecomp.has_model {G : Graph α} {V : VertSet α} (D : PathDecomp G V) :
    ∃ I : Model G V, I.N = D.N ∧ ∀ t, t ≤ D.N → I.bag t = D.bag t := by
  classical
  have hex : ∀ x : α, ∃ ab : Nat × Nat, V x →
      ab.1 ≤ ab.2 ∧ ab.2 ≤ D.N ∧
      ∀ t, t ≤ D.N → (D.bag t x ↔ ab.1 ≤ t ∧ t ≤ ab.2) := by
    intro x
    by_cases hx : V x
    · obtain ⟨a,b,ha,hb,h⟩ := D.endpoints x hx
      exact ⟨(a,b),fun _ => ⟨ha,hb,h⟩⟩
    · exact ⟨(0,0),fun h => False.elim (hx h)⟩
  let e : α → Nat × Nat := fun x => Classical.choose (hex x)
  have he : ∀ x, V x → (e x).1 ≤ (e x).2 ∧ (e x).2 ≤ D.N ∧
      ∀ t, t ≤ D.N → (D.bag t x ↔ (e x).1 ≤ t ∧ t ≤ (e x).2) :=
    fun x => Classical.choose_spec (hex x)
  let I : Model G V := {
    N := D.N
    lo := fun x => (e x).1
    hi := fun x => (e x).2
    valid := fun x hx => ⟨(he x hx).1,(he x hx).2.1⟩
    edge := by
      intro x y hx hy ha
      obtain ⟨t,ht,hxt,hyt⟩ := D.edge x y hx hy ha
      have h1 := ((he x hx).2.2 t ht).1 hxt
      have h2 := ((he y hy).2.2 t ht).1 hyt
      omega }
  refine ⟨I,rfl,?_⟩
  intro t ht
  funext x
  apply propext
  constructor
  · intro hx
    exact ((he x hx.1).2.2 t ht).2 hx.2
  · intro hx
    have hv := D.inside t x ht hx
    exact ⟨hv,((he x hv).2.2 t ht).1 hx⟩

def SourceRankLE : Nat → VertSet α → Prop
  | 0, V => Clique G V
  | n+1, V => Clique G V ∨ ∃ D : PathDecomp G V, ∀ t, t ≤ D.N → SourceRankLE n (D.bag t)

theorem source_equiv (n : Nat) (V : VertSet α) : SourceRankLE G n V ↔ RankLE G n V := by
  induction n generalizing V with
  | zero => rfl
  | succ n ih =>
    constructor
    · intro h
      rcases h with hc | ⟨D,hD⟩
      · exact Or.inl hc
      · obtain ⟨I,hN,hI⟩ := D.has_model
        refine Or.inr ⟨I,?_⟩
        intro t ht
        have ht' : t ≤ D.N := by simpa [hN] using ht
        rw [hI t ht']
        exact (ih _).1 (hD t ht')
    · intro h
      rcases h with hc | ⟨I,hI⟩
      · exact Or.inl hc
      · exact Or.inr ⟨I.toDecomp,fun t ht => (ih _).2 (hI t ht)⟩

/-- Exact source rank and chromatic number are expressed as least-value
    properties, rather than a potentially noncomputable numeric minimizer. -/
def ExactRank (n : Nat) (V : VertSet α) : Prop :=
  SourceRankLE G n V ∧ ∀ m, m < n → ¬ SourceRankLE G m V

def ExactChi (k : Nat) (V : VertSet α) : Prop :=
  (∃ c : α → Nat, Proper G V c k) ∧ ∀ q c, Proper G V c q → k ≤ q

theorem source_rank_up (a b : Nat) (V : VertSet α) (h : a ≤ b) :
    SourceRankLE G a V → SourceRankLE G b V := by
  intro ha
  exact (source_equiv G b V).2 (rank_up G a b V h ((source_equiv G a V).1 ha))

/-- Universal upper bound in the literal bag-sequence semantics. -/
theorem source_color_bound (l : List α) (c : α → Nat) (k : Nat) (hk : 2 ≤ k)
    (hc : Proper G (fun x => x ∈ l) c k) :
    SourceRankLE G (3*k/2-1) (fun x => x ∈ l) := by
  have h := color_bound G l c k hk hc
  have he := Rook.L_formula hk
  change k+(k-2)/2 = 3*k/2-1 at he
  rw [← he]
  exact (source_equiv G _ _).2 h

/-- Rook complement, now instantiated in the general simple-graph type. -/
def rookGraph : Graph Rook.Vertex where
  adj := Rook.Adj
  symm := fun h => ⟨h.1.symm,h.2.symm⟩
  loopless := fun _ h => h.1 rfl

theorem rook_rank_bridge (n : Nat) (V : Rook.VertSet) :
    RankLE rookGraph n V ↔ Rook.RankLE n V := by
  induction n generalizing V with
  | zero => rfl
  | succ n ih =>
    constructor
    · intro h
      rcases h with hc | ⟨I,hI⟩
      · exact Or.inl hc
      · let J : Rook.Model V := {
          N := I.N, lo := I.lo, hi := I.hi, valid := I.valid, edge := I.edge }
        exact Or.inr ⟨J,fun t ht => (ih _).1 (hI t ht)⟩
    · intro h
      rcases h with hc | ⟨I,hI⟩
      · exact Or.inl hc
      · let J : Model rookGraph V := {
          N := I.N, lo := I.lo, hi := I.hi, valid := I.valid, edge := I.edge }
        exact Or.inr ⟨J,fun t ht => (ih _).2 (hI t ht)⟩

def rectList (k s : Nat) : List Rook.Vertex :=
  (List.range k).flatMap (fun i => (List.range s).map (fun a => (i,a)))

theorem rectList_mem (k s : Nat) (x : Rook.Vertex) : x ∈ rectList k s ↔ Rook.Rect k s x := by
  constructor
  · intro hx
    obtain ⟨i,hi,hx⟩ := List.mem_flatMap.mp hx
    obtain ⟨a,ha,he⟩ := List.mem_map.mp hx
    subst x
    exact ⟨List.mem_range.mp hi,List.mem_range.mp ha⟩
  · intro hx
    apply List.mem_flatMap.mpr
    exact ⟨x.1,List.mem_range.mpr hx.1,List.mem_map.mpr ⟨x.2,List.mem_range.mpr hx.2,Prod.ext rfl rfl⟩⟩

theorem rectList_set (k s : Nat) : (fun x => x ∈ rectList k s) = Rook.Rect k s := by
  funext x
  exact propext (rectList_mem k s x)

theorem rook_exact_chi (k s : Nat) (hs : k ≤ s) : ExactChi rookGraph k (Rook.Rect k s) := by
  exact ⟨⟨Prod.fst,Rook.rook_row_coloring k s⟩,fun q c hc => Rook.rook_coloring_lower k s q hs c hc⟩

theorem rook_upper (k s : Nat) (hk : 2 ≤ k) :
    SourceRankLE rookGraph (Rook.L k) (Rook.Rect k s) := by
  have hc : Proper rookGraph (fun x => x ∈ rectList k s) Prod.fst k := by
    rw [rectList_set]
    exact Rook.rook_row_coloring k s
  have h := source_color_bound rookGraph (rectList k s) Prod.fst k hk hc
  rw [rectList_set,← Rook.L_formula hk] at h
  exact h

/-- Exact deterministic companion, with the original finite threshold. -/
theorem rook_exact (k s : Nat) (hk : 3 ≤ k) (hs : 2*Rook.L k-2 ≤ s) :
    ExactRank rookGraph (Rook.L k) (Rook.Rect k s) ∧ ExactChi rookGraph k (Rook.Rect k s) := by
  have hks : k ≤ s := by
    have hL : k ≤ Rook.L k := by unfold Rook.L; omega
    omega
  refine ⟨⟨rook_upper k s (by omega),?_⟩,rook_exact_chi k s hks⟩
  intro m hm hr
  have h := source_rank_up rookGraph m (Rook.L k-1) (Rook.Rect k s) (by omega) hr
  exact Rook.rook_lower k s hk hs ((rook_rank_bridge _ _).1 ((source_equiv rookGraph _ _).1 h))

theorem rook_exact_two (s : Nat) (hs : 3 ≤ s) :
    ExactRank rookGraph 2 (Rook.Rect 2 s) ∧ ExactChi rookGraph 2 (Rook.Rect 2 s) := by
  refine ⟨⟨rook_upper 2 s (by decide),?_⟩,rook_exact_chi 2 s (by omega)⟩
  intro m hm hr
  have h := source_rank_up rookGraph m 1 (Rook.Rect 2 s) (by omega) hr
  exact Rook.rook_lower_two s hs ((rook_rank_bridge _ _).1 ((source_equiv rookGraph _ _).1 h))

/-- A witness for every k >= 2. Thus the exact maximum at chromatic number k
    is the upper bound proved for all finite simple graphs. -/
theorem sharp_chromatic_witness (k : Nat) (hk : 2 ≤ k) :
    ∃ s, ExactRank rookGraph (3*k/2-1) (fun x => x ∈ rectList k s) ∧
      ExactChi rookGraph k (fun x => x ∈ rectList k s) := by
  by_cases he : k = 2
  · subst k
    refine ⟨3,?_⟩
    rw [rectList_set]
    exact rook_exact_two 3 (by decide)
  · refine ⟨2*Rook.L k-2,?_⟩
    rw [rectList_set,← Rook.L_formula hk]
    exact rook_exact k _ (by omega) (by omega)

/-- The sharp coefficient cannot be replaced by any smaller nonnegative
    rational a/b. The proof uses exact arithmetic, not asymptotic numerics. -/
theorem no_rational_improvement (a b : Nat) (hb : 0 < b) (h : 2*a < 3*b) :
    ∃ k s n, 2 ≤ k ∧ ExactRank rookGraph n (fun x => x ∈ rectList k s) ∧
      ExactChi rookGraph k (fun x => x ∈ rectList k s) ∧ a*k < b*n := by
  let m := b+1
  let k := 2*m
  let n := 3*m-1
  have hk : 2 ≤ k := by dsimp [k,m]; omega
  have hn : 3*k/2-1 = n := by dsimp [k,n]; omega
  obtain ⟨s,hs,hc⟩ := sharp_chromatic_witness k hk
  rw [hn] at hs
  refine ⟨k,s,n,hk,hs,hc,?_⟩
  have hmul := Nat.mul_le_mul_right m (show 2*a+1 ≤ 3*b by omega)
  rw [Nat.add_mul,Nat.one_mul] at hmul
  have hleft : a*k = (2*a)*m := by simp [k,Nat.mul_comm,Nat.mul_left_comm]
  have hright : b*n+b = (3*b)*m := by
    have he : n+1 = 3*m := by dsimp [n]; omega
    calc
      b*n+b = b*(n+1) := by simp [Nat.mul_add]
      _ = b*(3*m) := by rw [he]
      _ = (3*b)*m := by simp [Nat.mul_comm,Nat.mul_left_comm]
  have hm : b < m := by dsimp [m]; omega
  omega


/-- The one-color case, stated with the same finite-list hypotheses. -/
theorem source_one_color_bound (l : List α) (c : α → Nat)
    (hc : Proper G (fun x => x ∈ l) c 1) : SourceRankLE G 1 (fun x => x ∈ l) := by
  classical
  let idx : α → Nat := fun x => l.idxOf x
  apply (source_equiv G 1 _).2
  apply one_color_bound G _ c hc (l.length+1) idx (by omega)
  · intro x hx
    have he := List.idxOf_lt_length_iff.mpr hx
    dsimp [idx]; omega
  · intro x y hx hy he
    have hx' : l.idxOf x < l.length := List.idxOf_lt_length_iff.mpr hx
    have hy' : l.idxOf y < l.length := List.idxOf_lt_length_iff.mpr hy
    have h1 : l[l.idxOf x]? = some x := by rw [List.getElem?_eq_getElem hx', List.getElem_idxOf hx']
    have h2 : l[l.idxOf y]? = some y := by rw [List.getElem?_eq_getElem hy', List.getElem_idxOf hy']
    change l.idxOf x = l.idxOf y at he
    rw [he,h2] at h1
    exact Option.some.inj h1.symm

theorem rook_exact_one : ExactRank rookGraph 1 (Rook.Rect 1 2) ∧ ExactChi rookGraph 1 (Rook.Rect 1 2) := by
  have hc : Proper rookGraph (fun x => x ∈ rectList 1 2) Prod.fst 1 := by
    rw [rectList_set]
    exact Rook.rook_row_coloring 1 2
  have h := source_one_color_bound rookGraph (rectList 1 2) Prod.fst hc
  rw [rectList_set] at h
  refine ⟨⟨h,?_⟩,rook_exact_chi 1 2 (by decide)⟩
  intro m hm hr
  have he : m = 0 := by omega
  subst m
  have hadj := hr (0,0) (0,1) (by unfold Rook.Rect; decide : Rook.Rect 1 2 (0,0))
    (by unfold Rook.Rect; decide : Rook.Rect 1 2 (0,1)) (by decide : (0,0) ≠ (0,1))
  exact hadj.1 rfl

def MaxDepth (k : Nat) : Nat := if k = 1 then 1 else 3*k/2-1

/-- All positive chromatic numbers: universal upper bound, plus an explicit
    finite graph of exactly that rank and chromatic number. This states the
    exact extremal value without presupposing existence of a numerical maximum. -/
theorem exact_chromatic_maximum (k : Nat) (hk : 0 < k) :
    (∀ (H : Graph α) (l : List α), ExactChi H k (fun x => x ∈ l) →
       SourceRankLE H (MaxDepth k) (fun x => x ∈ l)) ∧
    (∃ s, ExactRank rookGraph (MaxDepth k) (fun x => x ∈ rectList k s) ∧
       ExactChi rookGraph k (fun x => x ∈ rectList k s)) := by
  by_cases he : k = 1
  · subst k
    constructor
    · intro H l hc
      obtain ⟨c,hc⟩ := hc.1
      exact source_one_color_bound H l c hc
    · refine ⟨2,?_⟩
      rw [rectList_set]
      exact rook_exact_one
  · constructor
    · intro H l hc
      obtain ⟨c,hc⟩ := hc.1
      simpa [MaxDepth,he] using source_color_bound H l c k (by omega) hc
    · simpa [MaxDepth,he] using sharp_chromatic_witness k (by omega)

end IPW
#print axioms IPW.source_equiv
#print axioms IPW.source_color_bound
#print axioms IPW.rook_exact
#print axioms IPW.rook_exact_two
#print axioms IPW.sharp_chromatic_witness
#print axioms IPW.no_rational_improvement

#print axioms IPW.exact_chromatic_maximum
