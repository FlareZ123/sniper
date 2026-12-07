import CarouselMatch25

namespace CarouselRows25
open CarouselMatch25

/-- Lift a permutation of labels to a permutation of the actual objects.
No injectivity hypothesis: repeated labels keep all their distinct objects. -/
theorem perm_lift_map {α β : Type} [BEq α] [LawfulBEq α] (f : α → β)
    (xs : List α) (zs : List β) (h : (xs.map f).Perm zs) :
    ∃ ys, xs.Perm ys ∧ ys.map f = zs := by
  induction zs generalizing xs with
  | nil =>
    have he : xs=[] := List.eq_nil_of_length_eq_zero (by simpa using h.length_eq)
    subst xs
    exact ⟨[],List.Perm.refl _,rfl⟩
  | cons z zs ih =>
    have hz : z∈xs.map f := h.mem_iff.mpr (by simp)
    obtain ⟨x,hx,hfx⟩ := List.mem_map.mp hz
    have hp := List.perm_cons_erase hx
    have ht := (hp.map f).symm.trans h
    simp only [List.map_cons,hfx] at ht
    obtain ⟨ys,hy,he⟩ := ih (xs.erase x) ht.cons_inv
    exact ⟨x::ys,hp.trans (hy.cons x),by simp [hfx,he]⟩

def atN (xs : List Nat) (i : Nat) : Nat := xs[i]?.getD 0

theorem at_map_mod (xs : List Nat) (r i : Nat) :
    atN (xs.map (fun x => x%r)) i = atN xs i %r := by
  unfold atN
  rw [List.getElem?_map]
  cases xs[i]? <;> simp

theorem at_cons (x : Nat) (xs : List Nat) : atN (x::xs) 0=x := by rfl

theorem at_cons_succ (x : Nat) (xs : List Nat) (i : Nat) :
    atN (x::xs) (i+1)=atN xs i := by rfl

theorem atN_mem {xs : List Nat} {i : Nat} (hi : i<xs.length) : atN xs i∈xs := by
  simp [atN,List.getElem?_eq_getElem hi,List.getElem_mem]

def GoodTriple (r : Nat) (p : (Nat × Nat) × Nat) : Prop :=
    (p.1.1+p.1.2+p.2)%r≠0

theorem triple_good {r : Nat} {qs : PairList} {ls : List Nat}
    (h : NonzeroSums r (residues r qs) ls) :
    ∀ p∈qs.zip ls, GoodTriple r p := by
  induction qs generalizing ls with
  | nil => simp
  | cons q qs ih =>
    cases ls with
    | nil => simp
    | cons l ls =>
      have hh : (residue r q+l)%r≠0 ∧ NonzeroSums r (residues r qs) ls := h
      intro p hp
      simp only [List.zip_cons_cons,List.mem_cons] at hp
      rcases hp with he|hm
      · subst p
        simpa [GoodTriple,residue,Nat.mod_add_mod] using hh.1
      · exact ih hh.2 p hm

/-- Indexing a mapped list of triples recovers the corresponding coordinate. -/
theorem atN_map_of_index {α : Type} {xs : List α} (f : α → Nat) {i : Nat}
    (hi : i<xs.length) : atN (xs.map f) i=f xs[i] := by
  simp [atN,List.getElem?_eq_getElem (by simpa using hi)]

