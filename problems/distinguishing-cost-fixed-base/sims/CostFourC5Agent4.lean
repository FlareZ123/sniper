import CostFourSaxl4

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace CostFourC5Agent4
open CostFourSaxl4

abbrev I := Fin 5
abbrev X (t : Nat) := I × Fin (t+1)

def cyc (i j : I) : Prop := (i.val+1)%5 = j.val ∨ (j.val+1)%5 = i.val

instance (i j : I) : Decidable (cyc i j) := by unfold cyc; infer_instance

theorem cyc_symm (i j : I) : cyc i j ↔ cyc j i := by unfold cyc; exact or_comm

theorem cyc_irrefl : ∀ i : I, ¬ cyc i i := by decide

theorem cyc_ne (i j : I) (h : cyc i j) : i ≠ j := by intro e; exact cyc_irrefl i (e ▸ h)

theorem cycle_neighbor_distinguish : ∀ i j : I, (∀ k : I, cyc i k ↔ cyc j k) → i=j := by decide

theorem cycle_next_unique : ∀ i j k l : I, cyc i j → cyc j k → k ≠ i → cyc j l → l ≠ i → k=l := by decide

theorem cycle_walk : ∀ i j : I, cyc i j → ∃ p q r : I,
    cyc j p ∧ p ≠ i ∧ cyc p q ∧ q ≠ j ∧ cyc q r ∧ r ≠ p ∧
    ∀ k : I, k=i ∨ k=j ∨ k=p ∨ k=q ∨ k=r := by decide

theorem cycle_fix_edge (f : I → I) (hi : ∀ a b, f a=f b → a=b)
    (hc : ∀ a b, cyc a b → cyc (f a) (f b)) {i j : I} (hij : cyc i j)
    (hfi : f i=i) (hfj : f j=j) : ∀ k, f k=k := by
  have step : ∀ a b c, cyc a b → cyc b c → c ≠ a → f a=a → f b=b → f c=c := by
    intro a b c hab hbc hca hfa hfb
    have hfc : cyc b (f c) := by simpa [hfb] using hc b c hbc
    have hne : f c ≠ a := by intro he; exact hca (hi _ _ (he.trans hfa.symm))
    exact (cycle_next_unique a b c (f c) hab hbc hca hfc hne).symm
  obtain ⟨p,q,r,hjp,hpi,hpq,hqj,hqr,hrp,hcover⟩ := cycle_walk i j hij
  have fp := step i j p hij hjp hpi hfi hfj
  have fq := step j p q hjp hpq hqj hfj fp
  have fr := step p q r hpq hqr hrp fp fq
  intro k
  rcases hcover k with he | he | he | he | he <;> subst k <;> assumption

theorem opposite_edge : ∀ i : I, ∃ p q : I,
    cyc p q ∧ p≠i ∧ q≠i ∧ ¬cyc p i ∧ ¬cyc q i := by decide

theorem has_neighbor : ∀ i : I, ∃ j : I, cyc i j := by decide

theorem adjacent_common_non_neighbor : ∀ i j : I, cyc i j → ∃ k : I,
    k≠i ∧ k≠j ∧ ¬cyc k i ∧ ¬cyc k j := by decide

-- For a nonedge il choose j as the other nonneighbor of i, and m as the other
-- nonneighbor of j. The two unused fixed blocks l,m are an edge.
theorem glue_indices : ∀ i l : I, i≠l → ¬cyc i l → ∃ j m : I,
    j≠i ∧ j≠l ∧ m≠i ∧ m≠j ∧ l≠m ∧ cyc i m ∧ cyc j l ∧ cyc l m ∧
    (∀ k : I, k≠i → k≠j → k≠l → cyc i k) ∧
    (∀ k : I, k≠i → k≠j → k≠m → cyc j k) := by decide

