import WellSplittingPath38

namespace WeightedBalance38
open WellSplitting16 WellSplittingPath38
noncomputable section

-- Nonnegative integer weights. The accompanying analytic proof uses the
-- identical ordered-additive inequalities for arbitrary real weights.
def Wt {V : Type} (U : List V) (w : V → Nat) (A : VSet V) : Nat := by
  classical
  exact (U.map (fun x => if A x then w x else 0)).sum

def White {V : Type} (B : VSet V) : VSet V := fun x => ¬ B x

def MaxBlue {V : Type} (U : List V) (w : V → Nat) (B : VSet V) : Nat := by
  classical
  exact (U.map (fun x => if B x then w x else 0)).foldr max 0

theorem wt_mono {V : Type} (U : List V) (w : V → Nat) {A B : VSet V}
    (h : Sub A B) : Wt U w A ≤ Wt U w B := by
  classical
  induction U with
  | nil => simp [Wt]
  | cons x xs ih =>
    simp only [Wt,List.map_cons,List.sum_cons] at ih ⊢
    by_cases ha : A x <;> by_cases hb : B x
    · simp [ha,hb]; omega
    · exact False.elim (hb (h x ha))
    · simp [ha,hb]; omega
    · simp [ha,hb]; omega

theorem wt_congr {V : Type} (U : List V) (w : V → Nat) {A B : VSet V}
    (h : ∀ x, A x ↔ B x) : Wt U w A = Wt U w B := by
  exact Nat.le_antisymm (wt_mono U w (fun x hx => (h x).mp hx))
    (wt_mono U w (fun x hx => (h x).mpr hx))

theorem wt_union {V : Type} (U : List V) (w : V → Nat) {A B : VSet V}
    (h : Disj A B) : Wt U w (Cup A B) = Wt U w A + Wt U w B := by
  classical
  induction U with
  | nil => simp [Wt]
  | cons x xs ih =>
    simp only [Wt,Cup,List.map_cons,List.sum_cons] at ih ⊢
    by_cases ha : A x <;> by_cases hb : B x
    · exact False.elim (h x ha hb)
    · simp [ha,hb]; omega
    · simp [ha,hb]; omega
    · simp [ha,hb]; omega

theorem wt_one {V : Type} (U : List V) (w : V → Nat) (a : V)
    (hn : U.Nodup) (ha : a ∈ U) : Wt U w (WellSplitting16.One a) = w a := by
  classical
  induction U with
  | nil => simp at ha
  | cons x xs ih =>
    have hnx := List.nodup_cons.mp hn
    simp only [List.mem_cons] at ha
    by_cases hx : x = a
    · subst x
      have hz : (xs.map (fun y => if WellSplitting16.One a y then w y else 0)).sum = 0 := by
        apply List.sum_eq_zero_iff_forall_eq_nat.mpr
        intro z hz
        obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hz
        have hne : ¬ WellSplitting16.One a y := fun e => hnx.1 (e ▸ hy)
        simp [hne]
      simp only [Wt,List.map_cons,List.sum_cons]
      have haa : WellSplitting16.One a a := rfl
      rw [ite_eq_left haa, hz, Nat.add_zero]
    · have hax : a ∈ xs := ha.resolve_left (Ne.symm hx)
      have h := ih hnx.2 hax
      simp [Wt,WellSplitting16.One,hx] at h ⊢
      exact h

