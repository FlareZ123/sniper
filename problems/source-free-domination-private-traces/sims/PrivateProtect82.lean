import PrivateFixed55

set_option linter.unusedSectionVars false
set_option maxHeartbeats 2000000

namespace Trace55

variable {n : Nat} (arc : Fin n → Fin n → Prop)

-- A family of original noninternal sources x, each with a retained internal
-- witness w(x) whose original sole selected predecessor is x.
theorem protect_witness_injective {orig R : F n} {w : Fin n → Fin n}
    (hr : incl R (Noninner arc orig))
    (hw : ∀ x, R x → Wits arc orig x (w x)) :
    ∀ x z, R x → R z → w x = w z → x = z := by
  intro x z hx hz he
  exact (hw z hz).2.2 x (hr x hx).1 (he ▸ (hw x hx).2.1)

theorem protect_witness_retained {orig R A : F n} {w f : Fin n → Fin n}
    {t : F n} (hr : incl R (Noninner arc orig))
    (ha : incl A R) (hw : ∀ x, R x → Wits arc orig x (w x))
    (inv : FixedInvariant arc orig A f t) : ∀ x, R x → t (w x) := by
  intro x hx
  apply inv.2.1
  exact ⟨(hw x hx).1.1,fun h => (hr _ (ha _ h)).2 (hw x hx).1⟩

-- A fixed-run never inserts a protected exterior vertex, even if prescribed
-- alternatives are repeated. The witness therefore stays private whenever it
-- is retained, independently of the rest of the graph.
theorem protect_exterior_private {orig R A : F n} {w z f : Fin n → Fin n}
    {t : F n} (hr : incl R (Noninner arc orig)) (ha : incl A R)
    (hw : ∀ x, R x → Wits arc orig x (w x))
    (hz : ∀ x, R x → ¬ orig (z x) ∧ arc (w x) (z x) ∧ ∀ u, arc u (z x) → u = w x)
    (hfz : ∀ x y, R x → R y → f x ≠ z y)
    (inv : FixedInvariant arc orig A f t) :
    ∀ x, R x → Private arc t (w x) := by
  intro x hx
  have hzt : ¬ t (z x) := by
    intro h
    obtain ⟨y,hy,_,he⟩ := (inv.2.2.2.1 (z x)).mp ⟨h,(hz x hx).1⟩
    exact hfz y x (ha y hy) hx he
  exact ⟨protect_witness_retained arc hr ha hw inv x hx,z x,hzt,(hz x hx).2.1,fun u _ hu => (hz x hx).2.2 u hu⟩

-- Conflict-free prescribed alternatives: any unprocessed source still has
-- its original sole witness, even though its other neighbours may change.
theorem protect_unprocessed_witness {orig R : F n} {w f : Fin n → Fin n}
    {t : F n} (hr : incl R (Noninner arc orig))
    (hw : ∀ x, R x → Wits arc orig x (w x))
    (hc : ∀ x y, R x → R y → x ≠ y → ¬ arc (f x) (w y))
    (inv : FixedInvariant arc orig R f t) :
    ∀ x, R x → t x → Wits arc t x (w x) := by
  intro x hx hxt
  have hwt := protect_witness_retained arc hr (fun v h => h) hw inv x hx
  refine ⟨⟨hwt,x,hxt,(hw x hx).2.1⟩,(hw x hx).2.1,?_⟩
  intro u hut huw
  by_cases huo : orig u
  · exact (hw x hx).2.2 u huo huw
  · obtain ⟨y,hy,hyt,he⟩ := (inv.2.2.2.1 u).mp ⟨hut,huo⟩
    have hyx : y ≠ x := fun h => hyt (h.symm ▸ hxt)
    exact False.elim (hc y x hy hx hyx (he.symm ▸ huw))

