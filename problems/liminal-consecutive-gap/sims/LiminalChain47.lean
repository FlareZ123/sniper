import LiminalGame47

namespace LiminalChain47

/-- The actual propagation/source state transition, without assuming reveal
    legality. This permits a proof that a prescribed reveal prefix is legal
    for every choice of source from the cumulative revealed pool. -/
structure Prefix (V : Type) (adj : V → V → Prop) where
  burned : Nat → V → Prop
  batch : Nat → List V
  source : Nat → Option V
  initial : ∀ v, ¬burned 0 v
  step : ∀ t v, burned (t+1) v ↔
    burned t v ∨ (∃ u,adj u v ∧ burned t u) ∨ source (t+1)=some v
  sourceReveal : ∀ t v, source t=some v → ∃ s,0<s ∧ s≤t ∧ v∈batch s

namespace Prefix

variable {V : Type} {adj : V → V → Prop} (H : Prefix V adj)

def preBurn (t : Nat) (v : V) : Prop :=
  H.burned (t-1) v ∨ ∃ u,adj u v ∧ H.burned (t-1) u

/-- A 1-Lipschitz time potential is a certified lower bound on burn time
    if no source can precede its potential. -/
theorem potential_bound (pot : V → Nat) (T : Nat)
    (edge : ∀ {u v},adj u v → pot v≤pot u+1)
    (src : ∀ t≤T,∀ v,H.source t=some v → pot v≤t) :
    ∀ t≤T,∀ v,H.burned t v → pot v≤t := by
  intro t
  induction t with
  | zero => intro _ v hb; exact False.elim (H.initial v hb)
  | succ t ih =>
    intro ht v hb
    rcases (H.step t v).mp hb with hp | ⟨u,hu,hbu⟩ | hs
    · have h := ih (by omega) v hp; omega
    · have h := ih (by omega) u hbu
      have he := edge hu; omega
    · exact src (t+1) ht v hs

theorem potential_legal {pot : V → Nat} {T t : Nat} {v : V}
    (ht : 0<t) (htT : t≤T)
    (bound : ∀ r≤T,∀ w,H.burned r w → pot w≤r)
    (hv : t≤pot v) (hn : ∀ u,adj u v → t≤pot u) : ¬H.preBurn t v := by
  intro h
  rcases h with hp | ⟨u,hu,hb⟩
  · have h := bound (t-1) (by omega) v hp; omega
  · have h := bound (t-1) (by omega) u hb
    have hh := hn u hu; omega

theorem source_only_at {pot : V → Nat} {T t : Nat} {v : V}
    (ht : 0<t) (htT : t≤T)
    (bound : ∀ r≤T,∀ w,H.burned r w → pot w≤r)
    (hv : t≤pot v) (hn : ∀ u,adj u v → t≤pot u)
    (hb : H.burned t v) : H.source t=some v := by
  have hl := H.potential_legal ht htT bound hv hn
  have he : t-1+1=t := by omega
  have hr := (H.step (t-1) v)
  rw [he] at hr
  rcases hr.mp hb with hp | ⟨u,hu,hbu⟩ | hs
  · exact False.elim (hl (Or.inl hp))
  · exact False.elim (hl (Or.inr ⟨u,hu,hbu⟩))
  · exact hs

/-- At most one distinct vertex can have been selected in a given round. -/
theorem one_source_not_all (ls : List V) (nd : ls.Nodup) (hlen : 1<ls.length)
    (t : Nat) (h : ∀ v∈ls,H.burned t v → H.source t=some v) :
    ∃ v∈ls,¬H.burned t v := by
  classical
  by_cases hex : ∃ v∈ls,¬H.burned t v
  · exact hex
  · exfalso
    have hall : ∀ v∈ls,H.source t=some v := by
      intro v hv
      by_cases hb : H.burned t v
      · exact h v hv hb
      · exact False.elim (hex ⟨v,hv,hb⟩)
    cases hs : H.source t with
    | none =>
      have hn : ls≠[] := by intro he; simp [he] at hlen
      obtain ⟨v,vs,hlist⟩ := List.exists_cons_of_ne_nil hn
      have hh := hall v (by simp [hlist])
      simp [hs] at hh
    | some w =>
      have hsub : ls⊆[w] := by
        intro v hv
        have hh := hall v hv
        rw [hs] at hh
        simp [Option.some.inj hh]
      have hc := nd.length_le_of_subset hsub
      simp at hc; omega

