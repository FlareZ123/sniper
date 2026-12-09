import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace AdditiveTrade

abbrev Row := Fin 7 × Int
abbrev Axis := Fin 3
abbrev Slot := Fin 6
abbrev Param := Int × Int
abbrev Triple := Axis → Int

def InI (t x : Int) : Prop := -t ≤ x ∧ x ≤ t

def GoodRow (h : Int) (r : Row) : Prop := InI (2*h) r.2

def Czero (x : Fin 7) : Int := (x.val : Int) - 3

def coarse (i : Fin 7) (j : Axis) : Int :=
  if j.val=0 then Czero i else
  if j.val=1 then (([3,4,5,6,0,1,2][i.val]! : Nat) : Int)-3
  else -Czero i-((( [3,4,5,6,0,1,2][i.val]! : Nat) : Int)-3)

def coIn : Fin 7 → Slot → Bool := fun i k => i.val=k.val+1

def ix (i : Slot) : Fin 7 := ⟨i.val+1, by omega⟩

def sy (i : Slot) : Slot := ([2,5,1,4,0,3] : List (Fin 6))[i.val]!
def sz (i : Slot) : Slot := ([1,3,5,0,2,4] : List (Fin 6))[i.val]!
def iy (i : Slot) : Slot := ([4,2,0,5,3,1] : List (Fin 6))[i.val]!
def iz (i : Slot) : Slot := ([3,0,4,1,5,2] : List (Fin 6))[i.val]!

theorem sy_inv : ∀ i, iy (sy i)=i ∧ sy (iy i)=i := by decide

theorem sz_inv : ∀ i, iz (sz i)=i ∧ sz (iz i)=i := by decide

theorem sy_deranged : ∀ i, sy i ≠ i := by decide

theorem coarse_add : ∀ i, coarse i 0+coarse i 1+coarse i 2=0 := by decide

theorem coarse_trade : ∀ i, coarse (ix i) 0+coarse (ix (sy i)) 1+coarse (ix (sz i)) 2=0 := by decide

theorem coarse_bound : ∀ i j, InI 3 (coarse i j) := by unfold InI; decide

theorem coarse_inj : ∀ j i k, coarse i j=coarse k j → i=k := by decide

theorem coarse_surj : ∀ j (x:Fin 7), ∃ i,coarse i j=Czero x := by decide

/-- The half-shift additive matching, parametrized by its first coordinate. -/
def half (h u : Int) (j : Axis) : Int :=
  if j.val=0 then u else
  if j.val=1 then (if u≤0 then u+2*h else u-2*h-1)
  else -u-(if u≤0 then u+2*h else u-2*h-1)

theorem half_add (h u : Int) : half h u 0+half h u 1+half h u 2=0 := by
  simp [half]; omega

theorem axis_cases (j : Axis) : j=0 ∨ j=1 ∨ j=2 := by decide +revert

theorem half_bound (h u : Int) (hu : InI (2*h) u) (j : Axis) : InI (2*h) (half h u j) := by
  rcases axis_cases j with rfl|rfl|rfl <;> by_cases hu0:u≤0 <;> simp [half,InI,hu0] <;> unfold InI at hu <;> omega

theorem half_inj (h u v : Int) (hu : InI (2*h) u) (hv : InI (2*h) v) (j : Axis) (he : half h u j=half h v j) : u=v := by
  rcases axis_cases j with rfl|rfl|rfl <;> by_cases hu0:u≤0 <;> by_cases hv0:v≤0 <;> simp [half,InI,hu0,hv0] at * <;> omega

theorem half_surj (h x : Int) (hx : InI (2*h) x) (j : Axis) : ∃ u, InI (2*h) u ∧ half h u j=x := by
  rcases axis_cases j with rfl|rfl|rfl
  · exact ⟨x,hx,rfl⟩
  · by_cases H:x≥0
    · refine ⟨x-2*h,?_,?_⟩
      · unfold InI at *; omega
      · unfold InI at *; simp [half]; omega
    · refine ⟨x+2*h+1,?_,?_⟩
      · unfold InI at *; omega
      · unfold InI at *; simp [half]; omega
  · by_cases H:x%2=0
    · refine ⟨-h-x/2,?_,?_⟩
      · unfold InI at *; omega
      · unfold InI at *; simp [half]; omega
    · refine ⟨h+(1-x)/2,?_,?_⟩
      · unfold InI at *; omega
      · unfold InI at *; simp [half]; omega

/-- Fine coordinate permutation in each coarse row. -/
def rot (i : Fin 7) (j : Axis) : Axis :=
  ([[0,1,2],[2,1,0],[2,1,0],[0,1,2],[1,2,0],[0,1,2],[0,2,1]] : List (List Axis))[i.val]![j.val]!

theorem rot_inj : ∀ i j k, rot i j=rot i k → j=k := by decide

theorem rot_surj : ∀ i j, ∃ k, rot i k=j := by decide

theorem rot_sum (i : Fin 7) (f : Triple) : f (rot i 0)+f (rot i 1)+f (rot i 2)=f 0+f 1+f 2 := by
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 := by decide +revert
  rcases hi with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · change f 0+f 1+f 2=f 0+f 1+f 2; rfl
  · change f 2+f 1+f 0=_; omega
  · change f 2+f 1+f 0=_; omega
  · change f 0+f 1+f 2=_; rfl
  · change f 1+f 2+f 0=_; omega
  · change f 0+f 1+f 2=_; rfl
  · change f 0+f 2+f 1=_; omega

def B (h:Int) : Int := 4*h+1

def big (h : Int) (r : Row) (j : Axis) : Int := B h * coarse r.1 j + half h r.2 (rot r.1 j)

def BigT (h : Int) : Int := 14*h+3

