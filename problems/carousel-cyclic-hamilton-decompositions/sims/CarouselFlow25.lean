import CarouselAllocation25

namespace CarouselFlow25
open CarouselAllocation25

abbrev Row := List Nat × List Nat

def entries (rows : List Row) : List Nat := (rows.map Prod.snd).flatten

def load (rows : List Row) (c : Nat) : Nat := (entries rows).count c

def Valid (cols : List Nat) (K : Nat) (row : Row) : Prop :=
    row.1.Nodup ∧ row.1 ⊆ cols ∧ K≤row.1.length ∧ row.2.Nodup ∧ row.2 ⊆ row.1

def AllValid (cols : List Nat) (K : Nat) (rows : List Row) : Prop :=
    ∀ row∈rows, Valid cols K row

def capacity (rows : List Row) (C : Nat) : Prop := ∀ c,load rows c≤C

def specs (rows : List Row) : List (List Nat × Nat) := rows.map (fun row => (row.1,row.2.length))

@[simp] theorem entries_cons (a : Row) (as : List Row) : entries (a::as)=a.2++entries as := rfl
@[simp] theorem entries_append (as bs : List Row) : entries (as++bs)=entries as++entries bs := by simp [entries]
@[simp] theorem load_cons (a : Row) (as : List Row) (c : Nat) : load (a::as) c=a.2.count c+load as c := by simp [load]
@[simp] theorem load_append (as bs : List Row) (c : Nat) : load (as++bs) c=load as c+load bs c := by simp [load]
@[simp] theorem specs_cons (a : Row) (as : List Row) : specs (a::as)=(a.1,a.2.length)::specs as := rfl
@[simp] theorem specs_append (as bs : List Row) : specs (as++bs)=specs as++specs bs := by simp [specs]

theorem total_specs (rows : List Row) : (entries rows).length=((specs rows).map Prod.snd).sum := by
  induction rows with
  | nil => rfl
  | cons a as ih => simp [ih]

