import Std

namespace EndOrderGlue78
set_option maxHeartbeats 4000000

-- A strict comparison survives the ambiguity in the first a and last b ranks.
def sep (a b L p q : Nat) : Prop := p < q /\ a <= q /\ p < L-b

def drop (z p : Nat) : Nat := p - (if z < p then 1 else 0)

theorem drop_le (z p : Nat) : drop z p <= p := by unfold drop; omega

theorem drop_strict {p q z : Nat} (h : p < q) (hz : z ≠ p) (hz' : z ≠ q) :
    drop z p < drop z q := by
  unfold drop; split <;> split <;> omega

theorem lift_strict {p q z : Nat} (h : drop z p < drop z q) : p < q := by
  unfold drop at h; split at h <;> split at h <;> omega

theorem leftCollapse {a b L p q z : Nat} (h : sep a b L p q)
    (hc : drop z q < a) : p < a /\ q = a /\ z < a := by
  unfold sep at h; unfold drop at hc; split at hc <;> omega

theorem rightCollapse {a b L p q z : Nat} (h : sep a b L p q)
    (hc : L-1-b <= drop z p) (hz : z ≠ p) :
    p = L-b-1 /\ L-b <= q /\ L-b <= z := by
  unfold sep at h; unfold drop at hc; split at hc <;> omega

theorem leftKeep {a b L p q z : Nat} (h : p < a) (hq : q=a)
    (hz : a < z) (hab : a+b <= L-1) : sep a b (L-1) (drop z p) (drop z q) := by
  unfold sep drop; split <;> split <;> omega

theorem rightKeep {a b L p q z : Nat} (h : p=L-b-1) (hq : L-b <= q)
    (hz : z < p) (hab : a+b <= L-1) : sep a b (L-1) (drop z p) (drop z q) := by
  unfold sep drop; split <;> split <;> omega

-- Local ranks on each one-deletion set, with exact agreement of the
-- first/last ambiguity blocks and strict comparisons on each double deletion.
structure Model (n a b : Nat) where
  rank : Fin n -> Fin n -> Nat
  bound : forall {i x}, x ≠ i -> rank i x < n-1
  inj : forall {i x y}, x ≠ i -> y ≠ i -> rank i x = rank i y -> x=y
  onto : forall i p, p < n-1 -> Exists fun x => x ≠ i /\ rank i x=p
  leftAgree : forall {i j x}, i ≠ j -> x ≠ i -> x ≠ j ->
    (drop (rank i j) (rank i x) < a <-> drop (rank j i) (rank j x) < a)
  rightAgree : forall {i j x}, i ≠ j -> x ≠ i -> x ≠ j ->
    (n-2-b <= drop (rank i j) (rank i x) <-> n-2-b <= drop (rank j i) (rank j x))
  sepAgree : forall {i j x y}, i ≠ j -> x ≠ i -> x ≠ j -> y ≠ i -> y ≠ j ->
    (sep a b (n-2) (drop (rank i j) (rank i x)) (drop (rank i j) (rank i y)) <->
     sep a b (n-2) (drop (rank j i) (rank j x)) (drop (rank j i) (rank j y)))

variable {n a b : Nat} (M : Model n a b)

def Model.Edge (x y : Fin n) : Prop := Exists fun i => x ≠ i /\ y ≠ i /\ sep a b (n-1) (M.rank i x) (M.rank i y)

theorem Model.rank_ne {i x y : Fin n} (hx : x ≠ i) (hy : y ≠ i) (h : x ≠ y) :
    M.rank i x ≠ M.rank i y := fun e => h (M.inj hx hy e)

theorem edge_irrefl (x : Fin n) : Not (M.Edge x x) := by
  rintro ⟨i,_,_,h⟩
  exact Nat.lt_irrefl _ h.1

-- Opposite witnessed comparisons cannot disappear and reappear through
-- ambiguous endpoint blocks: a third deletion exposes both orientations.
theorem noOpp (ha : 1 <= a) (hb : 1 <= b) (hab : a+b <= n-2)
    {x y : Fin n} (hxy : M.Edge x y) (hyx : M.Edge y x) : False := by
  rcases hxy with ⟨i,hxi,hyi,hi⟩
  rcases hyx with ⟨j,hyj,hxj,hj⟩
  have hij : i ≠ j := by intro e; subst j; exact Nat.lt_asymm hi.1 hj.1
  have hxyne : x ≠ y := by intro e; subst y; exact Nat.lt_irrefl _ hi.1
  have ilt := drop_strict hi.1 (M.rank_ne (Ne.symm hij) hxi (Ne.symm hxj)) (M.rank_ne (Ne.symm hij) hyi (Ne.symm hyj))
  have jlt := drop_strict hj.1 (M.rank_ne hij hyj (Ne.symm hyi)) (M.rank_ne hij hxj (Ne.symm hxi))
  have hnot : Not (sep a b (n-2) (drop (M.rank i j) (M.rank i x)) (drop (M.rank i j) (M.rank i y))) := by
    intro h
    have H := (M.sepAgree hij hxi hxj hyi hyj).1 h
    exact Nat.lt_asymm H.1 jlt
  by_cases hleft : drop (M.rank i j) (M.rank i y) < a
  · have hxleft : drop (M.rank i j) (M.rank i x) < a := by omega
    have jleft := (M.leftAgree hij hxi hxj).1 hxleft
    have ⟨hip,hiq,hiz⟩ := leftCollapse hi hleft
    have ⟨hjp,hjq,hjz⟩ := leftCollapse hj jleft
    obtain ⟨w,hwi,hwr⟩ := M.onto i (n-2) (by omega)
    have hwj : w ≠ j := by intro e; subst w; omega
    have hwx : w ≠ x := by intro e; subst w; omega
    have hwy : w ≠ y := by intro e; subst w; omega
    have hwleft : Not (drop (M.rank i j) (M.rank i w) < a) := by
      rw [hwr]; unfold drop; split <;> omega
    have jwleft : Not (drop (M.rank j i) (M.rank j w) < a) := fun h => hwleft ((M.leftAgree hij hwi hwj).2 h)
    have jwge := drop_le (M.rank j i) (M.rank j w)
    have jwne := M.rank_ne hwj hxj hwx
    have iedge := leftKeep (b:=b) (L:=n-1) hip hiq (show a < M.rank i w by omega) (by omega)
    have jedge := leftKeep (b:=b) (L:=n-1) hjp hjq (show a < M.rank j w by omega) (by omega)
    have iwedge := (M.sepAgree (Ne.symm hwi) hxi (Ne.symm hwx) hyi (Ne.symm hwy)).1 (by simpa only [Nat.sub_sub] using iedge)
    have jwedge := (M.sepAgree (Ne.symm hwj) hyj (Ne.symm hwy) hxj (Ne.symm hwx)).1 (by simpa only [Nat.sub_sub] using jedge)
    exact Nat.lt_asymm (lift_strict iwedge.1) (lift_strict jwedge.1)
  · have hright : n-2-b <= drop (M.rank i j) (M.rank i x) := by
      by_cases h : n-2-b <= drop (M.rank i j) (M.rank i x)
      · exact h
      · exact False.elim (hnot ⟨ilt,by omega,by omega⟩)
    have hyright : n-2-b <= drop (M.rank i j) (M.rank i y) := by omega
    have jright := (M.rightAgree hij hyi hyj).1 hyright
    have ⟨hip,hiq,hiz⟩ := rightCollapse hi (by simpa only [Nat.sub_sub] using hright) (M.rank_ne (Ne.symm hij) hxi (Ne.symm hxj))
    have ⟨hjp,hjq,hjz⟩ := rightCollapse hj (by simpa only [Nat.sub_sub] using jright) (M.rank_ne hij hyj (Ne.symm hyi))
    obtain ⟨w,hwi,hwr⟩ := M.onto i 0 (by omega)
    have hwj : w ≠ j := by intro e; subst w; omega
    have hwx : w ≠ x := by intro e; subst w; omega
    have hwy : w ≠ y := by intro e; subst w; omega
    have hwright : Not (n-2-b <= drop (M.rank i j) (M.rank i w)) := by
      rw [hwr]; unfold drop; split <;> omega
    have jwright : Not (n-2-b <= drop (M.rank j i) (M.rank j w)) := fun h => hwright ((M.rightAgree hij hwi hwj).2 h)
    have jwne := M.rank_ne hwj hyj hwy
    have jwlt : M.rank j w < M.rank j y := by unfold drop at jwright; split at jwright <;> omega
    have iedge := rightKeep (a:=a) (L:=n-1) hip hiq (show M.rank i w < M.rank i x by omega) (by omega)
    have jedge := rightKeep (a:=a) (L:=n-1) hjp hjq jwlt (by omega)
    have iwedge := (M.sepAgree (Ne.symm hwi) hxi (Ne.symm hwx) hyi (Ne.symm hwy)).1 (by simpa only [Nat.sub_sub] using iedge)
    have jwedge := (M.sepAgree (Ne.symm hwj) hyj (Ne.symm hwy) hxj (Ne.symm hwx)).1 (by simpa only [Nat.sub_sub] using jedge)
    exact Nat.lt_asymm (lift_strict iwedge.1) (lift_strict jwedge.1)

-- Collapsed rank is constant precisely on the two interchangeable end blocks.
def block (a b L p : Nat) : Nat :=
  if p < a then a-1 else if L-b <= p then L-b else p

theorem block_lt {a b L p q : Nat} (ha : 1 <= a) (_hb : 1 <= b)
    (hab : a+b <= L) (_hp : p < L) (_hq : q < L) :
    block a b L p < block a b L q <-> sep a b L p q := by
  unfold block sep
  split <;> split
  all_goals try split
  all_goals try split
  all_goals omega

theorem block_left {a b L p : Nat} (ha : 1 <= a) (hab : a+b <= L) :
    block a b L p <= a-1 <-> p < a := by
  unfold block; split
  all_goals try split
  all_goals omega

theorem block_right {a b L p : Nat} (ha : 1 <= a) (hab : a+b <= L) :
    L-b <= block a b L p <-> L-b <= p := by
  unfold block; split
  all_goals try split
  all_goals omega

theorem block_same {a b L p q : Nat} (ha : 1 <= a) (hab : a+b <= L)
    (hne : p ≠ q) (h : block a b L p = block a b L q) :
    (p < a /\ q < a) \/ (L-b <= p /\ L-b <= q) := by
  unfold block at h; split at h <;> split at h
  all_goals try split at h
  all_goals try split at h
  all_goals omega

theorem edge_weak (ha : 1 <= a) (hb : 1 <= b) (hab : a+b <= n-2)
    {w x y : Fin n} (hx : x ≠ w) (hy : y ≠ w) (h : M.Edge x y) :
    block a b (n-1) (M.rank w x) <= block a b (n-1) (M.rank w y) := by
  by_cases H : block a b (n-1) (M.rank w x) <= block a b (n-1) (M.rank w y)
  · exact H
  · have H' := (block_lt ha hb (show a+b<=n-1 by omega) (M.bound hy) (M.bound hx)).1 (show block a b (n-1) (M.rank w y) < block a b (n-1) (M.rank w x) by omega)
    exact False.elim (noOpp M ha hb hab h ⟨w,hy,hx,H'⟩)

-- Monotone along any finite chain, with no numerical bound on its size.
theorem chain_le {f : Nat -> Nat} {s t : Nat} (hst : s <= t)
    (h : forall i, s <= i -> i < t -> f i <= f (i+1)) : f s <= f t := by
  induction t with
  | zero =>
    have : s=0 := by omega
    subst s
    exact Nat.le_refl _
  | succ t ih =>
    by_cases H : s=t+1
    · simp [H]
    · have hst' : s<=t := by omega
      exact Nat.le_trans (ih hst' (fun i hi hit => h i hi (by omega))) (h t hst' (by omega))

def onCycle (v : Nat -> Fin n) (l : Nat) (x : Fin n) : Prop :=
  Exists fun j => j < l /\ v j=x

structure Cycle (M : Model n a b) (l : Nat) (v : Nat -> Fin n) : Prop where
  two : 2 <= l
  inj : forall i j, i < l -> j < l -> v i=v j -> i=j
  step : forall i, i+1 < l -> M.Edge (v i) (v (i+1))
  close : M.Edge (v (l-1)) (v 0)

-- An outside deletion contains the whole directed cycle. Weak monotonicity
-- around the cycle forces every vertex into one common ambiguity block.
theorem cycleSide (ha : 1 <= a) (hb : 1 <= b) (hab : a+b <= n-2)
    {l : Nat} {v : Nat -> Fin n} (C : Cycle M l v) {w : Fin n}
    (hw : Not (onCycle v l w)) :
    (forall x, onCycle v l x -> M.rank w x < a) \/
    (forall x, onCycle v l x -> n-1-b <= M.rank w x) := by
  let f := fun j => block a b (n-1) (M.rank w (v j))
  have neq : forall j, j<l -> v j ≠ w := fun j hj he => hw ⟨j,hj,he⟩
  have hstep : forall j, j+1<l -> f j <= f (j+1) := fun j hj => edge_weak M ha hb hab (neq j (by omega)) (neq (j+1) hj) (C.step j hj)
  have hclose : f (l-1)<=f 0 := edge_weak M ha hb hab (neq (l-1) (by have := C.two; omega)) (neq 0 (by have := C.two; omega)) C.close
  have heq : forall j, j<l -> f j=f 0 := by
    intro j hj
    have H := chain_le (f:=f) (s:=0) (t:=j) (by omega) (fun i _ hi => hstep i (by omega))
    have H' := chain_le (f:=f) (s:=j) (t:=l-1) (by omega) (fun i _ hi => hstep i (by omega))
    omega
  have hne : M.rank w (v 1) ≠ M.rank w (v 0) := by
    apply M.rank_ne (neq 1 (by have := C.two; omega)) (neq 0 (by have := C.two; omega))
    intro H; have := C.inj 1 0 (by have := C.two; omega) (by have := C.two; omega) H; omega
  have hs := block_same ha (show a+b<=n-1 by omega) hne (heq 1 (by have := C.two; omega))
  rcases hs with H|H
  · left
    intro x hx
    rcases hx with ⟨j,hj,he⟩; subst x
    apply (block_left ha (show a+b<=n-1 by omega)).1
    change f j <= a-1
    rw [heq j hj]
    exact (block_left ha (show a+b<=n-1 by omega)).2 H.2
  · right
    intro x hx
    rcases hx with ⟨j,hj,he⟩; subst x
    apply (block_right ha (show a+b<=n-1 by omega)).1
    change n-1-b <= f j
    rw [heq j hj]
    exact (block_right ha (show a+b<=n-1 by omega)).2 H.2

-- Deleting a point cannot expel another from the same left/right end block.
theorem leftStays {a z p : Nat} (h : p<a) : drop z p<a := by have := drop_le z p; omega

theorem rightStays {b L z p : Nat} (h : L-b<=p) : L-1-b<=drop z p := by
  unfold drop; split <;> omega

theorem sidesAgree (ha : 1 <= a) (hb : 1 <= b) (hab : a+b <= n-2)
    {l : Nat} {v : Nat -> Fin n} (C : Cycle M l v) {w w' : Fin n}
    (hw : Not (onCycle v l w)) (hw' : Not (onCycle v l w'))
    (hleft : forall x, onCycle v l x -> M.rank w x<a) :
    forall x, onCycle v l x -> M.rank w' x<a := by
  by_cases H : w=w'
  · subst w'; exact hleft
  rcases cycleSide M ha hb hab C hw' with H'|H'
  · exact H'
  · have hx : onCycle v l (v 0) := ⟨0,by have := C.two; omega,rfl⟩
    have hxw : v 0 ≠ w := by intro e; exact hw (e ▸ hx)
    have hxw' : v 0 ≠ w' := by intro e; exact hw' (e ▸ hx)
    have hl := leftStays (z:=M.rank w w') (hleft _ hx)
    have hr := rightStays (z:=M.rank w' w) (H' _ hx)
    have he := (M.leftAgree H hxw hxw').1 hl
    omega

theorem sidesAgreeRight (ha : 1 <= a) (hb : 1 <= b) (hab : a+b <= n-2)
    {l : Nat} {v : Nat -> Fin n} (C : Cycle M l v) {w w' : Fin n}
    (hw : Not (onCycle v l w)) (hw' : Not (onCycle v l w'))
    (hright : forall x, onCycle v l x -> n-1-b<=M.rank w x) :
    forall x, onCycle v l x -> n-1-b<=M.rank w' x := by
  by_cases H : w=w'
  · subst w'; exact hright
  rcases cycleSide M ha hb hab C hw' with H'|H'
  · have hx : onCycle v l (v 0) := ⟨0,by have := C.two; omega,rfl⟩
    have hxw : v 0 ≠ w := by intro e; exact hw (e ▸ hx)
    have hxw' : v 0 ≠ w' := by intro e; exact hw' (e ▸ hx)
    have hr := rightStays (z:=M.rank w w') (hright _ hx)
    have hl := leftStays (z:=M.rank w' w) (H' _ hx)
    have he := (M.rightAgree H hxw hxw').1 (by simpa only [Nat.sub_sub] using hr)
    omega
  · exact H'

-- Every proper cycle is impossible, using only the two extreme ranks.
theorem noProperCycle (ha : 1 <= a) (hb : 1 <= b) (hab : a+b <= n-2)
    {l : Nat} {v : Nat -> Fin n} (C : Cycle M l v) {w : Fin n}
    (hw : Not (onCycle v l w)) : False := by
  have hx : onCycle v l (v 0) := ⟨0,by have := C.two; omega,rfl⟩
  have hy : onCycle v l (v 1) := ⟨1,by have := C.two; omega,rfl⟩
  obtain ⟨i,hxi,hyi,he⟩ := C.step 0 (by have := C.two; omega)
  change v 1 ≠ i at hyi
  change sep a b (n-1) (M.rank i (v 0)) (M.rank i (v 1)) at he
  have hi : onCycle v l i := by
    by_cases H : onCycle v l i
    · exact H
    · rcases cycleSide M ha hb hab C H with hl|hr
      · have := hl (v 1) hy; exact False.elim (by unfold sep at he; omega)
      · have := hr (v 0) hx; exact False.elim (by unfold sep at he; omega)
  rcases cycleSide M ha hb hab C hw with hl|hr
  · have allLeft : forall z, Not (onCycle v l z) -> forall x, onCycle v l x -> M.rank z x<a :=
      fun z hz => sidesAgree M ha hb hab C hw hz hl
    have extLow : forall z, Not (onCycle v l z) -> M.rank i z<a := by
      intro z hz
      have hzi : z ≠ i := by intro H; exact hz (H.symm ▸ hi)
      have hyz : v 1 ≠ z := by intro H; exact hz (H ▸ hy)
      have H := leftStays (z:=M.rank z i) (allLeft z hz _ hy)
      have H' := (M.leftAgree (Ne.symm hzi) hyi hyz).2 H
      exact (leftCollapse he H').2.2
    have intLow : forall x, onCycle v l x -> x ≠ i -> M.rank i x<=a := by
      intro x H hxi'
      have hwi : w ≠ i := by intro E; exact hw (E.symm ▸ hi)
      have hxw : x ≠ w := by intro E; exact hw (E ▸ H)
      have H' := leftStays (z:=M.rank w i) (hl x H)
      have H'' := (M.leftAgree (Ne.symm hwi) hxi' hxw).2 H'
      unfold drop at H''; split at H'' <;> omega
    obtain ⟨z,hzi,hzr⟩ := M.onto i (n-2) (by omega)
    by_cases hz : onCycle v l z
    · have := intLow z hz hzi; omega
    · have := extLow z hz; omega
  · have allRight : forall z, Not (onCycle v l z) -> forall x, onCycle v l x -> n-1-b<=M.rank z x :=
      fun z hz => sidesAgreeRight M ha hb hab C hw hz hr
    have extHigh : forall z, Not (onCycle v l z) -> n-1-b<=M.rank i z := by
      intro z hz
      have hzi : z ≠ i := by intro H; exact hz (H.symm ▸ hi)
      have hxz : v 0 ≠ z := by intro H; exact hz (H ▸ hx)
      have H := rightStays (z:=M.rank z i) (allRight z hz _ hx)
      have H' := (M.rightAgree (Ne.symm hzi) hxi hxz).2 (by simpa only [Nat.sub_sub] using H)
      exact (rightCollapse he (by simpa only [Nat.sub_sub] using H') (M.rank_ne hzi hxi (Ne.symm hxz))).2.2
    have intHigh : forall x, onCycle v l x -> x ≠ i -> n-2-b<=M.rank i x := by
      intro x H hxi'
      have hwi : w ≠ i := by intro E; exact hw (E.symm ▸ hi)
      have hxw : x ≠ w := by intro E; exact hw (E ▸ H)
      have H' := rightStays (z:=M.rank w i) (hr x H)
      have H'' := (M.rightAgree (Ne.symm hwi) hxi' hxw).2 (by simpa only [Nat.sub_sub] using H')
      have := drop_le (M.rank i w) (M.rank i x)
      omega
    obtain ⟨z,hzi,hzr⟩ := M.onto i 0 (by omega)
    by_cases hz : onCycle v l z
    · have := intHigh z hz hzi; omega
    · have := extHigh z hz; omega

-- If the cycle covers every vertex, its one-deletion chains put v(1)
-- in the first block after deleting v(0), and in the last after deleting v(2).
theorem noCoverCycle (ha : 1 <= a) (hb : 1 <= b) (hab : a+b <= n-2)
    {l : Nat} {v : Nat -> Fin n} (C : Cycle M l v)
    (cover : forall x, onCycle v l x) : False := by
  by_cases hsmall : l=2
  · have H := C.step 0 (by omega)
    have H' := C.close
    rw [hsmall] at H'
    exact noOpp M ha hb hab H H'
  have hl : 3<=l := by have := C.two; omega
  have ne : forall i j, i<l -> j<l -> i≠j -> v i≠v j :=
    fun i j hi hj hne he => hne (C.inj i j hi hj he)
  let f := fun j => block a b (n-1) (M.rank (v 0) (v j))
  let g := fun j => block a b (n-1) (M.rank (v 2) (v j))
  have fs : forall j, 1<=j -> j+1<l -> f j<=f (j+1) := by
    intro j hj hj'
    exact edge_weak M ha hb hab (ne j 0 (by omega) (by omega) (by omega)) (ne (j+1) 0 hj' (by omega) (by omega)) (C.step j hj')
  have gs : forall j, 3<=j -> j+1<l -> g j<=g (j+1) := by
    intro j hj hj'
    exact edge_weak M ha hb hab (ne j 2 (by omega) (by omega) (by omega)) (ne (j+1) 2 hj' (by omega) (by omega)) (C.step j hj')
  have g01 : g 0<=g 1 := edge_weak M ha hb hab (ne 0 2 (by omega) (by omega) (by omega)) (ne 1 2 (by omega) (by omega) (by omega)) (C.step 0 (by omega))
  have hleft : M.rank (v 0) (v 1)<a := by
    obtain ⟨z,hz,hzr⟩ := M.onto (v 0) 0 (by omega)
    obtain ⟨j,hj,hje⟩ := cover z
    have hj0 : 1<=j := by
      by_cases H : j=0
      · subst j; exact False.elim (hz hje.symm)
      · omega
    have hf := chain_le (f:=f) (s:=1) (t:=j) hj0 (fun i hi hi' => fs i hi (by omega))
    have hfj : f j<=a-1 := by
      apply (block_left ha (show a+b<=n-1 by omega)).2
      rw [hje,hzr]; omega
    exact (block_left ha (show a+b<=n-1 by omega)).1 (show f 1<=a-1 by omega)
  have hright : n-1-b<=M.rank (v 2) (v 1) := by
    obtain ⟨z,hz,hzr⟩ := M.onto (v 2) (n-2) (by omega)
    obtain ⟨j,hj,hje⟩ := cover z
    have hj2 : j≠2 := by intro H; subst j; exact hz hje.symm
    have hgj : n-1-b<=g j := by
      apply (block_right ha (show a+b<=n-1 by omega)).2
      rw [hje,hzr]; omega
    have hg : g j<=g 1 := by
      by_cases H : j=0
      · subst j; exact g01
      by_cases H' : j=1
      · subst j; exact Nat.le_refl _
      have hj3 : 3<=j := by omega
      have H'' := chain_le (f:=g) (s:=j) (t:=l-1) (by omega) (fun i hi hi' => gs i (by omega) (by omega))
      have hclose : g (l-1)<=g 0 := edge_weak M ha hb hab (ne (l-1) 2 (by omega) (by omega) (by omega)) (ne 0 2 (by omega) (by omega) (by omega)) C.close
      omega
    exact (block_right ha (show a+b<=n-1 by omega)).1 (show n-1-b<=g 1 by omega)
  have H := leftStays (z:=M.rank (v 0) (v 2)) hleft
  have H' := rightStays (z:=M.rank (v 2) (v 0)) hright
  have H'' := (M.leftAgree (ne 0 2 (by omega) (by omega) (by omega)) (ne 1 0 (by omega) (by omega) (by omega)) (ne 1 2 (by omega) (by omega) (by omega))).1 H
  omega

theorem noCycle (ha : 1<=a) (hb : 1<=b) (hab : a+b<=n-2)
    {l : Nat} {v : Nat -> Fin n} (C : Cycle M l v) : False := by
  classical
  by_cases H : forall x, onCycle v l x
  · exact noCoverCycle M ha hb hab C H
  · have H' : Exists fun x => Not (onCycle v l x) := Classical.not_forall.mp H
    obtain ⟨w,hw⟩ := H'
    exact noProperCycle M ha hb hab C hw

#print axioms drop_strict
#print axioms lift_strict
#print axioms leftCollapse
#print axioms rightCollapse
#print axioms noOpp
#print axioms cycleSide
#print axioms noProperCycle
#print axioms noCoverCycle
#print axioms noCycle
end EndOrderGlue78
