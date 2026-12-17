import PathWeakCapacity42

namespace PathGap121
open PathWeakCapacity42

/-- Weak reachability on a finite path, using its literal unique interval.
    Rank values encode an order with smaller values earlier. -/
def Reach (rank : Nat → Nat) (r v w : Nat) : Prop :=
  (v ≤ w + r ∧ w ≤ v + r) ∧
  ∀ x, min v w ≤ x → x ≤ max v w → rank w ≤ rank x

/-- Cardinality bound on each weak reach set, encoded as all distinct finite
    lists of witnesses (equivalent to cardinality on a finite interval). -/
def Width (rank : Nat → Nat) (r q lo hi : Nat) : Prop :=
  ∀ v, lo ≤ v → v ≤ hi → ∀ ws : List Nat, ws.Nodup →
    (∀ w ∈ ws, lo ≤ w ∧ w ≤ hi ∧ Reach rank r v w) → ws.length ≤ q

def Early (rank : Nat → Nat) (lo hi : Nat) : Prop :=
  ∀ x, lo < x → x < hi → rank lo ≤ rank x ∧ rank hi ≤ rank x

def Witnesses (rank : Nat → Nat) (r lo hi v : Nat) (ws : List Nat) : Prop :=
  ws.Nodup ∧ ∀ w ∈ ws, lo ≤ w ∧ w ≤ hi ∧ Reach rank r v w

/-- Monotonicity when taking a subinterval. -/
theorem width_sub {rank r q lo hi a b} (hw : Width rank r q lo hi)
    (ha : lo ≤ a) (hb : b ≤ hi) : Width rank r q a b := by
  intro v hv₁ hv₂ ws hn hr
  apply hw v (by omega) (by omega) ws hn
  intro w hm
  obtain ⟨hl, hh, h⟩ := hr w hm
  exact ⟨by omega, by omega, h⟩

theorem reach_of_le {rank : Nat → Nat} {r v w : Nat}
    (hd₁ : v ≤ w+r) (hd₂ : w ≤ v+r)
    (hm : ∀ x, min v w ≤ x → x ≤ max v w → rank w ≤ rank x) :
    Reach rank r v w := ⟨⟨hd₁, hd₂⟩, hm⟩

theorem reaches_early_left {rank r lo hi v} (he : Early rank lo hi)
    (hv₁ : lo < v) (hv₂ : v < hi) (hd : v ≤ lo+r) : Reach rank r v lo := by
  refine ⟨⟨hd, by omega⟩, ?_⟩
  intro x hx₁ hx₂
  rw [Nat.min_eq_right (by omega)] at hx₁
  rw [Nat.max_eq_left (by omega)] at hx₂
  by_cases hx : x = lo
  · simp [hx]
  · exact (he x (by omega) (by omega)).1

theorem reaches_early_right {rank r lo hi v} (he : Early rank lo hi)
    (hv₁ : lo < v) (hv₂ : v < hi) (hd : hi ≤ v+r) : Reach rank r v hi := by
  refine ⟨⟨by omega, hd⟩, ?_⟩
  intro x hx₁ hx₂
  rw [Nat.min_eq_left (by omega)] at hx₁
  rw [Nat.max_eq_right (by omega)] at hx₂
  by_cases hx : x = hi
  · simp [hx]
  · exact (he x (by omega) (by omega)).2

/-- A Cartesian tree of interval minima. Labels are implicit inorder positions. -/
def Ordered (rank : Nat → Nat) (lo : Nat) : Tree → Prop
  | .empty => True
  | .node l s => Ordered rank lo l ∧ Ordered rank (lo+size l+1) s ∧
      ∀ x, lo ≤ x → x < lo+size (.node l s) → rank (lo+size l) ≤ rank x

/-- An interval minimum exists; no injectivity needed for the non-strict minimum. -/
theorem interval_min (rank : Nat → Nat) (lo n : Nat) (hn : 0 < n) :
    ∃ k, lo ≤ k ∧ k < lo+n ∧ ∀ x, lo ≤ x → x < lo+n → rank k ≤ rank x := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hz : n = 0
    · refine ⟨lo, by omega, by omega, ?_⟩
      intro x hx₁ hx₂
      have hx : x = lo := by omega
      simp [hx]
    · obtain ⟨k,hk₁,hk₂,hk⟩ := ih (by omega)
      by_cases h : rank k ≤ rank (lo+n)
      · refine ⟨k,hk₁,by omega,?_⟩
        intro x hx₁ hx₂
        by_cases hx : x < lo+n
        · exact hk x hx₁ hx
        · have e : x = lo+n := by omega
          simpa [e] using h
      · refine ⟨lo+n,by omega,by omega,?_⟩
        intro x hx₁ hx₂
        by_cases hx : x < lo+n
        · exact Nat.le_trans (by omega) (hk x hx₁ hx)
        · have e : x = lo+n := by omega
          simp [e]

