import Cap120
namespace Defense120
set_option linter.unusedSimpArgs false
set_option maxRecDepth 8192
set_option maxHeartbeats 2000000
abbrev Point6 := BitVec 6
abbrev Pair31 := Fin 31 × Fin 31

def validPair (t : Pair31) : Prop := t.1 < t.2
instance (t : Pair31) : Decidable (validPair t) := inferInstanceAs (Decidable (t.1 < t.2))
def pairList : List Pair31 := ((List.finRange 31).flatMap fun a =>
  (List.finRange 31).map fun b => (a,b)).filter (fun t => decide (validPair t))

theorem pairList_length : pairList.length = 465 := by decide

theorem pairList_nodup : pairList.Nodup := by
  have hn : ((List.finRange 31).flatMap fun a => (List.finRange 31).map fun b => (a,b)).Nodup := by
    apply nodup_flatMap_disj
    · intro a _
      apply List.pairwise_map.mpr
      exact List.Pairwise.imp (fun h he => h (congrArg Prod.snd he)) (List.nodup_finRange 31)
    · apply List.Pairwise.imp _ (List.nodup_finRange 31)
      intro a b hab z hz hz'
      obtain ⟨x,_,hx⟩ := List.mem_map.mp hz
      obtain ⟨y,_,hy⟩ := List.mem_map.mp hz'
      exact hab (congrArg Prod.fst (hx.trans hy.symm))
  exact hn.sublist List.filter_sublist

theorem pairList_valid {t : Pair31} (h : t ∈ pairList) : validPair t :=
  of_decide_eq_true (List.mem_filter.mp h).2

def diff31 (v : Fin 31 → Point6) (t : Pair31) : Point6 := v t.1 ^^^ v t.2

def diffFiber (v : Fin 31 → Point6) (d : Point6) : List Pair31 := pairList.filter (fun t => diff31 v t == d)

def nonzero6 : List Point6 := (vectors 6).filter (· != 0)

theorem nonzero6_length : nonzero6.length = 63 := by decide

theorem diff_many (v : Fin 31 → Point6) (hv : ∀ a b, v a = v b → a = b) :
    ∃ d : Point6, d ≠ 0 ∧ 8 ≤ (diffFiber v d).length := by
  classical
  apply Classical.byContradiction
  intro h
  have hnd : nonzero6.Nodup := (vectors_nodup 6).sublist List.filter_sublist
  have hmem : ∀ t ∈ pairList, diff31 v t ∈ nonzero6 := by
    intro t ht
    have hl := pairList_valid ht
    apply List.mem_filter.mpr
    refine ⟨vectors_mem _,?_⟩
    simp only [bne_iff_ne]
    intro hz
    have he := hv _ _ (BitVec.xor_eq_zero_iff.mp hz)
    exact (Fin.ne_of_lt hl) he
  have hsum := sum_map_count pairList nonzero6 (diff31 v) hnd hmem
  have hbound := sum_map_mono nonzero6 (fun d => (pairList.map (diff31 v)).count d) (fun _ => 7) (by
    intro d hd
    have hn : d ≠ 0 := by simpa using (List.mem_filter.mp hd).2
    rw [List.count_eq_countP,List.countP_map,List.countP_eq_length_filter]
    change (diffFiber v d).length ≤ 7
    apply Classical.byContradiction
    intro hnot
    exact h ⟨d,hn,by omega⟩)
  rw [hsum,pairList_length,sum_map_constant,nonzero6_length] at hbound
  omega