theorem wt_del {V : Type} (U : List V) (w : V → Nat) (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    {B : VSet V} {u : V} (hu : B u) : Wt U w (Del B u) + w u = Wt U w B := by
  classical
  have hd : Disj (Del B u) (WellSplitting16.One u) := fun x hx hy => hx.2 hy
  have he : ∀ x, Cup (Del B u) (WellSplitting16.One u) x ↔ B x := by
    intro x; unfold Cup Del WellSplitting16.One
    by_cases h : x = u
    · subst x; simp [hu]
    · simp [h]
  rw [← wt_one U w u hn (hU u),← wt_union U w hd,wt_congr U w he]

theorem wt_blue_white {V : Type} (U : List V) (w : V → Nat) (B : VSet V) :
    Wt U w B + Wt U w (White B) = Wt U w (fun _ => True) := by
  classical
  rw [← wt_union U w (show Disj B (White B) from fun _ hx hy => hy hx)]
  exact wt_congr U w (by intro x; simp only [Cup,White,iff_true]; exact Classical.em (B x))

theorem wt_swap_balance {V : Type} (U : List V) (w : V → Nat) (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    {B : VSet V} {u v : V} (hu : B u) (hv : ¬ B v) :
    Wt U w (White (Swap B u v)) + w v = Wt U w (White B) + w u := by
  have hd : Disj (Del B u) (WellSplitting16.One v) := fun x hx hy => hv (hy ▸ hx.1)
  have he := wt_union U w hd
  have hdel := wt_del U w hn hU hu
  have h1 := wt_blue_white U w B
  have h2 := wt_blue_white U w (Swap B u v)
  rw [wt_one U w v hn (hU v)] at he
  change Wt U w (Swap B u v) = _ at he
  omega

theorem maxBlue_mem {V : Type} (U : List V) (w : V → Nat) (B : VSet V)
    {u : V} (hu : u ∈ U) (hb : B u) : w u ≤ MaxBlue U w B := by
  classical
  induction U with
  | nil => simp at hu
  | cons x xs ih =>
    simp only [List.mem_cons] at hu
    simp only [MaxBlue,List.map_cons,List.foldr_cons]
    rcases hu with h | h
    · subst x; simp only [hb,ite_true]; exact Nat.le_max_left ..
    · have hle := ih h
      unfold MaxBlue at hle
      exact Nat.le_trans hle (Nat.le_max_right ..)

theorem maxBlue_le_wt {V : Type} (U : List V) (w : V → Nat) (B : VSet V) :
    MaxBlue U w B ≤ Wt U w B := by
  classical
  induction U with
  | nil => simp [MaxBlue,Wt]
  | cons x xs ih =>
    simp only [MaxBlue,Wt,List.map_cons,List.foldr_cons,List.sum_cons] at ih ⊢
    exact Nat.max_le.mpr ⟨Nat.le_add_right .., Nat.le_trans ih (Nat.le_add_left ..)⟩

-- All connected white subsets satisfy the same weight bound as components.
def Heavy {V : Type} (U : List V) (w : V → Nat) (G : Rel V) (B C : VSet V) : Prop :=
  Conn G C ∧ Disj B C ∧ Wt U w (White B) + MaxBlue U w B < 2 * Wt U w C

def HeavySizeBound {V : Type} (U : List V) (w : V → Nat) (G : Rel V) (B : VSet V) (m : Nat) : Prop :=
  ∀ C, Heavy U w G B C → card U C ≤ m

theorem heavy_max_closed {V : Type} {U : List V} (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    {w : V → Nat} {G : Rel V} (hs : Symm G) {B C : VSet V} {m : Nat}
    (hB : HeavySizeBound U w G B m) (hC : Heavy U w G B C) (hm : card U C = m) :
    ClosedOff G B C := by
  classical
  intro x y hx hy he
  apply Classical.byContradiction
  intro hby
  have hconn := conn_add hs hC.1 hx he
  have hd : Disj B (Cup C (WellSplitting16.One y)) := by
    intro z hz hcz
    rcases hcz with hcz | hcz
    · exact hC.2.1 z hz hcz
    · change z = y at hcz
      subst z; exact hby hz
  have hd2 : Disj C (WellSplitting16.One y) := by
    intro z hz heq
    change z = y at heq
    subst z; exact hy hz
  have hw := wt_mono U w (show Sub C (Cup C (WellSplitting16.One y)) from fun _ h => Or.inl h)
  have hbig := hC.2.2
  have h := hB _ ⟨hconn,hd,by omega⟩
  rw [card_union U hd2,card_one_of_mem U y hn (hU y),hm] at h
  omega

-- Nested-heavy-component lemma. Any heavy connected white set after a legal
-- slide into a heavy component lies inside that old component, avoiding v.
theorem heavy_nested {V : Type} {U : List V} (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    {w : V → Nat} {G : Rel V} (hs : Symm G) {B C F : VSet V} {u v : V}
    (hcl : ClosedOff G B C) (hu : B u) (hv : C v)
    (huniq : ∀ z, C z → G u z → z = v)
    (hC : Heavy U w G B C) (hF : Heavy U w G (Swap B u v) F) : Sub F C := by
  classical
  rcases conn_side hF.1 (swap_cut hs hcl hu hv huniq hF.2.1) with hin | hout
  · exact hin
  · exfalso
    have hv0 : ¬ B v := fun h => hC.2.1 v h hv
    have hd : Disj (White B) (WellSplitting16.One u) := by
      intro x hx hy
      change x = u at hy
      subst x; exact hx hu
    have hsub : Sub (Cup F C) (Cup (White B) (WellSplitting16.One u)) := by
      intro x hx
      rcases hx with hf | hc
      · by_cases hbx : B x
        · right; apply Classical.byContradiction
          intro hne
          exact hF.2.1 x (Or.inl ⟨hbx,hne⟩) hf
        · exact Or.inl hbx
      · exact Or.inl (fun hb => hC.2.1 x hb hc)
    have hsum := wt_mono U w hsub
    rw [wt_union U w hout,wt_union U w hd,wt_one U w u hn (hU u)] at hsum
    have hchange := wt_swap_balance U w hn hU hu hv0
    have huM := maxBlue_mem U w B (hU u) hu
    have hvM := maxBlue_mem U w (Swap B u v) (hU v) (Or.inr rfl)
    have hbC := hC.2.2
    have hbF := hF.2.2
    omega

theorem heavy_shrinks {V : Type} {U : List V} (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    {w : V → Nat} {G : Rel V} (hs : Symm G) {B C : VSet V} {u v : V} {m : Nat}
    (hcl : ClosedOff G B C) (hu : B u) (hv : C v)
    (huniq : ∀ z, C z → G u z → z = v)
    (hC : Heavy U w G B C) (hm : card U C = m+1) :
    HeavySizeBound U w G (Swap B u v) m := by
  intro F hF
  have hin := heavy_nested hn hU hs hcl hu hv huniq hC hF
  have hnot : Disj F (WellSplitting16.One v) := by
    intro x hx he
    change x = v at he
    subst x; exact hF.2.1 v (Or.inr rfl) hx
  have hsub : Sub (Cup F (WellSplitting16.One v)) C := by
    intro x hx
    rcases hx with hx | hx
    · exact hin x hx
    · change x = v at hx
      subst x; exact hv
  have h := card_mono U hsub
  rw [card_union U hnot,card_one_of_mem U v hn (hU v),hm] at h
  omega

def WeightedBound {V : Type} (U : List V) (w : V → Nat) (G : Rel V) (B : VSet V) : Prop :=
  ∀ C, Conn G C → Disj B C → 2 * Wt U w C ≤ Wt U w (White B) + MaxBlue U w B

theorem weighted_path_aux {V : Type} {U : List V} (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    {w : V → Nat} {G : Rel V} (hs : Symm G) (m : Nat) :
    ∀ B : VSet V, PSD G B → HeavySizeBound U w G B m →
      ∃ (S : VSet V) (l : Nat), SlidePath G B S l ∧ l ≤ m ∧ WeightedBound U w G S := by
  classical
  induction m with
  | zero =>
    intro B hB hb
    refine ⟨B,0,SlidePath.nil hB,by omega,?_⟩
    intro C hc hd
    apply Classical.byContradiction
    intro hbig
    have hzero := hb C ⟨hc,hd,by omega⟩
    obtain ⟨v,hv⟩ := hc.1
    have hle := card_mono U (show Sub (WellSplitting16.One v) C from fun x hx => hx.symm ▸ hv)
    rw [card_one_of_mem U v hn (hU v)] at hle
    omega
  | succ m ih =>
    intro B hB hb
    by_cases hmax : ∃ C : VSet V, Heavy U w G B C ∧ card U C = m+1
    · obtain ⟨C,hC,hm⟩ := hmax
      have hcl := heavy_max_closed hn hU hs hb hC hm
      obtain ⟨u,v,hu0,hv,he,huniq⟩ := hB C hC.1 hC.2.1
      have hu := hcl v u hv hu0 (hs u v he)
      have hB' := swap_psd hs hB hcl hC.2.1 hu hv he huniq
      have hb' := heavy_shrinks hn hU hs hcl hu hv huniq hC hm
      obtain ⟨S,l,hpath,hlen,hbS⟩ := ih (Swap B u v) hB' hb'
      exact ⟨S,l+1,SlidePath.cons hB ⟨C,u,v,hC.1,hC.2.1,hcl,hu,hv,he,huniq,rfl⟩ hpath,by omega,hbS⟩
    · have hb' : HeavySizeBound U w G B m := by
        intro C hC
        have hle := hb C hC
        have hne : card U C ≠ m+1 := fun e => hmax ⟨C,hC,e⟩
        omega
      obtain ⟨S,l,hpath,hlen,hbS⟩ := ih B hB hb'
      exact ⟨S,l,hpath,by omega,hbS⟩

theorem weighted_balance_path {V : Type} (U : List V) (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    (w : V → Nat) (G : Rel V) (hs : Symm G) (B : VSet V) (hB : Run G B) :
    ∃ (S : VSet V) (l : Nat), SlidePath G B S l ∧ Run G S ∧ card U S = card U B ∧
      l ≤ U.length-card U B ∧ WeightedBound U w G S := by
  have hb : HeavySizeBound U w G B (U.length-card U B) := by
    intro C hC
    have h := card_le_length U (Cup B C)
    rw [card_union U hC.2.1] at h
    omega
  obtain ⟨S,l,hpath,hlen,hbS⟩ := weighted_path_aux hn hU hs (U.length-card U B) B (run_psd hB) hb
  exact ⟨S,l,hpath,psd_run hn hU hs (path_end_psd hpath),path_card hn hU hs hpath,hlen,hbS⟩

-- In particular, the same PSD set is a separator for arbitrary integer
-- vertex weights with each residual component at most half TOTAL weight.
theorem weighted_total_half {V : Type} {U : List V} {w : V → Nat} {G : Rel V} {B : VSet V}
    (hB : WeightedBound U w G B) :
    ∀ C, Conn G C → Disj B C → 2 * Wt U w C ≤ Wt U w (fun _ => True) := by
  intro C hc hd
  have h := hB C hc hd
  have hmax := maxBlue_le_wt U w B
  have hsum := wt_blue_white U w B
  omega

#print axioms wt_union
#print axioms wt_swap_balance
#print axioms maxBlue_mem
#print axioms heavy_max_closed
#print axioms heavy_nested
#print axioms heavy_shrinks
#print axioms weighted_balance_path
#print axioms weighted_total_half

end
end WeightedBalance38