theorem big_add (h:Int) (r:Row) : big h r 0+big h r 1+big h r 2=0 := by
  unfold big
  have h1:=coarse_add r.1
  have h2:=rot_sum r.1 (half h r.2)
  have h3:=half_add h r.2
  have h4:=congrArg (fun x:Int => B h*x) h1
  simp [Int.mul_add] at h4
  omega

theorem big_bound (h:Int) (r:Row) (hr:GoodRow h r) (j:Axis) : InI (BigT h) (big h r j) := by
  have hc:=coarse_bound r.1 j
  have hf:=half_bound h r.2 hr (rot r.1 j)
  unfold GoodRow InI at hr
  unfold InI at hc hf ⊢
  have hb:0≤B h := by unfold B; omega
  have hl:=Int.mul_le_mul_of_nonneg_left hc.1 hb
  have hu:=Int.mul_le_mul_of_nonneg_left hc.2 hb
  have hL:B h*(-3) = -12*h-3 := by unfold B; omega
  have hU:B h*3 = 12*h+3 := by unfold B; omega
  rw [hL] at hl
  rw [hU] at hu
  unfold big BigT
  omega

theorem digits_unique (h c d u v : Int) (hu:InI (2*h) u) (hv:InI (2*h) v)
    (he:B h*c+u=B h*d+v) : c=d ∧ u=v := by
  unfold InI at hu hv
  have hb:0≤B h := by unfold B; omega
  by_cases H:c=d
  · subst d; exact ⟨rfl,by omega⟩
  · exfalso
    by_cases Hcd:c<d
    · have hcd:c+1≤d := by omega
      have hm:=Int.mul_le_mul_of_nonneg_left hcd hb
      rw [Int.mul_add,Int.mul_one] at hm
      unfold B at *
      omega
    · have hdc:d+1≤c := by omega
      have hm:=Int.mul_le_mul_of_nonneg_left hdc hb
      rw [Int.mul_add,Int.mul_one] at hm
      unfold B at *
      omega

theorem big_inj (h:Int) (r s:Row) (hr:GoodRow h r) (hs:GoodRow h s) (j:Axis)
    (he:big h r j=big h s j) : r=s := by
  have hu:=half_bound h r.2 hr (rot r.1 j)
  have hv:=half_bound h s.2 hs (rot s.1 j)
  obtain ⟨hc,hf⟩:=digits_unique h _ _ _ _ hu hv he
  have hi:=coarse_inj j r.1 s.1 hc
  have hj:rot r.1 j=rot s.1 j := congrArg (fun x=>rot x j) hi
  rw [←hj] at hf
  have H:=half_inj h r.2 s.2 hr hs (rot r.1 j) hf
  exact Prod.ext hi H

theorem digits_exist (h x:Int) (hx:InI (BigT h) x) : ∃ c:Fin 7, InI (2*h) (x-B h*Czero c) := by
  unfold InI BigT at hx
  by_cases H0:x≤ -10*h-3
  · refine ⟨0,?_⟩; change -(2*h)≤x-(4*h+1)*(-3) ∧ x-(4*h+1)*(-3)≤2*h; omega
  · by_cases H1:x≤ -6*h-2
    · refine ⟨1,?_⟩; change -(2*h)≤x-(4*h+1)*(-2) ∧ x-(4*h+1)*(-2)≤2*h; omega
    · by_cases H2:x≤ -2*h-1
      · refine ⟨2,?_⟩; change -(2*h)≤x-(4*h+1)*(-1) ∧ x-(4*h+1)*(-1)≤2*h; omega
      · by_cases H3:x≤2*h
        · refine ⟨3,?_⟩; change -(2*h)≤x-(4*h+1)*0 ∧ x-(4*h+1)*0≤2*h; omega
        · by_cases H4:x≤6*h+1
          · refine ⟨4,?_⟩; change -(2*h)≤x-(4*h+1)*1 ∧ x-(4*h+1)*1≤2*h; omega
          · by_cases H5:x≤10*h+2
            · refine ⟨5,?_⟩; change -(2*h)≤x-(4*h+1)*2 ∧ x-(4*h+1)*2≤2*h; omega
            · refine ⟨6,?_⟩; change -(2*h)≤x-(4*h+1)*3 ∧ x-(4*h+1)*3≤2*h; omega

theorem big_surj (h x:Int) (hx:InI (BigT h) x) (j:Axis) : ∃ r:Row, GoodRow h r ∧ big h r j=x := by
  obtain ⟨c,hc⟩:=digits_exist h x hx
  obtain ⟨i,hi⟩:=coarse_surj j c
  obtain ⟨u,hu,he⟩:=half_surj h _ hc (rot i j)
  refine ⟨(i,u),hu,?_⟩
  change B h*coarse i j+half h u (rot i j)=x
  rw [hi,he]; omega

def Valid (m:Int) (p:Param) : Prop := 0≤p.1 ∧ p.1<3*m ∧ 0≤p.2 ∧ p.2<9*m

def w (m:Int) (p:Param) (i:Slot) : Int :=
  match i.val with
  | 0 => -2*p.2
  | 1 => 10*m-p.1-3*p.2
  | 2 => -10*m+p.1-p.2
  | 3 => -2*p.1+2*p.2
  | 4 => -20*m+2*p.1
  | _ => -20*m+4*p.2

def trRow (m:Int) (p:Param) (i:Slot) : Row := (ix i,w m p i-20*m)

theorem slot_cases (i:Slot) : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 := by decide +revert

