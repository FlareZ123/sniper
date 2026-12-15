import OriginalDavenport42

namespace DavenportExact42

-- All blocks below consist of original positions; no assumption of injectivity
-- of their sums is made.
theorem flatten_sublist {α : Type} {bs cs : List (List α)} (h : cs.Sublist bs) :
    cs.flatten.Sublist bs.flatten := by
  induction h with
  | slnil => exact List.Sublist.slnil
  | cons a h ih =>
    rw [List.flatten_cons]
    exact (List.nil_sublist a).append ih
  | cons_cons a h ih =>
    rw [List.flatten_cons,List.flatten_cons]
    exact ih.append_left a

theorem nonempty_flatten {α : Type} {bs : List (List α)}
    (hne : bs ≠ []) (h : ∀ b ∈ bs, b ≠ []) : bs.flatten ≠ [] := by
  intro he
  cases bs with
  | nil => exact hne rfl
  | cons b bs =>
    have hb := List.flatten_eq_nil_iff.mp he b List.mem_cons_self
    exact h b List.mem_cons_self hb

theorem flatten_eq_length {α : Type} {bs cs : List (List α)} (h : cs.Sublist bs)
    (hne : ∀ b ∈ bs, b ≠ []) (hl : cs.flatten.length = bs.flatten.length) : cs = bs := by
  induction h with
  | slnil => rfl
  | cons a h ih =>
    have ha := hne a List.mem_cons_self
    have hl' : a.length > 0 := by
      by_cases hh : a.length = 0
      · exact False.elim (ha (List.length_eq_zero_iff.mp hh))
      · omega
    have ht := (flatten_sublist h).length_le
    simp only [List.flatten_cons,List.length_append] at hl
    omega
  | cons_cons a h ih =>
    have hn' := fun b hb => hne b (List.mem_cons_of_mem a hb)
    simp only [List.flatten_cons,List.length_append] at hl
    rw [ih hn' (by omega)]

def blockSum {n : Nat} (hn : 0 < n) (xs : List (Vec n)) : Vec n := fun k =>
  ⟨coordSum xs k % n,Nat.mod_lt _ hn⟩

theorem block_coord {n : Nat} (hn : 0 < n) (bs : List (List (Vec n))) (k : Fin 4) :
    coordSum (bs.map (blockSum hn)) k % n = coordSum bs.flatten k % n := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    simp only [coordSum,List.map_cons,List.sum_cons,blockSum,List.flatten_cons,
      List.map_append,List.sum_append] at ih ⊢
    rw [Nat.add_mod,ih]
    simp only [Nat.mod_mod]
    exact (Nat.add_mod _ _ _).symm

theorem block_zero {n : Nat} (hn : 0 < n) (bs : List (List (Vec n))) :
    zeroSum (bs.map (blockSum hn)) ↔ zeroSum bs.flatten := by
  simp only [zeroSum,block_coord hn bs]

def blockSumCRT (xs : List CRTVec) : CRTVec :=
  (blockSum (by decide : 0<2) (xs.map Prod.fst),
   blockSum (by decide : 0<5) (xs.map Prod.snd))

theorem flatten_map {α β : Type} (f : α → β) (bs : List (List α)) :
    (bs.map (List.map f)).flatten = bs.flatten.map f := by
  induction bs with
  | nil => rfl
  | cons b bs ih => simp only [List.map_cons,List.flatten_cons,List.map_append,ih]

theorem block_zeroCRT (bs : List (List CRTVec)) :
    zeroSumCRT (bs.map blockSumCRT) ↔ zeroSumCRT bs.flatten := by
  unfold zeroSumCRT
  have h2 := block_zero (by decide : 0<2) (bs.map (List.map Prod.fst))
  have h5 := block_zero (by decide : 0<5) (bs.map (List.map Prod.snd))
  simp only [List.map_map,Function.comp_def,flatten_map] at h2 h5 ⊢
  exact and_congr h2 h5

-- Compression of disjoint nonempty blocks preserves minimality, even when
-- different blocks have identical sums.
theorem compression_atomCRT (bs : List (List CRTVec)) (ha : atomCRT bs.flatten)
    (hne : ∀ b ∈ bs, b ≠ []) : atomCRT (bs.map blockSumCRT) := by
  refine ⟨?_,(block_zeroCRT bs).mpr ha.2.1,?_⟩
  · intro he
    have hl := congrArg List.length he
    simp at hl
    have hb := hl
    exact ha.1 (by simp [hb])
  · intro ys hy hn hz
    obtain ⟨cs,hcs,rfl⟩ := List.sublist_map_iff.mp hy
    have hcsne : cs ≠ [] := by intro he; exact hn (by simp [he])
    have hflatne := nonempty_flatten hcsne (fun b hb => hne b (hcs.subset hb))
    have hflat := ha.2.2 _ (flatten_sublist hcs) hflatne ((block_zeroCRT cs).mp hz)
    have he := flatten_eq_length hcs hne (congrArg List.length hflat)
    rw [he]

-- A sum of two elements with the same binary type has binary coordinate zero.
theorem pair_binary_zero (x y : CRTVec) (h : x.1 = y.1) :
    (blockSumCRT [x,y]).1 = fun _ => 0 := by
  funext k
  apply Fin.ext
  have hk := congrFun h k
  simp only [blockSumCRT,blockSum,coordSum,List.map_cons,List.map_nil,List.sum_cons,
    List.sum_nil,Nat.add_zero,Fin.val_zero]
  rw [hk]
  omega

theorem singleton_sumCRT (x : CRTVec) : blockSumCRT [x] = x := by
  apply Prod.ext <;> funext k <;> apply Fin.ext <;>
    simp only [blockSumCRT,blockSum,coordSum,List.map_cons,List.map_nil,List.sum_cons,
      List.sum_nil,Nat.add_zero] <;> exact Nat.mod_eq_of_lt (Fin.isLt _)

#print axioms compression_atomCRT
#print axioms block_zeroCRT
#print axioms pair_binary_zero
#print axioms singleton_sumCRT
-- Transport a selected sublist across an arbitrary rearrangement of positions.
theorem perm_sublist_lift {α : Type} {xs ys : List α} (p : xs.Perm ys)
    {ts : List α} (h : ts.Sublist xs) : ∃ us, us.Sublist ys ∧ ts.Perm us := by
  induction p generalizing ts with
  | nil =>
    cases h
    exact ⟨[],List.Sublist.slnil,List.Perm.nil⟩
  | cons a p ih =>
    cases h with
    | cons a h =>
      obtain ⟨us,hu,hp⟩ := ih h
      exact ⟨us,hu.cons a,hp⟩
    | cons_cons a h =>
      obtain ⟨us,hu,hp⟩ := ih h
      exact ⟨a::us,hu.cons_cons a,hp.cons a⟩
  | swap a b xs =>
    cases h with
    | cons b h =>
      cases h with
      | cons a h => exact ⟨ts,(h.cons b).cons a,List.Perm.refl _⟩
      | cons_cons a h => exact ⟨_,(h.cons b).cons_cons a,List.Perm.refl _⟩
    | cons_cons b h =>
      cases h with
      | cons a h => exact ⟨_,(h.cons_cons b).cons a,List.Perm.refl _⟩
      | cons_cons a h => exact ⟨_,(h.cons_cons b).cons_cons a,List.Perm.swap _ _ _⟩
  | trans p q ihp ihq =>
    obtain ⟨us,hu,hpu⟩ := ihp h
    obtain ⟨vs,hv,hpv⟩ := ihq hu
    exact ⟨vs,hv,hpu.trans hpv⟩

theorem sum_perm {α : Type} {xs ys : List α} (p : xs.Perm ys) (f : α → Nat) :
    (xs.map f).sum = (ys.map f).sum := by
  induction p with
  | nil => rfl
  | cons a p ih => simp only [List.map_cons,List.sum_cons,ih]
  | swap a b xs => simp only [List.map_cons,List.sum_cons]; omega
  | trans p q ihp ihq => exact ihp.trans ihq

theorem zero_permCRT {xs ys : List CRTVec} (p : xs.Perm ys) : zeroSumCRT xs ↔ zeroSumCRT ys := by
  have h2 (k : Fin 4) := sum_perm p (fun v => (v.1 k).val)
  have h5 (k : Fin 4) := sum_perm p (fun v => (v.2 k).val)
  unfold zeroSumCRT zeroSum coordSum
  simp only [List.map_map,Function.comp_def,h2,h5]

theorem atom_permCRT {xs ys : List CRTVec} (p : xs.Perm ys) (ha : atomCRT xs) : atomCRT ys := by
  refine ⟨?_,(zero_permCRT p).mp ha.2.1,?_⟩
  · intro he; subst ys; exact ha.1 p.eq_nil
  · intro ts ht hn hz
    obtain ⟨us,hu,hp⟩ := perm_sublist_lift p.symm ht
    have hun : us ≠ [] := by intro he; subst us; exact hn hp.eq_nil
    have he := ha.2.2 us hu hun ((zero_permCRT hp).mp hz)
    apply ht.eq_of_length
    have hl := hp.length_eq
    rw [he] at hl
    exact hl.trans p.length_eq

-- A rearrangement into disjoint nonempty blocks is enough; the blocks need not
-- be contiguous in the supplied input list.
theorem compression_of_perm (xs : List CRTVec) (bs : List (List CRTVec))
    (p : xs.Perm bs.flatten) (ha : atomCRT xs) (hne : ∀ b ∈ bs, b ≠ []) :
    atomCRT (bs.map blockSumCRT) := compression_atomCRT bs (atom_permCRT p ha) hne

#print axioms perm_sublist_lift
#print axioms atom_permCRT
#print axioms compression_of_perm

-- Pairing an arbitrary even list, with no distinct-value condition.
theorem even_pairing {α : Type} (xs : List α) (he : xs.length % 2 = 0) :
    ∃ ps : List (List α), ps.flatten = xs ∧ (∀ b ∈ ps, b.length = 2) ∧
      2 * ps.length = xs.length := by
  match xs with
  | [] => exact ⟨[],rfl,by simp,rfl⟩
  | [a] => simp at he
  | a::b::xs =>
    have he' : xs.length % 2 = 0 := by simp only [List.length_cons] at he; omega
    obtain ⟨ps,hflat,hpair,hcount⟩ := even_pairing xs he'
    refine ⟨[a,b]::ps,?_,?_,?_⟩
    · simp [hflat]
    · intro p hp
      rcases List.mem_cons.mp hp with heq|hp
      · simp [heq]
      · exact hpair p hp
    · simp only [List.length_cons]; omega
termination_by xs.length

-- Extract any chosen actual occurrence, preserving all other multiplicities.
theorem chosen_head {α : Type} (xs : List α) (a : α) (ha : a ∈ xs) :
    ∃ ys : List α, xs.Perm (a::ys) := by
  induction xs with
  | nil => simp at ha
  | cons b xs ih =>
    rcases List.mem_cons.mp ha with heq|hm
    · subst b; exact ⟨xs,List.Perm.refl _⟩
    · obtain ⟨ys,hp⟩ := ih hm
      exact ⟨b::ys,(hp.cons b).trans (List.Perm.swap a b ys)⟩

theorem chosen_odd_pairing {α : Type} (xs : List α) (a : α) (ha : a ∈ xs)
    (ho : xs.length % 2 = 1) : ∃ ps : List (List α),
    xs.Perm (a::ps.flatten) ∧ (∀ b ∈ ps, b.length = 2) ∧ 2*ps.length+1=xs.length := by
  obtain ⟨ys,hp⟩ := chosen_head xs a ha
  have hl := hp.length_eq
  simp only [List.length_cons] at hl
  obtain ⟨ps,hflat,hpair,hcount⟩ := even_pairing ys (by omega)
  exact ⟨ps,by simpa only [hflat] using hp,hpair,by omega⟩

-- A selected singleton may be any actual label of its odd binary fiber.
theorem binary_fiber_pairing (xs : List CRTVec) (g : Vec 2)
    (hg : ∀ x ∈ xs, x.1 = g) (y : CRTVec) (hy : y ∈ xs) (ho : xs.length % 2 = 1) :
    ∃ ps : List (List CRTVec), xs.Perm (y::ps.flatten) ∧
      (∀ b ∈ ps, b.length = 2 ∧ (blockSumCRT b).1 = fun _ => 0) ∧
      2*ps.length+1=xs.length := by
  obtain ⟨ps,hperm,hpair,hcount⟩ := chosen_odd_pairing xs y hy ho
  refine ⟨ps,hperm,?_,hcount⟩
  intro b hb
  have hl := hpair b hb
  refine ⟨hl,?_⟩
  cases b with
  | nil => simp at hl
  | cons a b =>
    cases b with
    | nil => simp at hl
    | cons c b =>
      have hb0 : b = [] := by simp at hl; exact hl
      subst b
      apply pair_binary_zero
      have ha' : a ∈ xs := hperm.mem_iff.mpr (List.mem_cons_of_mem _ (List.mem_flatten.mpr ⟨[a,c],hb,by simp⟩))
      have hc' : c ∈ xs := hperm.mem_iff.mpr (List.mem_cons_of_mem _ (List.mem_flatten.mpr ⟨[a,c],hb,by simp⟩))
      exact (hg a ha').trans (hg c hc').symm

#print axioms chosen_odd_pairing
#print axioms binary_fiber_pairing

-- Each entry contains an actual binary fiber and the occurrence chosen to
-- remain a singleton. The same choice quantifier covers replacement.
def ValidFiber (f : List CRTVec × CRTVec) : Prop :=
  f.2 ∈ f.1 ∧ f.1.length % 2 = 1 ∧ ∀ x ∈ f.1, x.1 = f.2.1

theorem chosen_fibers_pairing (fs : List (List CRTVec × CRTVec))
    (hf : ∀ f ∈ fs, ValidFiber f) :
    ∃ ps : List (List CRTVec),
      (fs.map Prod.fst).flatten.Perm ((fs.map Prod.snd) ++ ps.flatten) ∧
      (∀ b ∈ ps, b.length = 2 ∧ (blockSumCRT b).1 = fun _ => 0) ∧
      2*ps.length+fs.length=(fs.map Prod.fst).flatten.length := by
  induction fs with
  | nil => exact ⟨[],List.Perm.nil,by simp,rfl⟩
  | cons f fs ih =>
    obtain ⟨hy,ho,hg⟩ := hf f List.mem_cons_self
    obtain ⟨p,hp,hpair,hcount⟩ := binary_fiber_pairing f.1 f.2.1 hg f.2 hy ho
    obtain ⟨q,hq,hqpair,hqcount⟩ := ih (fun f' hm => hf f' (List.mem_cons_of_mem _ hm))
    refine ⟨p++q,?_,?_,?_⟩
    · simp only [List.map_cons,List.flatten_cons,List.cons_append,List.flatten_append]
      have h := hp.append hq
      simp only [List.cons_append] at h
      apply h.trans
      apply List.Perm.cons
      simpa only [List.append_assoc] using
        (List.perm_append_comm (l₁:=p.flatten) (l₂:=fs.map Prod.snd)).append_right q.flatten
    · intro b hb
      rcases List.mem_append.mp hb with hm|hm
      · exact hpair b hm
      · exact hqpair b hm
    · simp only [List.length_append,List.length_cons,List.map_cons,List.flatten_cons]
      omega

theorem flatten_singletons {α : Type} (xs : List α) :
    (xs.map (fun x => [x])).flatten = xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [List.map_cons,List.flatten_cons,List.singleton_append,ih]

theorem map_singletons (xs : List CRTVec) :
    (xs.map (fun x => [x])).map blockSumCRT = xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [List.map_cons,singleton_sumCRT,ih]

-- Given the literal odd-fiber partition, family B has exactly thirteen pairs
-- and twelve chosen singletons. No hypothesis about the odd-coordinate labels
-- (rank, span, distinctness or constancy) is needed.
theorem familyB_compression (xs : List CRTVec) (fs : List (List CRTVec × CRTVec))
    (ha : atomCRT xs) (hl : xs.length = 38) (hf12 : fs.length = 12)
    (hp : xs.Perm (fs.map Prod.fst).flatten) (hf : ∀ f ∈ fs, ValidFiber f) :
    ∃ ps : List (List CRTVec), ps.length = 13 ∧
      xs.Perm ((fs.map Prod.snd) ++ ps.flatten) ∧
      (∀ b ∈ ps, b.length = 2 ∧ (blockSumCRT b).1 = fun _ => 0) ∧
      atomCRT ((ps.map blockSumCRT) ++ fs.map Prod.snd) := by
  obtain ⟨ps,hpp,hpair,hcount⟩ := chosen_fibers_pairing fs hf
  have hlen := hp.length_eq
  have hp13 : ps.length = 13 := by omega
  refine ⟨ps,hp13,hp.trans hpp,hpair,?_⟩
  let bs := ((fs.map Prod.snd).map (fun x => [x])) ++ ps
  have hbs : xs.Perm bs.flatten := by
    simp only [bs,List.flatten_append,flatten_singletons]
    exact hp.trans hpp
  have hn : ∀ b ∈ bs, b ≠ [] := by
    intro b hb
    simp only [bs,List.mem_append,List.mem_map] at hb
    rcases hb with ⟨a,hm,he⟩|hm
    · rw [← he]; simp
    · have hlen := (hpair b hm).1
      intro he; simp [he] at hlen
  have hc := compression_of_perm xs bs hbs ha hn
  simp only [bs,List.map_append,map_singletons] at hc
  exact atom_permCRT List.perm_append_comm hc

#print axioms chosen_fibers_pairing
#print axioms familyB_compression

-- Exact actual-position implication behind the centered polynomial evaluation
-- and deleted-pair constraints. Every selected pair block and singleton block
-- has disjoint original positions, and only the empty/full selections can sum
-- to zero. This statement remains valid with repeated pair sums and labels.
theorem combined_zero_only_extremes (ps ys u v : List CRTVec)
    (ha : atomCRT (ps++ys)) (hu : u.Sublist ps) (hv : v.Sublist ys)
    (hz : zeroSumCRT (u++v)) : (u=[] ∧ v=[]) ∨ (u=ps ∧ v=ys) := by
  by_cases hn : u++v = []
  · exact Or.inl (List.append_eq_nil_iff.mp hn)
  · have he := ha.2.2 _ (hu.append hv) hn hz
    have hl := congrArg List.length he
    simp only [List.length_append] at hl
    have hlu := hu.length_le
    have hlv := hv.length_le
    exact Or.inr ⟨hu.eq_of_length (by omega),hv.eq_of_length (by omega)⟩

-- If the binary parts of the pair blocks are zero and the selected singleton
-- sublist has binary sum zero, zero odd sum is equivalent to zero CRT sum.
theorem pair_singleton_zero (u v : List CRTVec)
    (hu : ∀ x ∈ u, x.1 = fun _ => 0) (hv : zeroSum (v.map Prod.fst))
    (hz : zeroSum ((u++v).map Prod.snd)) : zeroSumCRT (u++v) := by
  refine ⟨?_,hz⟩
  clear hz
  have he (k : Fin 4) : coordSum (u.map Prod.fst) k = 0 := by
    induction u with
    | nil => rfl
    | cons a u ih =>
      have ha := congrFun (hu a List.mem_cons_self) k
      simp only [List.map_cons,coordSum,List.sum_cons,ha,Fin.val_zero,Nat.zero_add]
      exact ih (fun x hx => hu x (List.mem_cons_of_mem _ hx))
  intro k
  simp only [List.map_append,coordSum,List.map_map,List.sum_append] at he hv ⊢
  rw [he k,Nat.zero_add]
  simpa only [coordSum,List.map_map] using hv k

theorem proper_pair_selection_forbidden (ps ys u v : List CRTVec)
    (ha : atomCRT (ps++ys)) (hp : ∀ x ∈ ps, x.1 = fun _ => 0)
    (hu : u.Sublist ps) (hv : v.Sublist ys) (hb : zeroSum (v.map Prod.fst))
    (hne : u++v ≠ []) (hproper : u ≠ ps ∨ v ≠ ys) :
    ¬ zeroSum ((u++v).map Prod.snd) := by
  intro hz
  have h := combined_zero_only_extremes ps ys u v ha hu hv
    (pair_singleton_zero u v (fun x hx => hp x (hu.subset hx)) hb hz)
  rcases h with ⟨he,hf⟩|⟨he,hf⟩
  · exact hne (by simp [he,hf])
  · rcases hproper with h|h
    · exact h he
    · exact h hf

#print axioms combined_zero_only_extremes
#print axioms proper_pair_selection_forbidden

end DavenportExact42
