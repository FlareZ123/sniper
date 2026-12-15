import Flat120
namespace Defense120
set_option linter.unusedSimpArgs false
abbrev Mask := BitVec 32

def points : List Point := (List.finRange 32).map BitVec.ofFin

theorem points_mem (p : Point) : p ∈ points := by
  exact List.mem_map.mpr ⟨p.toFin,List.mem_finRange _,BitVec.ofFin_toFin p⟩

theorem points_nodup : points.Nodup := by
  unfold points
  apply List.pairwise_map.mpr
  apply List.Pairwise.imp (l := List.finRange 32) (R := fun a b => a ≠ b) _ (List.nodup_finRange 32)
  intro x y h he
  exact h (congrArg BitVec.toFin he)

theorem points_length : points.length = 32 := by simp [points]

def has (m : Mask) (p : Point) : Bool := m.getLsbD p.toNat
def oneBit (p : Point) : Mask := (1 : Mask) <<< p.toNat

theorem pBound (p : Point) : p.toNat < 32 := BitVec.toNat_lt_twoPow_of_le (m := 5) (n := 5) (by decide)

theorem has_oneBit (p q : Point) : has (oneBit p) q = decide (q = p) := by
  unfold has oneBit
  rw [BitVec.getLsbD_shiftLeft]
  have hOne := @BitVec.getLsbD_one 32 (q.toNat - p.toNat)
  rw [show (1 : Mask).getLsbD (q.toNat - p.toNat) = _ from hOne]
  have hp := pBound p
  have hq := pBound q
  by_cases he : q = p
  · subst q; simp [hp]
  · have hn : q.toNat ≠ p.toNat := fun h => he (BitVec.toNat_inj.mp h)
    by_cases hlt : q.toNat < p.toNat
    · simp [hq,hlt,he]
    · have hsub : q.toNat - p.toNat ≠ 0 := by omega
      simp [hq,hlt,hsub,he]

def bitsOf : List Point → Mask
  | [] => 0
  | x :: xs => oneBit x ||| bitsOf xs

theorem has_bitsOf (l : List Point) (p : Point) : has (bitsOf l) p = true ↔ p ∈ l := by
  induction l with
  | nil => simp [bitsOf,has]
  | cons x xs ih =>
    change ((oneBit x ||| bitsOf xs).getLsbD p.toNat = true) ↔ _
    rw [BitVec.getLsbD_or]
    change (has (oneBit x) p || has (bitsOf xs) p) = true ↔ _
    simp [has_oneBit, ih]

theorem masks_ext (a b : Mask) (h : ∀ p : Point, has a p = has b p) : a = b := by
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  let p : Point := BitVec.ofNat 5 i
  have hp : p.toNat = i := by simp [p,BitVec.toNat_ofNat,Nat.mod_eq_of_lt hi]
  simpa [has,hp] using h p

theorem bitsOf_perm {l r : List Point} (h : l.Perm r) : bitsOf l = bitsOf r := by
  apply masks_ext
  intro p
  have hh : has (bitsOf l) p = true ↔ has (bitsOf r) p = true := by
    rw [has_bitsOf,has_bitsOf,h.mem_iff]
  cases hl : has (bitsOf l) p <;> cases hr : has (bitsOf r) p <;> simp_all

def maskPoints (a : Mask) : List Point := points.filter (has a)

theorem maskPoints_mem (a : Mask) (p : Point) : p ∈ maskPoints a ↔ has a p = true := by
  simp [maskPoints, List.mem_filter, points_mem]

theorem maskPoints_nodup (a : Mask) : (maskPoints a).Nodup := List.Nodup.sublist List.filter_sublist points_nodup

theorem maskPoints_perm (f : List Point) (h : f.Nodup) : (maskPoints (bitsOf f)).Perm f := by
  apply (List.perm_ext_iff_of_nodup (maskPoints_nodup _) h).mpr
  intro p
  rw [maskPoints_mem,has_bitsOf]

def pop (a : Mask) : Nat := points.countP (has a)

def dirs : List Mask := (points.flatMap fun u => points.flatMap fun v => points.flatMap fun w =>
  if (span3 u v w).Nodup then [bitsOf (span3 u v w)] else []).eraseDups

def flatMasks : List Mask := (points.flatMap fun o => dirs.map fun d =>
  bitsOf ((maskPoints d).map (fun p => p ^^^ o))).eraseDups