-- For any conflict-free run, every processed source's retained witness
-- becomes noninternal and remains noninternal for the rest of the run.
theorem protect_processed_noninner {orig R : F n} {w f : Fin n → Fin n}
    (hs : MaxInner arc orig) (ll : ∀ v, ¬ arc v v)
    (hr : incl R (Noninner arc orig)) (hf : ∀ x, R x → arc (f x) x)
    (hw : ∀ x, R x → Wits arc orig x (w x))
    (hc : ∀ x y, R x → R y → x ≠ y → ¬ arc (f x) (w y))
    {t : F n} (run : FixedRun arc orig R f t) :
    ∀ x, R x → ¬ t x → Noninner arc t (w x) := by
  induction run with
  | start =>
    intro x hx hnx
    exact False.elim (hnx (hr x hx).1)
  | @step t old a ha hnp hclean ih =>
    intro x hx hnx
    have inv := fixed_invariant arc hs ll hr hf old
    by_cases hxa : x = a
    · subst x
      have hwit := protect_unprocessed_witness arc hr hw hc inv a ha hnp.1
      exact (clean_loses arc inv.1 ll hnp (hf a ha) hclean hwit).2
    · have hnxold : ¬ t x := fun h => hnx (Or.inr ⟨h,hxa⟩)
      have hnold := ih x hx hnxold
      have hwa : w x ≠ a := fun h => (hr a ha).2 (h ▸ (hw x hx).1)
      exact (clean_swap arc inv.1 ll hnp (hf a ha) hclean).2 _ ⟨hnold,hwa⟩

-- Independent-set capacity: at most s+alpha protected sources can have
-- simultaneous conflict-free prescribed alternatives, where s=2q-g and
-- alpha=q-i. No numeric subtraction is needed in the theorem statement.
theorem protect_independent_capacity {orig R : F n} {w z f : Fin n → Fin n}
    (hs : MaxInner arc orig) (ll : ∀ v, ¬ arc v v)
    (sf : ∀ v, ∃ u, arc u v)
    (hr : incl R (Noninner arc orig)) (hf : ∀ x, R x → arc (f x) x)
    (hw : ∀ x, R x → Wits arc orig x (w x))
    (hz : ∀ x, R x → ¬ orig (z x) ∧ arc (w x) (z x) ∧ ∀ u, arc u (z x) → u = w x)
    (hfz : ∀ x y, R x → R y → f x ≠ z y)
    (hc : ∀ x y, R x → R y → x ≠ y → ¬ arc (f x) (w y))
    (q : Nat) (hq : ∀ t, MinDom arc t → card (Private arc t) ≤ q) :
    card R + card orig + card (Inners arc orig) ≤ 3*q := by
  obtain ⟨t,run,inv,hskip⟩ := fixed_exchange_saturation arc hs ll sf hr hf q hq
  have hprivate := protect_exterior_private arc hr (fun _ h => h) hw hz hfz inv
  have hnon := protect_processed_noninner arc hs ll hr hf hw hc run
  have hinj := protect_witness_injective arc hr hw
  have hcount := card_inj (a:=diff R t) (b:=diff (Private arc t) (Inners arc t)) w
    (fun x hx => ⟨hprivate x hx.1,(hnon x hx.1 hx.2).2⟩)
    (fun x y hx hy he => hinj x y hx.1 hy.1 he)
  have he := card_diff (a:=Private arc t) (b:=Inners arc t) (inner_private arc inv.1.1 ll)
  have hsplit := card_split R t
  have hqt := hq t inv.1.1
  have hi := Nat.le_antisymm (hs.2 t inv.1.1) (inv.1.2 orig hs.1)
  omega

-- A directed matching of conflicts: source and target index sets disjoint;
-- distinct sources have distinct targets. Every selected alternative of a
-- processed source hits the retained internal witness of its target.
def ProtectMatching (R : F n) (w f : Fin n → Fin n)
    (A : F n) (target : Fin n → Fin n) : Prop :=
  incl A R ∧
  (∀ x, A x → R (target x) ∧ ¬ A (target x) ∧ arc (f x) (w (target x))) ∧
  (∀ x y, A x → A y → target x = target y → x = y)

