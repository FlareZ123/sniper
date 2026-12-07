import CarouselComplement34
import CarouselStarter33

namespace CarouselTerminalFull34
open CarouselQuotient34 CarouselTerminal34 CarouselComplement34 CarouselStarter33

/-- Positive old half-interval. -/
def D (h : Nat) : List Nat := List.range' 1 h

theorem mem_D {h d : Nat} : d∈D h ↔ 0<d ∧ d≤h := by
  rw [D,mem_range_one]
  omega

theorem D_nodup (h : Nat) : (D h).Nodup := List.nodup_range'

theorem perm_sum {xs ys : List Nat} (hp : xs.Perm ys) : xs.sum=ys.sum := hp.sum_nat

theorem pool_perm (m : Nat) {xs ys : List Nat} (hp : xs.Perm ys) :
    (pool m xs).Perm (pool m ys) := by
  simpa only [pool,List.flatMap_def] using (hp.map (fun d => [d,d+m])).flatten

theorem pool_append (m : Nat) (xs ys : List Nat) :
    pool m (xs++ys)=pool m xs++pool m ys := List.flatMap_append

theorem pool_mem {m d : Nat} {xs : List Nat} : d∈pool m xs ↔ ∃ x∈xs, d=x ∨ d=x+m := by
  simp [pool,List.mem_flatMap,eq_comm]

theorem pool_nodup {m : Nat} {xs : List Nat} (hm : 0<m) (hn : xs.Nodup)
    (hb : ∀ x∈xs, x<m) : (pool m xs).Nodup := by
  induction xs with
  | nil => simp [pool]
  | cons x xs ih =>
    rw [List.nodup_cons] at hn
    have hx := hb x (by simp)
    have ht := fun y hy => hb y (List.mem_cons_of_mem x hy)
    change (x::(x+m)::pool m xs).Nodup
    rw [List.nodup_cons,List.nodup_cons]
    refine ⟨?_,?_,ih hn.2 ht⟩
    · intro he
      rcases List.mem_cons.mp he with he | he
      · omega
      · obtain ⟨y,hy,he⟩ := pool_mem.mp he
        have hyn := hn.1
        have hy' := ht y hy
        rcases he with he | he
        · exact hyn (he.symm ▸ hy)
        · omega
    · intro he
      obtain ⟨y,hy,he⟩ := pool_mem.mp he
      have hy' := ht y hy
      rcases he with he | he
      · omega
      · have : x=y := by omega
        exact hn.1 (this.symm ▸ hy)

