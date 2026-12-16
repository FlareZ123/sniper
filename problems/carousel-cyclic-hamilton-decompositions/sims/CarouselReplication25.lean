import CarouselRows25
import CarouselStarter33

namespace CarouselReplication25
open CarouselRows25 CarouselStarter33

/-- The order of rows is the exact order of an old starter; every entry in
row i has the required signed or scaled quotient difference. -/
def AlignedRows (m c : Nat) : List Nat → List (List Nat) → Prop
  | [], [] => True
  | d::ds, row::rows => (∀ x∈row, x%m=c*d%m) ∧ AlignedRows m c ds rows
  | _, _ => False

theorem aligned_length {m c : Nat} {ds : List Nat} {rows : List (List Nat)}
    (h : AlignedRows m c ds rows) : ds.length=rows.length := by
  induction ds generalizing rows with
  | nil => cases rows <;> simp [AlignedRows] at h ⊢
  | cons d ds ih =>
    cases rows with
    | nil => simp [AlignedRows] at h
    | cons row rows =>
      have hh : (∀ x∈row, x%m=c*d%m) ∧ AlignedRows m c ds rows := h
      simp [ih hh.2]

theorem rowPerm_aligned {m c : Nat} {ds : List Nat} {rows out : List (List Nat)}
    (h : AlignedRows m c ds rows) (hp : RowPerm rows out) : AlignedRows m c ds out := by
  induction ds generalizing rows out with
  | nil =>
    cases rows with
    | nil => cases out <;> simp [AlignedRows,RowPerm] at h hp ⊢
    | cons row rows => simp [AlignedRows] at h
  | cons d ds ih =>
    cases rows with
    | nil => simp [AlignedRows] at h
    | cons row rows =>
      cases out with
      | nil => simp [RowPerm] at hp
      | cons o os =>
        have hh : (∀ x∈row, x%m=c*d%m) ∧ AlignedRows m c ds rows := h
        have hpp : row.Perm o ∧ RowPerm rows os := hp
        exact ⟨fun x hx => hh.1 x (hpp.1.mem_iff.mpr hx),ih hh.2 hpp.2⟩

/-- Literal ordered residue equality of each transposed column. -/
theorem aligned_column {m c t : Nat} {ds : List Nat} {rows : List (List Nat)}
    (ha : AlignedRows m c ds rows) (hr : Rect t rows) {i : Nat} (hi : i<t) :
    (column rows i).map (fun d => d%m)=ds.map (fun d => c*d%m) := by
  induction ds generalizing rows with
  | nil => cases rows <;> simp [AlignedRows,column] at ha ⊢
  | cons d ds ih =>
    cases rows with
    | nil => simp [AlignedRows] at ha
    | cons row rows =>
      have hh : (∀ x∈row, x%m=c*d%m) ∧ AlignedRows m c ds rows := ha
      have hl := hr row (by simp)
      have hm := hh.1 (atN row i) (atN_mem (by omega))
      have ht := ih hh.2 (fun r hm => hr r (by simp [hm]))
      simpa [column,hm] using congrArg (List.cons (c*d%m)) ht

/-- Modular sum and prefix bridges on literal lists. -/
theorem sum_mod_map (m : Nat) (xs : List Nat) :
    (xs.map (fun d => d%m)).sum%m=xs.sum%m := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons]
    rw [Nat.mod_add_mod,←Nat.add_mod_mod x ((xs.map (fun d => d%m)).sum) m,ih,Nat.add_mod_mod]

theorem sum_of_residues {m : Nat} {xs ys : List Nat}
    (he : xs.map (fun d => d%m)=ys.map (fun d => d%m)) : xs.sum%m=ys.sum%m := by
  rw [←sum_mod_map m xs,←sum_mod_map m ys,he]

theorem prefix_of_residues {m : Nat} {xs ys : List Nat}
    (he : xs.map (fun d => d%m)=ys.map (fun d => d%m)) (i : Nat) :
    (xs.take i).sum%m=(ys.take i).sum%m := by
  apply sum_of_residues
  rw [List.map_take,List.map_take,he]

theorem sum_map_mul (c : Nat) (xs : List Nat) :
    (xs.map (fun d => c*d)).sum=c*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih,Nat.mul_add]

theorem gcd_of_residues {m : Nat} {xs ys : List Nat}
    (he : xs.map (fun d => d%m)=ys.map (fun d => d%m)) : xs.sum.gcd m=ys.sum.gcd m := by
  calc
    xs.sum.gcd m = (xs.sum%m).gcd m := by rw [Nat.gcd_comm xs.sum m,Nat.gcd_rec m xs.sum]
    _ = (ys.sum%m).gcd m := by rw [sum_of_residues he]
    _ = ys.sum.gcd m := by rw [Nat.gcd_comm ys.sum m,Nat.gcd_rec m ys.sum]

