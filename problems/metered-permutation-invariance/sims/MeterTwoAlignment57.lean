import Std

/-! A literal two-car full queue. The newest car has preference a and
position x; the oldest has preference b and position y. A park inserts p
before the oldest departs. A legal relocation may move either direction,
but only while the entrant has no admissible vacancy. -/
namespace MeterTwoAlignment57

def Valid (n a b x y : Nat) : Prop :=
  1 ≤ a ∧ a ≤ x ∧ x ≤ n ∧ 1 ≤ b ∧ b ≤ y ∧ y ≤ n ∧ x ≠ y

def Free (x y z : Nat) : Prop := z ≠ x ∧ z ≠ y

def Park (n p x y z : Nat) : Prop :=
  p ≤ z ∧ z ≤ n ∧ Free x y z ∧ ∀ w, p ≤ w → w < z → ¬ Free x y w

def Blocked (n p x y : Nat) : Prop :=
  ∀ w, p ≤ w → w ≤ n → ¬ Free x y w

inductive Step (n a b p : Nat) : Nat → Nat → Nat → Nat → Nat → Prop where
  | park {x y z} : Park n p x y z → Step n a b p x y z x 0
  | moveNew {x y f z u k} : Blocked n p x y → 1 ≤ f → a ≤ f → f ≤ n →
      Free x y f → Step n a b p f y z u k → Step n a b p x y z u (k+1)
  | moveOld {x y f z u k} : Blocked n p x y → 1 ≤ f → b ≤ f → f ≤ n →
      Free x y f → Step n a b p x f z u k → Step n a b p x y z u (k+1)

theorem park_unique {n p x y z Z : Nat} (h : Park n p x y z) (H : Park n p x y Z) : z = Z := by
  rcases h with ⟨hp, hn, hf, hm⟩
  rcases H with ⟨Hp,Hn,Hf,Hm⟩
  by_cases he : z=Z
  · exact he
  · exfalso
    rcases Nat.lt_or_gt_of_ne he with hlt | hgt
    · exact Hm z hp hlt hf
    · exact hm Z Hp hgt Hf

theorem park_exists_of_free {n p x y z : Nat} (hp : p ≤ z) (hn : z ≤ n)
    (hf : Free x y z) : ∃ w, Park n p x y w := by
  induction z using Nat.strongRecOn with
  | ind z ih =>
    by_cases h : ∃ w, p ≤ w ∧ w < z ∧ Free x y w
    · obtain ⟨w, hw, hlt, hwf⟩ := h
      exact ih w hlt hw (by omega) hwf
    · exact ⟨z, hp, hn, hf, fun w hw hlt hfree => h ⟨w,hw,hlt,hfree⟩⟩

theorem blocked_or_park (n p x y : Nat) : Blocked n p x y ∨ ∃ z, Park n p x y z := by
  classical
  by_cases h : Blocked n p x y
  · exact Or.inl h
  · right
    unfold Blocked at h
    apply Classical.byContradiction
    intro hnopark
    apply h
    intro z hp hn hf
    exact hnopark (park_exists_of_free hp hn hf)

theorem blocked_size_two {n p x y : Nat} (h : Blocked n p x y) (hp : p ≤ n) : n ≤ p+1 := by
  by_cases hle : n≤p+1
  · exact hle
  · have h0 := h p (by omega) (by omega)
    have h1 := h (p+1) (by omega) (by omega)
    have h2 := h (p+2) (by omega) (by omega)
    unfold Free at h0 h1 h2
    omega

theorem blocked_top {n x y : Nat} (h : Blocked n n x y) : x = n ∨ y = n := by
  have h0 := h n (by omega) (by omega)
  unfold Free at h0
  omega

theorem blocked_top_two {n x y : Nat} (hn : 2 ≤ n) (_hv : x ≠ y)
    (h : Blocked n (n-1) x y) : (x=n ∧ y=n-1) ∨ (x=n-1 ∧ y=n) := by
  have h0 := h n (by omega) (by omega)
  have h1 := h (n-1) (by omega) (by omega)
  unfold Free at h0 h1
  omega

theorem park_top {n x y z : Nat} (h : Park n n x y z) : z=n ∧ x≠n ∧ y≠n := by
  unfold Park Free at h
  omega

theorem top_free_park {n x y : Nat} (hx : x≠n) (hy : y≠n) : Park n n x y n := by
  refine ⟨by omega,by omega,⟨by omega,by omega⟩,?_⟩
  intro w h1 h2
  omega

def swapTop (n z : Nat) : Nat := if z=n then n-1 else if z=n-1 then n else z