/-- The Cartesian representation exists for every ordered interval. -/
theorem ordered_exists (rank : Nat → Nat) (n lo : Nat) :
    ∃ t, size t = n ∧ Ordered rank lo t := by
  induction n using Nat.strongRecOn generalizing lo with
  | ind n ih =>
    by_cases hn : n = 0
    · subst n
      exact ⟨.empty,rfl,trivial⟩
    · obtain ⟨k,hk₁,hk₂,hk⟩ := interval_min rank lo n (by omega)
      obtain ⟨l,hl,hol⟩ := ih (k-lo) (by omega) lo
      obtain ⟨s,hs,hos⟩ := ih (lo+n-k-1) (by omega) (k+1)
      refine ⟨.node l s, ?_, ?_⟩
      · simp only [size,hl,hs]
        omega
      · simp only [Ordered, size, hl, hs]
        have e : lo+(k-lo)=k := by omega
        rw [e]
        refine ⟨hol, hos, ?_⟩
        intro x hx₁ hx₂
        apply hk x hx₁
        omega

/-- Depth at a literal inorder index (zero-based). -/
def depthAt : Tree → Nat → Nat
  | .empty, _ => 0
  | .node l s, i =>
    if i < size l then depthAt l i + 1
    else if i = size l then 1
    else depthAt s (i-size l-1) + 1