theorem mod_eq_dvd_sub {k a b : Nat} (hab : a≤b) (he : a%k=b%k) : k∣b-a := by
  have ha := Nat.mod_add_div a k
  have hb := Nat.mod_add_div b k
  refine ⟨b/k-a/k,?_⟩
  rw [Nat.mul_sub_left_distrib]
  omega

theorem dvd_sub_mod_eq {k a b : Nat} (hab : a≤b) (hd : k∣b-a) : a%k=b%k := by
  have he : b=a+(b-a) := by omega
  calc
    a%k = (a+(b-a))%k := by rw [Nat.add_mod,Nat.mod_eq_zero_of_dvd hd,Nat.add_zero,Nat.mod_mod]
    _ = b%k := congrArg (fun x => x%k) he.symm

theorem cancel_coprime_mod {k c a b : Nat} (hc : k.Coprime c)
    (he : c*a%k=c*b%k) : a%k=b%k := by
  by_cases hab : a≤b
  · have hd := mod_eq_dvd_sub (Nat.mul_le_mul_left c hab) he
    rw [←Nat.mul_sub_left_distrib] at hd
    exact dvd_sub_mod_eq hab (hc.dvd_of_dvd_mul_left hd)
  · have hba : b≤a := by omega
    have hd := mod_eq_dvd_sub (Nat.mul_le_mul_left c hba) he.symm
    rw [←Nat.mul_sub_left_distrib] at hd
    exact (dvd_sub_mod_eq hba (hc.dvd_of_dvd_mul_left hd)).symm