theorem swap_low {n z : Nat} (h : z < n-1) : swapTop n z = z := by
  unfold swapTop
  split <;> try omega
  split <;> omega

theorem swap_involution {n : Nat} (hn : 2≤n) (z : Nat) : swapTop n (swapTop n z) = z := by
  unfold swapTop
  by_cases h : z=n
  · simp [h, show n-1≠n by omega]
  · by_cases h' : z=n-1
    · simp [h']
    · simp [h,h']

theorem swap_injective {n x y : Nat} (hn : 2≤n) (h : swapTop n x = swapTop n y) : x=y := by
  have h' := congrArg (swapTop n) h
  simpa [swap_involution hn] using h'

theorem swap_eq_top {n : Nat} (hn : 2≤n) : swapTop n n = n-1 ∧ swapTop n (n-1)=n := by
  simp [swapTop, show n-1≠n by omega]

def Coherent (n x y X Y : Nat) : Prop :=
  (x=X ∧ y=Y) ∨ (x=swapTop n X ∧ y=swapTop n Y)

-- If the entrant wants the last site, arbitrary-direction preparatory
-- moves below that site align the complete two-car assignment.
theorem align_last {n a b x y X Y : Nat} (v : Valid n a b x y) (V : Valid n a b X Y)
    (h : Blocked n n x y) (hp : Park n n X Y n) :
    ∃ k, k ≤ 2 ∧ Step n a b n x y n X k := by
  obtain ⟨ha,hax,hxn,hb,hby,hyn,hxy⟩ := v
  obtain ⟨hA,hAX,hXn,hB,hBY,hYn,hXY⟩ := V
  obtain ⟨_,hX,hY⟩ := park_top hp
  rcases blocked_top h with hx | hy
  · -- newest at n; first move oldest out of X if necessary
    subst x
    by_cases he : y = X
    · subst y
      refine ⟨2,by omega,Step.moveOld (f:=Y) h (by omega) hBY hYn ⟨by omega,by omega⟩ ?_⟩
      apply Step.moveNew (x:=n) (y:=Y) (f:=X)
      · intro w hw hwn
        have : w=n := by omega
        subst w
        simp [Free]
      · omega
      · exact hAX
      · exact hXn
      · exact ⟨by omega,by omega⟩
      · exact Step.park (top_free_park hX hY)
    · refine ⟨1,by omega,Step.moveNew (f:=X) h (by omega) hAX hXn ⟨by omega,by omega⟩ ?_⟩
      exact Step.park (top_free_park hX (by omega))
  · subst y
    by_cases he : x=X
    · subst x
      refine ⟨1,by omega,Step.moveOld (f:=Y) h (by omega) hBY hYn ⟨by omega,by omega⟩ ?_⟩
      exact Step.park (top_free_park hX hY)
    · refine ⟨2,by omega,Step.moveNew (f:=X) h (by omega) hAX hXn ⟨by omega,by omega⟩ ?_⟩
      apply Step.moveOld (x:=X) (y:=n) (f:=Y)
      · intro w hw hwn
        have : w=n := by omega
        subst w
        simp [Free]
      · omega
      · exact hBY
      · exact hYn
      · exact ⟨by omega,by omega⟩
      · exact Step.park (top_free_park hX hY)

-- On the top two sites, if one is occupied and one free, the free
-- one is necessarily the first-free parking position at p=n-1.
theorem top_two_park {n x y z : Nat} (hn : 2≤n) (hz : z=n ∨ z=n-1)
    (hx : x<n-1 ∨ x=swapTop n z) (hy : y<n-1 ∨ y=swapTop n z)
    (hocc : z=n → x=n-1 ∨ y=n-1) : Park n (n-1) x y z := by
  have hs := swap_eq_top hn
  rcases hz with rfl | rfl
  · rw [hs.1] at hx hy
    refine ⟨by omega,by omega,⟨by omega,by omega⟩,?_⟩
    intro w h1 h2 hf
    obtain h | h := hocc rfl <;> unfold Free at hf <;> omega
  · rw [hs.2] at hx hy
    refine ⟨by omega,by omega,⟨by omega,by omega⟩,?_⟩
    intro w h1 h2
    omega

-- A top-two blocked arrival permits one repair leading to an exact
-- match or to the same assignment with the top two sites transposed.
theorem align_penultimate {n a b x y X Y z : Nat} (hn : 3≤n)
    (v : Valid n a b x y) (V : Valid n a b X Y)
    (h : Blocked n (n-1) x y) (hp : Park n (n-1) X Y z) :
    ∃ u w, Step n a b (n-1) x y u w 1 ∧ Coherent n u w z X := by
  obtain ⟨ha,hax,hxn,hb,hby,hyn,hxy⟩ := v
  obtain ⟨hA,hAX,hXn,hB,hBY,hYn,hXY⟩ := V
  obtain ⟨hzl,hzn,⟨hzX,hzY⟩,hmin⟩ := hp
  have ht := blocked_top_two (by omega : 2≤n) hxy h
  have sx : swapTop n x = y := by
    rcases ht with ⟨hx,hy⟩ | ⟨hx,hy⟩ <;> simp [hx,hy,swapTop,show n-1≠n by omega]
  have sy : swapTop n y = x := by
    rcases ht with ⟨hx,hy⟩ | ⟨hx,hy⟩ <;> simp [hx,hy,swapTop,show n-1≠n by omega]
  have hxTop : x=n ∨ x=n-1 := by omega
  have hyTop : y=n ∨ y=n-1 := by omega
  by_cases hlow : X < n-1
  · -- Align newest by moving it to its comparator site.
    have hp' : Park n (n-1) X y x := top_two_park (by omega) hxTop
      (Or.inl hlow) (Or.inr sx.symm) (by omega)
    refine ⟨x,X,Step.moveNew (f:=X) h (by omega) hAX hXn ⟨by omega,by omega⟩ (Step.park hp'),?_⟩
    by_cases he : x=z
    · exact Or.inl ⟨he,rfl⟩
    · right
      constructor
      · have : z=y := by omega
        simpa [this] using sy.symm
      · exact (swap_low hlow).symm
  · -- Comparator newest is a top site; comparator oldest is lower.
    have hYlow : Y<n-1 := by omega
    have hp' : Park n (n-1) x Y y := top_two_park (by omega) hyTop
      (Or.inr sy.symm) (Or.inl hYlow) (by omega)
    refine ⟨y,x,Step.moveOld (f:=Y) h (by omega) hBY hYn ⟨by omega,by omega⟩ (Step.park hp'),?_⟩
    by_cases he : x=X
    · left
      exact ⟨by omega,he⟩
    · right
      have hz : z=x := by omega
      have hX' : X=y := by omega
      simp [hz,hX',sx,sy]


theorem swap_free {n X Y z : Nat} (hn : 2≤n) :
    Free (swapTop n X) (swapTop n Y) (swapTop n z) ↔ Free X Y z := by
  constructor
  · intro h
    constructor <;> intro he
    · exact h.1 (congrArg (swapTop n) he)
    · exact h.2 (congrArg (swapTop n) he)
  · intro h
    constructor <;> intro he
    · exact h.1 (swap_injective hn he)
    · exact h.2 (swap_injective hn he)

theorem free_low_swap {n X Y z : Nat} (hn : 2≤n) (hz : z<n-1) :
    Free (swapTop n X) (swapTop n Y) z ↔ Free X Y z := by
  simpa only [swap_low hz] using (swap_free (X:=X) (Y:=Y) (z:=z) hn)

theorem free_same_top {n X Y z : Nat} (hn : 2≤n) (hz : z=n ∨ z=n-1)
    (hX : X≤n) (hY : Y≤n) (hf : Free X Y z)
    (hF : Free (swapTop n X) (swapTop n Y) z) :
    X<n-1 ∧ Y<n-1 := by
  have hF' : Free X Y (swapTop n z) := by
    apply (swap_free (X:=X) (Y:=Y) (z:=swapTop n z) hn).mp
    simpa only [swap_involution hn] using hF
  unfold Free at hf hF'
  rcases hz with h | h
  · rw [h, (swap_eq_top hn).1] at hF'
    rw [h] at hf
    omega
  · rw [h, (swap_eq_top hn).2] at hF'
    rw [h] at hf
    omega

theorem coherent_ordinary {n p x y X Y u z : Nat} (hn : 2≤n)
    (hX : X≤n) (hY : Y≤n) (hc : Coherent n x y X Y)
    (ho : Park n p x y u) (hp : Park n p X Y z) : Coherent n u x z X := by
  rcases hc with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact Or.inl ⟨park_unique ho hp,rfl⟩
  · by_cases hlow : z<n-1
    · have hp' : Park n p (swapTop n X) (swapTop n Y) z := by
        refine ⟨hp.1,hp.2.1,(free_low_swap hn hlow).mpr hp.2.2.1,?_⟩
        intro w hwp hwz hwf
        exact hp.2.2.2 w hwp hwz ((free_low_swap hn (by omega)).mp hwf)
      have hu := park_unique ho hp'
      exact Or.inr ⟨hu.trans (swap_low hlow).symm,rfl⟩
    · have hu : n-1≤u := by
        by_cases hul : u<n-1
        · have hf := (free_low_swap hn hul).mp ho.2.2.1
          exact False.elim (hp.2.2.2 u ho.1 (by omega) hf)
        · omega
      have hzTop : z=n ∨ z=n-1 := by have := hp.2.1; omega
      have huTop : u=n ∨ u=n-1 := by have := ho.2.1; omega
      by_cases he : u=z
      · have ⟨hXL,_⟩ := free_same_top hn hzTop hX hY hp.2.2.1 (he ▸ ho.2.2.1)
        exact Or.inl ⟨he,swap_low hXL⟩
      · right
        refine ⟨?_,rfl⟩
        rcases hzTop with h | h
        · rw [h,(swap_eq_top hn).1]; omega
        · rw [h,(swap_eq_top hn).2]; omega

theorem coherent_blocked {n a b p x y X Y z : Nat} (hn : 3≤n)
    (_v : Valid n a b x y) (V : Valid n a b X Y)
    (hc : Coherent n x y X Y) (hb : Blocked n p x y)
    (hp : Park n p X Y z) : Step n a b p x y z X 1 := by
  rcases hc with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact False.elim (hb z hp.1 hp.2.1 hp.2.2.1)
  · have hpn : p=n := by
      by_cases h : p=n
      · exact h
      · have hlow : p≤n-1 := by have := hp.1; have := hp.2.1; omega
        have hf := (swap_free (n:=n) (X:=X) (Y:=Y) (z:=z) (by omega)).mpr hp.2.2.1
        have hzp := hp.1
        have hzn := hp.2.1
        have hz1 : p≤swapTop n z := by
          unfold swapTop
          by_cases h : z=n
          · simp [h,hlow]
          · by_cases h' : z=n-1
            · simp [h',show n-1≠n by omega]; omega
            · simp [h,h',hzp]
        have hz2 : swapTop n z≤n := by
          unfold swapTop
          by_cases h : z=n
          · simp [h]
          · by_cases h' : z=n-1
            · simp [h',show n-1≠n by omega]
            · simp [h,h',hzn]
        exact False.elim (hb (swapTop n z) hz1 hz2 hf)
    subst p
    obtain ⟨hz,hX,hY⟩ := park_top hp
    subst z
    obtain ⟨ha,hax,hxn,hb0,hby,hyn,hxy⟩ := V
    rcases blocked_top hb with h | h
    · have hX' : X=n-1 := by
        unfold swapTop at h
        split at h <;> try omega
        split at h <;> omega
      have hYlow : Y<n-1 := by omega
      have he : swapTop n Y=Y := swap_low hYlow
      rw [h,he] at hb ⊢
      refine Step.moveNew (f:=X) hb (by omega) hax hxn ⟨by omega,by omega⟩ ?_
      exact Step.park (top_free_park hX hY)
    · have hY' : Y=n-1 := by
        unfold swapTop at h
        split at h <;> try omega
        split at h <;> omega
      have hXlow : X<n-1 := by omega
      have he : swapTop n X=X := swap_low hXlow
      rw [h,he] at hb ⊢
      refine Step.moveOld (f:=Y) hb (by omega) hby hyn ⟨by omega,by omega⟩ ?_
      exact Step.park (top_free_park hX hY)

theorem step_valid {n a b p x y u w k : Nat} (hp : 1≤p)
    (v : Valid n a b x y) (h : Step n a b p x y u w k) : Valid n p a u w := by
  induction h with
  | park h =>
    obtain ⟨ha,hax,hxn,hb,hby,hyn,hxy⟩ := v
    obtain ⟨hpu,hun,⟨hux,huy⟩,hm⟩ := h
    exact ⟨hp,hpu,hun,ha,hax,hxn,hux⟩
  | moveNew hb hf ha hfn hfree hs ih =>
    obtain ⟨ha0,hax,hxn,hb0,hby,hyn,hxy⟩ := v
    exact ih ⟨ha0,ha,hfn,hb0,hby,hyn,hfree.2⟩
  | moveOld hb hf hbo hfn hfree hs ih =>
    obtain ⟨ha0,hax,hxn,hb0,hby,hyn,hxy⟩ := v
    exact ih ⟨ha0,hax,hxn,hb0,hbo,hfn,Ne.symm hfree.1⟩

def Budget (n r x y X Y : Nat) : Prop :=
  r=2 ∨ (r=1 ∧ Coherent n x y X Y) ∨ (r=0 ∧ x=X ∧ y=Y)

/-- The selected next action depends on the present two states and p,
not on any later preferences. The integer budget never increases. -/
theorem oracle_step {n a b p x y X Y z r : Nat} (hn : 3≤n) (hp0 : 1≤p)
    (v : Valid n a b x y) (V : Valid n a b X Y)
    (hp : Park n p X Y z) (hr : Budget n r x y X Y) :
    ∃ k u w r', Step n a b p x y u w k ∧ Budget n r' u w z X ∧ k+r'≤r := by
  rcases hr with h | ⟨h,hc⟩ | ⟨h,hx,hy⟩
  · subst r
    rcases blocked_or_park n p x y with hb | ⟨u,ho⟩
    · have hpn : p≤n := by have := hp.1; have := hp.2.1; omega
      have hsize := blocked_size_two hb hpn
      by_cases he : p=n
      · subst p
        have hz := (park_top hp).1
        subst z
        obtain ⟨k,hk,hs⟩ := align_last v V hb hp
        exact ⟨k,n,X,0,hs,Or.inr (Or.inr ⟨rfl,rfl,rfl⟩),by omega⟩
      · have h' : p=n-1 := by omega
        subst p
        obtain ⟨u,w,hs,hc⟩ := align_penultimate hn v V hb hp
        exact ⟨1,u,w,1,hs,Or.inr (Or.inl ⟨rfl,hc⟩),by omega⟩
    · exact ⟨0,u,x,2,Step.park ho,Or.inl rfl,by omega⟩
  · subst r
    rcases blocked_or_park n p x y with hb | ⟨u,ho⟩
    · exact ⟨1,z,X,0,coherent_blocked hn v V hc hb hp,Or.inr (Or.inr ⟨rfl,rfl,rfl⟩),by omega⟩
    · have hco := coherent_ordinary (by omega : 2≤n) V.2.2.1 V.2.2.2.2.2.1 hc ho hp
      exact ⟨0,u,x,1,Step.park ho,Or.inr (Or.inl ⟨rfl,hco⟩),by omega⟩
  · subst r; subst x; subst y
    exact ⟨0,z,X,0,Step.park hp,Or.inr (Or.inr ⟨rfl,rfl,rfl⟩),by omega⟩

-- Run relation on a full meter-two queue, preserving chronological order.
inductive OrdinaryRun (n : Nat) : Nat → Nat → Nat → Nat → List Nat → Prop where
  | nil {a b x y} : OrdinaryRun n a b x y []
  | cons {a b x y p z ps} : 1≤p → Park n p x y z →
      OrdinaryRun n p a z x ps → OrdinaryRun n a b x y (p::ps)

inductive RepairRun (n : Nat) : Nat → Nat → Nat → Nat → List Nat → Nat → Prop where
  | nil {a b x y} : RepairRun n a b x y [] 0
  | cons {a b x y p u w ps k j} : Step n a b p x y u w k →
      RepairRun n p a u w ps j → RepairRun n a b x y (p::ps) (k+j)

theorem oracle_run_budget {n a b X Y : Nat} {ps : List Nat} (hn : 3≤n)
    (h : OrdinaryRun n a b X Y ps) {x y r : Nat}
    (v : Valid n a b x y) (V : Valid n a b X Y) (hr : Budget n r x y X Y) :
    ∃ k, RepairRun n a b x y ps k ∧ k≤r := by
  induction h generalizing x y r with
  | nil => exact ⟨0,RepairRun.nil,by omega⟩
  | cons hp0 hp hs ih =>
    obtain ⟨k,u,w,r',hstep,hbudget,hkr⟩ := oracle_step hn hp0 v V hp hr
    obtain ⟨j,hj,hjr⟩ := ih (step_valid hp0 v hstep) (step_valid hp0 V (Step.park hp)) hbudget
    exact ⟨k+j,RepairRun.cons hstep hj,by omega⟩

theorem oracle_two_moves {n a b x y X Y : Nat} {ps : List Nat} (hn : 3≤n)
    (v : Valid n a b x y) (V : Valid n a b X Y) (h : OrdinaryRun n a b X Y ps) :
    ∃ k, RepairRun n a b x y ps k ∧ k≤2 :=
  oracle_run_budget hn h v V (Or.inl rfl)

#print axioms park_unique
#print axioms blocked_size_two
#print axioms align_last
#print axioms align_penultimate
#print axioms coherent_ordinary
#print axioms coherent_blocked
#print axioms step_valid
#print axioms oracle_step
#print axioms oracle_two_moves

end MeterTwoAlignment57