/-- At most two distinct vertices can be selected in two given rounds. -/
theorem two_sources_not_all (ls : List V) (nd : ls.Nodup) (hlen : 2<ls.length)
    (s t : Nat) (h : ∀ v∈ls,H.burned t v →
      H.source s=some v ∨ H.source t=some v) : ∃ v∈ls,¬H.burned t v := by
  classical
  by_cases hex : ∃ v∈ls,¬H.burned t v
  · exact hex
  · exfalso
    let sources := [H.source s,H.source t].filterMap id
    have hsub : ls⊆sources := by
      intro v hv
      have hb : H.burned t v := by
        by_cases h : H.burned t v
        · exact h
        · exact False.elim (hex ⟨v,hv,h⟩)
      rcases h v hv hb with hs | ht
      · simp [sources,hs]
      · cases hh : H.source s <;> simp [sources,ht,hh]
    have hc := nd.length_le_of_subset hsub
    have hs : sources.length≤2 := by
      cases h1 : H.source s <;> cases h2 : H.source t <;> simp [sources,h1,h2]
    omega

end Prefix

abbrev Vertex (m a : Nat) := Fin m × Fin (2*a)
variable {m a : Nat}

/-- Reverse cell indexing: the connector of cell i also touches center i+1. -/
def Adj (u v : Vertex m a) : Prop :=
  (u.2.val=0 ∧ v.2.val≠0 ∧ u.1=v.1) ∨
  (v.2.val=0 ∧ u.2.val≠0 ∧ u.1=v.1) ∨
  (u.2.val=0 ∧ v.2.val=1 ∧ u.1.val=v.1.val+1) ∨
  (v.2.val=0 ∧ u.2.val=1 ∧ v.1.val=u.1.val+1)

theorem adj_symm {u v : Vertex m a} (h : Adj u v) : Adj v u := by
  rcases h with ⟨h0,h1,hc⟩ | ⟨h0,h1,hc⟩ | ⟨h0,h1,hc⟩ | ⟨h0,h1,hc⟩
  · exact Or.inr (Or.inl ⟨h0,h1,hc.symm⟩)
  · exact Or.inl ⟨h0,h1,hc.symm⟩
  · exact Or.inr (Or.inr (Or.inr ⟨h0,h1,hc⟩))
  · exact Or.inr (Or.inr (Or.inl ⟨h0,h1,hc⟩))

theorem adj_to_noncenter {u v : Vertex m a} (hv : v.2.val≠0) (h : Adj u v) :
    u.2.val=0 ∧ (u.1=v.1 ∨ (v.2.val=1 ∧ u.1.val=v.1.val+1)) := by
  rcases h with ⟨h0,_,hc⟩ | ⟨h0,_,_⟩ | ⟨h0,h1,hc⟩ | ⟨h0,_,_⟩
  · exact ⟨h0,Or.inl hc⟩
  · exact False.elim (hv h0)
  · exact ⟨h0,Or.inr ⟨h1,hc⟩⟩
  · exact False.elim (hv h0)

/-- Finite interval of slots in one cell. -/
def interval (i : Fin m) (start len : Nat) (h : start+len≤2*a) : List (Vertex m a) :=
  (List.finRange len).map (fun j => (i,⟨start+j.val,by have := j.isLt; omega⟩))

theorem interval_length (i : Fin m) (start len : Nat) (h : start+len≤2*a) :
    (interval i start len h).length=len := by simp [interval]

theorem interval_mem (i : Fin m) (start len : Nat) (h : start+len≤2*a)
    (v : Vertex m a) : v∈interval i start len h ↔
      v.1=i ∧ start≤v.2.val ∧ v.2.val<start+len := by
  unfold interval
  rw [List.mem_map]
  constructor
  · rintro ⟨j,_,he⟩
    have h1 := congrArg Prod.fst he
    have h2 := congrArg (fun x : Vertex m a => x.2.val) he
    have hj := j.isLt
    dsimp at h1 h2
    exact ⟨h1.symm,by omega,by omega⟩
  · rintro ⟨h1,h2,h3⟩
    let j : Fin len := ⟨v.2.val-start,by omega⟩
    refine ⟨j,List.mem_finRange j,?_⟩
    apply Prod.ext h1.symm
    apply Fin.ext
    dsimp [j]; omega