-- Matching size is at most s+beta, where beta=i+q-g, because every successful
-- prescribed source swap produces a distinct multiply dominated internal
-- vertex at an unprocessed target.
theorem protect_matching_capacity {orig R A : F n} {w f target : Fin n → Fin n}
    (hs : MaxInner arc orig) (ll : ∀ v, ¬ arc v v)
    (sf : ∀ v, ∃ u, arc u v)
    (hr : incl R (Noninner arc orig)) (hf : ∀ x, R x → arc (f x) x)
    (hw : ∀ x, R x → Wits arc orig x (w x))
    (hm : ProtectMatching arc R w f A target)
    (q : Nat) (hq : ∀ t, MinDom arc t → card (Private arc t) ≤ q) :
    card A + 2*card orig ≤ 3*q + card (Inners arc orig) := by
  obtain ⟨t,run,inv,hskip⟩ := fixed_exchange_saturation arc hs ll sf
    (fun x hx => hr x (hm.1 x hx)) (fun x hx => hf x (hm.1 x hx)) q hq
  let E := ExceptionalInternal arc t
  have hwi := protect_witness_injective arc hr hw
  have hto : ∀ x, diff A t x → E (w (target x)) := by
    intro x hx
    obtain ⟨hR,hA,hcross⟩ := hm.2.1 x hx.1
    have htgt : t (target x) := inv.2.1 _ ⟨(hr _ hR).1,hA⟩
    have hwret : t (w (target x)) := protect_witness_retained arc hr hm.1 hw inv _ hR
    have hfxt : t (f x) := ((inv.2.2.2.1 (f x)).mpr ⟨x,hx.1,hx.2,rfl⟩).1
    have hne : f x ≠ target x := by
      intro he
      exact (fixed_pred_outside arc hr hf x (hm.1 x hx.1)) (he ▸ (hr _ hR).1)
    refine ⟨⟨hwret,target x,htgt,(hw _ hR).2.1⟩,?_⟩
    rintro ⟨u,_,hu⟩
    have ht_eq := hu.2.2 (target x) htgt (hw _ hR).2.1
    have hf_eq := hu.2.2 (f x) hfxt hcross
    exact hne (hf_eq.trans ht_eq.symm)
  have hcount := card_inj (a:=diff A t) (b:=E) (fun x => w (target x)) hto (by
    intro x y hx hy he
    exact hm.2.2 x y hx.1 hy.1 (hwi _ _ (hm.2.1 x hx.1).1 (hm.2.1 y hy.1).1 he))
  have he := exceptional_capacity arc inv.1 ll sf
  have hsplit := card_split A t
  have hP := card_diff (a:=t) (b:=Private arc t) (fun _ h => h.1)
  have hqt := hq t inv.1.1
  have hi := Nat.le_antisymm (hs.2 t inv.1.1) (inv.1.2 orig hs.1)
  have hg := min_same arc hs.1 inv.1.1
  change card (Nonprivate arc t) + card (Private arc t) = card t at hP
  change card (diff A t) ≤ card (ExceptionalInternal arc t) at hcount
  omega