/-- Fixed first row, actual natural-number entries, arbitrary repeated residue
labels. This strengthens the multiset form of modular_matching. -/
theorem fixed_row_matching (r R S : Nat) (xs ys zs : List Nat)
    (hr : r%2=1) (hxy : xs.length=ys.length) (hxz : xs.length=zs.length)
    (hR : ∀ a, (ys.map (fun d => d%r)).count a≤R)
    (hS : ∀ a, (zs.map (fun d => d%r)).count a≤S)
    (hRS : R+S≤xs.length) (h2S : 2*S≤xs.length) :
    ∃ ys' zs', ys.Perm ys' ∧ zs.Perm zs' ∧
      ∀ i<xs.length, (atN xs i+atN ys' i+atN zs' i)%r≠0 := by
  let xr := xs.map (fun d => d%r)
  let yr := ys.map (fun d => d%r)
  let zr := zs.map (fun d => d%r)
  let ps := xr.zip yr
  have hrp : 0<r := by omega
  have hps : ps.length=xs.length := by simp [ps,xr,yr,hxy]
  have hpf : ps.map Prod.fst=xr := List.map_fst_zip (by simp [xr,yr,hxy])
  have hpsnd : ps.map Prod.snd=yr := List.map_snd_zip (by simp [xr,yr,hxy])
  have hb : ∀ p∈ps, p.1<r ∧ p.2<r := by
    intro p hp
    have h1 : p.1∈xr := by rw [←hpf]; exact List.mem_map.mpr ⟨p,hp,rfl⟩
    have h2 : p.2∈yr := by rw [←hpsnd]; exact List.mem_map.mpr ⟨p,hp,rfl⟩
    obtain ⟨x,hx,he⟩ := List.mem_map.mp h1
    obtain ⟨y,hy,he'⟩ := List.mem_map.mp h2
    exact ⟨he ▸ Nat.mod_lt _ hrp,he' ▸ Nat.mod_lt _ hrp⟩
  have hzb : ∀ a∈zr, a<r := by
    intro a ha
    obtain ⟨d,hd,he⟩ := List.mem_map.mp ha
    exact he ▸ Nat.mod_lt _ hrp
  obtain ⟨qs,ls,hqf,hqs,hls,hgood⟩ := modular_matching r R S ps zr hr
    (by simp [hps,zr,hxz]) hb hzb (by simpa [hpsnd] using hR) hS
    (by simpa [hps] using hRS) (by simpa [hps] using h2S)
  have hql : qs.length=xs.length := by simpa [hps] using hqf.length_eq.symm
  have hll : ls.length=xs.length := by simpa [zr,hxz] using hls.length_eq.symm
  let ts := qs.zip ls
  let first : (Nat×Nat)×Nat → Nat := fun t => t.1.1
  let second : (Nat×Nat)×Nat → Nat := fun t => t.1.2
  let third : (Nat×Nat)×Nat → Nat := fun t => t.2
  have ht1 : ts.map first=qs.map Prod.fst := by
    rw [show ts.map first=(ts.map Prod.fst).map Prod.fst by simp [first,List.map_map,Function.comp_def]]
    rw [show ts.map Prod.fst=qs from List.map_fst_zip (by omega)]
  have ht2 : ts.map second=qs.map Prod.snd := by
    rw [show ts.map second=(ts.map Prod.fst).map Prod.snd by simp [second,List.map_map,Function.comp_def]]
    rw [show ts.map Prod.fst=qs from List.map_fst_zip (by omega)]
  have ht3 : ts.map third=ls := List.map_snd_zip (by omega)
  have htp : (ts.map first).Perm xr := by rw [ht1,←hpf]; exact hqf.symm
  obtain ⟨ts',hperm,hfixed⟩ := perm_lift_map first ts xr htp
  have h2p : yr.Perm (ts'.map second) := by
    have hh := hperm.map second
    rw [ht2] at hh
    rw [←hpsnd]
    exact hqs.trans hh
  have h3p : zr.Perm (ts'.map third) := by
    have hh := hperm.map third
    rw [ht3] at hh
    exact hls.trans hh
  obtain ⟨ys',hy',hym⟩ := perm_lift_map (fun d : Nat => d%r) ys _ h2p
  obtain ⟨zs',hz',hzm⟩ := perm_lift_map (fun d : Nat => d%r) zs _ h3p
  refine ⟨ys',zs',hy',hz',?_⟩
  intro i hi
  have hlen : ts'.length=xs.length := by
    have hh := congrArg List.length hfixed
    simpa [xr] using hh
  have hit : i<ts'.length := by omega
  let t := ts'[i]
  have ht : t∈ts' := List.getElem_mem hit
  have hh := triple_good hgood t (hperm.mem_iff.mpr ht)
  have hx : atN xs i % r=t.1.1 := by
    rw [←at_map_mod]
    change atN xr i=t.1.1
    rw [←hfixed]
    exact atN_map_of_index first hit
  have hy : atN ys' i %r=t.1.2 := by
    rw [←at_map_mod,hym]
    exact atN_map_of_index second hit
  have hz : atN zs' i %r=t.2 := by
    rw [←at_map_mod,hzm]
    exact atN_map_of_index third hit
  have he : (atN xs i+atN ys' i+atN zs' i)%r=(t.1.1+t.1.2+t.2)%r := by
    rw [Nat.add_mod (atN xs i+atN ys' i),Nat.add_mod (atN xs i),hx,hy,hz,Nat.mod_add_mod]
  exact he ▸ hh

/-- The actual matrix: rows are independently permuted without moving rows. -/
def RowPerm : List (List Nat) → List (List Nat) → Prop
  | [], [] => True
  | x::xs, y::ys => x.Perm y ∧ RowPerm xs ys
  | _, _ => False

theorem rowPerm_refl (xs : List (List Nat)) : RowPerm xs xs := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ⟨List.Perm.refl _,ih⟩

def colSum (rows : List (List Nat)) (i : Nat) : Nat :=
    (rows.map (fun row => atN row i)).sum

theorem colSum_cons (x : List Nat) (xs : List (List Nat)) (i : Nat) :
    colSum (x::xs) i=atN x i+colSum xs i := by rfl

/-- Arbitrarily many rows; only two adjustable rows need multiplicity bounds.
All other rows stay literally unchanged. -/
theorem many_row_matching (r R S t : Nat) (ys zs : List Nat)
    (others : List (List Nat)) (hr : r%2=1)
    (hy : ys.length=t) (hz : zs.length=t)
    (hR : ∀ a, (ys.map (fun d => d%r)).count a≤R)
    (hS : ∀ a, (zs.map (fun d => d%r)).count a≤S)
    (hRS : R+S≤t) (h2S : 2*S≤t) :
    ∃ ys' zs', RowPerm (ys::zs::others) (ys'::zs'::others) ∧
      ∀ i<t, colSum (ys'::zs'::others) i%r≠0 := by
  let xs := (List.range t).map (colSum others)
  have hxs : xs.length=t := by simp [xs]
  obtain ⟨ys',zs',hy',hz',hgood⟩ := fixed_row_matching r R S xs ys zs hr
    (hxs.trans hy.symm) (hxs.trans hz.symm) hR hS (by omega) (by omega)
  refine ⟨ys',zs',⟨hy',hz',rowPerm_refl others⟩,?_⟩
  intro i hi
  have h := hgood i (by omega)
  have hxi : atN xs i=colSum others i := by
    change atN ((List.range t).map (colSum others)) i=colSum others i
    rw [atN_map_of_index _ (by simpa using hi)]
    simp
  rw [hxi] at h
  simp only [colSum_cons]
  rwa [show atN ys' i+(atN zs' i+colSum others i)=colSum others i+atN ys' i+atN zs' i by omega]

/-- A binary residue list with near-equal multiplicities of 1 and 2. -/
def Binary (xs : List Nat) : Prop := ∀ a∈xs, a=1 ∨ a=2

def Balanced (xs : List Nat) : Prop :=
    Binary xs ∧ xs.count 1≤xs.count 2+1 ∧ xs.count 2≤xs.count 1+1

theorem binary_total {xs : List Nat} (h : Binary xs) :
    xs.count 1+xs.count 2=xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have ht := ih (fun a ha => h a (by simp [ha]))
    have hx := h x (by simp)
    rcases hx with hx|hx <;> subst x <;> simp <;> omega

theorem binary_perm {xs ys : List Nat} (hx : Binary xs) (hy : Binary ys)
    (h1 : xs.count 1=ys.count 1) (h2 : xs.count 2=ys.count 2) : xs.Perm ys := by
  apply List.perm_iff_count.mpr
  intro a
  by_cases ha : a=1
  · simpa [ha] using h1
  by_cases hb : a=2
  · simpa [hb] using h2
  have hxs : xs.count a=0 := List.count_eq_zero.mpr (fun hm => (hx a hm).elim ha hb)
  have hys : ys.count a=0 := List.count_eq_zero.mpr (fun hm => (hy a hm).elim ha hb)
  omega

def flipSign (a : Nat) : Nat := if a=1 then 2 else 1

theorem flip_binary (xs : List Nat) : Binary (xs.map flipSign) := by
  intro a ha
  obtain ⟨b,hb,he⟩ := List.mem_map.mp ha
  rw [←he]
  unfold flipSign
  split <;> simp

theorem flip_counts {xs : List Nat} (h : Binary xs) :
    (xs.map flipSign).count 1=xs.count 2 ∧
    (xs.map flipSign).count 2=xs.count 1 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have ht := ih (fun a ha => h a (by simp [ha]))
    rcases h x (by simp) with hx|hx <;> subst x <;> simp [flipSign,ht.1,ht.2]

theorem flip_cancel {xs : List Nat} (h : Binary xs) {i : Nat} (hi : i<xs.length) :
    (atN xs i+atN (xs.map flipSign) i)%3=0 := by
  rw [atN_map_of_index flipSign hi]
  have he : atN xs i=xs[i] := by simp [atN,List.getElem?_eq_getElem hi]
  rw [he]
  rcases h xs[i] (List.getElem_mem hi) with h1|h2
  · simp [h1,flipSign]
  · simp [h2,flipSign]

/-- The majority element of an odd balanced binary row can be removed,
leaving exactly equal counts of the two signs. -/
theorem remove_majority {xs : List Nat} (h : Balanced xs) (ho : xs.length%2=1) :
    ∃ a∈xs, Binary (xs.erase a) ∧
      (xs.erase a).count 1=xs.length/2 ∧ (xs.erase a).count 2=xs.length/2 := by
  have ht := binary_total h.1
  have hle := h.2.1
  have hge := h.2.2
  by_cases h1 : xs.count 2<xs.count 1
  · have hm : 1∈xs := List.count_pos_iff.mp (by omega)
    refine ⟨1,hm,fun b hb => h.1 b (List.mem_of_mem_erase hb),?_⟩
    rw [List.count_erase_self,List.count_erase_of_ne (by decide : (2:Nat)≠1)]
    omega
  · have hm : 2∈xs := List.count_pos_iff.mp (by omega)
    refine ⟨2,hm,fun b hb => h.1 b (List.mem_of_mem_erase hb),?_⟩
    rw [List.count_erase_self,List.count_erase_of_ne (by decide : (1:Nat)≠2)]
    omega

/-- Two balanced rows can cancel in every column except possibly column zero.
No claim is made about that exceptional column. -/
theorem binary_pair {xs ys : List Nat} (hx : Balanced xs) (hy : Balanced ys)
    (hlen : xs.length=ys.length) :
    ∃ xs' ys', xs.Perm xs' ∧ ys.Perm ys' ∧
      ∀ i, 0<i → i<xs.length → (atN xs' i+atN ys' i)%3=0 := by
  by_cases he : xs.length%2=0
  · have ht := binary_total hx.1
    have ht' := binary_total hy.1
    have hc := flip_counts hx.1
    have h1 := hx.2.1; have h2 := hx.2.2
    have h3 := hy.2.1; have h4 := hy.2.2
    refine ⟨xs,xs.map flipSign,List.Perm.refl _,binary_perm hy.1 (flip_binary xs) (by omega) (by omega),?_⟩
    intro i _ hi
    exact flip_cancel hx.1 hi
  · have ho : xs.length%2=1 := by omega
    obtain ⟨a,ha,hab,hac,had⟩ := remove_majority hx ho
    obtain ⟨b,hb,hbb,hbc,hbd⟩ := remove_majority hy (by omega)
    have hflip := flip_counts hab
    have hp : (ys.erase b).Perm ((xs.erase a).map flipSign) :=
      binary_perm hbb (flip_binary _) (by omega) (by omega)
    refine ⟨a::xs.erase a,b::(xs.erase a).map flipSign,List.perm_cons_erase ha,
      (List.perm_cons_erase hb).trans (hp.cons b),?_⟩
    intro i hi hit
    cases i with
    | zero => omega
    | succ i =>
      rw [at_cons_succ,at_cons_succ]
      apply flip_cancel hab
      rw [List.length_erase_of_mem ha]
      omega

/-- The one remaining balanced row contains both signs once its length is >=2.
It can accommodate any prescribed offset in column zero. -/
theorem binary_single {xs : List Nat} (hx : Balanced xs) (hlen : 2≤xs.length) (A : Nat) :
    ∃ ys, xs.Perm ys ∧ ∀ i<xs.length,
      ((if i=0 then A else 0)+atN ys i)%3≠0 := by
  have ht := binary_total hx.1
  have h1 := hx.2.1; have h2 := hx.2.2
  have hm1 : 1∈xs := List.count_pos_iff.mp (by omega)
  have hm2 : 2∈xs := List.count_pos_iff.mp (by omega)
  have ha : ∃ a∈xs, (A+a)%3≠0 := by
    by_cases h : (A+1)%3=0
    · exact ⟨2,hm2,by omega⟩
    · exact ⟨1,hm1,h⟩
  obtain ⟨a,ha,hgood⟩ := ha
  let ys := a::xs.erase a
  have hp := List.perm_cons_erase ha
  refine ⟨ys,hp,?_⟩
  intro i hi
  by_cases hz : i=0
  · subst i
    simpa [ys,at_cons] using hgood
  · have hyl : ys.length=xs.length := hp.length_eq.symm
    have hi' : i<ys.length := by rw [hyl]; exact hi
    have hm : atN ys i∈xs := hp.mem_iff.mpr (atN_mem hi')
    rcases hx.1 _ hm with h1|h2
    · simp [hz,h1]
    · simp [hz,h2]

/-- Odd many balanced residue rows: arbitrary first-column offset, no
modular cancellation elsewhere. This is precisely the repeated-3 lift. -/
theorem binary_many (rows : List (List Nat)) (t A : Nat)
    (ho : rows.length%2=1) (ht : 2≤t)
    (hb : ∀ row∈rows, Balanced row ∧ row.length=t) :
    ∃ out, RowPerm rows out ∧ ∀ i<t,
      ((if i=0 then A else 0)+colSum out i)%3≠0 := by
  cases rows with
  | nil => simp at ho
  | cons x tail =>
    cases tail with
    | nil =>
      obtain ⟨hx,hxl⟩ := hb x (by simp)
      obtain ⟨y,hp,hgood⟩ := binary_single hx (by omega) A
      refine ⟨[y],⟨hp,trivial⟩,?_⟩
      intro i hi
      simpa [colSum] using hgood i (by omega)
    | cons y rows =>
      obtain ⟨hx,hxl⟩ := hb x (by simp)
      obtain ⟨hy,hyl⟩ := hb y (by simp)
      obtain ⟨x',y',hxp,hyp,hpair⟩ := binary_pair hx hy (by omega)
      have hodd : rows.length%2=1 := by simp at ho; omega
      obtain ⟨out,hout,hgood⟩ := binary_many rows t (A+atN x' 0+atN y' 0) hodd ht
        (fun row hr => hb row (by simp [hr]))
      refine ⟨x'::y'::out,⟨hxp,hyp,hout⟩,?_⟩
      intro i hi
      simp only [colSum_cons]
      by_cases hz : i=0
      · subst i
        have hh := hgood 0 (by omega)
        simpa [Nat.add_assoc] using hh
      · have h0 := hpair i (by omega) (by omega)
        have hh := hgood i hi
        simp only [ite_eq_right hz, Nat.zero_add] at hh ⊢
        rw [←Nat.add_assoc,Nat.add_mod (atN x' i+atN y' i),h0,Nat.zero_add,Nat.mod_mod]
        exact hh
termination_by structural rows

/-- Recover actual entries in every row from a row-wise permutation of labels. -/
theorem rowPerm_lift_map (r : Nat) (rows labels : List (List Nat))
    (h : RowPerm (rows.map (List.map (fun d => d%r))) labels) :
    ∃ out, RowPerm rows out ∧ out.map (List.map (fun d => d%r))=labels := by
  induction rows generalizing labels with
  | nil =>
    cases labels with
    | nil => exact ⟨[],trivial,rfl⟩
    | cons l ls => simp [RowPerm] at h
  | cons row rows ih =>
    cases labels with
    | nil => simp [RowPerm] at h
    | cons l ls =>
      have hh : (row.map (fun d => d%r)).Perm l ∧
          RowPerm (rows.map (List.map (fun d => d%r))) ls := h
      obtain ⟨row',hp,hm⟩ := perm_lift_map (fun d : Nat => d%r) row l hh.1
      obtain ⟨out,hout,he⟩ := ih ls hh.2
      exact ⟨row'::out,⟨hp,hout⟩,by simp [hm,he]⟩

theorem colSum_mod_map (r : Nat) (rows : List (List Nat)) (i : Nat) :
    colSum (rows.map (List.map (fun d => d%r))) i%r=colSum rows i%r := by
  induction rows with
  | nil => rfl
  | cons row rows ih =>
    simp only [List.map_cons,colSum_cons,at_map_mod]
    rw [Nat.mod_add_mod, ←Nat.add_mod_mod (atN row i) (colSum (rows.map (List.map (fun d => d%r))) i) r, ih, Nat.add_mod_mod]

/-- Actual natural entries, not just residues, in the repeated-3 replication. -/
theorem binary_actual (rows : List (List Nat)) (t : Nat)
    (ho : rows.length%2=1) (ht : 2≤t)
    (hb : ∀ row∈rows, Balanced (row.map (fun d => d%3)) ∧ row.length=t) :
    ∃ out, RowPerm rows out ∧ ∀ i<t, colSum out i%3≠0 := by
  let rs := rows.map (List.map (fun d => d%3))
  have hlen : rs.length%2=1 := by simpa [rs] using ho
  have hrows : ∀ row∈rs, Balanced row ∧ row.length=t := by
    intro row hm
    obtain ⟨x,hx,he⟩ := List.mem_map.mp hm
    subst row
    exact ⟨(hb x hx).1,by simpa using (hb x hx).2⟩
  obtain ⟨labels,hl,hh⟩ := binary_many rs t 0 hlen ht hrows
  obtain ⟨out,hp,he⟩ := rowPerm_lift_map 3 rows labels hl
  refine ⟨out,hp,?_⟩
  intro i hi
  have hg := hh i hi
  simp at hg
  rwa [←colSum_mod_map 3 out i,he]

/-- Rectangular row length condition; every row is required, not just sampled. -/
def Rect (t : Nat) (rows : List (List Nat)) : Prop := ∀ row∈rows, row.length=t

theorem rowPerm_length {xs ys : List (List Nat)} (h : RowPerm xs ys) : xs.length=ys.length := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp [RowPerm] at h ⊢
  | cons x xs ih =>
    cases ys with
    | nil => simp [RowPerm] at h
    | cons y ys =>
      have hh : x.Perm y ∧ RowPerm xs ys := h
      simp [ih hh.2]

theorem rowPerm_flatten {xs ys : List (List Nat)} (h : RowPerm xs ys) : xs.flatten.Perm ys.flatten := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp [RowPerm] at h ⊢
  | cons x xs ih =>
    cases ys with
    | nil => simp [RowPerm] at h
    | cons y ys =>
      have hh : x.Perm y ∧ RowPerm xs ys := h
      exact hh.1.append (ih hh.2)

theorem rowPerm_rect {xs ys : List (List Nat)} {t : Nat} (h : RowPerm xs ys) (hr : Rect t xs) : Rect t ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp [RowPerm,Rect] at h ⊢
  | cons x xs ih =>
    cases ys with
    | nil => simp [RowPerm] at h
    | cons y ys =>
      have hh : x.Perm y ∧ RowPerm xs ys := h
      intro row hm
      rcases List.mem_cons.mp hm with he|hm
      · subst row
        exact hh.1.length_eq.symm.trans (hr x (by simp))
      · exact ih hh.2 (fun r hm => hr r (by simp [hm])) row hm

def column (rows : List (List Nat)) (i : Nat) : List Nat := rows.map (fun row => atN row i)

theorem column_length (rows : List (List Nat)) (i : Nat) : (column rows i).length=rows.length := by simp [column]

theorem column_sum (rows : List (List Nat)) (i : Nat) : (column rows i).sum=colSum rows i := rfl

theorem column_tail (rows : List (List Nat)) (i : Nat) :
    column (rows.map List.tail) i=column rows (i+1) := by
  induction rows with
  | nil => rfl
  | cons row rows ih =>
    cases row with
    | nil => simp [column,atN] at ih ⊢
    | cons d ds => simpa [column,at_cons_succ] using congrArg (List.cons (atN ds i)) ih

/-- Rectangular transposition. Each column contains one entry per row in the
original row order; no sorting within a column is permitted. -/
def transpose : Nat → List (List Nat) → List (List Nat)
  | 0, _ => []
  | t+1, rows => column rows 0 :: transpose t (rows.map List.tail)

theorem transpose_length (t : Nat) (rows : List (List Nat)) : (transpose t rows).length=t := by
  induction t generalizing rows with
  | zero => rfl
  | succ t ih => simp [transpose,ih]

theorem transpose_mem {t : Nat} {rows : List (List Nat)} {c : List Nat} :
    c∈transpose t rows ↔ ∃ i<t, c=column rows i := by
  induction t generalizing rows with
  | zero => simp [transpose]
  | succ t ih =>
    simp only [transpose,List.mem_cons,ih,column_tail]
    constructor
    · rintro (he|⟨i,hi,he⟩)
      · exact ⟨0,by omega,he⟩
      · exact ⟨i+1,by omega,he⟩
    · rintro ⟨i,hi,he⟩
      cases i with
      | zero => exact Or.inl he
      | succ i => exact Or.inr ⟨i,by omega,he⟩

theorem tail_rect {t : Nat} {rows : List (List Nat)} (h : Rect (t+1) rows) :
    Rect t (rows.map List.tail) := by
  intro row hm
  obtain ⟨r,hr,he⟩ := List.mem_map.mp hm
  subst row
  have hl := h r hr
  cases r with
  | nil => simp at hl
  | cons d ds => simp at hl ⊢; omega

/-- Separate first column from the tails while preserving all multiplicities. -/
theorem head_tail_flatten {t : Nat} (rows : List (List Nat)) (h : Rect (t+1) rows) :
    rows.flatten.Perm (column rows 0 ++ (rows.map List.tail).flatten) := by
  induction rows with
  | nil => simp [column]
  | cons row rows ih =>
    have hl := h row (by simp)
    cases row with
    | nil => simp at hl
    | cons d ds =>
      have hr : Rect (t+1) rows := fun r hm => h r (by simp [hm])
      have ht := ih hr
      simp only [List.flatten_cons,List.map_cons,List.tail_cons,column,at_cons,List.cons_append] at *
      apply List.Perm.cons
      refine ((List.Perm.refl ds).append ht).trans ?_
      rw [←List.append_assoc,←List.append_assoc]
      exact (List.perm_append_comm).append (List.Perm.refl _)

/-- Exact transpose certificate: no omitted or duplicated entries. -/
theorem transpose_flatten {t : Nat} (rows : List (List Nat)) (h : Rect t rows) :
    rows.flatten.Perm (transpose t rows).flatten := by
  induction t generalizing rows with
  | zero =>
    have hz : rows.flatten=[] := by
      induction rows with
      | nil => rfl
      | cons row rows ih =>
        have hr : row=[] := List.eq_nil_of_length_eq_zero (h row (by simp))
        simp [hr,ih (fun r hm => h r (by simp [hm]))]
    simp [hz,transpose]
  | succ t ih =>
    have hp := head_tail_flatten rows h
    have ht := ih _ (tail_rect h)
    exact hp.trans ((List.Perm.refl _).append ht)

/-- All original row contents survive the two-dimensional allocation. -/
theorem permuted_transpose {t : Nat} {rows out : List (List Nat)} (hp : RowPerm rows out)
    (hr : Rect t rows) : rows.flatten.Perm (transpose t out).flatten :=
    (rowPerm_flatten hp).trans (transpose_flatten out (rowPerm_rect hp hr))

#print axioms perm_lift_map
#print axioms triple_good
#print axioms fixed_row_matching
#print axioms many_row_matching
#print axioms binary_total
#print axioms remove_majority
#print axioms binary_pair
#print axioms binary_single
#print axioms binary_many
#print axioms rowPerm_lift_map
#print axioms colSum_mod_map
#print axioms binary_actual
#print axioms transpose_mem
#print axioms transpose_flatten
#print axioms permuted_transpose
end CarouselRows25