theorem w_bound (m:Int) (p:Param) (hp:Valid m p) (i:Slot) : InI (20*m) (w m p i) := by
  unfold Valid at hp
  rcases slot_cases i with rfl|rfl|rfl|rfl|rfl|rfl
  · change InI (20*m) (-2*p.2); unfold InI; omega
  · change InI (20*m) (10*m-p.1-3*p.2); unfold InI; omega
  · change InI (20*m) (-10*m+p.1-p.2); unfold InI; omega
  · change InI (20*m) (-2*p.1+2*p.2); unfold InI; omega
  · change InI (20*m) (-20*m+2*p.1); unfold InI; omega
  · change InI (20*m) (-20*m+4*p.2); unfold InI; omega

theorem trRow_good (m:Int) (p:Param) (hp:Valid m p) (i:Slot) : GoodRow (20*m) (trRow m p i) := by
  have hw:=w_bound m p hp i
  unfold GoodRow trRow InI at *; dsimp; omega

theorem ix_inj (i j:Slot) (h:ix i=ix j) : i=j := by
  have H:=congrArg Fin.val h
  apply Fin.ext; change i.val+1=j.val+1 at H; omega

theorem trRow_inj (m:Int) (p:Param) (i j:Slot) (h:trRow m p i=trRow m p j) : i=j := by
  exact ix_inj i j (congrArg Prod.fst h)

theorem trRow_eq (m:Int) (p q:Param) (i j:Slot) (he:trRow m p i=trRow m q j) : i=j ∧ w m p i=w m q i := by
  have hi:=ix_inj i j (congrArg Prod.fst he)
  subst j
  have hw:=congrArg Prod.snd he
  unfold trRow at hw; dsimp at hw
  exact ⟨rfl,by omega⟩

/-- Fine digits of a selected base triple. No modular sums occur. -/
def fine (m:Int) (p:Param) (i:Slot) (j:Axis) : Int :=
  match (rot (ix i) j).val with
  | 0 => w m p i-20*m
  | 1 => w m p i+20*m
  | _ => -2*w m p i

theorem fine_eval (m:Int) (p:Param) (hp:Valid m p) (i:Slot) (j:Axis) :
    half (20*m) (trRow m p i).2 (rot (ix i) j)=fine m p i j := by
  have hw:=w_bound m p hp i
  have H:w m p i-20*m≤0 := hw.2 |> fun h => by omega
  generalize he:rot (ix i) j=k
  unfold trRow; dsimp
  unfold fine; rw [he]
  rcases axis_cases k with rfl|rfl|rfl <;> simp [half,H] <;> omega

theorem fine_trade (m:Int) (p:Param) (i:Slot) : fine m p i 0+fine m p (sy i) 1+fine m p (sz i) 2=0 := by
  rcases slot_cases i with rfl|rfl|rfl|rfl|rfl|rfl
  · change (-2*(-2*p.2)) + (-10*m+p.1-p.2+20*m) + (10*m-p.1-3*p.2-20*m)=0; omega
  · change (-2*(10*m-p.1-3*p.2)) + (-2*(-20*m+4*p.2)) + (-2*p.1+2*p.2-20*m)=0; omega
  · change (-10*m+p.1-p.2-20*m) + (10*m-p.1-3*p.2+20*m) + (-20*m+4*p.2+20*m)=0; omega
  · change (-2*p.1+2*p.2+20*m) + (-20*m+2*p.1+20*m) + (-2*p.2-20*m)=0; omega
  · change (-20*m+2*p.1-20*m) + (-2*p.2+20*m) + (-2*(-10*m+p.1-p.2))=0; omega
  · change (-20*m+4*p.2-20*m) + (-2*(-2*p.1+2*p.2)) + (-2*(-20*m+2*p.1))=0; omega

theorem big_trade (m:Int) (p:Param) (hp:Valid m p) (i:Slot) :
    big (20*m) (trRow m p i) 0+big (20*m) (trRow m p (sy i)) 1+big (20*m) (trRow m p (sz i)) 2=0 := by
  have h1:=coarse_trade i
  have h2:=fine_trade m p i
  have h3:=congrArg (fun x:Int => B (20*m)*x) h1
  simp [Int.mul_add] at h3
  change (B (20*m)*coarse (ix i) 0 + half (20*m) (trRow m p i).2 (rot (ix i) 0)) +
      (B (20*m)*coarse (ix (sy i)) 1 + half (20*m) (trRow m p (sy i)).2 (rot (ix (sy i)) 1)) +
      (B (20*m)*coarse (ix (sz i)) 2 + half (20*m) (trRow m p (sz i)).2 (rot (ix (sz i)) 2))=0
  rw [fine_eval m p hp i 0,fine_eval m p hp (sy i) 1,fine_eval m p hp (sz i) 2]
  omega

/-- The three possible collision equations when the first parameters differ.
    Rows 0 and 5 give the same condition; row 4 cannot collide. -/
theorem collision (m:Int) (p q:Param) (ha:p.1≠q.1) (i j:Slot)
    (he:trRow m p i=trRow m q j) :
    p.2=q.2 ∨ p.1+3*p.2=q.1+3*q.2 ∨ p.1-p.2=q.1-q.2 := by
  obtain ⟨_,H⟩:=trRow_eq m p q i j he
  rcases slot_cases i with rfl|rfl|rfl|rfl|rfl|rfl
  · change -2*p.2= -2*q.2 at H; omega
  · change 10*m-p.1-3*p.2=10*m-q.1-3*q.2 at H; omega
  · change -10*m+p.1-p.2= -10*m+q.1-q.2 at H; omega
  · change -2*p.1+2*p.2= -2*q.1+2*q.2 at H; omega
  · change -20*m+2*p.1= -20*m+2*q.1 at H; omega
  · change -20*m+4*p.2= -20*m+4*q.2 at H; omega

/-- A switch on the six rows indexed by one trade. -/
noncomputable def sw (m:Int) (p:Param) (s:Slot→Slot) (r:Row) : Row := by
  classical
  exact if H:∃ i:Slot,trRow m p i=r then trRow m p (s (Classical.choose H)) else r