-- A largest directed conflict matching leaves a conflict-free remainder.
-- No graph library or algorithmic maximality assumption is needed.
theorem protect_matching_remainder (R : F n) (w f : Fin n → Fin n) :
    ∃ A : F n, ∃ target : Fin n → Fin n,
      ProtectMatching arc R w f A target ∧
      (let U := diff R (un A (img A target));
       card U + 2*card A = card R ∧
       ∀ x y, U x → U y → x ≠ y → ¬ arc (f x) (w y)) := by
  classical
  let P (k : Nat) := ∃ A : F n, ∃ target : Fin n → Fin n,
    ProtectMatching arc R w f A target ∧ card A = k
  have he : ∃ k, P k := by
    let A : F n := fun _ => False
    exact ⟨card A,A,id,⟨fun _ h => False.elim h,fun _ h => False.elim h,fun _ _ h => False.elim h⟩,rfl⟩
  obtain ⟨k,⟨A,target,hm,hk⟩,hmax⟩ := nat_max P n (by
    intro j hj; obtain ⟨a,_,_,h⟩ := hj; rw [← h]; exact card_le_n a) he
  let U := diff R (un A (img A target))
  have hdis : disj A (img A target) := by
    intro x hx h
    obtain ⟨y,hy,he⟩ := h
    exact (hm.2.1 y hy).2.1 (he.symm ▸ hx)
  have hsub : incl (un A (img A target)) R := by
    intro x hx
    rcases hx with hx | hx
    · exact hm.1 x hx
    · obtain ⟨y,hy,he⟩ := hx
      exact he ▸ (hm.2.1 y hy).1
  have himg := card_img_eq A target hm.2.2
  have hu := card_union hdis
  have hd := card_diff hsub
  change card U + card (un A (img A target)) = card R at hd
  refine ⟨A,target,hm,?_,?_⟩
  · change card U + 2*card A = card R
    omega
  · intro x y hx hy hne hcross
    have hxa : ¬ A x := fun h => hx.2 (Or.inl h)
    have hya : ¬ A y := fun h => hy.2 (Or.inl h)
    have hxi : ¬ img A target x := fun h => hx.2 (Or.inr h)
    have hyi : ¬ img A target y := fun h => hy.2 (Or.inr h)
    let A' := un (one x) A
    let t' (z : Fin n) := if z = x then y else target z
    have hm' : ProtectMatching arc R w f A' t' := by
      refine ⟨?_,?_,?_⟩
      · intro z hz
        rcases hz with hz | hz
        · exact hz.symm ▸ hx.1
        · exact hm.1 z hz
      · intro z hz
        by_cases hzx : z = x
        · subst z
          have ht : t' x = y := by simp [t']
          rw [ht]
          exact ⟨hy.1,fun h => h.elim (fun h => hne h.symm) hya,hcross⟩
        · have hzA : A z := hz.resolve_left hzx
          have ht : t' z = target z := by simp [t',hzx]
          rw [ht]
          obtain ⟨hr,ha,hc⟩ := hm.2.1 z hzA
          exact ⟨hr,fun h => h.elim (fun h => hxi ⟨z,hzA,h⟩) ha,hc⟩
      · intro u v hu hv he
        by_cases hux : u = x
        · subst u
          by_cases hvx : v = x
          · exact hvx.symm
          · have hvA : A v := hv.resolve_left hvx
            have he' : target v = y := by simpa [t',hvx] using he.symm
            exact False.elim (hyi ⟨v,hvA,he'⟩)
        · by_cases hvx : v = x
          · subst v
            have huA : A u := hu.resolve_left hux
            have he' : target u = y := by simpa [t',hux] using he
            exact False.elim (hyi ⟨u,huA,he'⟩)
          · have huA : A u := hu.resolve_left hux
            have hvA : A v := hv.resolve_left hvx
            have he' : target u = target v := by simpa [t',hux,hvx] using he
            exact hm.2.2 u v huA hvA he'
    have hdis' : disj (one x) A := fun z hz h => hxa (hz ▸ h)
    have hc' := card_union hdis'
    have h1 := card_one x
    have hmax' := hmax (card A') ⟨A',t',hm',rfl⟩
    change card A' = card (one x) + card A at hc'
    omega