theorem fin_inj_surj {n : Nat} (f : Fin n → Fin n) (hi : ∀ a b, f a=f b → a=b) :
    ∀ y, ∃ x, f x=y := by
  classical
  intro y
  apply Classical.byContradiction
  intro h
  let l := (List.finRange n).map f
  have hn : l.Nodup := (List.nodup_finRange n).map f (fun a b hn he => hn (hi a b he))
  have hy : y ∉ l := by
    intro hm
    obtain ⟨x,_,hx⟩ := List.mem_map.mp hm
    exact h ⟨x,hx⟩
  have hn' : (y::l).Nodup := List.nodup_cons.mpr ⟨hy,hn⟩
  have hsub : y::l ⊆ List.finRange n := fun a _ => List.mem_finRange a
  have hlen := hn'.length_le_of_subset hsub
  simp [l] at hlen
  omega

variable {t : Nat} (adj : X t → X t → Bool)

def C5Base : Prop := ∀ x y, BP adj x y ↔ cyc x.1 y.1

def Blocks (f : X t → X t) : Prop := ∀ x, (f x).1 = x.1

def FixBlock (f : X t → X t) (i : I) : Prop := ∀ u, f (i,u)=(i,u)

def SameBlockAction (f g : X t → X t) (i : I) : Prop := ∀ u, f (i,u)=g (i,u)

theorem block_const (hR : C5Base adj) {f : X t → X t} (hf : Auto adj f)
    (x y : X t) (hxy : x.1=y.1) : (f x).1=(f y).1 := by
  apply cycle_neighbor_distinguish
  intro k
  obtain ⟨z,hz⟩ := hf.2.1 (k,0)
  have he : BP adj x z ↔ BP adj y z := by rw [hR,hR,hxy]
  have ex := bp_invariant adj hf x z
  have ey := bp_invariant adj hf y z
  rw [hR,hz] at ex ey
  exact ex.trans (he.trans ey.symm)

def blockMap (f : X t → X t) (i : I) : I := (f (i,0)).1

theorem blockMap_apply (hR : C5Base adj) {f : X t → X t} (hf : Auto adj f) (x : X t) :
    (f x).1 = blockMap f x.1 := block_const adj hR hf x (x.1,0) rfl

theorem blockMap_inj (hR : C5Base adj) {f : X t → X t} (hf : Auto adj f) :
    ∀ i j, blockMap f i=blockMap f j → i=j := by
  intro i j he
  have h := block_const adj hR (auto_inv adj hf) (f (i,0)) (f (j,0)) he
  simpa [inv_left] using h

theorem blockMap_cyc (hR : C5Base adj) {f : X t → X t} (hf : Auto adj f) :
    ∀ i j, cyc i j → cyc (blockMap f i) (blockMap f j) := by
  intro i j hc
  exact (hR _ _).mp (bp_image adj hf ((hR (i,0) (j,0)).mpr hc))

theorem blocks_of_fixed_edge (hR : C5Base adj) {f : X t → X t} (hf : Auto adj f)
    {i j : I} (hij : cyc i j) (hi : blockMap f i=i) (hj : blockMap f j=j) : Blocks f := by
  have h := cycle_fix_edge (blockMap f) (blockMap_inj adj hR hf) (blockMap_cyc adj hR hf) hij hi hj
  intro x
  rw [blockMap_apply adj hR hf,h]

theorem blocks_comp {f g : X t → X t} (hf : Blocks f) (hg : Blocks g) : Blocks (fun x => f (g x)) := by
  intro x
  exact (hf (g x)).trans (hg x)

theorem blocks_inv {f : X t → X t} (hf : Auto adj f) (hK : Blocks f) : Blocks (inv adj f hf) := by
  intro x
  have h := hK (inv adj f hf x)
  simpa [inv_right] using h.symm