theorem sw_at (m:Int) (p:Param) (s:Slot→Slot) (i:Slot) : sw m p s (trRow m p i)=trRow m p (s i) := by
  classical
  unfold sw
  have H:∃ j:Slot,trRow m p j=trRow m p i := ⟨i,rfl⟩
  rw [dite_eq_left H]
  have he:=trRow_inj m p _ i (Classical.choose_spec H)
  rw [he]

theorem sw_out (m:Int) (p:Param) (s:Slot→Slot) (r:Row)
    (H:∀ i,trRow m p i≠r) : sw m p s r=r := by
  classical
  unfold sw
  rw [dite_eq_right (by intro h; obtain ⟨i,hi⟩:=h; exact H i hi)]

theorem sw_good (m:Int) (p:Param) (hp:Valid m p) (s:Slot→Slot) (r:Row)
    (hr:GoodRow (20*m) r) : GoodRow (20*m) (sw m p s r) := by
  classical
  by_cases H:∃ i,trRow m p i=r
  · obtain ⟨i,hi⟩:=H; rw [←hi,sw_at]; exact trRow_good m p hp _
  · rw [sw_out m p s r (by intro i hi; exact H ⟨i,hi⟩)]; exact hr

theorem sw_leftInv (m:Int) (p:Param) (s v:Slot→Slot) (h:∀ i,v (s i)=i) (r:Row) :
    sw m p v (sw m p s r)=r := by
  classical
  by_cases H:∃ i,trRow m p i=r
  · obtain ⟨i,hi⟩:=H; rw [←hi,sw_at,sw_at,h]
  · have H':∀ i,trRow m p i≠r := by intro i hi; exact H ⟨i,hi⟩
    rw [sw_out m p s r H',sw_out m p v r H']

theorem sw_inj (m:Int) (p:Param) (s v:Slot→Slot) (h:∀ i,v (s i)=i) (r t:Row) (he:sw m p s r=sw m p s t) : r=t := by
  have H:=congrArg (sw m p v) he
  simpa only [sw_leftInv m p s v h] using H

noncomputable def switches (m:Int) (s:Slot→Slot) : List Param → Row → Row
  | [] => id
  | p::L => fun r=>sw m p s (switches m s L r)

def Disjoint (m:Int) (p q:Param) : Prop := ∀ i j, trRow m p i≠trRow m q j

def GoodList (m:Int) (L:List Param) : Prop := (∀ p∈L,Valid m p) ∧ L.Pairwise (Disjoint m)

theorem good_tail (m:Int) (p:Param) (L:List Param) (h:GoodList m (p::L)) : GoodList m L := by
  exact ⟨fun q hq=>h.1 q (List.mem_cons.mpr (Or.inr hq)),(List.pairwise_cons.mp h.2).2⟩

theorem switches_out (m:Int) (s:Slot→Slot) (L:List Param) (r:Row)
    (h:∀ p∈L,∀ i,trRow m p i≠r) : switches m s L r=r := by
  induction L with
  | nil => rfl
  | cons p L ih =>
    change sw m p s (switches m s L r)=r
    rw [ih (fun q hq=>h q (List.mem_cons.mpr (Or.inr hq))),sw_out m p s r (h p (by simp))]

theorem switches_at (m:Int) (s:Slot→Slot) (L:List Param) (h:L.Pairwise (Disjoint m)) (p:Param) (hp:p∈L) (i:Slot) :
    switches m s L (trRow m p i)=trRow m p (s i) := by
  induction L with
  | nil => simp at hp
  | cons q L ih =>
    have ht:=(List.pairwise_cons.mp h)
    change sw m q s (switches m s L (trRow m p i))=trRow m p (s i)
    rcases List.mem_cons.mp hp with he|hm
    · subst q
      rw [switches_out m s L (trRow m p i) (fun a ha j=>Ne.symm (ht.1 a ha i j)),sw_at]
    · rw [ih ht.2 hm,sw_out m q s _ (fun j=>ht.1 p hm j (s i))]

theorem switches_good (m:Int) (s:Slot→Slot) (L:List Param) (h:GoodList m L) (r:Row) (hr:GoodRow (20*m) r) :
    GoodRow (20*m) (switches m s L r) := by
  induction L with
  | nil => exact hr
  | cons p L ih => exact sw_good m p (h.1 p (by simp)) s _ (ih (good_tail m p L h))

theorem switches_inj (m:Int) (s v:Slot→Slot) (h:∀ i,v (s i)=i) (L:List Param) (r t:Row)
    (he:switches m s L r=switches m s L t) : r=t := by
  induction L with
  | nil => exact he
  | cons p L ih => exact ih (sw_inj m p s v h _ _ he)

theorem switches_surj (m:Int) (s v:Slot→Slot) (h:∀ i,s (v i)=i) (L:List Param) (hg:GoodList m L) (r:Row) (hr:GoodRow (20*m) r) :
    ∃ t, GoodRow (20*m) t ∧ switches m s L t=r := by
  induction L generalizing r with
  | nil => exact ⟨r,hr,rfl⟩
  | cons p L ih =>
    obtain ⟨t,ht,he⟩:=ih (good_tail m p L hg) (sw m p v r) (sw_good m p (hg.1 p (by simp)) v r hr)
    refine ⟨t,ht,?_⟩
    change sw m p s (switches m s L t)=r
    rw [he,sw_leftInv m p v s h]

noncomputable def result (m:Int) (L:List Param) (r:Row) (j:Axis) : Int :=
  if j.val=0 then big (20*m) r 0 else
  if j.val=1 then big (20*m) (switches m sy L r) 1 else big (20*m) (switches m sz L r) 2

theorem result0 (m:Int) (L:List Param) (r:Row) : result m L r 0=big (20*m) r 0 := rfl