-- Equal-difference unordered pairs in an injectively labelled set form a matching.
theorem pair_same_if_overlap (v : Fin 31 → Point6) (hv : ∀ a b, v a = v b → a = b)
    (t u : Pair31) (ht : validPair t) (hu : validPair u)
    (hd : diff31 v t = diff31 v u) (p : Fin 31)
    (hp : p = t.1 ∨ p = t.2) (hq : p = u.1 ∨ p = u.2) : t = u := by
  obtain ⟨a,b⟩ := t
  obtain ⟨c,e⟩ := u
  change a < b at ht
  change c < e at hu
  change v a ^^^ v b = v c ^^^ v e at hd
  rcases hp with he | he <;> rcases hq with he' | he'
  · have hac : a = c := he.symm.trans he'
    subst c
    have hbe := hv _ _ ((BitVec.xor_right_inj _).mp hd)
    subst e; rfl
  · have hae : a = e := he.symm.trans he'
    subst e
    rw [BitVec.xor_comm (v c) (v a)] at hd
    have hbc := hv _ _ ((BitVec.xor_right_inj _).mp hd)
    omega
  · have hbc : b = c := he.symm.trans he'
    subst c
    rw [BitVec.xor_comm (v b) (v e)] at hd
    have hae := hv _ _ ((BitVec.xor_left_inj _).mp hd)
    omega
  · have hbe : b = e := he.symm.trans he'
    subst e
    have hac := hv _ _ ((BitVec.xor_left_inj _).mp hd)
    subst c; rfl

def hyperplane6 (j : Fin 6) : List Point6 := (vectors 6).filter (fun x => !x.getLsbD j.val)

theorem hyperplane6_length (j : Fin 6) : (hyperplane6 j).length = 32 := by
  have h : ∀ j : Fin 6, (hyperplane6 j).length = 32 := by decide
  exact h j

theorem hyperplane6_nodup (j : Fin 6) : (hyperplane6 j).Nodup :=
  (vectors_nodup 6).sublist List.filter_sublist

theorem hyperplane6_mem (j : Fin 6) (x : Point6) : x ∈ hyperplane6 j ↔ x.getLsbD j.val = false := by
  simp [hyperplane6,List.mem_filter,vectors_mem]

theorem hyperplane6_closed (j : Fin 6) (a : Point6) (ha : a ∈ hyperplane6 j)
    (b : Point6) (hb : b ∈ hyperplane6 j) (c : Point6) (hc : c ∈ hyperplane6 j) :
    a ^^^ b ^^^ c ∈ hyperplane6 j := by
  rw [hyperplane6_mem] at ha hb hc ⊢
  rw [BitVec.getLsbD_xor,BitVec.getLsbD_xor,ha,hb,hc]
  rfl

theorem nonzero_has_bit (d : Point6) (hd : d ≠ 0) : ∃ j : Fin 6, d.getLsbD j.val = true := by
  have h : ∀ d : Point6, d ≠ 0 → ∃ j : Fin 6, d.getLsbD j.val = true := by decide
  exact h d hd

def rep6 (d : Point6) (j : Fin 6) (x : Point6) : Point6 := if x.getLsbD j.val then x ^^^ d else x

theorem rep6_mem (d : Point6) (j : Fin 6) (hj : d.getLsbD j.val = true) (x : Point6) :
    rep6 d j x ∈ hyperplane6 j := by
  rw [hyperplane6_mem]
  unfold rep6
  cases h : x.getLsbD j.val
  · simp only [h, Bool.false_eq_true, ite_false]
  · simp only [h, ite_true, BitVec.getLsbD_xor, hj]
    rfl

theorem rep6_pair (v : Fin 31 → Point6) (t : Pair31) (d : Point6) (j : Fin 6)
    (hd : diff31 v t = d) :
    (rep6 d j (v t.1) = v t.1 ∨ rep6 d j (v t.1) = v t.2) ∧
    (rep6 d j (v t.1) ^^^ d = v t.1 ∨ rep6 d j (v t.1) ^^^ d = v t.2) := by
  have he : v t.1 ^^^ d = v t.2 := by
    rw [← hd,diff31,← BitVec.xor_assoc,BitVec.xor_self,BitVec.zero_xor]
  unfold rep6
  split
  · exact ⟨Or.inr he,Or.inl (by rw [BitVec.xor_assoc,BitVec.xor_self,BitVec.xor_zero])⟩
  · exact ⟨Or.inl rfl,Or.inr he⟩

