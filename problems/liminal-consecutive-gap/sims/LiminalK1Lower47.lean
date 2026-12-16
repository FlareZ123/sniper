import LiminalChain47

namespace LiminalK1Lower47
open LiminalChain47
variable {m : Nat}
abbrev V (m : Nat) := Vertex m 2

def S (i : Nat) := 2*i+1

def onePot (v : V m) : Nat :=
  S v.1.val + (if v.2.val=2 then 0 else if v.2.val=1 then 2 else 1)

theorem one_center (v : V m) (h : v.2.val=0) : onePot v=S v.1.val+1 := by
  simp [onePot,h]

theorem one_conn (v : V m) (h : v.2.val=1) : onePot v=S v.1.val+2 := by
  simp [onePot,h]

theorem one_range (v : V m) : S v.1.val≤onePot v ∧ onePot v≤S v.1.val+2 := by
  unfold onePot; split <;> (try split) <;> omega

theorem one_edge {u v : V m} (h : Adj u v) : onePot v≤onePot u+1 := by
  rcases h with ⟨h0,h1,hc⟩ | ⟨h0,h1,hc⟩ | ⟨h0,h1,hc⟩ | ⟨h0,h1,hc⟩
  · have hr := one_range v; rw [one_center u h0,hc]; omega
  · have hr := one_range u; rw [one_center v h0,←hc]; omega
  · rw [one_center u h0,one_conn v h1,hc]; unfold S; omega
  · rw [one_center v h0,one_conn u h1,hc]; unfold S; omega

def oneBatch (m r : Nat) : List (V m) :=
  if h : 0<r ∧ r≤2*m then
    let i : Fin m := ⟨(r-1)/2,by omega⟩
    interval i (2+(r-1)%2) 1 (by omega)
  else []

theorem one_batch_length {r : Nat} (h : 0<r ∧ r≤2*m) :
    (oneBatch m r).length=1 := by simp [oneBatch,h,interval]

theorem one_batch_nodup (r : Nat) : (oneBatch m r).Nodup := by
  unfold oneBatch; split
  · apply interval_nodup
  · simp

theorem one_batch_member {r : Nat} {v : V m} (hv : v∈oneBatch m r) :
    0<r ∧ r≤2*m ∧ 2≤v.2.val ∧ onePot v=r ∧ r≤S v.1.val+1 := by
  unfold oneBatch at hv; split at hv
  next h =>
    obtain ⟨hc,hs,he⟩ := (interval_mem _ _ _ _ v).mp hv
    have hc' := congrArg Fin.val hc; simp at hc'
    have h2 : v.2.val=2 ∨ v.2.val=3 := by omega
    have hi := v.2.isLt
    rcases h2 with h2|h2
    · refine ⟨h.1,h.2,by omega,?_,?_⟩ <;> simp [onePot,h2,S] <;> omega
    · refine ⟨h.1,h.2,by omega,?_,?_⟩ <;> simp [onePot,h2,S] <;> omega
  next => simp at hv

theorem one_disjoint {s t : Nat} {v : V m} (h : s≠t) (hs : v∈oneBatch m s) (ht : v∈oneBatch m t) : False := by
  have h1 := (one_batch_member hs).2.2.2.1
  have h2 := (one_batch_member ht).2.2.2.1
  omega

theorem one_neighbors {r : Nat} {u v : V m} (hv : v∈oneBatch m r) (hu : Adj u v) : r≤onePot u := by
  obtain ⟨_,_,h2,_,hR⟩ := one_batch_member hv
  obtain ⟨hu0,hc⟩ := adj_to_noncenter (by omega) hu
  rcases hc with h|⟨h,_⟩
  · rw [one_center u hu0,h]; exact hR
  · omega

variable (H : Prefix (V m) Adj)

theorem one_prefix_bound (hb : ∀ r,0<r → r≤2*m → H.batch r=oneBatch m r) :
    ∀ t≤2*m,∀ v,H.burned t v → onePot v≤t := by
  apply H.potential_bound onePot (2*m) (fun h => one_edge h)
  intro t ht v hs
  obtain ⟨s,hs0,hst,hv⟩ := H.sourceReveal t v hs
  rw [hb s hs0 (by omega)] at hv
  have hp := (one_batch_member hv).2.2.2.1; omega