theorem interval_nodup (i : Fin m) (start len : Nat) (h : start+len≤2*a) :
    (interval i start len h).Nodup := by
  unfold interval
  change List.Pairwise (fun x y => x≠y) _
  apply List.pairwise_map.mpr
  have hn := List.nodup_finRange len
  apply hn.imp
  intro x y hne he
  have hh := congrArg (fun v : Vertex m a => v.2.val) he
  dsimp at hh
  exact hne (Fin.ext (by omega))

abbrev F := LiminalCharge47.first

def reverseEnd (m : Nat) : Nat := 3*(m/2)+m%2

/-- The potential is deliberately defined for every vertex, not just for
    those in the prescribed prefix. Center i cannot burn before F(i)+1.
    Connectors bridge successive center potentials by one-step edges. -/
def reversePot (v : Vertex m a) : Nat :=
  if v.2.val=0 then F v.1.val+1
  else if v.2.val=1 then F v.1.val+1+v.1.val%2
  else if (v.1.val%2=0 ∧ v.2.val<a+2) ∨ (v.1.val%2=1 ∧ v.2.val<a) then F v.1.val
  else F v.1.val+1

theorem reverse_center (v : Vertex m a) (h : v.2.val=0) :
    reversePot v=F v.1.val+1 := by simp [reversePot,h]

theorem reverse_connector (v : Vertex m a) (h : v.2.val=1) :
    reversePot v=F v.1.val+1+v.1.val%2 := by simp [reversePot,h]

theorem reverse_range (v : Vertex m a) :
    F v.1.val≤reversePot v ∧ reversePot v≤F v.1.val+2 := by
  unfold reversePot
  split <;> try (constructor <;> omega)
  split <;> try (constructor <;> omega)
  split <;> constructor <;> omega

theorem F_next (i : Nat) : F (i+1)=F i+1+i%2 := by
  unfold F LiminalCharge47.first; omega

theorem reverse_edge {u v : Vertex m a} (h : Adj u v) : reversePot v≤reversePot u+1 := by
  rcases h with ⟨h0,h1,hc⟩ | ⟨h0,h1,hc⟩ | ⟨h0,h1,hc⟩ | ⟨h0,h1,hc⟩
  · have hr := reverse_range v
    rw [reverse_center u h0,hc]; omega
  · have hr := reverse_range u
    rw [reverse_center v h0,←hc]; omega
  · rw [reverse_center u h0,reverse_connector v h1,hc,F_next]; omega
  · rw [reverse_center v h0,reverse_connector u h1,hc,F_next]; omega

theorem reverse_pot_bound (v : Vertex m a) : reversePot v≤reverseEnd m+1 := by
  have hi := v.1.isLt
  have hr := reverse_range v
  have hF : F v.1.val+1≤reverseEnd m+1 := by
    unfold F LiminalCharge47.first reverseEnd; omega
  by_cases h0 : v.2.val=0
  · rw [reverse_center v h0]; exact hF
  · by_cases h1 : v.2.val=1
    · rw [reverse_connector v h1]
      unfold F LiminalCharge47.first reverseEnd; omega
    · unfold reversePot
      simp [h0,h1]
      split <;> omega

/-- Prescribed a-reveal batches: each pair of cells is handled in three
    rounds, and an odd final cell receives one last batch. -/
def reverseBatch (m a r : Nat) (ha : 3≤a) : List (Vertex m a) :=
  if h : 0<r ∧ r≤reverseEnd m then
    let i := 2*((r-1)/3)
    if hp : (r-1)%3=0 then
      let A : Fin m := ⟨i,by unfold reverseEnd at h; dsimp [i]; omega⟩
      interval A 2 a (by omega)
    else
      let A : Fin m := ⟨i,by unfold reverseEnd at h; dsimp [i]; omega⟩
      let B : Fin m := ⟨i+1,by unfold reverseEnd at h; dsimp [i]; omega⟩
      if hq : (r-1)%3=1 then
        (interval A 1 1 (by omega) ++ interval A (a+2) 1 (by omega)) ++
          interval B 2 (a-2) (by omega)
      else interval B a a (by omega)
  else []