-- A swap across the edge opposite block i fixes every vertex in i.
theorem opposite_swap (hR : C5Base adj) (hp : NoRegularPairs adj) (ht : NoRegularTriples adj)
    {i p q : I} (hpq : cyc p q) (hpi : p≠i) (hqi : q≠i)
    (hnpi : ¬cyc p i) (hnqi : ¬cyc q i) (u : Fin (t+1)) :
    ∃ f : X t → X t, Auto adj f ∧ f (p,0)=(q,u) ∧ f (q,u)=(p,0) ∧ FixBlock f i := by
  have hb : BP adj (p,0) (q,u) := (hR _ _).mpr hpq
  obtain ⟨f,hf,fa,fb⟩ := base_swap adj hp hb
  refine ⟨f,hf,fa,fb,?_⟩
  intro v
  have h1 : (p,(0:Fin (t+1))) ≠ (i,v) := fun h => hpi (congrArg Prod.fst h)
  have h2 : (q,u) ≠ (i,v) := fun h => hqi (congrArg Prod.fst h)
  obtain ⟨g,hg,ga,gb,gi⟩ := unique_edge_triple adj ht hb h1 h2
    (fun h => hnpi ((hR _ _).mp h)) (fun h => hnqi ((hR _ _).mp h))
  have he := base_unique_images adj hb hf hg (fa.trans ga.symm) (fb.trans gb.symm)
  simpa [he] using gi

-- The block-preserving subgroup fixing one point of i fixes all of i.
-- This is proved by an explicit finite pigeonhole argument, without group order assumptions.
theorem kernel_point_fixes_block (hR : C5Base adj) (hp : NoRegularPairs adj)
    (ht : NoRegularTriples adj) {f : X t → X t} (hf : Auto adj f) (hK : Blocks f)
    {i : I} {u : Fin (t+1)} (hfu : f (i,u)=(i,u)) : FixBlock f i := by
  classical
  obtain ⟨p,q,hpq,hpi,hqi,hnpi,hnqi⟩ := opposite_edge i
  have H := fun v => opposite_swap adj hR hp ht hpq hpi hqi hnpi hnqi v
  let s : Fin (t+1) → X t → X t := fun v => Classical.choose (H v)
  have S : ∀ v, Auto adj (s v) ∧ s v (p,0)=(q,v) ∧ s v (q,v)=(p,0) ∧ FixBlock (s v) i :=
    fun v => Classical.choose_spec (H v)
  let g : Fin (t+1) → X t → X t := fun v x => s v (s 0 x)
  have GA : ∀ v, Auto adj (g v) := fun v => auto_comp adj (S v).1 (S 0).1
  have GI : ∀ v, FixBlock (g v) i := by
    intro v z
    simp [g,(S 0).2.2.2 z,(S v).2.2.2 z]
  have GQ : ∀ v, g v (q,0)=(q,v) := by intro v; simp [g,(S 0).2.2.1,(S v).2.1]
  have GP : ∀ v, (g v (p,0)).1=p := by
    intro v
    simp only [g,(S 0).2.1]
    have he := block_const adj hR (S v).1 (q,0) (q,v) rfl
    simpa [(S v).2.2.1] using he
  have GK : ∀ v, Blocks (g v) := by
    intro v
    apply blocks_of_fixed_edge adj hR (GA v) hpq
    · exact GP v
    · unfold blockMap
      rw [GQ v]
  obtain ⟨j,hij⟩ := has_neighbor i
  let b : X t := (j,0)
  have hb : BP adj (i,u) b := (hR _ _).mpr hij
  let e : Fin (t+1) → Fin (t+1) := fun v => (g v b).2
  have ei : ∀ v w, e v=e w → v=w := by
    intro v w he
    have h1 : g v (i,u)=g w (i,u) := (GI v u).trans (GI w u).symm
    have h2 : g v b=g w b := Prod.ext ((GK v b).trans (GK w b).symm) he
    have heq := base_unique_images adj hb (GA v) (GA w) h1 h2
    have hq : (q,v)=(q,w) := by rw [← GQ v,← GQ w,heq]
    exact congrArg Prod.snd hq
  obtain ⟨v,hv⟩ := fin_inj_surj e ei (f b).2
  have he : g v = f := base_unique_images adj hb (GA v) hf ((GI v u).trans hfu.symm)
    (Prod.ext ((GK v b).trans (hK b).symm) hv)
  simpa [he] using GI v