theorem depthAt_getOpt (t : Tree) (i : Nat) (hi : i < size t) :
    (inorderDepths t)[i]? = some (depthAt t i) := by
  induction t generalizing i with
  | empty => simp [size] at hi
  | node l s il is =>
    simp only [depthAt, inorderDepths]
    by_cases h₁ : i < size l
    · rw [ite_eq_left h₁, List.getElem?_append_left (by simp [inorder_length]; exact h₁), List.getElem?_map, il i h₁]
      rfl
    · rw [ite_eq_right h₁, List.getElem?_append_right (by simp [inorder_length]; omega)]
      simp only [List.length_map,inorder_length]
      by_cases h₂ : i = size l
      · rw [ite_eq_left h₂, show i-size l=0 by omega]
        rfl
      · rw [ite_eq_right h₂, show i-size l=(i-size l-1)+1 by omega, List.getElem?_cons_succ,List.getElem?_map]
        have hi' : i-size l-1 < size s := by simp [size] at hi; omega
        rw [is _ hi']
        rfl

theorem depthAt_get (t : Tree) (i : Nat) (hi : i < size t) :
    depthAt t i = (inorderDepths t)[i]'(by rw [inorder_length]; exact hi) := by
  have hh := depthAt_getOpt t i hi
  rw [List.getElem?_eq_getElem (by rw [inorder_length]; exact hi)] at hh
  exact (Option.some.inj hh).symm

/-- If every literal inorder depth is <=h, so is tree height. -/
theorem height_from_depths (t : Tree) (h : Nat)
    (hd : ∀ i, i < size t → depthAt t i ≤ h) : height t ≤ h := by
  induction t generalizing h with
  | empty => simp [height]
  | node l s il is =>
    have hp : 1 ≤ h := by
      have hh := hd (size l) (by simp [size]; omega)
      simpa [depthAt] using hh
    have hl := il (h-1) (by
      intro i hi
      have hh := hd i (by simp [size]; omega)
      simp [depthAt, hi] at hh
      omega)
    have hs := is (h-1) (by
      intro i hi
      have hh := hd (size l+1+i) (by simp [size]; omega)
      have hn : ¬size l+1+i < size l := by omega
      have hne : size l+1+i ≠ size l := by omega
      simp only [depthAt,ite_eq_right hn,ite_eq_right hne,show size l+1+i-size l-1=i by omega] at hh
      omega)
    simp only [height]
    have hm : max (height l) (height s) ≤ h-1 := Nat.max_le.mpr ⟨hl,hs⟩
    omega

/-- Every internal vertex reaches a list of ancestors with length its literal
    inorder depth, as long as the interval is shorter than the radius. -/
theorem ancestors_witness (rank : Nat → Nat) (r lo : Nat) (t : Tree)
    (ho : Ordered rank lo t) (hr : size t ≤ r+1)
    (i : Nat) (hi : i < size t) :
    ∃ ws, Witnesses rank r lo (lo+size t-1) (lo+i) ws ∧
      ws.length = depthAt t i := by
  induction t generalizing lo i with
  | empty => simp [size] at hi
  | node l s il is =>
    obtain ⟨hol,hos,hom⟩ := ho
    simp only [size] at hr hi ⊢
    let k := lo+size l
    have hroot : Reach rank r (lo+i) k := by
      refine ⟨⟨by dsimp [k]; omega,by dsimp [k]; omega⟩,?_⟩
      intro x hx₁ hx₂
      apply hom x
      · dsimp [k] at hx₁
        omega
      · simp only [size]
        dsimp [k] at hx₂
        omega
    by_cases hl : i < size l
    · obtain ⟨ws,⟨hn,hws⟩,hlen⟩ := il lo hol (by omega) i hl
      refine ⟨k::ws,⟨?_,?_⟩,?_⟩
      · rw [List.nodup_cons]
        refine ⟨?_,hn⟩
        intro hm
        have hh := hws k hm
        dsimp [k] at hh
        omega
      · intro w hw
        simp only [List.mem_cons] at hw
        rcases hw with rfl | hw
        · exact ⟨by dsimp [k]; omega,by dsimp [k]; omega,hroot⟩
        · obtain ⟨hw₁,hw₂,hreach⟩ := hws w hw
          exact ⟨hw₁,by omega,hreach⟩
      · simp [depthAt,hl,hlen]
    · by_cases he : i = size l
      · refine ⟨[k],⟨by simp,?_⟩,?_⟩
        · intro w hw
          simp only [List.mem_singleton] at hw
          subst w
          exact ⟨by dsimp [k]; omega,by dsimp [k]; omega,hroot⟩
        · simp [depthAt,he]
      · let j := i-size l-1
        have hj : j < size s := by dsimp [j]; omega
        obtain ⟨ws,⟨hn,hws⟩,hlen⟩ := is (lo+size l+1) hos (by omega) j hj
        refine ⟨k::ws,⟨?_,?_⟩,?_⟩
        · rw [List.nodup_cons]
          refine ⟨?_,hn⟩
          intro hm
          have hh := hws k hm
          dsimp [k] at hh
          omega
        · intro w hw
          simp only [List.mem_cons] at hw
          rcases hw with rfl | hw
          · exact ⟨by dsimp [k]; omega,by dsimp [k]; omega,hroot⟩
          · obtain ⟨hw₁,hw₂,hreach⟩ := hws w hw
            have e : lo+size l+1+j = lo+i := by dsimp [j]; omega
            rw [e] at hreach
            exact ⟨by omega,by omega,hreach⟩
        · simp [depthAt,hl,he,hlen,j]

/-- Add a new distinct reachable witness to a list. -/
theorem witness_cons {rank r lo hi v w ws} (hw : Witnesses rank r lo hi v ws)
    (hn : w ∉ ws) (hl : lo ≤ w) (hh : w ≤ hi) (hr : Reach rank r v w) :
    Witnesses rank r lo hi v (w::ws) := by
  refine ⟨List.nodup_cons.mpr ⟨hn, hw.1⟩, ?_⟩
  intro x hx
  simp only [List.mem_cons] at hx
  rcases hx with rfl | hx
  · exact ⟨hl,hh,hr⟩
  · exact hw.2 x hx

theorem witness_enlarge {rank r lo hi a b v ws} (hw : Witnesses rank r lo hi v ws)
    (hl : a ≤ lo) (hh : hi ≤ b) : Witnesses rank r a b v ws := by
  refine ⟨hw.1,?_⟩
  intro w hm
  obtain ⟨hw₁,hw₂,hr⟩ := hw.2 w hm
  exact ⟨by omega,by omega,hr⟩

theorem witness_length_le {rank r q lo hi v ws} (hw : Width rank r q lo hi)
    (hl : lo ≤ v) (hh : v ≤ hi) (hws : Witnesses rank r lo hi v ws) : ws.length ≤ q :=
  hw v hl hh ws hws.1 hws.2

/-- The gap tree comes with both near-endpoint witnesses for each interior
    vertex. The hypotheses allow an empty interior. -/
theorem gap_tree (rank : Nat → Nat) (r lo hi : Nat) (hd : lo < hi)
    (hr : hi-lo ≤ r+1) (he : Early rank lo hi) :
    ∃ t : Tree, size t = hi-lo-1 ∧
      ∀ i, i < size t → ∃ ws, Witnesses rank r lo hi (lo+1+i) ws ∧
        ws.length = depthAt t i + 2 := by
  obtain ⟨t,ht,ho⟩ := ordered_exists rank (hi-lo-1) (lo+1)
  refine ⟨t,ht,?_⟩
  intro i hi'
  obtain ⟨ws,hws,hlen⟩ := ancestors_witness rank r (lo+1) t ho (by omega) i hi'
  have hn₁ : lo ∉ ws := by
    intro hm
    have h := hws.2 lo hm
    omega
  have hn₂ : hi ∉ lo::ws := by
    simp only [List.mem_cons,not_or]
    refine ⟨by omega,?_⟩
    intro hm
    have h := hws.2 hi hm
    omega
  have hws' := witness_enlarge hws (a:=lo) (b:=hi) (by omega) (by omega)
  have hw₁ := witness_cons hws' hn₁ (by omega) (by omega)
    (reaches_early_left he (v:=lo+1+i) (by omega) (by omega) (by omega) (r:=r))
  have hw₂ := witness_cons hw₁ hn₂ (by omega) (by omega)
    (reaches_early_right he (v:=lo+1+i) (by omega) (by omega) (by omega) (r:=r))
  exact ⟨hi::lo::ws,hw₂,by simp [hlen]⟩

/-- Pointwise initial shallow depths imply the prefix bound used by A42. -/
theorem takeWhile_prefix (xs : List Nat) (p h : Nat) (hp : p ≤ xs.length)
    (hh : ∀ i, (hi : i < p) → xs[i]'(by omega) < h) :
    p ≤ (xs.takeWhile (fun d => decide (d<h))).length := by
  induction p generalizing xs with
  | zero => omega
  | succ p ih =>
    cases xs with
    | nil => simp at hp
    | cons a xs =>
      have ha := hh 0 (by omega)
      simp only [List.getElem_cons_zero] at ha
      have hp' : p ≤ xs.length := by simp at hp; omega
      have hh' : ∀ i, (hi : i < p) → xs[i]'(by omega) < h := by
        intro i hi
        have ht := hh (i+1) (by omega)
        simpa using ht
      have ht := ih xs hp' hh'
      simp [ha]
      omega

theorem prefix_from_depth (t : Tree) (p h : Nat) (hp : p ≤ size t)
    (hh : ∀ i, i < p → depthAt t i < h) : p ≤ shallowPrefix h t := by
  rw [shallowPrefix_semantics]
  apply takeWhile_prefix (hp:=by rw [inorder_length]; exact hp)
  intro i hi
  have hi' : i < size t := by omega
  rw [← depthAt_get t i hi']
  exact hh i hi

def mirror : Tree → Tree
  | .empty => .empty
  | .node l s => .node (mirror s) (mirror l)

theorem mirror_size (t : Tree) : size (mirror t) = size t := by
  induction t with
  | empty => rfl
  | node l s il is => simp [mirror,size,il,is,Nat.add_comm]

theorem mirror_height (t : Tree) : height (mirror t) = height t := by
  induction t with
  | empty => rfl
  | node l s il is => simp [mirror,height,il,is,Nat.max_comm]

theorem mirror_inorder (t : Tree) : inorderDepths (mirror t) = (inorderDepths t).reverse := by
  induction t with
  | empty => rfl
  | node l s il is =>
    simp [mirror,inorderDepths,il,is,List.reverse_append,List.map_reverse,List.append_assoc]

theorem mirror_depth (t : Tree) (i : Nat) (hi : i < size t) :
    depthAt (mirror t) i = depthAt t (size t-1-i) := by
  have hm : i < size (mirror t) := by rw [mirror_size]; exact hi
  rw [depthAt_get (mirror t) i hm,depthAt_get t (size t-1-i) (by omega)]
  simp only [mirror_inorder,List.getElem_reverse,inorder_length]

theorem prefix_capacity_pointwise (t : Tree) (p h : Nat) (ht : height t ≤ h)
    (hp : p ≤ size t) (hh : ∀ i, i < p → depthAt t i < h) :
    size t+p+1 ≤ 2^h :=
  shallow_end_capacity h t p ht (prefix_from_depth t p h hp hh)

theorem suffix_capacity_pointwise (t : Tree) (p h : Nat) (ht : height t ≤ h)
    (hp : p ≤ size t) (hh : ∀ i, size t-p ≤ i → i < size t → depthAt t i < h) :
    size t+p+1 ≤ 2^h := by
  have H := prefix_capacity_pointwise (mirror t) p h (by rw [mirror_height]; exact ht)
    (by rw [mirror_size]; exact hp) (by
      intro i hi
      rw [mirror_depth t i (by omega)]
      exact hh _ (by omega) (by omega))
  simpa [mirror_size] using H

/-- Ordinary capacity and the complete-height bound for a short early gap. -/
theorem short_gap_capacity {rank : Nat → Nat} {r h lo hi : Nat}
    (hd : lo < hi) (hr : hi-lo ≤ r+1) (he : Early rank lo hi)
    (hw : Width rank r (h+2) lo hi) : hi-lo ≤ 2^h := by
  obtain ⟨t,ht,hws⟩ := gap_tree rank r lo hi hd hr he
  have H : height t ≤ h := height_from_depths t h (by
    intro i hi'
    obtain ⟨ws,hw',hlen⟩ := hws i hi'
    have hb := witness_length_le hw (v:=lo+1+i) (by omega) (by omega) hw'
    omega)
  have hc := size_prefix_capacity h t H
  omega

/-- For a short gap whose first p interiors additionally reach an exterior
    vertex e, obtain the strengthened prefix capacity. -/
theorem gap_prefix_capacity {rank : Nat → Nat} {r h lo hi a b e p : Nat}
    (hd : lo < hi) (hr : hi-lo ≤ r+1) (he : Early rank lo hi)
    (hw : Width rank r (h+2) a b) (ha : a ≤ lo) (hb : hi ≤ b)
    (hep : a ≤ e ∧ e ≤ b ∧ (e < lo ∨ hi < e)) (hp : p ≤ hi-lo-1)
    (hreach : ∀ i, i < p → Reach rank r (lo+1+i) e) : hi-lo+p ≤ 2^h := by
  obtain ⟨t,ht,hws⟩ := gap_tree rank r lo hi hd hr he
  have H : height t ≤ h := height_from_depths t h (by
    intro i hi'
    obtain ⟨ws,hw',hlen⟩ := hws i hi'
    have hh := witness_length_le (width_sub hw ha hb) (v:=lo+1+i) (by omega) (by omega) hw'
    omega)
  have H' : ∀ i, i < p → depthAt t i < h := by
    intro i hi'
    obtain ⟨ws,hw',hlen⟩ := hws i (by omega)
    have hn : e ∉ ws := by
      intro hm
      have h := hw'.2 e hm
      rcases hep.2.2 with hlt | hgt <;> omega
    have hwe := witness_cons (witness_enlarge hw' ha hb) hn hep.1 hep.2.1 (hreach i hi')
    have hl := witness_length_le hw (v:=lo+1+i) (by omega) (by omega) hwe
    simp only [List.length_cons] at hl
    omega
  have hcap := prefix_capacity_pointwise t p h H (by omega) H'
  omega

theorem gap_suffix_capacity {rank : Nat → Nat} {r h lo hi a b e p : Nat}
    (hd : lo < hi) (hr : hi-lo ≤ r+1) (he : Early rank lo hi)
    (hw : Width rank r (h+2) a b) (ha : a ≤ lo) (hb : hi ≤ b)
    (hep : a ≤ e ∧ e ≤ b ∧ (e < lo ∨ hi < e)) (hp : p ≤ hi-lo-1)
    (hreach : ∀ i, hi-lo-1-p ≤ i → i < hi-lo-1 → Reach rank r (lo+1+i) e) :
    hi-lo+p ≤ 2^h := by
  obtain ⟨t,ht,hws⟩ := gap_tree rank r lo hi hd hr he
  have H : height t ≤ h := height_from_depths t h (by
    intro i hi'
    obtain ⟨ws,hw',hlen⟩ := hws i hi'
    have hh := witness_length_le (width_sub hw ha hb) (v:=lo+1+i) (by omega) (by omega) hw'
    omega)
  have H' : ∀ i, size t-p ≤ i → i < size t → depthAt t i < h := by
    intro i hi₁ hi₂
    obtain ⟨ws,hw',hlen⟩ := hws i hi₂
    have hn : e ∉ ws := by
      intro hm
      have h := hw'.2 e hm
      rcases hep.2.2 with hlt | hgt <;> omega
    have hwe := witness_cons (witness_enlarge hw' ha hb) hn hep.1 hep.2.1
      (hreach i (by omega) (by omega))
    have hl := witness_length_le hw (v:=lo+1+i) (by omega) (by omega) hwe
    simp only [List.length_cons] at hl
    omega
  have hcap := suffix_capacity_pointwise t p h H (by omega) H'
  omega

/-- Earliest interior splits an early-ended gap into two early-ended gaps. -/
theorem early_split {rank : Nat → Nat} {lo hi k : Nat}
    (hl : lo < k) (hh : k < hi) (he : Early rank lo hi)
    (hk : ∀ x, lo < x → x < hi → rank k ≤ rank x) :
    Early rank lo k ∧ Early rank k hi := by
  constructor
  · intro x hx₁ hx₂
    exact ⟨(he x hx₁ (by omega)).1,hk x hx₁ (by omega)⟩
  · intro x hx₁ hx₂
    exact ⟨hk x (by omega) hx₂,(he x (by omega) hx₂).2⟩

/-- Main graph-theoretic gap bound with literal interval reachability. -/
theorem no_long_gap (rank : Nat → Nat) (r h d lo hi : Nat) (hm : 2^h < r)
    (hd : hi-lo=d) (he : Early rank lo hi) (hw : Width rank r (h+2) lo hi) :
    d ≤ 2^h := by
  induction d using Nat.strongRecOn generalizing lo hi with
  | ind d ih =>
    by_cases hshort : d ≤ r+1
    · by_cases hlen : lo < hi
      · have hc := short_gap_capacity hlen (by omega) he hw
        omega
      · have hp := one_le_pow_two h
        omega
    · obtain ⟨k,hk₁,hk₂,hk⟩ := interval_min rank (lo+1) (hi-lo-1) (by omega)
      have hlk : lo < k := by omega
      have hkh : k < hi := by omega
      have hmin : ∀ x, lo < x → x < hi → rank k ≤ rank x := by
        intro x hx₁ hx₂
        exact hk x (by omega) (by omega)
      obtain ⟨hel,her⟩ := early_split hlk hkh he hmin
      have ha := ih (k-lo) (by omega) lo k rfl hel (width_sub hw (by omega) (by omega))
      have hb := ih (hi-k) (by omega) k hi rfl her (width_sub hw (by omega) (by omega))
      let p := r-(hi-k)
      let p' := r-(k-lo)
      have hcapl := gap_suffix_capacity (h:=h) (lo:=lo) (hi:=k) (a:=lo) (b:=hi)
        (e:=hi) (p:=p) hlk (by omega) hel hw (by omega) (by omega)
        ⟨by omega,by omega,Or.inr hkh⟩ (by dsimp [p]; omega) (by
          intro i hi₁ hi₂
          apply reaches_early_right he (by omega) (by omega)
          dsimp [p] at hi₁
          omega)
      have hcapr := gap_prefix_capacity (h:=h) (lo:=k) (hi:=hi) (a:=lo) (b:=hi)
        (e:=lo) (p:=p') hkh (by omega) her hw (by omega) (by omega)
        ⟨by omega,by omega,Or.inl hlk⟩ (by dsimp [p']; omega) (by
          intro i hi₁
          apply reaches_early_left he (by omega) (by dsimp [p'] at hi₁; omega)
          dsimp [p'] at hi₁
          omega)
      dsimp [p,p'] at hcapl hcapr
      omega

#print axioms ordered_exists
#print axioms ancestors_witness
#print axioms gap_tree
#print axioms no_long_gap
/-- The last inorder vertex of a node with a nonempty right subtree. -/
theorem depth_last_node (l s : Tree) (hs : 0 < size s) :
    depthAt (.node l s) (size (.node l s)-1) = depthAt s (size s-1)+1 := by
  have hi : size (.node l s)-1=size l+size s := by simp [size]
  rw [hi]
  have h₁ : ¬size l+size s<size l := by omega
  have h₂ : ¬size l+size s=size l := by omega
  simp only [depthAt,ite_eq_right h₁,ite_eq_right h₂,show size l+size s-size l-1=size s-1 by omega]

/-- Equality in the shallow-prefix capacity forces the opposite endpoint
    to have full depth, provided the shallow prefix is proper. -/
theorem prefix_equality_last (h : Nat) (t : Tree) (p : Nat)
    (ht : height t ≤ h) (hp : p ≤ shallowPrefix h t) (hproper : p < size t)
    (heq : size t+p+1=2^h) : depthAt t (size t-1)=h := by
  induction h generalizing t p with
  | zero =>
    cases t with
    | empty => simp [size] at hproper
    | node l s => simp [height] at ht
  | succ h ih =>
    cases t with
    | empty => simp [size] at hproper
    | node l s =>
      have hm : max (height l) (height s) ≤ h := by simp [height] at ht; omega
      have hl : height l ≤ h := Nat.le_trans (Nat.le_max_left _ _) hm
      have hs : height s ≤ h := Nat.le_trans (Nat.le_max_right _ _) hm
      have H₁ := size_prefix_capacity h l hl
      have H₂ := size_prefix_capacity h s hs
      cases h with
      | zero =>
        simp [shallowPrefix] at hp H₁ H₂
        have hs₀ : size s=0 := by omega
        have hl₀ : size l=0 := by omega
        simp [size,depthAt,hl₀,hs₀]
      | succ k =>
        have hcap := size_prefix_capacity (k+2) (.node l s) ht
        change p≤shallowPrefix (k+2) (.node l s) at hp
        change size (.node l s)+p+1=2^(k+2) at heq
        have Hpeq : p=shallowPrefix (k+2) (.node l s) := by omega
        rw [Hpeq] at hproper heq
        simp only [shallowPrefix,size] at hproper heq
        rw [Nat.pow_succ] at heq
        by_cases hfull : shallowPrefix (k+1) l=size l
        · simp only [ite_eq_left hfull] at hproper heq
          rw [hfull] at H₁
          have hsproper : shallowPrefix (k+1) s < size s := by omega
          have heqs : size s+shallowPrefix (k+1) s+1=2^(k+1) := by omega
          have hh := ih s (shallowPrefix (k+1) s) hs (Nat.le_refl _) hsproper heqs
          rw [depth_last_node l s (by omega),hh]
        · simp only [ite_eq_right hfull] at hproper heq
          have heqs : size s+1=2^(k+1) := by omega
          have hpos : 0<size s := by
            have hpow := one_le_pow_two k
            rw [Nat.pow_succ] at heqs
            omega
          have hh := ih s 0 hs (Nat.zero_le _) hpos (by omega)
          rw [depth_last_node l s hpos,hh]

theorem prefix_equality_last_pointwise (h : Nat) (t : Tree) (p : Nat)
    (ht : height t ≤ h) (hproper : p < size t)
    (hp : ∀ i, i<p → depthAt t i < h) (heq : size t+p+1=2^h) :
    depthAt t (size t-1)=h :=
  prefix_equality_last h t p ht (prefix_from_depth t p h (by omega) hp) hproper heq

theorem suffix_equality_first_pointwise (h : Nat) (t : Tree) (p : Nat)
    (ht : height t ≤ h) (hproper : p < size t)
    (hp : ∀ i, size t-p≤i → i<size t → depthAt t i<h)
    (heq : size t+p+1=2^h) : depthAt t 0=h := by
  have hh := prefix_equality_last_pointwise h (mirror t) p
    (by rw [mirror_height]; exact ht) (by rw [mirror_size]; exact hproper)
    (by
      intro i hi
      rw [mirror_depth t i (by omega)]
      exact hp _ (by omega) (by omega)) (by rw [mirror_size]; exact heq)
  rw [mirror_size,mirror_depth t (size t-1) (by omega),show size t-1-(size t-1)=0 by omega] at hh
  exact hh

/-- A saturated vertex has a literal list of Q distinct weak endpoints. -/
def Saturated (rank : Nat→Nat) (r Q lo hi v : Nat) : Prop :=
  ∃ ws, Witnesses rank r lo hi v ws ∧ ws.length=Q

theorem saturated_enlarge {rank r Q lo hi a b v}
    (hs : Saturated rank r Q lo hi v) (ha : a≤lo) (hb : hi≤b) :
    Saturated rank r Q a b v := by
  obtain ⟨ws,hw,hlen⟩ := hs
  exact ⟨ws,witness_enlarge hw ha hb,hlen⟩

/-- A saturated child cannot gain another external weak endpoint. -/
theorem saturated_extra_false {rank r Q lo hi a b v e}
    (hs : Saturated rank r Q lo hi v) (ha : a≤lo) (hb : hi≤b)
    (hw : Width rank r Q a b) (hv : a≤v ∧ v≤b)
    (he : a≤e ∧ e≤b ∧ (e<lo ∨ hi<e)) (hr : Reach rank r v e) : False := by
  obtain ⟨ws,hws,hlen⟩ := hs
  have hn : e∉ws := by
    intro hm
    have H := hws.2 e hm
    rcases he.2.2 with he₁|he₂ <;> omega
  have H := witness_cons (witness_enlarge hws ha hb) hn he.1 he.2.1 hr
  have H' := witness_length_le hw hv.1 hv.2 H
  simp only [List.length_cons] at H'
  omega

/-- Equality in prefix capacity forces the last interior to be saturated. -/
theorem gap_prefix_saturation {rank : Nat→Nat} {r h lo hi a b e p : Nat}
    (hd : lo<hi) (hr : hi-lo≤r+1) (he : Early rank lo hi)
    (hw : Width rank r (h+2) a b) (ha : a≤lo) (hb : hi≤b)
    (hep : a≤e ∧ e≤b ∧ (e<lo ∨ hi<e)) (hp : p<hi-lo-1)
    (hreach : ∀ i, i<p → Reach rank r (lo+1+i) e)
    (heq : hi-lo+p=2^h) : Saturated rank r (h+2) lo hi (hi-1) := by
  obtain ⟨t,ht,hws⟩ := gap_tree rank r lo hi hd hr he
  have H : height t≤h := height_from_depths t h (by
    intro i hi'
    obtain ⟨ws,hw',hlen⟩ := hws i hi'
    have hh := witness_length_le (width_sub hw ha hb) (v:=lo+1+i) (by omega) (by omega) hw'
    omega)
  have H' : ∀ i, i<p → depthAt t i<h := by
    intro i hi'
    obtain ⟨ws,hw',hlen⟩ := hws i (by omega)
    have hn : e∉ws := by
      intro hm
      have H := hw'.2 e hm
      rcases hep.2.2 with hlt | hgt <;> omega
    have hwe := witness_cons (witness_enlarge hw' ha hb) hn hep.1 hep.2.1 (hreach i hi')
    have hl := witness_length_le hw (v:=lo+1+i) (by omega) (by omega) hwe
    simp only [List.length_cons] at hl
    omega
  have Hlast := prefix_equality_last_pointwise h t p H (by omega) H' (by omega)
  obtain ⟨ws,hw',hlen⟩ := hws (size t-1) (by omega)
  have hv : lo+1+(size t-1)=hi-1 := by omega
  rw [hv] at hw'
  exact ⟨ws,hw',by omega⟩

theorem gap_suffix_saturation {rank : Nat→Nat} {r h lo hi a b e p : Nat}
    (hd : lo<hi) (hr : hi-lo≤r+1) (he : Early rank lo hi)
    (hw : Width rank r (h+2) a b) (ha : a≤lo) (hb : hi≤b)
    (hep : a≤e ∧ e≤b ∧ (e<lo ∨ hi<e)) (hp : p<hi-lo-1)
    (hreach : ∀ i, hi-lo-1-p≤i → i<hi-lo-1 → Reach rank r (lo+1+i) e)
    (heq : hi-lo+p=2^h) : Saturated rank r (h+2) lo hi (lo+1) := by
  obtain ⟨t,ht,hws⟩ := gap_tree rank r lo hi hd hr he
  have H : height t≤h := height_from_depths t h (by
    intro i hi'
    obtain ⟨ws,hw',hlen⟩ := hws i hi'
    have hh := witness_length_le (width_sub hw ha hb) (v:=lo+1+i) (by omega) (by omega) hw'
    omega)
  have H' : ∀ i, size t-p≤i → i<size t → depthAt t i<h := by
    intro i hi₁ hi₂
    obtain ⟨ws,hw',hlen⟩ := hws i hi₂
    have hn : e∉ws := by
      intro hm
      have H := hw'.2 e hm
      rcases hep.2.2 with hlt | hgt <;> omega
    have hwe := witness_cons (witness_enlarge hw' ha hb) hn hep.1 hep.2.1
      (hreach i (by omega) (by omega))
    have hl := witness_length_le hw (v:=lo+1+i) (by omega) (by omega) hwe
    simp only [List.length_cons] at hl
    omega
  have Hfirst := suffix_equality_first_pointwise h t p H (by omega) H' (by omega)
  obtain ⟨ws,hw',hlen⟩ := hws 0 (by omega)
  exact ⟨ws,by simpa using hw',by omega⟩

/-- Both end-interiors saturate when the short gap exactly fills capacity. -/
theorem full_gap_saturation {rank : Nat→Nat} {r h lo hi : Nat}
    (hd : lo+1<hi) (hr : hi-lo≤r+1) (he : Early rank lo hi)
    (hw : Width rank r (h+2) lo hi) (heq : hi-lo=2^h) :
    Saturated rank r (h+2) lo hi (lo+1) ∧ Saturated rank r (h+2) lo hi (hi-1) := by
  obtain ⟨t,ht,hws⟩ := gap_tree rank r lo hi (by omega) hr he
  have H : height t≤h := height_from_depths t h (by
    intro i hi'
    obtain ⟨ws,hw',hlen⟩ := hws i hi'
    have hh := witness_length_le hw (v:=lo+1+i) (by omega) (by omega) hw'
    omega)
  have Hfirst := suffix_equality_first_pointwise h t 0 H (by omega) (by omega) (by omega)
  have Hlast := prefix_equality_last_pointwise h t 0 H (by omega) (by omega) (by omega)
  constructor
  · obtain ⟨ws,hw',hlen⟩ := hws 0 (by omega)
    exact ⟨ws,by simpa using hw',by omega⟩
  · obtain ⟨ws,hw',hlen⟩ := hws (size t-1) (by omega)
    have hv : lo+1+(size t-1)=hi-1 := by omega
    rw [hv] at hw'
    exact ⟨ws,hw',by omega⟩

/-- The full dyadic saturation lemma, for literal early-ended paths.
    No finite enumeration or nonstandard axioms. -/
theorem dyadic_gap_saturation (rank : Nat→Nat) (h d lo hi : Nat)
    (hh : 1≤h) (hd : hi-lo=d) (hm : 2^h≤d)
    (he : Early rank lo hi) (hw : Width rank (2^h) (h+2) lo hi) :
    d%2=0 ∧ Saturated rank (2^h) (h+2) lo hi (lo+1) ∧
      Saturated rank (2^h) (h+2) lo hi (hi-1) := by
  induction d using Nat.strongRecOn generalizing lo hi with
  | ind d ih =>
    have hpow : 2≤2^h ∧ 2^h%2=0 := by
      obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hh
      rw [show 1+k=k+1 by omega,Nat.pow_succ]
      have H := one_le_pow_two k
      omega
    by_cases hbase : d=2^h
    · have hsat := full_gap_saturation (r:=2^h) (h:=h) (lo:=lo) (hi:=hi)
        (by omega) (by omega) he hw (by omega)
      exact ⟨by omega,hsat⟩
    · have hdlong : 2^h<d := by omega
      have hlonger : 2^h+1<d := by
        by_cases H : 2^h+1<d
        · exact H
        · have H' := short_gap_capacity (lo:=lo) (hi:=hi) (h:=h) (r:=2^h)
            (by omega) (by omega) he hw
          omega
      obtain ⟨k,hk₁,hk₂,hk⟩ := interval_min rank (lo+1) (hi-lo-1) (by omega)
      have hlk : lo<k := by omega
      have hkh : k<hi := by omega
      have hmin : ∀ x, lo<x → x<hi → rank k≤rank x := by
        intro x hx₁ hx₂
        exact hk x (by omega) (by omega)
      obtain ⟨hel,her⟩ := early_split hlk hkh he hmin
      have hwl : Width rank (2^h) (h+2) lo k := width_sub hw (by omega) (by omega)
      have hwr : Width rank (2^h) (h+2) k hi := width_sub hw (by omega) (by omega)
      by_cases hal : 2^h≤k-lo
      · have ⟨hpa,hsa,hsl⟩ := ih (k-lo) (by omega) lo k rfl hal hel hwl
        by_cases hbr : 2^h≤hi-k
        · have ⟨hpb,hsr,hsb⟩ := ih (hi-k) (by omega) k hi rfl hbr her hwr
          exact ⟨by omega,saturated_enlarge hsa (by omega) (by omega),
            saturated_enlarge hsb (by omega) (by omega)⟩
        · exfalso
          exact saturated_extra_false hsl (a:=lo) (b:=hi) (e:=hi)
            (by omega) (by omega) hw ⟨by omega,by omega⟩
            ⟨by omega,by omega,Or.inr hkh⟩
            (reaches_early_right he (by omega) (by omega) (by omega))
      · by_cases hbr : 2^h≤hi-k
        · have ⟨_,hsr,_⟩ := ih (hi-k) (by omega) k hi rfl hbr her hwr
          exfalso
          exact saturated_extra_false hsr (a:=lo) (b:=hi) (e:=lo)
            (by omega) (by omega) hw ⟨by omega,by omega⟩
            ⟨by omega,by omega,Or.inl hlk⟩
            (reaches_early_left he (by omega) (by omega) (by omega))
        · let p := 2^h-(hi-k)
          let p' := 2^h-(k-lo)
          have hreachl : ∀ i, k-lo-1-p≤i → i<k-lo-1 → Reach rank (2^h) (lo+1+i) hi := by
            intro i hi₁ hi₂
            apply reaches_early_right he (by omega) (by omega)
            dsimp [p] at hi₁
            omega
          have hreachr : ∀ i, i<p' → Reach rank (2^h) (k+1+i) lo := by
            intro i hi₁
            apply reaches_early_left he (by omega) (by dsimp [p'] at hi₁; omega)
            dsimp [p'] at hi₁
            omega
          have hcapl := gap_suffix_capacity (h:=h) (lo:=lo) (hi:=k) (a:=lo) (b:=hi)
            (e:=hi) (p:=p) hlk (by omega) hel hw (by omega) (by omega)
            ⟨by omega,by omega,Or.inr hkh⟩ (by dsimp [p]; omega) hreachl
          have hcapr := gap_prefix_capacity (h:=h) (lo:=k) (hi:=hi) (a:=lo) (b:=hi)
            (e:=lo) (p:=p') hkh (by omega) her hw (by omega) (by omega)
            ⟨by omega,by omega,Or.inl hlk⟩ (by dsimp [p']; omega) hreachr
          have heql : k-lo+p=2^h := by dsimp [p,p'] at *; omega
          have heqr : hi-k+p'=2^h := by dsimp [p,p'] at *; omega
          have hsatl := gap_suffix_saturation (h:=h) (lo:=lo) (hi:=k) (a:=lo) (b:=hi)
            (e:=hi) (p:=p) hlk (by omega) hel hw (by omega) (by omega)
            ⟨by omega,by omega,Or.inr hkh⟩ (by dsimp [p]; omega) hreachl heql
          have hsatr := gap_prefix_saturation (h:=h) (lo:=k) (hi:=hi) (a:=lo) (b:=hi)
            (e:=lo) (p:=p') hkh (by omega) her hw (by omega) (by omega)
            ⟨by omega,by omega,Or.inl hlk⟩ (by dsimp [p']; omega) hreachr heqr
          refine ⟨?_,saturated_enlarge hsatl (by omega) (by omega),
            saturated_enlarge hsatr (by omega) (by omega)⟩
          dsimp [p,p'] at *
          omega

#print axioms prefix_equality_last
#print axioms gap_prefix_saturation
#print axioms dyadic_gap_saturation
end PathGap121