theorem reverse_batch_length (ha : 3≤a) {r : Nat} (hr : 0<r ∧ r≤reverseEnd m) :
    (reverseBatch m a r ha).length=a := by
  unfold reverseBatch
  rw [dite_eq_left hr]
  try dsimp only
  split
  · simp [interval]
  · try dsimp only
    split <;> simp [interval] <;> omega

theorem reverse_batch_nodup (ha : 3≤a) (r : Nat) : (reverseBatch m a r ha).Nodup := by
  unfold reverseBatch
  split
  · try dsimp only
    split
    · apply interval_nodup
    · try dsimp only
      split
      · apply List.nodup_append.mpr
        refine ⟨?_,interval_nodup _ _ _ _,?_⟩
        · apply List.nodup_append.mpr
          refine ⟨interval_nodup _ _ _ _,interval_nodup _ _ _ _,?_⟩
          intro x hx y hy he
          subst y
          have hx' := (interval_mem _ _ _ _ x).mp hx
          have hy' := (interval_mem _ _ _ _ x).mp hy
          omega
        · intro x hx y hy he
          subst y
          have hy' := (interval_mem _ _ _ _ x).mp hy
          rcases List.mem_append.mp hx with hx | hx <;>
            have hx' := (interval_mem _ _ _ _ x).mp hx <;>
            have h := congrArg Fin.val (hx'.1.symm.trans hy'.1) <;> simp at h
      · apply interval_nodup
  · simp

/-- Every batch member is a noncenter, its reveal time equals its potential,
    and its own center's potential is at least that time. The slot range
    checks prove that the claimed connector and ordinary batches really
    implement the prescribed schedule. -/
theorem reverse_batch_member (ha : 3≤a) {r : Nat} {v : Vertex m a}
    (hv : v∈reverseBatch m a r ha) :
    0<r ∧ r≤reverseEnd m ∧ v.2.val≠0 ∧ reversePot v=r ∧ r≤F v.1.val+1 := by
  unfold reverseBatch at hv
  split at hv
  next hr =>
    refine ⟨hr.1,hr.2,?_⟩
    try dsimp only at hv
    split at hv
    next hp =>
      obtain ⟨hc,hs,he⟩ := (interval_mem _ _ _ _ v).mp hv
      have hc' := congrArg Fin.val hc
      simp at hc'
      have hpar : v.1.val%2=0 := by omega
      have htime : F v.1.val=r := by unfold F LiminalCharge47.first; omega
      have h0 : v.2.val≠0 := by omega
      have h1 : v.2.val≠1 := by omega
      exact ⟨h0,by simp [reversePot,h0,h1,hpar,show v.2.val<a+2 by omega,htime],by omega⟩
    next hp =>
      try dsimp only at hv
      split at hv
      next hq =>
        rcases List.mem_append.mp hv with hv | hv
        · rcases List.mem_append.mp hv with hv | hv
          · obtain ⟨hc,hs,he⟩ := (interval_mem _ _ _ _ v).mp hv
            have hc' := congrArg Fin.val hc
            simp at hc'
            have hpar : v.1.val%2=0 := by omega
            have htime : F v.1.val+1=r := by unfold F LiminalCharge47.first; omega
            have h1 : v.2.val=1 := by omega
            exact ⟨by omega,by simp [reverse_connector v h1,hpar,htime],by omega⟩
          · obtain ⟨hc,hs,he⟩ := (interval_mem _ _ _ _ v).mp hv
            have hc' := congrArg Fin.val hc
            simp at hc'
            have hpar : v.1.val%2=0 := by omega
            have htime : F v.1.val+1=r := by unfold F LiminalCharge47.first; omega
            have h0 : v.2.val≠0 := by omega
            have h1 : v.2.val≠1 := by omega
            have hn : ¬v.2.val<a+2 := by omega
            exact ⟨h0,by simp [reversePot,h0,h1,hpar,hn,htime],by omega⟩
        · obtain ⟨hc,hs,he⟩ := (interval_mem _ _ _ _ v).mp hv
          have hc' := congrArg Fin.val hc
          simp at hc'
          have hpar : v.1.val%2=1 := by omega
          have htime : F v.1.val=r := by unfold F LiminalCharge47.first; omega
          have h0 : v.2.val≠0 := by omega
          have h1 : v.2.val≠1 := by omega
          have hlt : v.2.val<a := by omega
          exact ⟨h0,by simp [reversePot,h0,h1,hpar,hlt,htime],by omega⟩
      next hq =>
        obtain ⟨hc,hs,he⟩ := (interval_mem _ _ _ _ v).mp hv
        have hc' := congrArg Fin.val hc
        simp at hc'
        have hpar : v.1.val%2=1 := by omega
        have htime : F v.1.val+1=r := by unfold F LiminalCharge47.first; omega
        have h0 : v.2.val≠0 := by omega
        have h1 : v.2.val≠1 := by omega
        have hn : ¬v.2.val<a := by omega
        exact ⟨h0,by simp [reversePot,h0,h1,hpar,hn,htime],by omega⟩
  next hr => simp at hv