theorem entry_in_cols {cols : List Nat} {K : Nat} {rows : List Row}
    (hv : AllValid cols K rows) : entries rows ⊆ cols := by
  intro x hx
  obtain ⟨sel,hsel,hx'⟩ := List.mem_flatten.mp hx
  obtain ⟨a,ha,he⟩ := List.mem_map.mp hsel
  have h := hv a ha
  exact h.2.1 (h.2.2.2.2 (he ▸ hx'))

/-- For a duplicate-free list, the occurrence count is its membership bit. -/
theorem nodup_count (xs : List Nat) (hn : xs.Nodup) (a : Nat) :
    xs.count a=if a∈xs then 1 else 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have h := List.nodup_cons.mp hn
    rw [List.count_cons,ih h.2]
    by_cases he : x=a
    · subst x
      simp [h.1]
    · simp [he,Ne.symm he]

/-- Count occurrences in the union of disjoint singleton labels. -/
theorem filter_cons_labels (xs cs : List Nat) (c : Nat) (hc : c∉cs) :
    (xs.filter (fun x => (c::cs).contains x)).length=
      xs.count c+(xs.filter (fun x => cs.contains x)).length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.filter_cons,List.filter_cons,List.count_cons]
    by_cases he : x=c
    · subst x
      have h1 : (c::cs).contains c=true := List.contains_iff_mem.mpr (by simp)
      have h2 : cs.contains c=false := Bool.eq_false_iff.mpr (fun h => hc (List.contains_iff_mem.mp h))
      simp only [h1,h2,ite_true,Bool.false_eq_true,ite_false,List.length_cons,beq_self_eq_true]
      omega
    · by_cases hm : x∈cs
      · have h1 : (c::cs).contains x=true := List.contains_iff_mem.mpr (by simp [hm])
        have h2 : cs.contains x=true := List.contains_iff_mem.mpr hm
        have h3 : (x==c)=false := by simp [he]
        simp only [h1,h2,h3,ite_true,Bool.false_eq_true,ite_false,List.length_cons,Nat.add_zero]
        omega
      · have h1 : (c::cs).contains x=false := Bool.eq_false_iff.mpr (fun h => (List.mem_cons.mp (List.contains_iff_mem.mp h)).elim he hm)
        have h2 : cs.contains x=false := Bool.eq_false_iff.mpr (fun h => hm (List.contains_iff_mem.mp h))
        have h3 : (x==c)=false := by simp [he]
        simp only [h1,h2,h3,Bool.false_eq_true,ite_false,Nat.add_zero]
        exact ih

theorem count_labels (xs cs : List Nat) (hn : cs.Nodup) :
    (xs.filter (fun x => cs.contains x)).length=(cs.map (fun c => xs.count c)).sum := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    have h := List.nodup_cons.mp hn
    rw [filter_cons_labels xs cs c h.1]
    simp only [List.map_cons,List.sum_cons,ih h.2]

def fullColumns (cols : List Nat) (rows : List Row) (C : Nat) : List Nat :=
    cols.filter (fun c => load rows c==C)

def notFull (full : List Nat) (c : Nat) : Bool := !(full.contains c)

def fullRows (rows : List Row) (z : Nat) : List Row := rows.filter (fun row => row.2.contains z)

/-- A column of load C occurs in exactly C distinct rows, since no row
 selects a column twice. -/
theorem rows_at_column (cols : List Nat) (K : Nat) (rows : List Row) (z : Nat)
    (hv : AllValid cols K rows) : (fullRows rows z).length=load rows z := by
  induction rows with
  | nil => rfl
  | cons row rows ih =>
    have h := hv row (by simp)
    have ht : AllValid cols K rows := fun a ha => hv a (by simp [ha])
    rw [load_cons,nodup_count row.2 h.2.2.2.1 z]
    by_cases hm : z∈row.2
    · simp [fullRows,hm,←ih ht]
      omega
    · simp [fullRows,hm,←ih ht]

/-- If every selected row containing z uses at least D non-full columns,
 the total non-full load is at least D times their number. -/
theorem nonfull_lower (rows : List Row) (full : List Nat) (z D : Nat)
    (h : ∀ row∈rows,z∈row.2 → D≤(row.2.filter (notFull full)).length) :
    D*(fullRows rows z).length≤((entries rows).filter (notFull full)).length := by
  induction rows with
  | nil => simp [fullRows,entries]
  | cons a as ih =>
    have ht := ih (fun row hm hz => h row (by simp [hm]) hz)
    rw [entries_cons,List.filter_append,List.length_append]
    by_cases hm : z∈a.2
    · have ha := h a (by simp) hm
      have he : (fullRows (a::as) z).length=(fullRows as z).length+1 := by
        simp [fullRows,hm]
      rw [he,Nat.mul_succ]
      omega
    · have he : (fullRows (a::as) z).length=(fullRows as z).length := by simp [fullRows,hm]
      rw [he]
      omega

/-- A saturated column always has an assigned row with an unselected,
 available column of residual capacity, as long as total load is < K*C.
 This is a one-switch substitute for general augmenting paths. -/
theorem one_switch (cols : List Nat) (K C : Nat) (rows : List Row) (z : Nat)
    (hcols : cols.Nodup) (hv : AllValid cols K rows) (hcap : capacity rows C)
    (htotal : (entries rows).length<K*C) (hz : load rows z=C) :
    ∃ row∈rows, z∈row.2 ∧ ∃ c∈row.1, c∉row.2 ∧ load rows c<C := by
  let full := fullColumns cols rows C
  let J := full.length
  have hfull : ∀ c∈cols,c∈full ↔ load rows c=C := by
    intro c hc
    simp [full,fullColumns,hc]
  have hnd : full.Nodup := (List.filter_sublist).nodup hcols
  have hf : ((entries rows).filter (fun x => full.contains x)).length=J*C := by
    rw [count_labels _ _ hnd]
    have hmap : full.map (load rows)=List.replicate full.length C := List.map_eq_replicate_iff.mpr (by
      intro c hc
      exact (hfull c (List.mem_filter.mp hc).1).mp hc)
    change (full.map (load rows)).sum=J*C
    rw [hmap,List.sum_replicate_nat]
  have htot := (filter_split (fun x => full.contains x) (entries rows)).length_eq
  rw [List.length_append,hf] at htot
  have hcnt : (fullRows rows z).length=C := (rows_at_column cols K rows z hv).trans hz
  apply Classical.byContradiction
  intro hn
  have hlower : ∀ row∈rows,z∈row.2 → K-J≤(row.2.filter (notFull full)).length := by
    intro row hr hz'
    have hh := hv row hr
    have hs : (row.1.filter (notFull full)) ⊆ (row.2.filter (notFull full)) := by
      intro c hc
      have hc' := List.mem_filter.mp hc
      have hcf : c∉full := by simpa [notFull,List.contains_iff_mem] using hc'.2
      have hl : load rows c<C := by
        have hle := hcap c
        have hne : load rows c≠C := fun he => hcf ((hfull c (hh.2.1 hc'.1)).mpr he)
        omega
      have hm : c∈row.2 := by
        apply Classical.byContradiction
        intro hnm
        exact hn ⟨row,hr,hz',c,hc'.1,hnm,hl⟩
      exact List.mem_filter.mpr ⟨hm,hc'.2⟩
    have hnd' : (row.1.filter (notFull full)).Nodup := (List.filter_sublist).nodup hh.1
    have hlen := hnd'.length_le_of_subset hs
    have hsub : (row.1.filter (fun x => full.contains x)) ⊆ full := by
      intro c hc
      exact List.contains_iff_mem.mp (List.mem_filter.mp hc).2
    have hnd'' : (row.1.filter (fun x => full.contains x)).Nodup := (List.filter_sublist).nodup hh.1
    have hf' : (row.1.filter (fun x => full.contains x)).length≤J := hnd''.length_le_of_subset hsub
    have hsplit := (filter_split (fun x => full.contains x) row.1).length_eq
    rw [List.length_append] at hsplit
    have hk := hh.2.2.1
    change row.1.length=(row.1.filter (fun x => full.contains x)).length+(row.1.filter (notFull full)).length at hsplit
    omega
  have hL := nonfull_lower rows full z (K-J) hlower
  rw [hcnt] at hL
  have hmul : K*C≤(J+(K-J))*C := Nat.mul_le_mul_right C (by omega)
  rw [Nat.add_mul] at hmul
  change (entries rows).length=J*C+((entries rows).filter (notFull full)).length at htot
  omega

theorem valid_add {cols A S : List Nat} {K c : Nat}
    (hv : Valid cols K (A,S)) (hc : c∈A) (hn : c∉S) :
    Valid cols K (A,c::S) := by
  refine ⟨hv.1,hv.2.1,hv.2.2.1,List.nodup_cons.mpr ⟨hn,hv.2.2.2.1⟩,?_⟩
  intro x hx
  rcases List.mem_cons.mp hx with he|hm
  · exact he ▸ hc
  · exact hv.2.2.2.2 hm

theorem valid_switch {cols A S : List Nat} {K c z : Nat}
    (hv : Valid cols K (A,S)) (hc : c∈A) (hn : c∉S) :
    Valid cols K (A,c::S.erase z) := by
  have hve : Valid cols K (A,S.erase z) := ⟨hv.1,hv.2.1,hv.2.2.1,hv.2.2.2.1.erase z,
    fun x hx => hv.2.2.2.2 (List.mem_of_mem_erase hx)⟩
  exact valid_add hve hc (fun hm => hn (List.mem_of_mem_erase hm))

/-- Add one entry to the distinguished first row, moving at most one
 entry in a different row. All other row quotas and allowed sets are
 preserved exactly, and global column capacity is preserved. -/
theorem augment (cols A S : List Nat) (K C : Nat) (rows : List Row)
    (hcols : cols.Nodup) (hv : AllValid cols K ((A,S)::rows))
    (hcap : capacity ((A,S)::rows) C) (hshort : S.length<K)
    (htotal : (entries ((A,S)::rows)).length<K*C) :
    ∃ (S' : List Nat) (rows' : List Row), S'.length=S.length+1 ∧ specs rows'=specs rows ∧
      AllValid cols K ((A,S')::rows') ∧ capacity ((A,S')::rows') C ∧
      (entries ((A,S')::rows')).length=(entries ((A,S)::rows)).length+1 := by
  have hroot := hv (A,S) (by simp)
  have havail : ∃ c∈A,c∉S := by
    apply Classical.byContradiction
    intro hn
    have hs : A⊆S := by
      intro c hc
      apply Classical.byContradiction
      intro hm
      exact hn ⟨c,hc,hm⟩
    have he := hroot.1.length_le_of_subset hs
    have hk := hroot.2.2.1
    omega
  by_cases hfree : ∃ c∈A,c∉S ∧ load ((A,S)::rows) c<C
  · obtain ⟨c,hca,hcs,hcl⟩ := hfree
    refine ⟨c::S,rows,by simp,rfl,?_,?_,by simp⟩
    · intro row hm
      rcases List.mem_cons.mp hm with he|hm
      · subst row; exact valid_add hroot hca hcs
      · exact hv row (by simp [hm])
    · intro x
      have he := hcap x
      by_cases hx : x=c
      · subst x
        simp at hcl ⊢
        omega
      · simp [Ne.symm hx] at he ⊢
        omega
  · obtain ⟨z,hza,hzs⟩ := havail
    have hz : load ((A,S)::rows) z=C := by
      have hl := hcap z
      have hlt : ¬load ((A,S)::rows) z<C := fun h => hfree ⟨z,hza,hzs,h⟩
      omega
    obtain ⟨row,hr,hrz,c,hca,hcs,hcl⟩ := one_switch cols K C ((A,S)::rows) z hcols hv hcap htotal hz
    have hne : c≠z := by
      intro he
      subst c
      exact hcs hrz
    have hrow : row∈rows := by
      rcases List.mem_cons.mp hr with he|hm
      · subst row; exact False.elim (hzs hrz)
      · exact hm
    obtain ⟨left,right,he⟩ := List.append_of_mem hrow
    rcases row with ⟨B,T⟩
    subst rows
    let rows' := left++(B,c::T.erase z)::right
    have hTL : (T.erase z).length=T.length-1 := List.length_erase_of_mem hrz
    have hTp : 0<T.length := by
      have hp : 0<T.count z := List.count_pos_iff.mpr hrz
      have hle : T.count z≤T.length := List.count_le_length
      omega
    have hlen : (c::T.erase z).length=T.length := by simp [hTL];omega
    have hsp : specs rows'=specs (left++(B,T)::right) := by simp [rows',hlen]
    refine ⟨z::S,rows',by simp,hsp,?_,?_,?_⟩
    · intro row hm
      rcases List.mem_cons.mp hm with he|hm
      · subst row; exact valid_add hroot hza hzs
      · rcases List.mem_append.mp hm with hm|hm
        · exact hv row (by simp [hm])
        · rcases List.mem_cons.mp hm with he|hm
          · subst row
            exact valid_switch (hv (B,T) (by simp)) hca hcs
          · exact hv row (by simp [hm])
    · intro x
      have hold := hcap x
      have hp : 0<T.count z := List.count_pos_iff.mpr hrz
      have hc0 := hcl
      simp only [load_cons,load_append] at hold hc0
      simp only [rows',load_cons,load_append,List.count_cons,List.count_erase]
      by_cases hx : x=z
      · subst x
        simp [hne] at hold ⊢
        omega
      · by_cases hy : x=c
        · subst x
          simp [Ne.symm hne] at hc0 ⊢
          omega
        · simp [Ne.symm hx,Ne.symm hy]
          omega
    · rw [total_specs,total_specs,specs_cons,specs_cons,hsp]
      simp
      omega

/-- Fill a first-row deficit of k slots, with all other row specifications
 unchanged. Each augmentation needs at most one other-row switch. -/
theorem fill_first (cols A S : List Nat) (K C k : Nat) (rows : List Row)
    (hcols : cols.Nodup) (hv : AllValid cols K ((A,S)::rows))
    (hcap : capacity ((A,S)::rows) C) (hshort : S.length+k≤K)
    (htotal : (entries ((A,S)::rows)).length+k≤K*C) :
    ∃ (S' : List Nat) (rows' : List Row), S'.length=S.length+k ∧ specs rows'=specs rows ∧
      AllValid cols K ((A,S')::rows') ∧ capacity ((A,S')::rows') C := by
  induction k generalizing S rows with
  | zero => exact ⟨S,rows,by simp,rfl,hv,hcap⟩
  | succ k ih =>
    obtain ⟨S',rows',hlen,hsp,hv',hc',ht⟩ := augment cols A S K C rows hcols hv hcap (by omega) (by omega)
    obtain ⟨S'',rows'',hlen',hsp',hv'',hc''⟩ := ih S' rows' hv' hc' (by omega) (by omega)
    exact ⟨S'',rows'',by omega,hsp'.trans hsp,hv'',hc''⟩

/-- Uniform row-capacity allocation, without max flow or Hall's theorem.
 Given arbitrary row-specific distinct allowed columns, at least K of
 each, and quotas at most K with total at most K*C, realize every quota
 with no duplicate selected column in a row and global load at most C. -/
theorem allocate (cols : List Nat) (K C : Nat) (reqs : List (List Nat × Nat))
    (hcols : cols.Nodup)
    (hr : ∀ req∈reqs,req.1.Nodup ∧ req.1⊆cols ∧ K≤req.1.length ∧ req.2≤K)
    (htot : (reqs.map Prod.snd).sum≤K*C) :
    ∃ rows : List Row, specs rows=reqs ∧ AllValid cols K rows ∧ capacity rows C := by
  induction reqs with
  | nil => exact ⟨[],rfl,by simp [AllValid],by simp [capacity,load,entries]⟩
  | cons req reqs ih =>
    rcases req with ⟨A,d⟩
    have hhead := hr (A,d) (by simp)
    have htail : ∀ req∈reqs,req.1.Nodup ∧ req.1⊆cols ∧ K≤req.1.length ∧ req.2≤K :=
      fun r hm => hr r (by simp [hm])
    simp only [List.map_cons,List.sum_cons] at htot
    obtain ⟨rows,hsp,hv,hcap⟩ := ih htail (by omega)
    have hv' : AllValid cols K ((A,[])::rows) := by
      intro r hm
      rcases List.mem_cons.mp hm with he|hm
      · subst r
        exact ⟨hhead.1,hhead.2.1,hhead.2.2.1,by simp,by simp⟩
      · exact hv r hm
    have hc' : capacity ((A,[])::rows) C := by intro c; simpa using hcap c
    have ht : (entries ((A,[])::rows)).length+d≤K*C := by
      rw [total_specs,specs_cons,hsp]
      simp
      omega
    obtain ⟨S,rows',hlen,hsp',hv'',hc''⟩ := fill_first cols A [] K C d rows hcols hv' hc'
      (by simpa using hhead.2.2.2) ht
    exact ⟨(A,S)::rows',by simp [hlen,hsp'.trans hsp],hv'',hc''⟩

#print axioms count_labels
#print axioms rows_at_column
#print axioms nonfull_lower
#print axioms one_switch
#print axioms augment
#print axioms fill_first
#print axioms allocate
end CarouselFlow25