theorem result1 (m:Int) (L:List Param) (r:Row) : result m L r 1=big (20*m) (switches m sy L r) 1 := rfl

theorem result2 (m:Int) (L:List Param) (r:Row) : result m L r 2=big (20*m) (switches m sz L r) 2 := rfl

theorem result_sum (m:Int) (L:List Param) (h:GoodList m L) (r:Row) : result m L r 0+result m L r 1+result m L r 2=0 := by
  rw [result0,result1,result2]
  classical
  by_cases H:∃ p∈L,∃ i,trRow m p i=r
  · obtain ⟨p,hp,i,hi⟩:=H; rw [←hi,switches_at m sy L h.2 p hp i,switches_at m sz L h.2 p hp i]; exact big_trade m p (h.1 p hp) i
  · have H':∀ p∈L,∀ i,trRow m p i≠r := by intro p hp i hi; exact H ⟨p,hp,i,hi⟩
    rw [switches_out m sy L r H',switches_out m sz L r H']; exact big_add (20*m) r

theorem result_bound (m:Int) (L:List Param) (h:GoodList m L) (r:Row) (hr:GoodRow (20*m) r) (j:Axis) : InI (BigT (20*m)) (result m L r j) := by
  rcases axis_cases j with rfl|rfl|rfl
  · rw [result0]; exact big_bound _ _ hr _
  · rw [result1]; exact big_bound _ _ (switches_good m sy L h r hr) _
  · rw [result2]; exact big_bound _ _ (switches_good m sz L h r hr) _

theorem result_inj (m:Int) (L:List Param) (h:GoodList m L) (r t:Row) (hr:GoodRow (20*m) r) (ht:GoodRow (20*m) t) (j:Axis) (he:result m L r j=result m L t j) : r=t := by
  rcases axis_cases j with rfl|rfl|rfl
  · exact big_inj _ _ _ hr ht _ he
  · apply switches_inj m sy iy (fun i=>(sy_inv i).1) L r t
    exact big_inj _ _ _ (switches_good m sy L h r hr) (switches_good m sy L h t ht) _ he
  · apply switches_inj m sz iz (fun i=>(sz_inv i).1) L r t
    exact big_inj _ _ _ (switches_good m sz L h r hr) (switches_good m sz L h t ht) _ he

theorem result_surj (m:Int) (L:List Param) (h:GoodList m L) (x:Int) (hx:InI (BigT (20*m)) x) (j:Axis) :
    ∃ r, GoodRow (20*m) r ∧ result m L r j=x := by
  obtain ⟨r,hr,he⟩:=big_surj (20*m) x hx j
  rcases axis_cases j with rfl|rfl|rfl
  · exact ⟨r,hr,he⟩
  · obtain ⟨t,ht,H⟩:=switches_surj m sy iy (fun i=>(sy_inv i).2) L h r hr
    exact ⟨t,ht,by rw [result1,H,he]⟩
  · obtain ⟨t,ht,H⟩:=switches_surj m sz iz (fun i=>(sz_inv i).2) L h r hr
    exact ⟨t,ht,by rw [result2,H,he]⟩

/-- The actual integer permutation, indexed by its first coordinate. -/
noncomputable def rowFor (m:Int) (x:Int) : Row := by
  classical
  exact if H:∃ r,GoodRow (20*m) r ∧ big (20*m) r 0=x then Classical.choose H else (0,0)

theorem rowFor_good (m x:Int) (hx:InI (BigT (20*m)) x) : GoodRow (20*m) (rowFor m x) ∧ big (20*m) (rowFor m x) 0=x := by
  classical
  unfold rowFor
  have H:=big_surj (20*m) x hx 0
  rw [dite_eq_left H]
  exact Classical.choose_spec H

theorem rowFor_at (m:Int) (r:Row) (hr:GoodRow (20*m) r) : rowFor m (big (20*m) r 0)=r := by
  have H:=rowFor_good m _ (big_bound _ r hr 0)
  exact big_inj _ _ _ H.1 hr 0 H.2

noncomputable def perm (m:Int) (L:List Param) (x:Int) : Int := result m L (rowFor m x) 1

def BijectionOn (t:Int) (f:Int→Int) : Prop :=
  (∀ x, InI t x → InI t (f x)) ∧
  (∀ y, InI t y → ∃ x, InI t x ∧ f x=y ∧ (∀ x',InI t x'→f x'=y→x'=x))

def Additive (t:Int) (p:Int→Int) : Prop := BijectionOn t p ∧ BijectionOn t (fun x=>x+p x)

theorem in_neg (t x:Int) : InI t x → InI t (-x) := by unfold InI; omega

theorem perm_at (m:Int) (L:List Param) (r:Row) (hr:GoodRow (20*m) r) : perm m L (big (20*m) r 0)=result m L r 1 := by
  unfold perm; rw [rowFor_at m r hr]

theorem sum_at (m:Int) (L:List Param) (h:GoodList m L) (x:Int) (hx:InI (BigT (20*m)) x) : x+perm m L x= -result m L (rowFor m x) 2 := by
  have H:=result_sum m L h (rowFor m x)
  rw [result0,(rowFor_good m x hx).2] at H
  unfold perm; omega