theorem flatMasks_complete (f : List Point) (hf : Flat f) : bitsOf f ∈ flatMasks := by
  obtain ⟨o,u,v,w,h⟩ := flat_has_cube f hf
  have hc : (cube o u v w).Nodup := h.symm.nodup hf.2.1
  have hs : (span3 u v w).Nodup := by
    change ((span3 u v w).map (fun x => x ^^^ o)).Nodup at hc
    exact List.Pairwise.imp (fun hn he => hn (congrArg (fun x => x ^^^ o) he)) (List.pairwise_map.mp hc)
  have hd : bitsOf (span3 u v w) ∈ dirs := by
    unfold dirs
    apply List.mem_eraseDups.mpr
    apply List.mem_flatMap.mpr
    refine ⟨u,points_mem u,?_⟩
    apply List.mem_flatMap.mpr
    refine ⟨v,points_mem v,?_⟩
    apply List.mem_flatMap.mpr
    exact ⟨w,points_mem w,by simp [hs]⟩
  unfold flatMasks
  apply List.mem_eraseDups.mpr
  apply List.mem_flatMap.mpr
  refine ⟨o,points_mem o,?_⟩
  apply List.mem_map.mpr
  refine ⟨bitsOf (span3 u v w),hd,?_⟩
  exact bitsOf_perm (((maskPoints_perm _ hs).map (fun x => x ^^^ o)).trans h)

def ofMasks (a b : Mask) : Board := ⟨has a,has b⟩

theorem missing_eq_pop (a b : Mask) (f : List Point) (hf : f.Nodup) :
    missing (ofMasks a b) f = pop (bitsOf f &&& ~~~a) := by
  have h := (maskPoints_perm f hf).countP_eq (fun p => !has a p)
  rw [maskPoints,List.countP_filter] at h
  unfold missing ofMasks pop
  rw [← h]
  apply List.countP_congr
  intro p _
  simp [has,BitVec.getLsbD_and,BitVec.getLsbD_not,pBound, Bool.and_comm]

def safeMask (fs : List Mask) (a : Mask) : Bool := fs.all fun e => (e &&& a) != e

def terminalMask (fs : List Mask) (a b : Mask) (r : Nat) : Bool :=
  fs.all fun e => (e &&& b) != 0 || decide (r < pop (e &&& ~~~a))

theorem safeMask_sound (fs : List Mask) (hc : ∀ f, Flat f → bitsOf f ∈ fs) (a b : Mask)
    (h : safeMask fs a = true) : Safe (ofMasks a b) := by
  intro f hf
  have hn := List.all_eq_true.mp h (bitsOf f) (hc f hf)
  have hn' : bitsOf f &&& a ≠ bitsOf f := by simpa using hn
  classical
  apply Classical.byContradiction
  intro hbad
  apply hn'
  apply masks_ext
  intro p
  by_cases hp : p ∈ f
  · have ha : has a p = true := by
      cases ha : has a p
      · exact False.elim (hbad ⟨p,hp,ha⟩)
      · rfl
    have hb := (has_bitsOf f p).mpr hp
    change (bitsOf f &&& a).getLsbD p.toNat = _
    rw [BitVec.getLsbD_and]
    change (has (bitsOf f) p && has a p) = _
    simp [ha,hb]
  · have hb : has (bitsOf f) p = false := by
      cases hb : has (bitsOf f) p
      · rfl
      · exact False.elim (hp ((has_bitsOf f p).mp hb))
    change (bitsOf f &&& a).getLsbD p.toNat = _
    rw [BitVec.getLsbD_and]
    change (has (bitsOf f) p && has a p) = _
    simp [hb]

theorem mask_nonzero (a : Mask) (h : a ≠ 0) : ∃ p, has a p = true := by
  classical
  apply Classical.byContradiction
  intro hn
  apply h
  apply masks_ext
  intro p
  change has a p = (0 : Mask).getLsbD p.toNat
  have hz : (0 : Mask).getLsbD p.toNat = false := BitVec.getLsbD_zero
  rw [hz]
  cases hh : has a p
  · rfl
  · exact False.elim (hn ⟨p,hh⟩)

theorem terminalMask_sound (fs : List Mask) (hc : ∀ f, Flat f → bitsOf f ∈ fs) (a b : Mask)
    (r : Nat) (h : terminalMask fs a b r = true) : Terminal (ofMasks a b) r := by
  intro f hf
  have hh := List.all_eq_true.mp h (bitsOf f) (hc f hf)
  change ((bitsOf f &&& b) != 0 || decide (r < pop (bitsOf f &&& ~~~a))) = true at hh
  rcases Bool.or_eq_true _ _ ▸ hh with hb | hm
  · have hn : bitsOf f &&& b ≠ 0 := by simpa using hb
    obtain ⟨p,hp⟩ := mask_nonzero _ hn
    have hp' : has (bitsOf f) p = true ∧ has b p = true := by
      simpa [has,BitVec.getLsbD_and] using hp
    exact Or.inl ⟨p,(has_bitsOf f p).mp hp'.1,hp'.2⟩
  · exact Or.inr (by rw [missing_eq_pop a b f hf.2.1]; simpa using hm)