theorem rep6_inj_on_pairs (v : Fin 31 → Point6) (hv : ∀ a b, v a = v b → a = b)
    (t u : Pair31) (ht : validPair t) (hu : validPair u) (d : Point6) (j : Fin 6)
    (hdt : diff31 v t = d) (hdu : diff31 v u = d)
    (he : rep6 d j (v t.1) = rep6 d j (v u.1)) : t = u := by
  have h1 := (rep6_pair v t d j hdt).1
  have h2 := (rep6_pair v u d j hdu).1
  rw [he] at h1
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
  · exact pair_same_if_overlap v hv t u ht hu (hdt.trans hdu.symm) t.1 (Or.inl rfl)
      (Or.inl (hv _ _ (h1.symm.trans h2)))
  · exact pair_same_if_overlap v hv t u ht hu (hdt.trans hdu.symm) t.1 (Or.inl rfl)
      (Or.inr (hv _ _ (h1.symm.trans h2)))
  · exact pair_same_if_overlap v hv t u ht hu (hdt.trans hdu.symm) t.2 (Or.inr rfl)
      (Or.inl (hv _ _ (h1.symm.trans h2)))
  · exact pair_same_if_overlap v hv t u ht hu (hdt.trans hdu.symm) t.2 (Or.inr rfl)
      (Or.inr (hv _ _ (h1.symm.trans h2)))

-- A list presentation of an affine 3-space, valid in every binary dimension.
def FlatN {n : Nat} (f : List (BitVec n)) : Prop :=
  f.length = 8 ∧ f.Nodup ∧ ∀ x ∈ f, ∀ y ∈ f, ∀ z ∈ f, x ^^^ y ^^^ z ∈ f

def planeN (u v : BitVec n) : List (BitVec n) := [0,u,v,u ^^^ v]
def spanN (u v w : BitVec n) : List (BitVec n) := planeN u v ++ (planeN u v).map (fun x => x ^^^ w)
def cubeN (o u v w : BitVec n) : List (BitVec n) := (spanN u v w).map (fun x => x ^^^ o)

theorem planeN_closed (u v x y : BitVec n) (hx : x ∈ planeN u v) (hy : y ∈ planeN u v) :
    x ^^^ y ∈ planeN u v := by
  simp [planeN] at hx hy ⊢
  rcases hx with rfl | rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl | rfl <;>
    simp [BitVec.xor_self,BitVec.xor_assoc,BitVec.xor_comm,show ∀ x y z : BitVec n, x ^^^ (y ^^^ z) = y ^^^ (x ^^^ z) from fun _ _ _ => by ac_rfl]

theorem spanN_closed (u v w x y : BitVec n) (hx : x ∈ spanN u v w) (hy : y ∈ spanN u v w) :
    x ^^^ y ∈ spanN u v w := by
  rcases List.mem_append.mp hx with hx | hx <;> rcases List.mem_append.mp hy with hy | hy
  · exact List.mem_append.mpr (Or.inl (planeN_closed u v x y hx hy))
  · obtain ⟨y',hy',rfl⟩ := List.mem_map.mp hy
    apply List.mem_append.mpr; apply Or.inr; apply List.mem_map.mpr
    exact ⟨x ^^^ y',planeN_closed u v x y' hx hy',by ac_rfl⟩
  · obtain ⟨x',hx',rfl⟩ := List.mem_map.mp hx
    apply List.mem_append.mpr; apply Or.inr; apply List.mem_map.mpr
    exact ⟨x' ^^^ y,planeN_closed u v x' y hx' hy,by ac_rfl⟩
  · obtain ⟨x',hx',rfl⟩ := List.mem_map.mp hx
    obtain ⟨y',hy',rfl⟩ := List.mem_map.mp hy
    apply List.mem_append.mpr; apply Or.inl
    have he : (x' ^^^ w) ^^^ (y' ^^^ w) = x' ^^^ y' := by
      calc
        _ = (w ^^^ w) ^^^ (x' ^^^ y') := by ac_rfl
        _ = _ := by simp
    rw [he]; exact planeN_closed u v x' y' hx' hy'