theorem literal_additive (m:Int) (L:List Param) (h:GoodList m L) : Additive (BigT (20*m)) (perm m L) := by
  constructor
  · constructor
    · intro x hx
      exact result_bound m L h _ (rowFor_good m x hx).1 1
    · intro y hy
      obtain ⟨r,hr,he⟩:=result_surj m L h y hy 1
      refine ⟨big (20*m) r 0,big_bound _ _ hr _,?_,?_⟩
      · rw [perm_at m L r hr,he]
      · intro x hx hxe
        have H:=rowFor_good m x hx
        have h1:result m L (rowFor m x) 1=result m L r 1 := by rw [he]; exact hxe
        have h2:=result_inj m L h _ _ H.1 hr 1 h1
        rw [←H.2,h2]
  · constructor
    · intro x hx
      change InI (BigT (20*m)) (x+perm m L x)
      rw [sum_at m L h x hx]; exact in_neg _ _ (result_bound m L h _ (rowFor_good m x hx).1 2)
    · intro y hy
      obtain ⟨r,hr,he⟩:=result_surj m L h (-y) (in_neg _ _ hy) 2
      have hx:=big_bound (20*m) r hr 0
      refine ⟨big (20*m) r 0,hx,?_,?_⟩
      · change big (20*m) r 0+perm m L (big (20*m) r 0)=y
        rw [sum_at m L h _ hx,rowFor_at m r hr,he]; omega
      · intro x hx hxe
        change x+perm m L x=y at hxe
        rw [sum_at m L h x hx] at hxe
        have H:=rowFor_good m x hx
        have h1:result m L (rowFor m x) 2=result m L r 2 := by omega
        have h2:=result_inj m L h _ _ H.1 hr 2 h1
        rw [←H.2,h2]

/-- The fourth-indexed selected row depends only on a; its new y digit
    reads b without having to reconstruct the entire trade. -/
theorem recovered_value (m:Int) (L:List Param) (h:GoodList m L) (p:Param) (hp:p∈L) :
    perm m L (big (20*m) (trRow m p 4) 0)=B (20*m)+20*m-2*p.2 := by
  rw [perm_at m L _ (trRow_good m p (h.1 p hp) 4),result1,switches_at m sy L h.2 p hp 4]
  change B (20*m)*1+half (20*m) (trRow m p 0).2 (rot (ix 0) 1)=_
  rw [fine_eval m p (h.1 p hp) 0 1]
  change B (20*m)*1+(-2*p.2+20*m)=_; omega

theorem recover (m:Int) (L K:List Param) (hl:GoodList m L) (hk:GoodList m K) (p q:Param)
    (hp:p∈L) (hq:q∈K) (ha:p.1=q.1)
    (he:∀ x,InI (BigT (20*m)) x→perm m L x=perm m K x) : p=q := by
  have hr:trRow m p 4=trRow m q 4 := by
    change (ix 4, -20*m+2*p.1-20*m)=(ix 4,-20*m+2*q.1-20*m); rw [ha]
  have H1:=recovered_value m L hl p hp
  have H2:=recovered_value m K hk q hq
  have hX:=big_bound (20*m) (trRow m p 4) (trRow_good m p (hl.1 p hp) 4) 0
  rw [he _ hX,hr,H2] at H1
  exact Prod.ext ha (by omega)

/-- Removing a predicate with at most one possible failure costs at most one
    item from a duplicate-free list. -/
theorem filter_loss_one {l:List Nat} (hn:l.Nodup) (p:Nat→Bool)
    (hu:∀ u v,p u=false→p v=false→u=v) : l.length≤(l.filter p).length+1 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have hp:=List.pairwise_cons.mp hn
    cases he:p a with
    | true =>
      have H:=ih hp.2
      simp [List.filter_cons,he]; omega
    | false =>
      have H:∀ x∈l,p x=true := by
        intro x hx
        cases hpx:p x with
        | true => rfl
        | false => exact False.elim (hp.1 x hx (hu a x he hpx))
      have heq:=List.length_filter_eq_length_iff.mpr H
      simp [List.filter_cons,he,heq]

/-- Three distinct linear expressions determine all possible collisions. -/
def ok1 (q:Param) (b:Nat) : Bool := decide ((b:Int)≠q.2)
def ok2 (a:Int) (q:Param) (b:Nat) : Bool := decide (a+3*(b:Int)≠q.1+3*q.2)
def ok3 (a:Int) (q:Param) (b:Nat) : Bool := decide (a-(b:Int)≠q.1-q.2)

def remove (a:Int) (q:Param) (l:List Nat) : List Nat := ((l.filter (ok1 q)).filter (ok2 a q)).filter (ok3 a q)

theorem remove_nodup (a:Int) (q:Param) (l:List Nat) (hn:l.Nodup) : (remove a q l).Nodup :=
  List.Pairwise.filter _ (List.Pairwise.filter _ (List.Pairwise.filter _ hn))

theorem remove_loss (a:Int) (q:Param) (l:List Nat) (hn:l.Nodup) : l.length≤(remove a q l).length+3 := by
  have h1:=filter_loss_one hn (ok1 q) (by intro u v hu hv; simp [ok1] at hu hv; omega)
  have h2:=filter_loss_one (List.Pairwise.filter (ok1 q) hn) (ok2 a q) (by intro u v hu hv; simp [ok2] at hu hv; omega)
  have h3:=filter_loss_one (List.Pairwise.filter (ok2 a q) (List.Pairwise.filter (ok1 q) hn)) (ok3 a q) (by intro u v hu hv; simp [ok3] at hu hv; omega)
  unfold remove; omega

theorem remove_mem (a:Int) (q:Param) (l:List Nat) (b:Nat) :
    b∈remove a q l ↔ b∈l ∧ (b:Int)≠q.2 ∧ a+3*(b:Int)≠q.1+3*q.2 ∧ a-(b:Int)≠q.1-q.2 := by
  simp [remove,List.mem_filter,ok1,ok2,ok3, and_assoc, and_left_comm, and_comm]

def prune (a:Int) : List Param → List Nat → List Nat
  | [],l => l
  | q::L,l => remove a q (prune a L l)

theorem prune_nodup (a:Int) (L:List Param) (l:List Nat) (hn:l.Nodup) : (prune a L l).Nodup := by
  induction L with
  | nil => exact hn
  | cons q L ih => exact remove_nodup a q _ ih