/-- The positive and negative signed row formula is exact. -/
theorem full_pool (h : Nat) :
    (pool (2*h+1) (D h) ++ (D h).map (fun d => 2*h+1-d) ++ [2*h+1]).Perm
      (D (3*h+1)) := by
  let m := 2*h+1
  have hp : (pool m (D h)).Nodup := pool_nodup (by omega) (D_nodup h) (by
    intro d hd; have := mem_D.mp hd; omega)
  have hn : ((D h).map (fun d => m-d)).Nodup := by
    apply List.nodup_iff_eq_of_getElem_eq.mpr
    intro i j hi hj he
    rw [List.getElem_map,List.getElem_map] at he
    have hi' : i<(D h).length := by simpa using hi
    have hj' : j<(D h).length := by simpa using hj
    have hu := mem_D.mp (List.getElem_mem hi')
    have hv := mem_D.mp (List.getElem_mem hj')
    exact (D_nodup h).getElem_inj.mp (by omega)
  have hdis : ∀ a∈pool m (D h), ∀ b∈(D h).map (fun d => m-d), a≠b := by
    intro a ha b hb he
    obtain ⟨x,hx,ha⟩ := pool_mem.mp ha
    obtain ⟨y,hy,hb⟩ := List.mem_map.mp hb
    have hx' := mem_D.mp hx
    have hy' := mem_D.mp hy
    rcases ha with ha | ha <;> omega
  have hnodup : (pool m (D h) ++ (D h).map (fun d => m-d) ++ [m]).Nodup := by
    rw [List.nodup_append,List.nodup_append]
    refine ⟨⟨hp,hn,hdis⟩,by simp,?_⟩
    intro a ha b hb he
    have hb' : b=m := by simpa using hb
    rcases List.mem_append.mp ha with ha | ha
    · obtain ⟨x,hx,ha⟩ := pool_mem.mp ha
      have hx' := mem_D.mp hx
      rcases ha with ha | ha <;> omega
    · obtain ⟨x,hx,ha⟩ := List.mem_map.mp ha
      have hx' := mem_D.mp hx
      omega
  apply (List.perm_ext_iff_of_nodup hnodup (D_nodup _)).mpr
  intro d
  simp only [List.mem_append,pool_mem,List.mem_map,List.mem_singleton,mem_D]
  constructor
  · rintro ((⟨x,hx,h⟩ | ⟨x,hx,h⟩) | h)
    · rcases h with h | h <;> omega
    · omega
    · omega
  · intro hd
    by_cases h1 : d≤h
    · exact Or.inl (Or.inl ⟨d,⟨hd.1,h1⟩,Or.inl rfl⟩)
    · by_cases h2 : d<m
      · exact Or.inl (Or.inr ⟨m-d,by omega,by omega⟩)
      · by_cases h3 : d=m
        · exact Or.inr h3
        · exact Or.inl (Or.inl ⟨d-m,by omega,Or.inr (by omega)⟩)

/-- Add all unused differences as singleton blocks. -/
theorem complete_singletons {n : Nat} {bs : List (List Nat)} {free : List Nat}
    (hp : (bs.flatten++free).Perm (List.range' 1 ((n-1)/2)))
    (hb : ∀ b∈bs, Starter n b) (hu : ∀ d∈free, d.gcd n=1) :
    ∃ out, StarterPartition n out := by
  have hs : (free.map (fun d => [d])).flatten=free := by
    clear hp hu hb
    induction free with
    | nil => rfl
    | cons d ds ih => simp [ih]
  refine ⟨bs++free.map (fun d => [d]),?_⟩
  constructor
  · rw [List.flatten_append,hs]
    exact hp
  · intro b h
    rcases List.mem_append.mp h with h | h
    · exact hb b h
    · obtain ⟨d,hd,he⟩ := List.mem_map.mp h
      have hmem : d∈List.range' 1 ((n-1)/2) := hp.mem_iff.mp (List.mem_append.mpr (Or.inr hd))
      rw [mem_range_one] at hmem
      subst b
      refine ⟨by simp,by simp,?_,by simpa using hu d hd,?_⟩
      · intro x hx
        simp at hx
        omega
      · intro i j hi hj _
        simp at hi hj
        omega

/-- Old starter validity is preserved by an ordered lift whose total is
    nonzero mod 3 and whose entries are distinct in the new half-interval. -/
theorem old_starter_lift {m : Nat} {B L : List Nat} (H : Starter m B)
    (he : L.map (·%m)=B) (hn : L.Nodup)
    (hr : ∀ d∈L, 0<d ∧ 2*d<3*m) (hu : L.sum%3≠0) : Starter (3*m) L := by
  obtain ⟨hlen,_,_,hg,hpre⟩ := H
  have hlen' : L.length=B.length := by rw [← he,List.length_map]
  have hsum : L.sum%m=B.sum%m := residue_sum he
  have hgm : L.sum.gcd m=B.sum.gcd m := by
    rw [Nat.gcd_comm L.sum m,Nat.gcd_comm B.sum m,Nat.gcd_rec m L.sum,Nat.gcd_rec m B.sum,hsum]
  have hdvd : B.length∣m := hg ▸ Nat.gcd_dvd_right _ _
  refine ⟨by omega,hn,?_,?_,?_⟩
  · intro d hd
    have := hr d hd
    omega
  · rw [hlen']
    exact lift_gcd (hgm.trans hg) hu
  · intro i j hi hj hij
    rw [hlen'] at hi hj hij
    have h1 := congrArg (· % B.length) (residue_take_sum he i)
    have h2 := congrArg (· % B.length) (residue_take_sum he j)
    rw [Nat.mod_mod_of_dvd _ hdvd,Nat.mod_mod_of_dvd _ hdvd] at h1 h2
    exact hpre i j hi hj (h1.symm.trans (hij.trans h2))

/-- The selected three-starter, including the reflected quarter case. -/
def tri (m z : Nat) : List Nat :=
  if 4*z<m then [m,m+z,m+2*z] else [m,m+z,m-2*z]

theorem tri_starter {h z : Nat} (hh : 2≤h) (hz : 0<z) (hzh : z≤h)
    (hm3 : (2*h+1)%3≠0) (hz3 : z%3=0) (hu : z.gcd (2*h+1)=1) :
    Starter (3*(2*h+1)) (tri (2*h+1) z) := by
  let m := 2*h+1
  have hpos : 0<m := by omega
  have hmz : 2*z<m := by omega
  by_cases hs : 4*z<m
  · rw [tri,if_pos hs]
    have hb := small_z m z hz hs hm3 hz3
    refine ⟨by simp,?_,?_,?_,?_⟩
    · simp [List.nodup_cons]
      omega
    · intro d hd
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at hd
      rcases hd with hd | hd | hd <;> omega
    · simp only [List.sum_cons,List.sum_nil,Nat.add_zero,List.length_cons,List.length_nil]
      rw [show m+(m+z+(m+2*z))=3*(m+z) by omega,Nat.gcd_mul_left,Nat.gcd_self_add_left,hu]
    · intro i j hi hj he
      simp only [List.length_cons,List.length_nil] at hi hj he
      have hi' : i=0 ∨ i=1 ∨ i=2 := by omega
      have hj' : j=0 ∨ j=1 ∨ j=2 := by omega
      rcases hi' with rfl | rfl | rfl <;> rcases hj' with rfl | rfl | rfl <;>
        simp [List.take,List.sum_cons] at he ⊢ <;> omega
  · rw [tri,if_neg hs]
    have hb := large_z m z hz hmz (by omega) hm3 hz3
    refine ⟨by simp,?_,?_,?_,?_⟩
    · simp [List.nodup_cons]
      omega
    · intro d hd
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at hd
      rcases hd with hd | hd | hd <;> omega
    · simp only [List.sum_cons,List.sum_nil,Nat.add_zero,List.length_cons,List.length_nil]
      rw [show m+(m+z+(m-2*z))=3*m-z by omega,Nat.gcd_self_sub_left (by omega : z≤3*m)]
      have hg3 : z.gcd 3=3 := Nat.gcd_eq_right (Nat.dvd_of_mod_eq_zero hz3)
      rw [Nat.gcd_mul_left_right_of_gcd_eq_one hu,hg3]
    · intro i j hi hj he
      simp only [List.length_cons,List.length_nil] at hi hj he
      have hi' : i=0 ∨ i=1 ∨ i=2 := by omega
      have hj' : j=0 ∨ j=1 ∨ j=2 := by omega
      rcases hi' with rfl | rfl | rfl <;> rcases hj' with rfl | rfl | rfl <;>
        simp [List.take,List.sum_cons] at he ⊢ <;> omega

/-- Coprime multiplication on the finite residue interval is onto. -/
theorem unit_surj {m c : Nat} (hm : 0<m) (hc : Nat.Coprime m c) {y : Nat} (hy : y<m) :
    ∃ x<m, (c*x)%m=y := by
  let L := (List.range m).map (fun x => c*x%m)
  have hl : L.length=m := by simp [L]
  have hn : L.Nodup := by
    apply List.nodup_iff_eq_of_getElem_eq.mpr
    intro i j hi hj he
    have hi' : i<m := by omega
    have hj' : j<m := by omega
    have hh : (c*i)%m=(c*j)%m := by simpa [L] using he
    exact mul_mod_inj hm hc hi' hj' hh
  by_cases h : y∈L
  · obtain ⟨x,hx,he⟩ := List.mem_map.mp h
    exact ⟨x,List.mem_range.mp hx,he⟩
  · have hs : L ⊆ (List.range m).erase y := by
      intro x hx
      have hne : x≠y := by intro he; exact h (he ▸ hx)
      apply (List.mem_erase_of_ne hne).mpr
      obtain ⟨d,hd,he⟩ := List.mem_map.mp hx
      rw [← he,List.mem_range]
      exact Nat.mod_lt _ hm
    have hle := hn.length_le_of_subset hs
    rw [hl,List.length_erase_of_mem (List.mem_range.mpr hy),List.length_range] at hle
    omega

/-- For c=m-2a, the two double rows are c,a and the omitted row is m-a. -/
theorem terminal_scale {h a : Nat} (hh : 2≤h) (ha : 0<a) (hah : a≤h)
    (hau : a.gcd (2*h+1)=1) :
    Nat.Coprime (2*h+1) (2*h+1-2*a) ∧
    ((2*h+1-2*a)*h)%(2*h+1)=a ∧
    ((2*h+1-2*a)*(h+1))%(2*h+1)=2*h+1-a := by
  let m := 2*h+1
  let c := m-2*a
  have hc : c+2*a=m := by omega
  have h2 : Nat.Coprime m 2 := by
    change m.gcd 2=1
    rw [Nat.gcd_comm m 2,Nat.gcd_rec]
    rw [show m%2=1 by omega]
    decide
  have hA : Nat.Coprime m a := by change m.gcd a=1; rwa [Nat.gcd_comm]
  have hcU : Nat.Coprime m c := by
    change m.gcd (m-2*a)=1
    rw [Nat.gcd_self_sub_right (by omega : 2*a≤m)]
    exact h2.mul_right hA
  have h1 := congrArg (·*h) hc
  change (c+2*a)*h=m*h at h1
  rw [Nat.add_mul] at h1
  have h2' : 2*a*h+a=m*a := by
    change 2*a*h+a=(2*h+1)*a
    rw [Nat.add_mul,Nat.one_mul]
    have e : 2*a*h=2*h*a := by ac_rfl
    rw [e]
  have h3 : m*(h-a)+m*a=m*h := by rw [← Nat.mul_add,Nat.sub_add_cancel hah]
  have hmul : c*h=m*(h-a)+a := by omega
  have hch : (c*h)%m=a := by
    rw [hmul,Nat.mul_add_mod_self_left,Nat.mod_eq_of_lt (by omega : a<m)]
  refine ⟨hcU,hch,?_⟩
  rw [Nat.mul_add,Nat.mul_one,← Nat.mod_add_mod,hch]
  have he : a+c=m-a := by omega
  rw [he,Nat.mod_eq_of_lt (by omega : m-a<m)]

theorem terminal_count {h a y : Nat} (hh : 2≤h) (ha : 0<a) (hah : a≤h)
    (hau : a.gcd (2*h+1)=1) (hy : 0<y) (hym : y<2*h+1) :
    (scaledPattern h (2*h+1-2*a)).count y =
      if y=2*h+1-a then 0 else if y=2*h+1-2*a ∨ y=a then 2 else 1 := by
  let m := 2*h+1
  let c := m-2*a
  obtain ⟨hc,hA,hO⟩ := terminal_scale hh ha hah hau
  obtain ⟨x,hx,he⟩ := unit_surj (m:=m) (c:=c) (by omega) hc hym
  have hx0 : 0<x := by
    by_cases h0 : x=0
    · simp [h0] at he
      omega
    · omega
  have hc1 : (c*1)%m=c := by rw [Nat.mul_one,Nat.mod_eq_of_lt (by omega : c<m)]
  have e1 : x=h+1 ↔ y=m-a := by
    constructor
    · intro e; rw [← he,e]; exact hO
    · intro e
      exact mul_mod_inj (by omega) hc hx (by omega) (he.trans (e.trans hO.symm))
  have e2 : x=h ↔ y=a := by
    constructor
    · intro e; rw [← he,e]; exact hA
    · intro e; exact mul_mod_inj (by omega) hc hx (by omega) (he.trans (e.trans hA.symm))
  have e3 : x=1 ↔ y=c := by
    constructor
    · intro e; rw [← he,e]; exact hc1
    · intro e; exact mul_mod_inj (by omega) hc hx (by omega) (he.trans (e.trans hc1.symm))
  change (scaledPattern h c).count y=if y=m-a then 0 else if y=c ∨ y=a then 2 else 1
  conv => lhs; rw [← he,scaled_count hh hc hx0 hx]
  simp [e1,e2,e3,or_comm]

/-- The two remaining free-row lifts are assigned so the singleton is a unit. -/
def freeSingle (m d : Nat) : Nat := if (d+m)%3≠0 then d+m else d

def freeW (m d : Nat) : Nat := if (d+m)%3≠0 then d else d+m

theorem free_choice (m : Nat) (ds : List Nat) (hd : ∀ d∈ds, d<m) :
    Choice m ds (ds.map (freeSingle m)) (ds.map (freeW m)) := by
  induction ds with
  | nil => exact choice_nil m
  | cons d ds ih =>
    have h := ih (fun x hx => hd x (by simp [hx]))
    have hd' := hd d (by simp)
    by_cases hz : (d+m)%3≠0
    · simpa [freeSingle,freeW,hz] using choice_flip hd' h
    · simpa [freeSingle,freeW,hz] using choice_cons hd' h

theorem free_unit {m d : Nat} (hm : m%3≠0) (hd : d.gcd m=1) :
    (freeSingle m d).gcd (3*m)=1 := by
  unfold freeSingle
  split
  · rename_i h
    exact lift_gcd (by simpa using hd) h
  · rename_i h
    exact lift_gcd hd (by omega)

/-- The doubled class of z, and its complementary lift for W. -/
def zRow (m z : Nat) : Nat := if 4*z<m then 2*z else m-2*z

def zComp (m z : Nat) : Nat := if 4*z<m then 2*z else (m-2*z)+m

def holdRows (m a z : Nat) : List Nat := [a,m-2*a,z,zRow m z]

def holdW (m a z : Nat) : List Nat := [a,a+m,m-2*a,(m-2*a)+m,z,zComp m z]

theorem hold_partition (m a z : Nat) :
    (holdW m a z++tri m z).Perm (pool m (holdRows m a z)++[m]) := by
  apply List.perm_iff_count.mpr
  intro d
  by_cases hs : 4*z<m
  · simp only [holdW,tri,holdRows,zRow,zComp,ite_eq_left hs,pool,List.flatMap_cons,
      List.flatMap_nil,List.cons_append,List.nil_append,List.count_cons,List.count_nil,Nat.beq_eq_true_eq]
    rw [show z+m=m+z by omega,show 2*z+m=m+2*z by omega]
    omega
  · simp only [holdW,tri,holdRows,zRow,zComp,ite_eq_right hs,pool,List.flatMap_cons,
      List.flatMap_nil,List.cons_append,List.nil_append,List.count_cons,List.count_nil,Nat.beq_eq_true_eq]
    rw [show z+m=m+z by omega]
    omega

theorem hold_residues {m a z : Nat} (ha : a<m) (hc : m-2*a<m)
    (hz : z<m) (ht : zRow m z<m) :
    ((holdW m a z).map (·%m)).Perm (holdRows m a z++[a,m-2*a]) := by
  have hw : (zComp m z)%m=zRow m z := by
    by_cases hs : 4*z<m
    · simp [zComp,zRow,hs] at ht ⊢
      exact Nat.mod_eq_of_lt ht
    · simp [zComp,zRow,hs] at ht ⊢
      exact Nat.mod_eq_of_lt ht
  apply List.perm_iff_count.mpr
  intro d
  simp only [holdW,holdRows,List.map_cons,List.map_nil,Nat.add_mod_right,Nat.mod_eq_of_lt ha,
    Nat.mod_eq_of_lt hc,Nat.mod_eq_of_lt hz,hw,List.cons_append,List.nil_append,List.count_cons,
    List.count_nil,Nat.beq_eq_true_eq]
  omega

/-- Positive rows not used by old blocks or held pairs. -/
def rest (h : Nat) (used : List Nat) : List Nat := (D h).filter (fun d => !used.contains d)

theorem rest_mem {h : Nat} {used : List Nat} {d : Nat} :
    d∈rest h used ↔ d∈D h ∧ d∉used := by
  simp [rest,List.mem_filter,List.contains_iff_mem]

theorem rest_partition {h : Nat} {used : List Nat} (hn : used.Nodup)
    (hs : used⊆D h) : (used++rest h used).Perm (D h) := by
  have hr : (rest h used).Nodup := (D_nodup h).sublist List.filter_sublist
  have hdis : ∀ a∈used, ∀ b∈rest h used, a≠b := by
    intro a ha b hb he
    exact (rest_mem.mp hb).2 (he ▸ ha)
  apply (List.perm_ext_iff_of_nodup (List.nodup_append.mpr ⟨hn,hr,hdis⟩) (D_nodup h)).mpr
  intro d
  simp only [List.mem_append,rest_mem]
  constructor
  · intro hd; rcases hd with hd | hd; exact hs hd; exact hd.1
  · intro hd
    by_cases he : d∈used
    · exact Or.inl he
    · exact Or.inr ⟨hd,he⟩

/-- All negative rows except the omitted row. -/
def negW (h a : Nat) : List Nat := ((D h).erase a).map (fun d => 2*h+1-d)

theorem neg_partition {h a : Nat} (ha : a∈D h) :
    (negW h a++[2*h+1-a]).Perm ((D h).map (fun d => 2*h+1-d)) := by
  have hp := (List.perm_cons_erase ha).map (fun d => 2*h+1-d)
  exact List.perm_append_comm.trans (by simpa [negW] using hp.symm)

theorem neg_mem {h a d : Nat} (ha : a∈D h) :
    d∈negW h a ↔ h<d ∧ d<2*h+1 ∧ d≠2*h+1-a := by
  have ha' := mem_D.mp ha
  simp only [negW,List.mem_map,(D_nodup h).mem_erase_iff,mem_D]
  constructor
  · rintro ⟨x,⟨hne,hx⟩,he⟩
    omega
  · intro hd
    exact ⟨2*h+1-d,⟨by omega,by omega⟩,by omega⟩

theorem neg_nodup (h a : Nat) : (negW h a).Nodup := by
  have hn := (D_nodup h).sublist (List.erase_sublist (a:=a))
  unfold negW
  apply List.nodup_iff_eq_of_getElem_eq.mpr
  intro i j hi hj he
  have hi' : i<((D h).erase a).length := by simpa [negW] using hi
  have hj' : j<((D h).erase a).length := by simpa [negW] using hj
  change (((D h).erase a).map (fun d => 2*h+1-d))[i] =
    (((D h).erase a).map (fun d => 2*h+1-d))[j] at he
  rw [List.getElem_map,List.getElem_map] at he
  have hu := mem_D.mp (List.mem_of_mem_erase (List.getElem_mem hi'))
  have hv := mem_D.mp (List.mem_of_mem_erase (List.getElem_mem hj'))
  exact hn.getElem_inj.mp (by omega)

theorem neg_residue {h a : Nat} (ha : a∈D h) :
    (negW h a).map (·%(2*h+1))=negW h a := by
  calc
    _ = (negW h a).map id := List.map_inj_left.mpr (by
      intro d hd; exact Nat.mod_eq_of_lt (neg_mem ha |>.mp hd).2.1)
    _ = _ := List.map_id _

theorem quotient_pool {h a : Nat} (hh : 2≤h) (ha : a∈D h)
    (hca : 2*h+1-2*a∈D h) (hne : a≠2*h+1-2*a) (hu : a.gcd (2*h+1)=1) :
    (D h++[a,2*h+1-2*a]++negW h a).Perm (scaledPattern h (2*h+1-2*a)) := by
  let m := 2*h+1
  let c := m-2*a
  have ha' := mem_D.mp ha
  have hc' := mem_D.mp hca
  have hcu := (terminal_scale hh ha'.1 ha'.2 hu).1
  apply List.perm_iff_count.mpr
  intro y
  rw [List.count_append,List.count_append,(D_nodup h).count,(neg_nodup h a).count]
  simp only [mem_D,neg_mem ha,List.count_cons,List.count_nil,Nat.beq_eq_true_eq]
  by_cases hy : 0<y ∧ y<m
  · rw [terminal_count hh ha'.1 ha'.2 hu hy.1 hy.2]
    split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega
  · have hn : y∉scaledPattern h c := by
      intro hy'
      exact hy (scaled_mem_bounds hh hcu hy')
    rw [List.count_eq_zero_of_not_mem hn]
    split <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem block_sublist {bs : List (List Nat)} {b : List Nat} (hb : b∈bs) :
    b.Sublist bs.flatten := by
  induction bs with
  | nil => simp at hb
  | cons c cs ih =>
    rw [List.flatten_cons]
    rcases List.mem_cons.mp hb with rfl | he
    · exact List.sublist_append_left _ _
    · exact (ih he).trans (List.sublist_append_right _ _)

/-- The full unmarked terminal-three implication. The input lists contain
    exactly the nonsingleton blocks; every unused old difference is a unit.
    Four distinct free rows suffice. The conclusion is an exact partition
    including every singleton and every required difference exactly once. -/
theorem terminal_three {h a z : Nat} {bs : List (List Nat)}
    (hh : 2≤h) (hm3 : (2*h+1)%3≠0)
    (hbs : ∀ b∈bs, Starter (2*h+1) b ∧ 1<b.length)
    (hbn : 0<bs.length) (hnd : bs.flatten.Nodup)
    (hfree : ∀ d∈D h, d∉bs.flatten → d.gcd (2*h+1)=1)
    (hholdN : (holdRows (2*h+1) a z).Nodup)
    (hhold : ∀ d∈holdRows (2*h+1) a z, d∈D h ∧ d∉bs.flatten)
    (ha3 : a%3≠(2*h+1)%3) (hz3 : z%3=0) :
    ∃ out, StarterPartition (3*(2*h+1)) out := by
  let m := 2*h+1
  let c := m-2*a
  let holds := holdRows m a z
  have ha : a∈D h ∧ a∉bs.flatten := hhold a (by simp [holdRows])
  have hc : c∈D h ∧ c∉bs.flatten := hhold c (by simp [holdRows,c,m])
  have hz : z∈D h ∧ z∉bs.flatten := hhold z (by simp [holdRows])
  have ht : zRow m z∈D h := (hhold _ (by simp [holdRows,m])).1
  have ha' := mem_D.mp ha.1
  have hc' := mem_D.mp hc.1
  have hz' := mem_D.mp hz.1
  have ht' := mem_D.mp ht
  have hau := hfree a ha.1 ha.2
  have hzu := hfree z hz.1 hz.2
  have hne : a≠c := by
    change [a,c,z,zRow m z].Nodup at hholdN
    simp only [List.nodup_cons,List.mem_cons,List.mem_nil_iff,or_false] at hholdN
    intro he
    exact hholdN.1 (Or.inl he)
  have hsub : bs.flatten⊆D h := by
    intro d hd
    obtain ⟨b,hb,hd⟩ := List.mem_flatten.mp hd
    have hb' := (hbs b hb).1.2.2.1 d hd
    exact mem_D.mpr (by omega)
  have husedN : (bs.flatten++holds).Nodup := by
    rw [List.nodup_append]
    refine ⟨hnd,hholdN,?_⟩
    intro x hx y hy he
    exact (hhold y hy).2 (he ▸ hx)
  have husedSub : (bs.flatten++holds)⊆D h := by
    intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · exact hsub hx
    · exact (hhold x hx).1
  let F := rest h (bs.flatten++holds)
  have hD' : (bs.flatten++holds++F).Perm (D h) := rest_partition husedN husedSub
  have hD : (bs.flatten++F++holds).Perm (D h) := by
    apply List.Perm.trans _ hD'
    simpa [List.append_assoc] using (List.perm_append_comm (l₁:=F) (l₂:=holds)).append_left bs.flatten
  have hF : ∀ d∈F, d∈D h ∧ d∉bs.flatten := by
    intro d hd
    have h := rest_mem.mp hd
    exact ⟨h.1,fun hx => h.2 (List.mem_append.mpr (Or.inl hx))⟩
  let fs := F.map (freeSingle m)
  let fw := F.map (freeW m)
  have hFC : Choice m F fs fw := free_choice m F (by intro d hd; have := mem_D.mp (hF d hd).1; omega)
  let hw := holdW m a z
  let nw := negW h a
  let fixed := fw++hw++nw
  obtain ⟨ls,rs,K⟩ := complementary_blocks (m:=m) hm3 bs fixed.sum hbn
    (fun b hb => (hbs b hb).2) (by intro d hd; have := mem_D.mp (hsub hd); omega)
  let Wpool := rs++fixed
  have hH : (hw.map (·%m)).Perm (holds++[a,c]) :=
    hold_residues (by omega) (by omega) (by omega) (by omega)
  have hq : (Wpool.map (·%m)).Perm (D h++[a,c]++nw) := by
    apply List.perm_iff_count.mpr
    intro d
    have eD := hD.count_eq d
    have eH := hH.count_eq d
    simp only [List.count_append] at eD eH
    have hnR : nw.map (·%m)=nw := neg_residue ha.1
    simp only [Wpool,fixed,List.map_append,K.rightRows,hFC.rightRows,hnR,List.count_append]
    omega
  have hrows := hq.trans (quotient_pool hh ha.1 hc.1 hne hau)
  obtain ⟨W,hWP,hWR⟩ := reorder_by_residues m (scaledPattern h c) Wpool hrows
  have hT := hold_partition m a z
  have hN := neg_partition ha.1
  have hPool := pool_perm m hD
  let whole := ls.flatten++W++tri m z++fs++[m-a]
  have hfull : whole.Perm (D (3*h+1)) := by
    apply List.perm_iff_count.mpr
    intro d
    have e1 := K.partition.count_eq d
    have e2 := hFC.partition.count_eq d
    have e3 := hT.count_eq d
    have e4 := hN.count_eq d
    have e5 := hPool.count_eq d
    have e6 := (full_pool h).count_eq d
    have e7 := hWP.count_eq d
    change (hw++tri m z).count d=(pool m holds++[m]).count d at e3
    change (nw++[m-a]).count d=((D h).map (fun d => m-d)).count d at e4
    change (pool m (D h)++(D h).map (fun d => m-d)++[m]).count d=(D (3*h+1)).count d at e6
    simp only [List.count_append,pool_append] at e1 e2 e3 e4 e5 e6
    simp only [Wpool,fixed,List.count_append] at e7
    simp only [whole,List.count_append]
    omega
  have hwholeN : whole.Nodup := hfull.nodup_iff.mpr (D_nodup _)
  have hwholeBounds : ∀ d∈whole, 0<d ∧ 2*d<3*m := by
    intro d hd
    have := mem_D.mp (hfull.mem_iff.mp hd)
    omega
  have hLS : ls.flatten.Sublist whole := by
    simp only [whole,List.append_assoc]
    exact List.sublist_append_left _ _
  have hWS : W.Sublist whole := by
    simp only [whole,List.append_assoc]
    exact (List.sublist_append_left W _).trans (List.sublist_append_right ls.flatten _)
  have hLSN := hwholeN.sublist hLS
  have hWN := hwholeN.sublist hWS
  have hLSstarter : ∀ L∈ls, Starter (3*m) L := by
    intro L hL
    have hbmem : L.map (·%m) ∈ bs := by
      rw [← K.ordered]
      exact List.mem_map.mpr ⟨L,hL,rfl⟩
    have hLSub := block_sublist hL
    exact old_starter_lift (hbs _ hbmem).1 rfl (hLSN.sublist hLSub)
      (fun d hd => hwholeBounds d (hLS.subset (hLSub.subset hd))) (K.leftUnits L hL)
  have hW3 : W.sum%3≠0 := by
    rw [hWP.sum_nat]
    simpa [Wpool,List.sum_append,Nat.add_comm] using K.rightUnit
  have hWg : W.sum.gcd 3=1 := by
    rw [Nat.gcd_comm W.sum 3,Nat.gcd_rec]
    have h : W.sum%3=1 ∨ W.sum%3=2 := by omega
    rcases h with h | h <;> rw [h] <;> decide
  have hcu := (terminal_scale hh ha'.1 ha'.2 hau).1
  have hWstarter : Starter (3*m) W := by
    have H := quotient_lift_starter (h:=h) (c:=c) (b:=3) hh hcu hWR hWN
      (by
        intro d hd
        change 0<d ∧ 2*d<m*3
        rw [Nat.mul_comm m 3]
        exact hwholeBounds d (hWS.subset hd)) hWg
    rw [Nat.mul_comm 3 m]
    exact H
  have hTstarter : Starter (3*m) (tri m z) := tri_starter hh hz'.1 hz'.2 hm3 hz3 hzu
  have hsingles : ∀ d∈fs++[m-a], d.gcd (3*m)=1 := by
    intro d hd
    rcases List.mem_append.mp hd with hd | hd
    · obtain ⟨x,hx,he⟩ := List.mem_map.mp hd
      rw [← he]
      exact free_unit hm3 (hfree x (hF x hx).1 (hF x hx).2)
    · have he : d=m-a := by simpa using hd
      rw [he]
      exact lift_gcd (by rw [Nat.gcd_self_sub_left (by omega : a≤m)]; exact hau)
        (omitted_nonzero m a (by omega) ha3)
  have horder : (3*m-1)/2=3*h+1 := by omega
  apply complete_singletons (bs:=ls++[W,tri m z]) (free:=fs++[m-a])
  · rw [horder]
    simpa [whole,D,List.flatten_append,List.append_assoc] using hfull
  · intro b hb
    rcases List.mem_append.mp hb with hb | hb
    · exact hLSstarter b hb
    · simp only [List.mem_cons,List.mem_nil_iff,or_false] at hb
      rcases hb with rfl | rfl
      · exact hWstarter
      · exact hTstarter
  · exact hsingles

#print axioms full_pool
#print axioms complete_singletons
#print axioms old_starter_lift
#print axioms tri_starter
#print axioms unit_surj
#print axioms terminal_scale
#print axioms terminal_count
#print axioms free_choice
#print axioms free_unit
#print axioms hold_partition
#print axioms hold_residues
#print axioms rest_partition
#print axioms neg_partition
#print axioms quotient_pool
#print axioms terminal_three
end CarouselTerminalFull34