-- Any two kernel elements agreeing at one point agree on the whole block.
theorem kernel_same_one (hR : C5Base adj) (hp : NoRegularPairs adj) (ht : NoRegularTriples adj)
    {f g : X t → X t} (hf : Auto adj f) (hg : Auto adj g) (fK : Blocks f) (gK : Blocks g)
    {i : I} {u : Fin (t+1)} (he : f (i,u)=g (i,u)) : SameBlockAction f g i := by
  let h := fun x => inv adj g hg (f x)
  have ha := auto_comp adj (auto_inv adj hg) hf
  have hk := blocks_comp (blocks_inv adj hg gK) fK
  have hfix : h (i,u)=(i,u) := by simp [h,he,inv_left]
  have all := kernel_point_fixes_block adj hR hp ht ha hk hfix
  intro v
  have hh := congrArg g (all v)
  simpa [h,inv_right] using hh

-- On adjacent blocks one can prescribe any kernel action on i while fixing j.
theorem move_adjacent_block (hR : C5Base adj) (hp : NoRegularPairs adj) (ht : NoRegularTriples adj)
    {i j : I} (hij : cyc i j) {f : X t → X t} (hf : Auto adj f) (fK : Blocks f) :
    ∃ g, Auto adj g ∧ Blocks g ∧ SameBlockAction g f i ∧ FixBlock g j := by
  let a : X t := (j,0)
  let b : X t := (i,0)
  have hb : BP adj a b := (hR _ _).mpr ((cyc_symm i j).mp hij)
  by_cases he : f b=b
  · have hs : SameBlockAction (fun x => x) f i := kernel_same_one adj hR hp ht (auto_id adj) hf
      (fun _ => rfl) fK he.symm
    exact ⟨_,auto_id adj,fun _ => rfl,hs,fun _ => rfl⟩
  · have hb' : BP adj a (f b) := (hR _ _).mpr (by rw [fK b]; exact (cyc_symm i j).mp hij)
    have hn : ¬ BP adj b (f b) := fun h => cyc_irrefl i (by simpa [fK b,b] using (hR _ _).mp h)
    obtain ⟨g,hg,ga,gb,_⟩ := path_triple adj ht hb hb' (Ne.symm he) hn
    have gK : Blocks g := blocks_of_fixed_edge adj hR hg hij
      (by unfold blockMap; change (g b).1=i; rw [gb,fK b])
      (by unfold blockMap; change (g a).1=j; rw [ga])
    exact ⟨g,hg,gK,kernel_same_one adj hR hp ht hg hf gK fK gb,
      kernel_point_fixes_block adj hR hp ht hg gK ga⟩

-- A simple two-block patch can be tested pairwise against genuine automorphisms.
def patch (f g : X t → X t) (i j : I) (x : X t) : X t :=
  if x.1=i then f x else if x.1=j then g x else x

theorem patch_blocks {f g : X t → X t} (fK : Blocks f) (gK : Blocks g) (i j : I) :
    Blocks (patch f g i j) := by
  intro x
  by_cases hi : x.1=i
  · rw [patch,ite_eq_left hi]; exact fK x
  · by_cases hj : x.1=j
    · rw [patch,ite_eq_right hi,ite_eq_left hj]; exact gK x
    · simp [patch,hi,hj]

theorem patch_bijective {f g : X t → X t} (hf : Auto adj f) (hg : Auto adj g)
    (fK : Blocks f) (gK : Blocks g) (i j : I) :
    (∀ x y, patch f g i j x=patch f g i j y → x=y) ∧
    (∀ y, ∃ x, patch f g i j x=y) := by
  refine ⟨?_,?_⟩
  · intro x y he
    have hxy : x.1=y.1 := by
      have h := congrArg Prod.fst he
      rw [patch_blocks fK gK i j x,patch_blocks fK gK i j y] at h
      exact h
    by_cases hi : x.1=i
    · have hiy : y.1=i := hxy.symm.trans hi
      exact hf.1 _ _ (by simpa [patch,hi,hiy] using he)
    · have hiy : y.1≠i := fun h => hi (hxy.trans h)
      by_cases hj : x.1=j
      · have hjy : y.1=j := hxy.symm.trans hj
        rw [patch,ite_eq_right hi,ite_eq_left hj,patch,ite_eq_right hiy,ite_eq_left hjy] at he
        exact hg.1 _ _ he
      · have hjy : y.1≠j := fun h => hj (hxy.trans h)
        simpa [patch,hi,hiy,hj,hjy] using he
  · intro y
    by_cases hi : y.1=i
    · obtain ⟨x,hx⟩ := hf.2.1 y
      have hix : x.1=i := (fK x).symm.trans ((congrArg Prod.fst hx).trans hi)
      exact ⟨x,by simpa [patch,hix] using hx⟩
    · by_cases hj : y.1=j
      · obtain ⟨x,hx⟩ := hg.2.1 y
        have he : x.1=y.1 := (gK x).symm.trans (congrArg Prod.fst hx)
        have hix : x.1≠i := fun h => hi (he.symm.trans h)
        have hjx : x.1=j := he.trans hj
        exact ⟨x,by rw [patch,ite_eq_right hix,ite_eq_left hjx,hx]⟩
      · exact ⟨y,by simp [patch,hi,hj]⟩