-- The full protected-triple capacity. All combinatorial parts above use the
-- literal Fin n graph semantics and the existing fully proved exchange core.
-- In deficit notation, card R <= 3*s + 2*beta + alpha = 4*s + beta.
theorem protect_family_capacity {orig R : F n} {w z f : Fin n → Fin n}
    (hs : MaxInner arc orig) (ll : ∀ v, ¬ arc v v)
    (sf : ∀ v, ∃ u, arc u v)
    (hr : incl R (Noninner arc orig)) (hf : ∀ x, R x → arc (f x) x)
    (hw : ∀ x, R x → Wits arc orig x (w x))
    (hz : ∀ x, R x → ¬ orig (z x) ∧ arc (w x) (z x) ∧ ∀ u, arc u (z x) → u = w x)
    (hfz : ∀ x y, R x → R y → f x ≠ z y)
    (q : Nat) (hq : ∀ t, MinDom arc t → card (Private arc t) ≤ q) :
    card R + 5*card orig ≤ 9*q + card (Inners arc orig) := by
  obtain ⟨A,target,hm,hc⟩ := protect_matching_remainder arc R w f
  let U := diff R (un A (img A target))
  have hU : incl U R := fun _ h => h.1
  change card U + 2*card A = card R ∧ _ at hc
  have hA := protect_matching_capacity arc hs ll sf hr hf hw hm q hq
  have hI := protect_independent_capacity arc hs ll sf (fun x hx => hr x (hU x hx))
    (fun x hx => hf x (hU x hx)) (fun x hx => hw x (hU x hx))
    (fun x hx => hz x (hU x hx)) (fun x y hx hy => hfz x y (hU x hx) (hU y hy)) hc.2 q hq
  omega

-- Scalar accounting of merged pruning, two prescribed rotations and two
-- protected-triple capacity applications. No subtraction truncation.
theorem protected_triangle_scalar (g q i m r τ s α β : Nat)
    (hs : 2*q = g+s) (ha : q = i+α) (hb : i+q = g+β)
    (hm : g ≤ m+q+β) (hr : r ≤ 11*s+4*β)
    (htri : m ≤ τ+r+2*s+2*(4*s+β)) :
    29*g ≤ 57*q+τ := by omega

theorem protected_min_indegree_scalar (g q i m r s α β : Nat)
    (hs : 2*q = g+s) (ha : q = i+α) (hb : i+q = g+β)
    (hm : g ≤ m+q+β) (hr : r ≤ 11*s+4*β) (h : m ≤ r) :
    17*g ≤ 33*q := by omega

-- Mixed orientation requires a single protected capacity test.
theorem mixed_protected_triangle_scalar (g q i m r τ s α β : Nat)
    (hs : 2*q = g+s) (ha : q = i+α) (hb : i+q = g+β)
    (hm : g ≤ m+q+β) (hr : r ≤ 11*s+4*β)
    (htri : m ≤ τ+r+2*s+(4*s+β)) :
    g ≤ τ+q+17*s+6*β ∧ 24*g ≤ 47*q+τ := by omega

-- Ordinary directed-triangle packing uses only Stage A and the
-- three-color bound on a one-out-edge conflict graph.
theorem packed_triangle_scalar (g q i m r h ν s α β : Nat)
    (hs : 2*q = g+s) (ha : q = i+α) (hb : i+q = g+β)
    (hm : g ≤ m+q+β) (hr : r ≤ 2*(s+β))
    (hh : h ≤ 3*(2*s+β)) (htri : m ≤ ν+r+h) :
    g ≤ ν+q+8*s+6*β ∧ 15*g ≤ 29*q+ν := by omega

#print axioms protect_witness_injective
#print axioms protect_exterior_private
#print axioms protect_unprocessed_witness
#print axioms protect_processed_noninner
#print axioms protect_independent_capacity
#print axioms protect_matching_capacity
#print axioms protect_matching_remainder
#print axioms protect_family_capacity
#print axioms protected_triangle_scalar
#print axioms protected_min_indegree_scalar
#print axioms mixed_protected_triangle_scalar
#print axioms packed_triangle_scalar
end Trace55