/-- The scaled-lift starter lemma on the repository's original exact predicate.
Unit scaling includes the negative copy with c=m-1. -/
theorem scaled_starter {m b c : Nat} {xs ds : List Nat}
    (hs : Starter m ds) (hc : m.Coprime c)
    (he : xs.map (fun d => d%m)=ds.map (fun d => c*d%m))
    (hn : xs.Nodup) (hr : ∀ d∈xs,1≤d ∧ d≤(m*b-1)/2)
    (hb : xs.sum.Coprime b) : Starter (m*b) xs := by
  let ds' := ds.map (fun d => c*d)
  have he' : xs.map (fun d => d%m)=ds'.map (fun d => d%m) := by
    simpa [ds',List.map_map,Function.comp_def] using he
  have hlen : xs.length=ds.length := by
    have hh := congrArg List.length he
    simpa using hh
  have hdvd := lengthDvd hs
  have hck : ds.length.Coprime c := Nat.Coprime.coprime_dvd_left hdvd hc
  refine ⟨by rw [hlen];exact hs.1,hn,hr,?_,?_⟩
  · rw [Nat.gcd_mul_left_right_of_gcd_eq_one hb,gcd_of_residues he',hlen]
    dsimp [ds']
    rw [sum_map_mul,Nat.gcd_mul_right_left_of_gcd_eq_one (by simpa [Nat.gcd_comm] using hc),hs.2.2.2.1]
  · intro i j hi hj hij
    rw [hlen] at hi hj hij
    have e1 := congrArg (fun x => x%ds.length) (prefix_of_residues he' i)
    have e2 := congrArg (fun x => x%ds.length) (prefix_of_residues he' j)
    simp only [Nat.mod_mod_of_dvd _ hdvd] at e1 e2
    have h := e1.symm.trans (hij.trans e2)
    simp only [ds',←List.map_take,sum_map_mul] at h
    exact hs.2.2.2.2 i j hi hj (cancel_coprime_mod hck h)

theorem prime_nonzero_coprime {r x : Nat} (hr : Prime r) (hx : x%r≠0) : x.Coprime r := by
  have hg := hr.2 (x.gcd r) (Nat.gcd_dvd_right _ _)
  rcases hg with he|he
  · exact he
  · have hd : r∣x := he ▸ Nat.gcd_dvd_left x r
    exact False.elim (hx (Nat.mod_eq_zero_of_dvd hd))

theorem prime3 : Prime 3 := by
  refine ⟨by decide,?_⟩
  intro d hd
  have hle : d≤3 := Nat.le_of_dvd (by decide) hd
  have hpos : 0<d := by
    apply Classical.byContradiction
    intro hn
    have he : d=0 := by omega
    subst d
    simp at hd
  have he : d=1 ∨ d=2 ∨ d=3 := by omega
  rcases he with he|he|he
  · exact Or.inl he
  · subst d
    exact False.elim ((by decide : ¬2∣3) hd)
  · exact Or.inr he

/-- Unbounded replication bridge. Every actual entry in the supplied rows is
used exactly once, in exactly t valid starters of the required old length.
No external graph or permutation hypothesis beyond the explicit row data. -/
theorem columns_starters {m r f c t : Nat} {ds : List Nat} {rows out : List (List Nat)}
    (hs : Starter m ds) (hc : m.Coprime c) (hr : Prime r)
    (ha : AlignedRows m c ds rows) (hrect : Rect t rows)
    (hnd : rows.flatten.Nodup)
    (hrange : ∀ d∈rows.flatten,1≤d ∧ d≤(m*r^f-1)/2)
    (hp : RowPerm rows out) (hgood : ∀ i<t, colSum out i%r≠0) :
    ∃ bs : List (List Nat), bs.length=t ∧ rows.flatten.Perm bs.flatten ∧
      ∀ b∈bs, Starter (m*r^f) b := by
  let bs := transpose t out
  have hperm : rows.flatten.Perm bs.flatten := permuted_transpose hp hrect
  have ha' := rowPerm_aligned ha hp
  have hrect' := rowPerm_rect hp hrect
  refine ⟨bs,transpose_length t out,hperm,?_⟩
  intro b hb
  obtain ⟨i,hi,he⟩ := transpose_mem.mp hb
  have hres : b.map (fun d => d%m)=ds.map (fun d => c*d%m) := he ▸ aligned_column ha' hrect' hi
  have hn := (List.sublist_flatten_of_mem hb).nodup (hperm.nodup_iff.mp hnd)
  have hrg : ∀ d∈b,1≤d ∧ d≤(m*r^f-1)/2 := fun d hd =>
    hrange d (hperm.mem_iff.mpr (List.mem_flatten.mpr ⟨b,hb,hd⟩))
  have hbmod : b.sum%r≠0 := by rw [he,column_sum];exact hgood i hi
  have hbc : b.sum.Coprime (r^f) := (prime_nonzero_coprime hr hbmod).pow_right f
  exact scaled_starter hs hc hres hn hrg hbc

/-- Ordinary residual rows with two arbitrary adjustable rows, each satisfying
its own cap. The sharp equal-cap threshold is 2R<=t. -/
theorem replicate_two_rows {m r f c t R S : Nat} {ds ys zs : List Nat}
    {others : List (List Nat)} (hs : Starter m ds) (hc : m.Coprime c)
    (hr : Prime r) (hodd : r%2=1)
    (ha : AlignedRows m c ds (ys::zs::others)) (hrect : Rect t (ys::zs::others))
    (hnd : (ys::zs::others).flatten.Nodup)
    (hrange : ∀ d∈(ys::zs::others).flatten,1≤d ∧ d≤(m*r^f-1)/2)
    (hR : ∀ a, (ys.map (fun d => d%r)).count a≤R)
    (hS : ∀ a, (zs.map (fun d => d%r)).count a≤S)
    (hRS : R+S≤t) (h2S : 2*S≤t) :
    ∃ bs : List (List Nat), bs.length=t ∧ (ys::zs::others).flatten.Perm bs.flatten ∧
      ∀ b∈bs, Starter (m*r^f) b := by
  obtain ⟨ys',zs',hp,hgood⟩ := many_row_matching r R S t ys zs others hodd
    (hrect ys (by simp)) (hrect zs (by simp)) hR hS hRS h2S
  exact columns_starters hs hc hr ha hrect hnd hrange hp hgood

/-- Repeated-3 residual rows, including the small 9 and 27 factors, with every
row balanced between its two unit residues. -/
theorem replicate_three {m f c t : Nat} {ds : List Nat} {rows : List (List Nat)}
    (hs : Starter m ds) (hc : m.Coprime c) (hodd : ds.length%2=1)
    (ha : AlignedRows m c ds rows) (hnd : rows.flatten.Nodup)
    (hrange : ∀ d∈rows.flatten,1≤d ∧ d≤(m*3^f-1)/2)
    (ht : 2≤t) (hb : ∀ row∈rows, Balanced (row.map (fun d => d%3)) ∧ row.length=t) :
    ∃ bs : List (List Nat), bs.length=t ∧ rows.flatten.Perm bs.flatten ∧
      ∀ b∈bs, Starter (m*3^f) b := by
  have ho : rows.length%2=1 := (aligned_length ha) ▸ hodd
  obtain ⟨out,hp,hgood⟩ := binary_actual rows t ho ht hb
  exact columns_starters hs hc prime3 ha (fun row hm => (hb row hm).2) hnd hrange hp hgood

#print axioms aligned_column
#print axioms scaled_starter
#print axioms prime_nonzero_coprime
#print axioms columns_starters
#print axioms replicate_two_rows
#print axioms replicate_three
end CarouselReplication25