theorem reverse_batch_disjoint (ha : 3≤a) {s t : Nat} {v : Vertex m a}
    (hne : s≠t) (hs : v∈reverseBatch m a s ha) (ht : v∈reverseBatch m a t ha) : False := by
  have h1 := (reverse_batch_member ha hs).2.2.2.1
  have h2 := (reverse_batch_member ha ht).2.2.2.1
  omega

theorem reverse_neighbors (ha : 3≤a) {r : Nat} {v u : Vertex m a}
    (hv : v∈reverseBatch m a r ha) (hu : Adj u v) : r≤reversePot u := by
  obtain ⟨_,_,h0,_,ht⟩ := reverse_batch_member ha hv
  obtain ⟨hu0,hc⟩ := adj_to_noncenter h0 hu
  rw [reverse_center u hu0]
  rcases hc with he | ⟨_,he⟩
  · rw [he]; exact ht
  · rw [he,F_next]; omega

variable (H : Prefix (Vertex m a) Adj)

theorem reverse_prefix_bound (ha : 3≤a)
    (hb : ∀ r,0<r → r≤reverseEnd m → H.batch r=reverseBatch m a r ha) :
    ∀ t≤reverseEnd m+1,∀ v,H.burned t v → reversePot v≤t := by
  apply H.potential_bound reversePot (reverseEnd m+1) (fun h => reverse_edge h)
  intro t ht v hs
  by_cases h : t≤reverseEnd m
  · obtain ⟨s,hs0,hst,hv⟩ := H.sourceReveal t v hs
    rw [hb s hs0 (by omega)] at hv
    have hp := (reverse_batch_member ha hv).2.2.2.1
    omega
  · have hp := reverse_pot_bound v; omega

/-- Literal legality for the entire prescribed prefix against every
    cumulative-source strategy, before assuming that those reveals are legal. -/