theorem prune_loss (a:Int) (L:List Param) (l:List Nat) (hn:l.Nodup) : l.length≤(prune a L l).length+3*L.length := by
  induction L with
  | nil => simp [prune]
  | cons q L ih =>
    have H:=remove_loss a q (prune a L l) (prune_nodup a L l hn)
    change l.length≤(remove a q (prune a L l)).length+3*(L.length+1)
    omega

theorem prune_mem (a:Int) (L:List Param) (l:List Nat) (b:Nat) :
    b∈prune a L l ↔ b∈l ∧ ∀ q∈L, (b:Int)≠q.2 ∧ a+3*(b:Int)≠q.1+3*q.2 ∧ a-(b:Int)≠q.1-q.2 := by
  induction L with
  | nil => simp [prune]
  | cons q L ih =>
    change b∈remove a q (prune a L l) ↔ _
    rw [remove_mem,ih]
    simp only [List.mem_cons]
    constructor
    · rintro ⟨⟨hl,ht⟩,hq⟩
      refine ⟨hl,?_⟩
      intro r hr
      rcases hr with rfl|hr
      · exact hq
      · exact ht r hr
    · rintro ⟨hl,H⟩
      exact ⟨⟨hl,fun r hr=>H r (Or.inr hr)⟩,H q (Or.inl rfl)⟩

def allowed (m k:Nat) (L:List Param) : List Nat := prune (k:Int) L (List.range (9*m))

theorem allowed_nodup (m k:Nat) (L:List Param) : (allowed m k L).Nodup := prune_nodup _ _ _ List.nodup_range

theorem allowed_count (m a k:Nat) (L:List Param) (h:L.length+k=3*m) : 3*k≤(allowed m a L).length := by
  have H:=prune_loss (a:Int) L (List.range (9*m)) List.nodup_range
  rw [List.length_range] at H
  unfold allowed; omega

theorem allowed_good (m k:Nat) (L:List Param) (hg:GoodList (m:Int) L) (hk:k<3*m)
    (ha:∀ q∈L,(k:Int)<q.1) (b:Nat) (hb:b∈allowed m k L) : GoodList (m:Int) (((k:Int),(b:Int))::L) := by
  have H:= (prune_mem (k:Int) L (List.range (9*m)) b).mp hb
  have hb':=List.mem_range.mp H.1
  constructor
  · intro p hp
    rcases List.mem_cons.mp hp with rfl|hp
    · unfold Valid; dsimp; omega
    · exact hg.1 p hp
  · apply List.pairwise_cons.mpr
    refine ⟨?_,hg.2⟩
    intro q hq i j he
    have Hc:=collision (m:Int) ((k:Int),(b:Int)) q (by dsimp; have :=ha q hq; omega) i j he
    have Hf:=H.2 q hq
    dsimp at Hc
    rcases Hc with Hc|Hc|Hc
    · exact Hf.1 Hc
    · exact Hf.2.1 Hc
    · exact Hf.2.2 Hc

/-- Enumerate all choices in descending first parameter, with no duplicates. -/
def families (m:Nat) : Nat → List Param → List (List Param)
  | 0,L => [L]
  | k+1,L => (allowed m k L).flatMap (fun (b:Nat)=>families m k (((k:Int),(b:Int))::L))

def factorial : Nat → Nat
  | 0 => 1
  | k+1 => (k+1)*factorial k

def countBound : Nat → Nat
  | 0 => 1
  | k+1 => 3*(k+1)*countBound k

theorem bound_formula (k:Nat) : countBound k=3^k*factorial k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [countBound,ih,Nat.pow_succ,factorial]
    ac_rfl