theorem disjointMask_sound (a b : Mask) (h : a &&& b = 0) : Disjoint (ofMasks a b) := by
  intro p hp
  change has b p = true at hp
  have h' := congrArg (fun m => has m p) h
  have hh : (has a p && has b p) = false := by simpa [has,BitVec.getLsbD_and] using h'
  change has a p = false
  simpa [hp] using hh

theorem board_maker (a b : Mask) (p : Point) :
    ofMasks (a ||| oneBit p) b = maker (ofMasks a b) p := by
  unfold ofMasks maker
  congr 1
  funext x
  change (a ||| oneBit p).getLsbD x.toNat = _
  rw [BitVec.getLsbD_or]
  change (has a x || has (oneBit p) x) = _
  by_cases hx : x = p <;> simp [has_oneBit,hx]

theorem board_breaker (a b : Mask) (p : Point) :
    ofMasks a (b ||| oneBit p) = breaker (ofMasks a b) p := by
  unfold ofMasks breaker
  congr 1
  funext x
  change (b ||| oneBit p).getLsbD x.toNat = _
  rw [BitVec.getLsbD_or]
  change (has b x || has (oneBit p) x) = _
  by_cases hx : x = p <;> simp [has_oneBit,hx]

def packedMap (trans : Nat) (p : Point) : Point :=
  columns (BitVec.ofNat 5 trans) (BitVec.ofNat 5 (trans >>> 5)) (BitVec.ofNat 5 (trans >>> 10))
    (BitVec.ofNat 5 (trans >>> 15)) (BitVec.ofNat 5 (trans >>> 20)) (BitVec.ofNat 5 (trans >>> 25)) p

def pullMask (g : Point → Point) (a : Mask) : Mask := bitsOf (points.filter (fun p => has a (g p)))

theorem has_pullMask (g : Point → Point) (a : Mask) (p : Point) : has (pullMask g a) p = has a (g p) := by
  have h : has (pullMask g a) p = true ↔ has a (g p) = true := by
    rw [pullMask,has_bitsOf,List.mem_filter]
    simp [points_mem]
  cases h1 : has (pullMask g a) p <;> cases h2 : has a (g p) <;> simp_all

theorem board_pull (g : AffinePerm) (a b : Mask) :
    ofMasks (pullMask g.toFun a) (pullMask g.toFun b) = pull g (ofMasks a b) := by
  unfold ofMasks pull
  congr 1 <;> funext p <;> exact has_pullMask _ _ _

theorem points_map_inj (g : Point → Point) (h : (points.map g).Nodup) :
    ∀ x y, g x = g y → x = y := by
  intro x y he
  obtain ⟨i,hi,hx⟩ := List.mem_iff_getElem.mp (points_mem x)
  obtain ⟨j,hj,hy⟩ := List.mem_iff_getElem.mp (points_mem y)
  have hm : (points.map g)[i]'(by simpa using hi) = (points.map g)[j]'(by simpa using hj) := by
    simp [hx,hy,he]
  have hij := h.eq_of_getElem_eq (by simpa using hi) (by simpa using hj) hm
  subst j
  exact hx.symm.trans hy

noncomputable def packedPerm (trans : Nat) (h : (points.map (packedMap trans)).Nodup) : AffinePerm := by
  let g := packedMap trans
  have hi : ∀ x y, g x = g y → x = y := points_map_inj _ h
  have hperm : (points.map g).Perm points := perm_of_subset_eq_length points (points.map g)
    points_nodup h (fun {x} _ => points_mem x) (by simp)
  have hs : ∀ y, ∃ x, g x = y := by
    intro y
    have hm := hperm.mem_iff.mpr (points_mem y)
    obtain ⟨x,_,hx⟩ := List.mem_map.mp hm
    exact ⟨x,hx⟩
  let inv : Point → Point := fun y => Classical.choose (hs y)
  have hright : ∀ y, g (inv y) = y := fun y => Classical.choose_spec (hs y)
  exact ⟨g, inv, fun x => hi _ _ (hright (g x)), hright, fun x y z => columns_affine _ _ _ _ _ _ x y z⟩

theorem packedPerm_toFun (trans : Nat) (h : (points.map (packedMap trans)).Nodup) :
    (packedPerm trans h).toFun = packedMap trans := rfl

#print axioms flatMasks_complete
#print axioms missing_eq_pop
#print axioms safeMask_sound
#print axioms terminalMask_sound
#print axioms board_pull
#print axioms packedPerm_toFun
end Defense120