theorem reverse_prefix_legal (ha : 3≤a)
    (hb : ∀ r,0<r → r≤reverseEnd m → H.batch r=reverseBatch m a r ha) :
    ∀ r,0<r → r≤reverseEnd m → ∀ v∈H.batch r,¬H.preBurn r v := by
  intro r hr hr' v hv
  rw [hb r hr hr'] at hv
  have hp := (reverse_batch_member ha hv).2.2.2.1
  exact H.potential_legal hr (by omega) (reverse_prefix_bound H ha hb) (by omega)
    (fun u hu => reverse_neighbors ha hv hu)

theorem reverse_end_pos (hm : 0<m) : 0<reverseEnd m := by
  unfold reverseEnd; omega

/-- Even number of cells: the last full batch cannot be burned in its
    reveal round, since only its selected vertex can burn. -/
theorem reverse_final_even (ha : 3≤a) (hm : 0<m) (_he : m%2=0)
    (hb : ∀ r,0<r → r≤reverseEnd m → H.batch r=reverseBatch m a r ha) :
    ∃ v,¬H.burned (reverseEnd m) v := by
  let R := reverseEnd m
  have hR : 0<R := reverse_end_pos hm
  have hlen := reverse_batch_length (m:=m) ha (r:=R) ⟨hR,by omega⟩
  have hnd := reverse_batch_nodup (m:=m) ha R
  obtain ⟨v,hv,hn⟩ := H.one_source_not_all _ hnd (by omega) R (by
    intro v hv hburn
    have hp := (reverse_batch_member ha hv).2.2.2.1
    exact H.source_only_at hR (by omega) (reverse_prefix_bound H ha hb) (by omega)
      (fun u hu => reverse_neighbors ha hv hu) hburn)
  exact ⟨v,hn⟩

/-- For odd m the final ordinary batch lies in the last even-indexed cell.
    Its unique neighbor is that cell's center, with potential R+1. -/
theorem reverse_odd_neighbors (ha : 3≤a) (ho : m%2=1)
    {v u : Vertex m a} (hv : v∈reverseBatch m a (reverseEnd m) ha)
    (hu : Adj u v) : reverseEnd m+1≤reversePot u := by
  let R := reverseEnd m
  have hR : 0<R := by unfold R reverseEnd; omega
  have hp : (R-1)%3=0 := by unfold R reverseEnd; omega
  change v∈reverseBatch m a R ha at hv
  unfold reverseBatch at hv
  rw [dite_eq_left (show 0<R ∧ R≤reverseEnd m from ⟨hR,by omega⟩)] at hv
  dsimp only at hv
  rw [dite_eq_left hp] at hv
  obtain ⟨hc,hs,he⟩ := (interval_mem _ _ _ _ v).mp hv
  have hcell := congrArg Fin.val hc
  simp at hcell
  have hv0 : v.2.val≠0 := by omega
  obtain ⟨hu0,huc⟩ := adj_to_noncenter hv0 hu
  have hcu : u.1=v.1 := by
    rcases huc with h | ⟨h,_⟩
    · exact h
    · omega
  rw [reverse_center u hu0,hcu]
  unfold R reverseEnd at hcell
  unfold F LiminalCharge47.first reverseEnd
  omega

/-- Odd m: in the final ordinary batch, even allowing an arbitrary next
    batch, only two source choices can burn its vertices through R+1. -/
theorem reverse_final_odd (ha : 3≤a) (ho : m%2=1)
    (hb : ∀ r,0<r → r≤reverseEnd m → H.batch r=reverseBatch m a r ha) :
    ∃ v,¬H.burned (reverseEnd m+1) v := by
  let R := reverseEnd m
  have hR : 0<R := by unfold R reverseEnd; omega
  have hlen := reverse_batch_length (m:=m) ha (r:=R) ⟨hR,by omega⟩
  have hnd := reverse_batch_nodup (m:=m) ha R
  have bound := reverse_prefix_bound H ha hb
  obtain ⟨v,hv,hn⟩ := H.two_sources_not_all _ hnd (by omega) R (R+1) (by
    intro v hv hburn
    have hp := (reverse_batch_member ha hv).2.2.2.1
    rcases (H.step R v).mp hburn with hprev | ⟨u,hu,hbu⟩ | hsrc
    · exact Or.inl (H.source_only_at hR (by omega) bound (by omega)
        (fun u hu => reverse_neighbors ha hv hu) hprev)
    · have h1 := bound R (by omega) u hbu
      have h2 := reverse_odd_neighbors ha ho hv hu
      omega
    · exact Or.inr hsrc)
  exact ⟨v,hn⟩

/-- The state after the round immediately preceding the sharp upper bound
    is necessarily incomplete under this adversarial reveal prefix. -/
theorem reverse_lower_exact (ha : 3≤a) (hm : 0<m)
    (hb : ∀ r,0<r → r≤reverseEnd m → H.batch r=reverseBatch m a r ha) :
    ∃ v,¬H.burned (m+(m-1)/2+1) v := by
  by_cases he : m%2=0
  · have h := reverse_final_even H ha hm he hb
    have hr : reverseEnd m=m+(m-1)/2+1 := by unfold reverseEnd; omega
    rw [hr] at h; exact h
  · have ho : m%2=1 := by omega
    have h := reverse_final_odd H ha ho hb
    have hr : reverseEnd m+1=m+(m-1)/2+1 := by unfold reverseEnd; omega
    rw [hr] at h; exact h

/-- The earlier budget a-1 reveals two blocks of ordinary leaves per
    cell, traversing the original cell order (descending reverse index). -/
def G (m i : Nat) := 2*(m-1-i)+1

def forwardPot (v : Vertex m a) : Nat :=
  if v.2.val=0 then G m v.1.val+1
  else if v.2.val≤a then G m v.1.val
  else G m v.1.val+1

theorem forward_center (v : Vertex m a) (hv : v.2.val=0) :
    forwardPot v=G m v.1.val+1 := by simp [forwardPot,hv]

theorem forward_connector (ha : 1≤a) (v : Vertex m a) (hv : v.2.val=1) :
    forwardPot v=G m v.1.val := by simp [forwardPot,hv,ha]

theorem forward_range (v : Vertex m a) :
    G m v.1.val≤forwardPot v ∧ forwardPot v≤G m v.1.val+1 := by
  unfold forwardPot
  split
  · constructor <;> omega
  · split <;> constructor <;> omega

theorem G_next {i : Nat} (hi : i+1<m) : G m (i+1)+2=G m i := by
  unfold G; omega

theorem forward_edge (ha : 1≤a) {u v : Vertex m a} (h : Adj u v) :
    forwardPot v≤forwardPot u+1 := by
  rcases h with ⟨h0,h1,hc⟩ | ⟨h0,h1,hc⟩ | ⟨h0,h1,hc⟩ | ⟨h0,h1,hc⟩
  · have hr := forward_range v
    rw [forward_center u h0,hc]; omega
  · have hr := forward_range u
    rw [forward_center v h0,←hc]; omega
  · rw [forward_center u h0,forward_connector ha v h1,hc]
    have hi := u.1.isLt
    rw [hc] at hi
    have hG := G_next hi; omega
  · rw [forward_center v h0,forward_connector ha u h1,hc]
    have hi := v.1.isLt
    rw [hc] at hi
    have hG := G_next hi; omega

def forwardBatch (m a r : Nat) (ha : 2≤a) : List (Vertex m a) :=
  if hr : 0<r ∧ r≤2*m then
    let i : Fin m := ⟨m-1-(r-1)/2,by omega⟩
    if (r-1)%2=0 then interval i 2 (a-1) (by omega)
    else interval i (a+1) (a-1) (by omega)
  else []

theorem forward_batch_length (ha : 2≤a) {r : Nat} (hr : 0<r ∧ r≤2*m) :
    (forwardBatch m a r ha).length=a-1 := by
  unfold forwardBatch
  rw [dite_eq_left hr]
  dsimp only
  split <;> simp [interval]

theorem forward_batch_nodup (ha : 2≤a) (r : Nat) : (forwardBatch m a r ha).Nodup := by
  unfold forwardBatch
  split
  · dsimp only; split <;> apply interval_nodup
  · simp

theorem forward_batch_member (ha : 2≤a) {r : Nat} {v : Vertex m a}
    (hv : v∈forwardBatch m a r ha) :
    0<r ∧ r≤2*m ∧ 2≤v.2.val ∧ forwardPot v=r ∧ r≤G m v.1.val+1 := by
  unfold forwardBatch at hv
  split at hv
  next hr =>
    refine ⟨hr.1,hr.2,?_⟩
    dsimp only at hv
    split at hv
    next hp =>
      obtain ⟨hc,hs,he⟩ := (interval_mem _ _ _ _ v).mp hv
      have hc' := congrArg Fin.val hc
      simp at hc'
      have ht : G m v.1.val=r := by unfold G; omega
      have h0 : v.2.val≠0 := by omega
      have hle : v.2.val≤a := by omega
      exact ⟨hs,by simp [forwardPot,h0,hle,ht],by omega⟩
    next hp =>
      obtain ⟨hc,hs,he⟩ := (interval_mem _ _ _ _ v).mp hv
      have hc' := congrArg Fin.val hc
      simp at hc'
      have ht : G m v.1.val+1=r := by unfold G; omega
      have h0 : v.2.val≠0 := by omega
      have hgt : ¬v.2.val≤a := by omega
      exact ⟨by omega,by simp [forwardPot,h0,hgt,ht],by omega⟩
  next hr => simp at hv

theorem forward_batch_disjoint (ha : 2≤a) {s t : Nat} {v : Vertex m a}
    (hne : s≠t) (hs : v∈forwardBatch m a s ha) (ht : v∈forwardBatch m a t ha) : False := by
  have h1 := (forward_batch_member ha hs).2.2.2.1
  have h2 := (forward_batch_member ha ht).2.2.2.1
  omega

theorem forward_neighbors (ha : 2≤a) {r : Nat} {v u : Vertex m a}
    (hv : v∈forwardBatch m a r ha) (hu : Adj u v) : r≤forwardPot u := by
  obtain ⟨_,_,h2,_,ht⟩ := forward_batch_member ha hv
  obtain ⟨hu0,hc⟩ := adj_to_noncenter (by omega) hu
  rw [forward_center u hu0]
  rcases hc with he | ⟨h,_⟩
  · rw [he]; exact ht
  · omega

theorem forward_prefix_bound (ha : 2≤a)
    (hb : ∀ r,0<r → r≤2*m → H.batch r=forwardBatch m a r ha) :
    ∀ t≤2*m,∀ v,H.burned t v → forwardPot v≤t := by
  apply H.potential_bound forwardPot (2*m) (fun h => forward_edge (by omega) h)
  intro t ht v hs
  obtain ⟨s,hs0,hst,hv⟩ := H.sourceReveal t v hs
  rw [hb s hs0 (by omega)] at hv
  have hp := (forward_batch_member ha hv).2.2.2.1
  omega

theorem forward_prefix_legal (ha : 2≤a)
    (hb : ∀ r,0<r → r≤2*m → H.batch r=forwardBatch m a r ha) :
    ∀ r,0<r → r≤2*m → ∀ v∈H.batch r,¬H.preBurn r v := by
  intro r hr hr' v hv
  rw [hb r hr hr'] at hv
  have hp := (forward_batch_member ha hv).2.2.2.1
  exact H.potential_legal hr hr' (forward_prefix_bound H ha hb) (by omega)
    (fun u hu => forward_neighbors ha hv hu)

/-- The final cell has at least four ordinary leaves if a≥3. None
    can burn by propagation through round 2m. At most two sources
    can burn any of them, so the state remains incomplete. -/
theorem forward_lower_exact (ha : 3≤a) (hm : 0<m)
    (hb : ∀ r,0<r → r≤2*m → H.batch r=forwardBatch m a r (by omega)) :
    ∃ v,¬H.burned (2*m) v := by
  let i : Fin m := ⟨0,hm⟩
  let ls := interval (a:=a) i 2 (2*a-2) (by omega)
  have hlen : ls.length=2*a-2 := interval_length _ _ _ _
  have hnd : ls.Nodup := interval_nodup _ _ _ _
  have bound := forward_prefix_bound H (by omega) hb
  obtain ⟨v,hv,hn⟩ := H.two_sources_not_all ls hnd (by omega) (2*m-1) (2*m) (by
    intro v hv hburn
    obtain ⟨hc,hs,he⟩ := (interval_mem _ _ _ _ v).mp hv
    have hci : v.1.val=0 := by rw [hc]
    have hp : 2*m-1≤forwardPot v := by
      have h := (forward_range v).1
      rw [hci] at h; unfold G at h; omega
    have hneigh : ∀ u,Adj u v → forwardPot u=2*m := by
      intro u hu
      obtain ⟨hu0,huc⟩ := adj_to_noncenter (by omega) hu
      rcases huc with hh | ⟨h,_⟩
      · rw [forward_center u hu0,hh,hci]; unfold G; omega
      · omega
    have hstep := H.step (2*m-1) v
    rw [show 2*m-1+1=2*m by omega] at hstep
    rcases hstep.mp hburn with hprev | ⟨u,hu,hbu⟩ | hsrc
    · exact Or.inl (H.source_only_at (by omega) (by omega) bound hp
        (fun u hu => by rw [hneigh u hu]; omega) hprev)
    · have h1 := bound (2*m-1) (by omega) u hbu
      rw [hneigh u hu] at h1; omega
    · exact Or.inr hsrc)
  exact ⟨v,hn⟩

#print axioms Prefix.potential_bound
#print axioms Prefix.one_source_not_all
#print axioms Prefix.two_sources_not_all
#print axioms reverse_edge
#print axioms reverse_batch_length
#print axioms reverse_batch_nodup
#print axioms reverse_batch_member
#print axioms reverse_batch_disjoint
#print axioms reverse_prefix_legal
#print axioms reverse_odd_neighbors
#print axioms reverse_final_even
#print axioms reverse_final_odd
#print axioms reverse_lower_exact
#print axioms forward_edge
#print axioms forward_batch_length
#print axioms forward_batch_nodup
#print axioms forward_batch_member
#print axioms forward_batch_disjoint
#print axioms forward_prefix_legal
#print axioms forward_lower_exact

end LiminalChain47