theorem flatMap_lb {α β:Type} (l:List α) (f:α→List β) (c:Nat)
    (H:∀ x∈l,c≤(f x).length) : l.length*c≤(l.flatMap f).length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have Ha:=H a (by simp)
    have Hl:=ih (fun x hx=>H x (List.mem_cons.mpr (Or.inr hx)))
    simp only [List.flatMap_cons,List.length_append,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

theorem families_length (m k:Nat) (L:List Param) (H:L.length+k=3*m) :
    countBound k≤(families m k L).length := by
  induction k generalizing L with
  | zero => simp [countBound,families]
  | succ k ih =>
    have H1:=allowed_count m k (k+1) L H
    have H2:=flatMap_lb (allowed m k L) (fun (b:Nat)=>families m k (((k:Int),(b:Int))::L)) (countBound k) (by intro b hb; apply ih; simp; omega)
    exact Nat.le_trans (Nat.mul_le_mul_right _ H1) H2

theorem families_contains (m k:Nat) (L M:List Param) (hm:M∈families m k L) : ∀ p∈L,p∈M := by
  induction k generalizing L with
  | zero => simp [families] at hm; subst M; exact fun _ h=>h
  | succ k ih =>
    change M∈(allowed m k L).flatMap (fun (b:Nat)=>families m k (((k:Int),(b:Int))::L)) at hm
    obtain ⟨b,hb,hm⟩:=List.mem_flatMap.mp hm
    intro p hp
    exact ih _ hm p (List.mem_cons.mpr (Or.inr hp))

theorem families_drop (m k:Nat) (L M:List Param) (hm:M∈families m k L) : M.drop k=L := by
  induction k generalizing L with
  | zero => simp [families] at hm; subst M; simp
  | succ k ih =>
    change M∈(allowed m k L).flatMap (fun (b:Nat)=>families m k (((k:Int),(b:Int))::L)) at hm
    obtain ⟨b,hb,hm⟩:=List.mem_flatMap.mp hm
    have H:=ih _ hm
    have h1:=congrArg (List.drop 1) H
    rw [List.drop_drop] at h1
    exact h1

theorem families_nodup (m k:Nat) (L:List Param) : (families m k L).Nodup := by
  induction k generalizing L with
  | zero => simp [families]
  | succ k ih =>
    change ((allowed m k L).flatMap (fun (b:Nat)=>families m k (((k:Int),(b:Int))::L))).Nodup
    apply List.pairwise_flatMap.mpr
    refine ⟨fun b _=>ih _,?_⟩
    apply List.Pairwise.imp _ (allowed_nodup m k L)
    intro b c hbc M hM N hN hMN
    have H1:=families_drop m k _ M hM
    have H2:=families_drop m k _ N hN
    rw [hMN,H2] at H1
    have h1:=List.cons.inj H1
    have h2:=congrArg Prod.snd h1.1
    exact hbc (by omega)

def PrefixGood (m k:Nat) (L:List Param) : Prop :=
  GoodList (m:Int) L ∧ L.length+k=3*m ∧ ∀ q∈L,(k:Int)≤q.1

theorem prefix_extend (m k:Nat) (L:List Param) (H:PrefixGood m (k+1) L) (b:Nat) (hb:b∈allowed m k L) :
    PrefixGood m k (((k:Int),(b:Int))::L) := by
  refine ⟨allowed_good m k L H.1 (by have :=H.2.1; omega) (by intro q hq; have :=H.2.2 q hq; omega) b hb,?_,?_⟩
  · simp; have :=H.2.1; omega
  · intro q hq
    rcases List.mem_cons.mp hq with rfl|hq
    · simp
    · have :=H.2.2 q hq; omega

theorem families_good (m k:Nat) (L M:List Param) (H:PrefixGood m k L) (hm:M∈families m k L) : GoodList (m:Int) M := by
  induction k generalizing L with
  | zero => simp [families] at hm; subst M; exact H.1
  | succ k ih =>
    change M∈(allowed m k L).flatMap (fun (b:Nat)=>families m k (((k:Int),(b:Int))::L)) at hm
    obtain ⟨b,hb,hm⟩:=List.mem_flatMap.mp hm
    exact ih _ (prefix_extend m k L H b hb) hm

theorem families_perm_inj (m k:Nat) (L M N:List Param) (H:PrefixGood m k L)
    (hm:M∈families m k L) (hn:N∈families m k L)
    (he:∀ x,InI (BigT (20*(m:Int))) x→perm (m:Int) M x=perm (m:Int) N x) : M=N := by
  induction k generalizing L with
  | zero => simp [families] at hm hn; exact hm.trans hn.symm
  | succ k ih =>
    have hM:=families_good m (k+1) L M H hm
    have hN:=families_good m (k+1) L N H hn
    change M∈(allowed m k L).flatMap (fun (b:Nat)=>families m k (((k:Int),(b:Int))::L)) at hm
    change N∈(allowed m k L).flatMap (fun (b:Nat)=>families m k (((k:Int),(b:Int))::L)) at hn
    obtain ⟨b,hb,hm⟩:=List.mem_flatMap.mp hm
    obtain ⟨c,hc,hn⟩:=List.mem_flatMap.mp hn
    have hp:=families_contains m k _ M hm ((k:Int),(b:Int)) (by simp)
    have hq:=families_contains m k _ N hn ((k:Int),(c:Int)) (by simp)
    have He:=recover (m:Int) M N hM hN _ _ hp hq rfl he
    have Hbc:b=c := by have Hs:=congrArg Prod.snd He; dsimp at Hs; omega
    subst c
    exact ih _ (prefix_extend m k L H b hb) hm hn

theorem initial_good (m:Nat) : PrefixGood m (3*m) [] := by
  unfold PrefixGood GoodList; simp

noncomputable def permutationFamily (m:Nat) : List (Int→Int) := (families m (3*m) []).map (perm (m:Int))

/-- Fully formal finite lower bound: an explicit list of distinct integer
    additive permutations of order 560*m+7, of length at least 3^(3*m)*(3*m)!.
    No unproved counting, cardinality, or modular-to-integer assumption. -/
theorem superexponential_subsequence (m:Nat) :
    (permutationFamily m).Pairwise (fun p q=>∃ x,InI (280*(m:Int)+3) x ∧ p x≠q x) ∧
    3^(3*m)*factorial (3*m)≤(permutationFamily m).length ∧
    (∀ p∈permutationFamily m,Additive (280*(m:Int)+3) p) := by
  refine ⟨?_,?_,?_⟩
  · unfold permutationFamily
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ (families_nodup m (3*m) [])
    intro a b ha hb hn
    classical
    by_cases H:∃ x,InI (280*(m:Int)+3) x ∧ perm (m:Int) a x≠perm (m:Int) b x
    · exact H
    · exfalso
      apply hn (families_perm_inj m (3*m) [] a b (initial_good m) ha hb ?_)
      intro x hx
      have Ht:BigT (20*(m:Int))=280*(m:Int)+3 := by unfold BigT; omega
      rw [Ht] at hx
      by_cases he:perm (m:Int) a x=perm (m:Int) b x
      · exact he
      · exact False.elim (H ⟨x,hx,he⟩)
  · unfold permutationFamily; rw [List.length_map,←bound_formula]
    exact families_length m (3*m) [] (by simp)
  · intro p hp
    unfold permutationFamily at hp
    obtain ⟨L,hL,rfl⟩:=List.mem_map.mp hp
    have H:=literal_additive (m:Int) L (families_good m (3*m) [] L (initial_good m) hL)
    have HT:BigT (20*(m:Int))=280*(m:Int)+3 := by unfold BigT; omega
    rwa [HT] at H

#print axioms superexponential_subsequence
#print axioms literal_additive
#print axioms recover
#print axioms allowed_count

end AdditiveTrade