theorem one_prefix_legal (hb : ∀ r,0<r → r≤2*m → H.batch r=oneBatch m r) :
    ∀ r,0<r → r≤2*m → ∀ v∈H.batch r,¬H.preBurn r v := by
  intro r hr hr' v hv
  rw [hb r hr hr'] at hv
  have hp := (one_batch_member hv).2.2.2.1
  exact H.potential_legal hr hr' (one_prefix_bound H hb) (by omega) (fun u hu => one_neighbors hv hu)

theorem one_lower_exact (hm : 0<m) (hb : ∀ r,0<r → r≤2*m → H.batch r=oneBatch m r) :
    ∃ v,¬H.burned (2*m) v := by
  let v : V m := (⟨m-1,by omega⟩,⟨1,by decide⟩)
  refine ⟨v,?_⟩; intro h
  have h' := one_prefix_bound H hb (2*m) (by omega) v h
  simp [v,onePot,S] at h'; omega

/-- Triple-cell reveal potential, with explicit values for every slot. -/
def R (i : Nat) := 4*(i/3)+1

def twoPot (v : V m) : Nat :=
  let i := v.1.val; let j := v.2.val
  R i + if i%3=0 then (if j≤1 then 1 else 0)
        else if i%3=1 then (if j=2 then 1 else 2)
        else (if j=1 then 4 else 3)

theorem two_center (v : V m) (h : v.2.val=0) : twoPot v=R v.1.val+v.1.val%3+1 := by
  unfold twoPot; simp [h]; split <;> (try split) <;> omega

theorem two_conn (v : V m) (h : v.2.val=1) :
    twoPot v=R v.1.val+(if v.1.val%3=2 then 4 else v.1.val%3+1) := by
  unfold twoPot; simp [h]; repeat' first | omega | split

theorem two_cell_range (v : V m) :
    R v.1.val+v.1.val%3≤twoPot v ∧ twoPot v≤R v.1.val+v.1.val%3+2 := by
  dsimp [twoPot]; repeat' first | omega | split

theorem two_edge {u v : V m} (h : Adj u v) : twoPot v≤twoPot u+1 := by
  rcases h with ⟨h0,h1,hc⟩ | ⟨h0,h1,hc⟩ | ⟨h0,h1,hc⟩ | ⟨h0,h1,hc⟩
  · have hr := two_cell_range v; rw [two_center u h0,hc]; omega
  · have hr := two_cell_range u; rw [two_center v h0,←hc]; omega
  · rw [two_center u h0,two_conn v h1,hc]; unfold R; split <;> omega
  · rw [two_center v h0,two_conn u h1,hc]; unfold R; split <;> omega

def twoEnd (m : Nat) := 4*(m/3)+m%3

theorem two_global_bound (v : V m) : twoPot v≤twoEnd m+1 := by
  have hi := v.1.isLt
  dsimp [twoPot, R, twoEnd]
  repeat' first | omega | split

/-- Each complete triple uses four batches of size two; the final partial
    triple uses one or two batches. -/
def twoBatch (m r : Nat) : List (V m) :=
  if hr : 0<r ∧ r≤twoEnd m then
    let i := 3*((r-1)/4)
    let A : Fin m := ⟨i,by unfold twoEnd at hr; dsimp [i]; omega⟩
    if hp : (r-1)%4=0 then interval A 2 2 (by decide)
    else
      let B : Fin m := ⟨i+1,by unfold twoEnd at hr; dsimp [i]; omega⟩
      if hq : (r-1)%4=1 then interval A 1 1 (by decide) ++ interval B 2 1 (by decide)
      else
        let C : Fin m := ⟨i+2,by unfold twoEnd at hr; dsimp [i]; omega⟩
        if (r-1)%4=2 then interval B 1 1 (by decide) ++ interval B 3 1 (by decide)
        else interval C 2 2 (by decide)
  else []

theorem two_batch_length {r : Nat} (h : 0<r ∧ r≤twoEnd m) :
    (twoBatch m r).length=2 := by
  unfold twoBatch; rw [dite_eq_left h]; dsimp only
  split
  · simp [interval]
  · (try dsimp only)
    split
    · simp [interval]
    · (try dsimp only)
      split <;> simp [interval]

theorem two_batch_nodup (r : Nat) : (twoBatch m r).Nodup := by
  unfold twoBatch; split
  · (try dsimp only)
    split
    · apply interval_nodup
    · (try dsimp only)
      split
      · apply List.nodup_append.mpr
        refine ⟨interval_nodup _ _ _ _,interval_nodup _ _ _ _,?_⟩
        intro x hx y hy he; subst y
        have hx' := (interval_mem _ _ _ _ x).mp hx
        have hy' := (interval_mem _ _ _ _ x).mp hy
        omega
      · (try dsimp only)
        split
        · apply List.nodup_append.mpr
          refine ⟨interval_nodup _ _ _ _,interval_nodup _ _ _ _,?_⟩
          intro x hx y hy he; subst y
          have hx' := (interval_mem _ _ _ _ x).mp hx
          have hy' := (interval_mem _ _ _ _ x).mp hy
          omega
        · apply interval_nodup
  · simp

theorem two_batch_member {r : Nat} {v : V m} (hv : v∈twoBatch m r) :
    0<r ∧ r≤twoEnd m ∧ v.2.val≠0 ∧ twoPot v=r ∧ r≤R v.1.val+v.1.val%3+1 := by
  unfold twoBatch at hv; split at hv
  next hr =>
    refine ⟨hr.1,hr.2,?_⟩; (try dsimp only at hv)
    split at hv
    next hp =>
      obtain ⟨hc,hs,he⟩ := (interval_mem _ _ _ _ v).mp hv
      have hc' := congrArg Fin.val hc; simp at hc'
      have hi : v.1.val%3=0 := by omega
      have hj : ¬v.2.val≤1 := by omega
      exact ⟨by omega,by simp [twoPot,hi,hj,R]; omega,by unfold R; omega⟩
    next hp =>
      (try dsimp only at hv)
      split at hv
      next hq =>
        rw [List.mem_append] at hv; rcases hv with hv|hv
        · obtain ⟨hc,hs,he⟩ := (interval_mem _ _ _ _ v).mp hv
          have hc' := congrArg Fin.val hc; simp at hc'
          have hi : v.1.val%3=0 := by omega
          have hj : v.2.val≤1 := by omega
          exact ⟨by omega,by simp [twoPot,hi,hj,R]; omega,by unfold R; omega⟩
        · obtain ⟨hc,hs,he⟩ := (interval_mem _ _ _ _ v).mp hv
          have hc' := congrArg Fin.val hc; simp at hc'
          have hi : v.1.val%3=1 := by omega
          have hj : v.2.val=2 := by omega
          exact ⟨by omega,by simp [twoPot,hi,hj,R]; omega,by unfold R; omega⟩
      next hq =>
        (try dsimp only at hv)
        split at hv
        next ht =>
          rw [List.mem_append] at hv; rcases hv with hv|hv
          all_goals
            obtain ⟨hc,hs,he⟩ := (interval_mem _ _ _ _ v).mp hv
            have hc' := congrArg Fin.val hc; simp at hc'
            have hi : v.1.val%3=1 := by omega
            have hj : v.2.val≠2 := by omega
            exact ⟨by omega,by simp [twoPot,hi,hj,R]; omega,by unfold R; omega⟩
        next ht =>
          obtain ⟨hc,hs,he⟩ := (interval_mem _ _ _ _ v).mp hv
          have hc' := congrArg Fin.val hc; simp at hc'
          have hi : v.1.val%3=2 := by omega
          have hj : v.2.val≠1 := by omega
          exact ⟨by omega,by simp [twoPot,hi,hj,R]; omega,by unfold R; omega⟩
  next => simp at hv

theorem two_disjoint {s t : Nat} {v : V m} (h : s≠t) (hs : v∈twoBatch m s) (ht : v∈twoBatch m t) : False := by
  have h1 := (two_batch_member hs).2.2.2.1
  have h2 := (two_batch_member ht).2.2.2.1; omega

theorem two_neighbors {r : Nat} {u v : V m} (hv : v∈twoBatch m r) (hu : Adj u v) : r≤twoPot u := by
  obtain ⟨_,_,h0,_,hR⟩ := two_batch_member hv
  obtain ⟨hu0,hc⟩ := adj_to_noncenter h0 hu
  rw [two_center u hu0]; rcases hc with h|⟨_,h⟩
  · rw [h]; exact hR
  · rw [h]; unfold R at *; omega

theorem two_prefix_bound (hb : ∀ r,0<r → r≤twoEnd m → H.batch r=twoBatch m r) :
    ∀ t≤twoEnd m+1,∀ v,H.burned t v → twoPot v≤t := by
  apply H.potential_bound twoPot (twoEnd m+1) (fun h => two_edge h)
  intro t ht v hs
  by_cases h : t≤twoEnd m
  · obtain ⟨s,hs0,hst,hv⟩ := H.sourceReveal t v hs
    rw [hb s hs0 (by omega)] at hv
    have hp := (two_batch_member hv).2.2.2.1; omega
  · have hp := two_global_bound v; omega

theorem two_prefix_legal (hb : ∀ r,0<r → r≤twoEnd m → H.batch r=twoBatch m r) :
    ∀ r,0<r → r≤twoEnd m → ∀ v∈H.batch r,¬H.preBurn r v := by
  intro r hr hr' v hv
  rw [hb r hr hr'] at hv
  have hp := (two_batch_member hv).2.2.2.1
  exact H.potential_legal hr (by omega) (two_prefix_bound H hb) (by omega)
    (fun u hu => two_neighbors hv hu)

theorem two_final_full (hm : 0<m) (hb : ∀ r,0<r → r≤twoEnd m → H.batch r=twoBatch m r) :
    ∃ v,¬H.burned (twoEnd m) v := by
  have hR : 0<twoEnd m := by unfold twoEnd; omega
  have hlen := two_batch_length (m:=m) (r:=twoEnd m) ⟨hR,by omega⟩
  obtain ⟨v,hv,hn⟩ := H.one_source_not_all _ (two_batch_nodup (m:=m) (twoEnd m)) (by omega) (twoEnd m) (by
    intro v hv hburn
    have hp := (two_batch_member hv).2.2.2.1
    exact H.source_only_at hR (by omega) (two_prefix_bound H hb) (by omega)
      (fun u hu => two_neighbors hv hu) hburn)
  exact ⟨v,hn⟩

/-- A partial final triple has three pendant noncenters whose common center
    cannot burn before the round after the prefix. -/
theorem two_final_partial (hm : 0<m) (hp : m%3≠0)
    (hb : ∀ r,0<r → r≤twoEnd m → H.batch r=twoBatch m r) :
    ∃ v,¬H.burned (twoEnd m+1) v := by
  let i : Fin m := ⟨m-1,by omega⟩
  let ls : List (V m) := interval i 1 3 (by decide)
  have hR : 0<twoEnd m := by unfold twoEnd; omega
  have hlen : ls.length=3 := by simp [ls,interval]
  have hn := interval_nodup (a:=2) i 1 3 (by decide)
  have bound := two_prefix_bound H hb
  obtain ⟨v,hv,hu⟩ := H.two_sources_not_all ls hn (by omega) (twoEnd m) (twoEnd m+1) (by
    intro v hv hburn
    obtain ⟨hc,hs,he⟩ := (interval_mem _ _ _ _ v).mp hv
    have hc' := congrArg Fin.val hc; simp [i] at hc'
    have hvpot : twoEnd m≤twoPot v := by
      dsimp [twoPot,R,twoEnd]; repeat' first | omega | split
    have hneigh : ∀ u,Adj u v → twoEnd m+1≤twoPot u := by
      intro u hu
      obtain ⟨hu0,huc⟩ := adj_to_noncenter (by omega) hu
      have hi : u.1=v.1 := by
        rcases huc with h|⟨_,h⟩
        · exact h
        · have hul := u.1.isLt; omega
      rw [two_center u hu0,hi]; unfold R twoEnd; omega
    rcases (H.step (twoEnd m) v).mp hburn with hprev | ⟨u,hu,hbu⟩ | hsrc
    · exact Or.inl (H.source_only_at hR (by omega) bound hvpot (fun u hu => by have h := hneigh u hu; omega) hprev)
    · have h1 := bound (twoEnd m) (by omega) u hbu
      have h2 := hneigh u hu; omega
    · exact Or.inr hsrc)
  exact ⟨v,hu⟩

theorem two_lower_exact (hm : 0<m) (hb : ∀ r,0<r → r≤twoEnd m → H.batch r=twoBatch m r) :
    ∃ v,¬H.burned (m+(m-1)/3+1) v := by
  by_cases h : m%3=0
  · have hh := two_final_full H hm hb
    have he : twoEnd m=m+(m-1)/3+1 := by unfold twoEnd; omega
    rwa [he] at hh
  · have hh := two_final_partial H hm h hb
    have he : twoEnd m+1=m+(m-1)/3+1 := by unfold twoEnd; omega
    rwa [he] at hh

theorem gap_arithmetic (m : Nat) (hm : 0<m) : 2*m+1-(m+(m-1)/3+2)=2*m/3 := by omega

#print axioms one_edge
#print axioms one_batch_length
#print axioms one_batch_nodup
#print axioms one_disjoint
#print axioms one_prefix_legal
#print axioms one_lower_exact
#print axioms two_edge
#print axioms two_batch_length
#print axioms two_batch_nodup
#print axioms two_disjoint
#print axioms two_prefix_legal
#print axioms two_final_partial
#print axioms two_lower_exact
#print axioms gap_arithmetic

end LiminalK1Lower47