theorem cubeN_closed (o u v w x y z : BitVec n) (hx : x ∈ cubeN o u v w)
    (hy : y ∈ cubeN o u v w) (hz : z ∈ cubeN o u v w) : x ^^^ y ^^^ z ∈ cubeN o u v w := by
  obtain ⟨x',hx',rfl⟩ := List.mem_map.mp hx
  obtain ⟨y',hy',rfl⟩ := List.mem_map.mp hy
  obtain ⟨z',hz',rfl⟩ := List.mem_map.mp hz
  apply List.mem_map.mpr
  refine ⟨x' ^^^ y' ^^^ z',spanN_closed u v w _ _ (spanN_closed u v w _ _ hx' hy') hz',?_⟩
  calc
    _ = (o ^^^ o) ^^^ ((x' ^^^ y' ^^^ z') ^^^ o) := by simp
    _ = _ := by ac_rfl

theorem cubeN_flat (o u v w : BitVec n) (h : (cubeN o u v w).Nodup) : FlatN (cubeN o u v w) :=
  ⟨by simp [cubeN,spanN,planeN],h,fun x hx y hy z hz => cubeN_closed o u v w x y z hx hy hz⟩

-- Four distinct quotient representatives with equal pair sums lift to an
-- entire affine three-flat consisting of the four original difference pairs.
theorem lift_plane6 (a b c e d : Point6) (j : Fin 6)
    (ha : a ∈ hyperplane6 j) (hb : b ∈ hyperplane6 j)
    (hc : c ∈ hyperplane6 j) (he : e ∈ hyperplane6 j)
    (hnd : [a,b,c,e].Nodup) (hs : a ^^^ b = c ^^^ e)
    (hd : d.getLsbD j.val = true) :
    FlatN ([a,b,c,e] ++ ([a,b,c,e].map fun x => x ^^^ d)) := by
  have heq : e = a ^^^ b ^^^ c := by
    calc
      e = (c ^^^ e) ^^^ c := by
        rw [BitVec.xor_comm c e,BitVec.xor_assoc,BitVec.xor_self,BitVec.xor_zero]
      _ = _ := by rw [← hs]
  have hb' : (a ^^^ b) ^^^ a = b := by
    rw [BitVec.xor_comm a b,BitVec.xor_assoc,BitVec.xor_self,BitVec.xor_zero]
  have hc' : (a ^^^ c) ^^^ a = c := by
    rw [BitVec.xor_comm a c,BitVec.xor_assoc,BitVec.xor_self,BitVec.xor_zero]
  have he' : ((a ^^^ b) ^^^ (a ^^^ c)) ^^^ a = e := by
    calc
      _ = (a ^^^ a) ^^^ (a ^^^ b ^^^ c) := by ac_rfl
      _ = e := by simp [← heq]
  have hlist : cubeN a (a ^^^ b) (a ^^^ c) d = [a,b,c,e] ++ ([a,b,c,e].map fun x => x ^^^ d) := by
    change [0 ^^^ a, (a ^^^ b) ^^^ a, (a ^^^ c) ^^^ a,
      ((a ^^^ b) ^^^ (a ^^^ c)) ^^^ a,
      (0 ^^^ d) ^^^ a, ((a ^^^ b) ^^^ d) ^^^ a, ((a ^^^ c) ^^^ d) ^^^ a,
      (((a ^^^ b) ^^^ (a ^^^ c)) ^^^ d) ^^^ a] =
      [a,b,c,e,a ^^^ d,b ^^^ d,c ^^^ d,e ^^^ d]
    have shift (x : Point6) : (x ^^^ d) ^^^ a = (x ^^^ a) ^^^ d := by ac_rfl
    simp [shift,hb',hc',he',BitVec.xor_comm d a]
  have hn2 : ([a,b,c,e].map fun x => x ^^^ d).Nodup := by
    apply List.pairwise_map.mpr
    exact List.Pairwise.imp (fun h hx => h ((BitVec.xor_left_inj d).mp hx)) hnd
  have hn : ([a,b,c,e] ++ ([a,b,c,e].map fun x => x ^^^ d)).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨hnd,hn2,?_⟩
    intro x hx y hy hxy
    obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hy
    have hx' : x ∈ hyperplane6 j := by
      simp at hx; rcases hx with rfl | rfl | rfl | rfl <;> assumption
    have hz' : z ∈ hyperplane6 j := by
      simp at hz; rcases hz with rfl | rfl | rfl | rfl <;> assumption
    rw [hyperplane6_mem] at hx' hz'
    rw [hxy,BitVec.getLsbD_xor,hz',hd] at hx'
    contradiction
  rw [← hlist]
  exact cubeN_flat _ _ _ _ (hlist ▸ hn)

-- Any 31-element subset of F_2^6 contains an affine three-flat.
theorem ramsey31 (v : Fin 31 → Point6) (hv : ∀ a b, v a = v b → a = b) :
    ∃ f : List Point6, FlatN f ∧ ∀ x ∈ f, ∃ i, v i = x := by
  classical
  obtain ⟨d,hd,hmany⟩ := diff_many v hv
  obtain ⟨j,hj⟩ := nonzero_has_bit d hd
  let l := diffFiber v d
  have hllen : 8 ≤ l.length := hmany
  let p : Fin 8 → Pair31 := fun i => l[i.val]'(by have := i.isLt; omega)
  have hnd : l.Nodup := pairList_nodup.sublist List.filter_sublist
  have hp : ∀ i, validPair (p i) ∧ diff31 v (p i) = d := by
    intro i
    have hm : p i ∈ l := List.getElem_mem _
    obtain ⟨h1,h2⟩ := List.mem_filter.mp hm
    exact ⟨pairList_valid h1,beq_iff_eq.mp h2⟩
  have hpinj : ∀ a b, p a = p b → a = b := by
    intro a b he
    apply Fin.ext
    exact (List.Nodup.getElem_inj hnd).mp he
  let r : Fin 8 → Point6 := fun i => rep6 d j (v (p i).1)
  have hr : ∀ i, r i ∈ hyperplane6 j := fun i => rep6_mem d j hj _
  have hrinj : ∀ a b, r a = r b → a = b := by
    intro a b he
    exact hpinj a b (rep6_inj_on_pairs v hv _ _ (hp a).1 (hp b).1 d j (hp a).2 (hp b).2 he)
  have hcap := no_eight_cap_in (hyperplane6 j) (hyperplane6_nodup j) (hyperplane6_length j)
      (hyperplane6_closed j) r hrinj hr
  have hex : ∃ a b c e : Fin 8, [a,b,c,e].Nodup ∧ r a ^^^ r b = r c ^^^ r e := by
    apply Classical.byContradiction
    intro hn
    apply hcap
    intro a b c e hnd he
    exact hn ⟨a,b,c,e,hnd,he⟩
  obtain ⟨a,b,c,e,hnd4,hsum⟩ := hex
  have hndR : [r a,r b,r c,r e].Nodup := by
    change ([a,b,c,e].map r).Nodup
    apply List.pairwise_map.mpr
    exact List.Pairwise.imp (fun h he => h (hrinj _ _ he)) hnd4
  let f := [r a,r b,r c,r e] ++ ([r a,r b,r c,r e].map fun x => x ^^^ d)
  refine ⟨f,lift_plane6 _ _ _ _ d j (hr a) (hr b) (hr c) (hr e) hndR hsum hj,?_⟩
  intro x hx
  have ha : ∀ i, (∃ k, v k = r i) ∧ (∃ k, v k = r i ^^^ d) := by
    intro i
    obtain ⟨h1,h2⟩ := rep6_pair v (p i) d j (hp i).2
    constructor
    · rcases h1 with h | h
      · exact ⟨(p i).1,h.symm⟩
      · exact ⟨(p i).2,h.symm⟩
    · rcases h2 with h | h
      · exact ⟨(p i).1,h.symm⟩
      · exact ⟨(p i).2,h.symm⟩
  rcases List.mem_append.mp hx with hx | hx
  · simp at hx
    rcases hx with rfl | rfl | rfl | rfl
    · exact (ha a).1
    · exact (ha b).1
    · exact (ha c).1
    · exact (ha e).1
  · obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
    simp at hy
    rcases hy with rfl | rfl | rfl | rfl
    · exact (ha a).2
    · exact (ha b).2
    · exact (ha c).2
    · exact (ha e).2

#print axioms diff_many
#print axioms lift_plane6
#print axioms ramsey31
end Defense120