-- If a block-preserving automorphism fixes a nonneighbor block, it must fix i too.
-- Otherwise pairwise local agreement constructs a genuine automorphism fixing a base.
theorem nonneighbor_fix_forces (hR : C5Base adj) (hp : NoRegularPairs adj) (ht : NoRegularTriples adj)
    {i l : I} (hil : i≠l) (hnil : ¬cyc i l) {f : X t → X t}
    (hf : Auto adj f) (fK : Blocks f) (fl : FixBlock f l) : FixBlock f i := by
  obtain ⟨j,m,hji,hjl,hmi,hmj,hlm,him,hjl',hlm',hci,hcj⟩ := glue_indices i l hil hnil
  obtain ⟨g,hg,gK,gi,gm⟩ := move_adjacent_block adj hR hp ht him hf fK
  let P := patch f g i j
  have hPi : ∀ x, x.1=i → P x=f x := by intro x h; simp [P,patch,h]
  have hPj : ∀ x, x.1=j → P x=g x := by intro x h; simp [P,patch,h,hji]
  have hP0 : ∀ x, x.1≠i → x.1≠j → P x=x := by intro x hi hj; simp [P,patch,hi,hj]
  have gi' : ∀ x, x.1=i → g x=f x := by
    rintro ⟨k,u⟩ he
    change k=i at he
    subst k
    exact gi u
  have fl' : ∀ x, x.1=l → f x=x := by
    rintro ⟨k,u⟩ he; change k=l at he; subst k; exact fl u
  have gm' : ∀ x, x.1=m → g x=x := by
    rintro ⟨k,u⟩ he; change k=m at he; subst k; exact gm u
  have first_i : ∀ x y, x.1=i → ∃ h, Auto adj h ∧ h x=P x ∧ h y=P y := by
    intro x y hx
    by_cases hyi : y.1=i
    · exact ⟨f,hf,(hPi x hx).symm,(hPi y hyi).symm⟩
    by_cases hyj : y.1=j
    · exact ⟨g,hg,(gi' x hx).trans (hPi x hx).symm,(hPj y hyj).symm⟩
    by_cases hyl : y.1=l
    · exact ⟨f,hf,(hPi x hx).symm,(fl' y hyl).trans (hP0 y hyi hyj).symm⟩
    · obtain ⟨h,hh,_,hi,hy⟩ := move_adjacent_block adj hR hp ht (hci y.1 hyi hyj hyl) hf fK
      have ex : h x=f x := by rcases x with ⟨k,u⟩; change k=i at hx; subst k; exact hi u
      have ey : h y=y := by rcases y with ⟨k,u⟩; exact hy u
      exact ⟨h,hh,ex.trans (hPi x hx).symm,ey.trans (hP0 y hyi hyj).symm⟩
  have first_j : ∀ x y, x.1=j → ∃ h, Auto adj h ∧ h x=P x ∧ h y=P y := by
    intro x y hx
    by_cases hyi : y.1=i
    · obtain ⟨h,hh,hy,hx'⟩ := first_i y x hyi
      exact ⟨h,hh,hx',hy⟩
    by_cases hyj : y.1=j
    · exact ⟨g,hg,(hPj x hx).symm,(hPj y hyj).symm⟩
    by_cases hym : y.1=m
    · exact ⟨g,hg,(hPj x hx).symm,(gm' y hym).trans (hP0 y hyi hyj).symm⟩
    · obtain ⟨h,hh,_,hi,hy⟩ := move_adjacent_block adj hR hp ht (hcj y.1 hyi hyj hym) hg gK
      have ex : h x=g x := by rcases x with ⟨k,u⟩; change k=j at hx; subst k; exact hi u
      have ey : h y=y := by rcases y with ⟨k,u⟩; exact hy u
      exact ⟨h,hh,ex.trans (hPj x hx).symm,ey.trans (hP0 y hyi hyj).symm⟩
  have loc : ∀ x y, ∃ h, Auto adj h ∧ h x=P x ∧ h y=P y := by
    intro x y
    by_cases hxi : x.1=i
    · exact first_i x y hxi
    by_cases hxj : x.1=j
    · exact first_j x y hxj
    by_cases hyi : y.1=i
    · obtain ⟨h,hh,hy,hx⟩ := first_i y x hyi; exact ⟨h,hh,hx,hy⟩
    by_cases hyj : y.1=j
    · obtain ⟨h,hh,hy,hx⟩ := first_j y x hyj; exact ⟨h,hh,hx,hy⟩
    · exact ⟨fun z=>z,auto_id adj,(hP0 x hxi hxj).symm,(hP0 y hyi hyj).symm⟩
  obtain ⟨pinj,psurj⟩ := patch_bijective adj hf hg fK gK i j
  have PA : Auto adj P := pair_gluing adj P pinj psurj loc
  have base : BP adj (l,0) (m,0) := (hR _ _).mpr hlm'
  have eL : P (l,0)=(l,0) := hP0 (l,0) hil.symm hjl.symm
  have eM : P (m,0)=(m,0) := hP0 (m,0) hmi hmj
  have id := base.2 P PA eL eM
  intro u
  exact (hPi (i,u) rfl).symm.trans (id (i,u))

-- Full C5 blowups with positive multiplicity above one cannot be the base graph
-- of a graph with no distinguishing pair or triple.
theorem no_nontrivial_c5_blowup (htpos : t>0) (hR : C5Base adj)
    (hp : NoRegularPairs adj) (ht : NoRegularTriples adj) : False := by
  have hij : cyc (0:I) (1:I) := by decide
  let b : X t := (0,0)
  let c : X t := (0,⟨1,by omega⟩)
  let a : X t := (1,0)
  have hb : BP adj a b := (hR _ _).mpr ((cyc_symm _ _).mp hij)
  have hc : BP adj a c := (hR _ _).mpr ((cyc_symm _ _).mp hij)
  have hbc : b≠c := by
    intro he
    have h := congrArg (fun x : X t => x.2.val) he
    simp [b,c] at h
  have hn : ¬ BP adj b c := fun h => cyc_irrefl 0 ((hR _ _).mp h)
  obtain ⟨f,hf,fa,fb,_⟩ := path_triple adj ht hb hc hbc hn
  have fK : Blocks f := blocks_of_fixed_edge adj hR hf hij
    (by change (f b).1=0; rw [fb]) (by change (f a).1=1; rw [fa])
  have f1 : FixBlock f 1 := kernel_point_fixes_block adj hR hp ht hf fK fa
  have h31 : ¬cyc (3:I) (1:I) := by decide
  have h03 : ¬cyc (0:I) (3:I) := by decide
  have f3 := nonneighbor_fix_forces adj hR hp ht (i:=3) (l:=1) (by decide) h31 hf fK f1
  have f0 := nonneighbor_fix_forces adj hR hp ht (i:=0) (l:=3) (by decide) h03 hf fK f3
  exact hbc ((f0 0).symm.trans fb)

#print axioms fin_inj_surj
#print axioms block_const
#print axioms blocks_of_fixed_edge
#print axioms opposite_swap
#print axioms kernel_point_fixes_block
#print axioms kernel_same_one
#print axioms move_adjacent_block
#print axioms patch_bijective
#print axioms nonneighbor_fix_forces
#print axioms no_nontrivial_c5_blowup

end CostFourC5Agent4
