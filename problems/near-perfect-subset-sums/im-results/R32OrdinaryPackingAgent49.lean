import R32OrdinaryRowsAgent49
namespace R32Agent49
set_option maxHeartbeats 1000000

-- The three pairs at 0 mod3 may be chosen freely; exactly three of the
-- seven remaining positive representatives are chosen.  99 of the 280
-- different choices already suffice for the kernel of order 98.
def ordReps : List Nat := [3,6,9,1,4,7,10,13,16,19]
def ordRef : Nat := 56
def ordMasks : List Nat := ((List.range 1024).filter (fun m => ((List.range 7).countP (fun i => m.testBit (i+3)))==3)).take 99

def ordLabelsPicked (m : Nat) : List Nat := (List.range 10).map fun i =>
  let r := ordReps.getD i 0
  if m.testBit i then r else 21-r

def ordChoice (m : Nat) : List Nat :=
  let picked := ordLabelsPicked m
  let qs := labels ordinaryN
  (List.range 64).filter (fun j => j<2 || picked.contains (qs.getD j 0))

def ordRecover (s : List Nat) : Nat :=
  ((List.range 10).map (fun i => if s.contains (4+3*(ordReps.getD i 0-1)) then 2^i else 0)).sum

def ordCoef (m z : Nat) : Int :=
  let i := if z<3 then z else z+1
  (if m.testBit i then 1 else 0)-(if ordRef.testBit i then 1 else 0)

def ordV (z : Nat) : List Int := (ordProofRows.getD z ([],[])).2

def ordVSum (m i : Nat) : Int := sumN 9 (fun z => ordCoef m z * (ordV z).getD i 0)

def ordMaskTest (m : Nat) : Bool :=
  let s := ordChoice m
  let t := ordChoice ordRef
  let qs := labels ordinaryN
  let vs := (List.range 21).map (ordVSum m)
  s.length==32 && ordRecover s==m &&
    (List.range 64).all (fun j => indicator s j - indicator t j == vs.getD (qs.getD j 0) 0)

def ordMaskAll : Bool := (ordMasks.length==99) && ordMasks.all ordMaskTest

theorem ordMasks_nodup : ordMasks.Nodup :=
  ((List.take_sublist _ _).trans List.filter_sublist).nodup List.nodup_range

theorem ordChoice_sublist (m : Nat) : (ordChoice m).Sublist (List.range 64) := List.filter_sublist

theorem nodup_map_on {α β : Type} (xs : List α) (f : α → β) (hn : xs.Nodup)
    (hf : ∀ s ∈ xs, ∀ t ∈ xs, f s=f t → s=t) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hx,hn'⟩ := List.nodup_cons.mp hn
    rw [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih hn' (fun s hs t ht => hf s (by simp [hs]) t (by simp [ht]))⟩
    intro hm
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
    have heq := hf y (by simp [hy]) x (by simp) he
    exact hx (heq ▸ hy)

theorem ordV_mem (z : Nat) (hz : z < 9) : ∃ w, (w,ordV z)∈ordProofRows := by
  have hl : ordProofRows.length=9 := by decide
  have h : z < ordProofRows.length := by omega
  have he : ordProofRows.getD z ([],[]) = ordProofRows[z] := by simp [List.getD_eq_getElem?_getD,h]
  refine ⟨(ordProofRows[z]).1,?_⟩
  rw [ordV,he]
  exact List.getElem_mem h

theorem ordVSum_rel (p : Int) (S : Nat → Int) (m : Nat) (hr : OrdReflection p S) :
    sumN 21 (fun i => ordVSum m i*S i)%p=0 := by
  have he : sumN 21 (fun i => ordVSum m i*S i) =
      sumN 9 (fun z => ordCoef m z * sumN 21 (fun i => (ordV z).getD i 0*S i)) := by
    calc
      _ = sumN 21 (fun i => sumN 9 (fun z => ordCoef m z*((ordV z).getD i 0*S i))) := by
        apply sumN_congr
        intro i _
        unfold ordVSum
        rw [Int.mul_comm _ (S i),← sumN_mul]
        apply sumN_congr; intro z _; ac_rfl
      _ = sumN 9 (fun z => sumN 21 (fun i => ordCoef m z*((ordV z).getD i 0*S i))) := sumN_swap _ _ _
      _ = _ := by apply sumN_congr; intro z _; rw [sumN_mul]
  rw [he]
  have heq : sumN 9 (fun z => ordCoef m z * sumN 21 (fun i => (ordV z).getD i 0*S i))%p = sumN 9 (fun _ => 0)%p := by
    apply sumN_mod_congr
    intro z hz
    obtain ⟨w,hw⟩ := ordV_mem z hz
    rw [Int.mul_emod,hr w (ordV z) hw]
    simp
  rw [heq,sumN_zero]; simp

theorem ordChoice_diff (m : Nat) (h : ordMaskTest m=true) (a : Nat → Int) :
    isum a (ordChoice m)-isum a (ordChoice ordRef) =
      sumN 21 (fun i => ordVSum m i*fibreSum (List.range 64) (qlabel ordinaryN) a i) := by
  unfold ordMaskTest at h
  simp only [Bool.and_eq_true,beq_iff_eq] at h
  have hi := h.2
  have ht := ord_profile_certificate
  unfold ordProfileTest at ht
  simp only [Bool.and_eq_true,beq_iff_eq] at ht
  obtain ⟨⟨⟨hn,hmap⟩,hocc⟩,hcount⟩ := ht
  let xs := List.range 64
  let q := qlabel ordinaryN
  let s := ordChoice m
  let t := ordChoice ordRef
  have hq : ∀ j ∈ xs, q j < 21 := by
    intro j hj
    have h := List.all_eq_true.mp hocc j hj
    have h' : qlabel ordinaryN j<21 ∧ ordinaryN.getD (qlabel ordinaryN j) 0 ≠ 0 := by simpa using h
    exact h'.1
  rw [isum_sublist a (ordChoice_sublist m) List.nodup_range,isum_sublist a (ordChoice_sublist ordRef) List.nodup_range,← lsum_sub]
  calc
    _ = lsum xs (fun j => ordVSum m (q j)*a j) := by
      apply lsum_congr
      intro j hj
      have he := List.all_eq_true.mp hi j hj
      simp only [beq_iff_eq] at he
      have he' : ((List.range 21).map (ordVSum m)).getD (q j) 0 = ordVSum m (q j) := by
        rw [List.getD_eq_getElem?_getD,List.getElem?_map,List.getElem?_range (hq j hj)]; rfl
      change indicator s j-indicator t j = ((List.range 21).map (ordVSum m)).getD (q j) 0 at he
      rw [he'] at he
      change (if j ∈ s then a j else 0)-(if j ∈ t then a j else 0)=ordVSum m (q j)*a j
      have he'' : (if j ∈ s then a j else 0)-(if j ∈ t then a j else 0) = (indicator s j-indicator t j)*a j := by
        by_cases h₁ : j∈s <;> by_cases h₂ : j∈t <;> simp [indicator,h₁,h₂]
      rw [he'',he]
    _ = _ := lsum_group xs 21 q a (ordVSum m) hq

theorem ordChoice_mod (p : Int) (m : Nat) (h : ordMaskTest m=true) (a : Nat → Int)
    (hr : OrdReflection p (fibreSum (List.range 64) (qlabel ordinaryN) a)) :
    isum a (ordChoice m)%p = isum a (ordChoice ordRef)%p := by
  apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
  rw [ordChoice_diff m h a]
  exact ordVSum_rel p _ m hr

-- Pigeonhole in a cyclic kernel of order 98.  Equal reduced residues and
-- equal quotient digits imply equality of full cyclic residues.
theorem quotientDigit_inj (M L u v : Int) (hM : M=98*L) (hL : 0<L)
    (hsmall : u%L=v%L) (hdigit : ((u%M)/L).toNat=((v%M)/L).toNat) : u%M=v%M := by
  have hm : 0<M := by omega
  have hdiv : L∣M := ⟨98,by omega⟩
  have h1 : 0≤(u%M)/L := Int.ediv_nonneg (Int.emod_nonneg _ (by omega)) (by omega)
  have h2 : 0≤(v%M)/L := Int.ediv_nonneg (Int.emod_nonneg _ (by omega)) (by omega)
  have he := congrArg Int.ofNat hdigit
  change (((u%M)/L).toNat:Int)=(((v%M)/L).toNat:Int) at he
  rw [Int.toNat_of_nonneg h1,Int.toNat_of_nonneg h2] at he
  have hx := Int.ediv_mul_add_emod (u%M) L
  have hy := Int.ediv_mul_add_emod (v%M) L
  rw [Int.emod_emod_of_dvd _ hdiv] at hx hy
  rw [he,hsmall] at hx
  exact hx.symm.trans hy

theorem quotientDigit_lt (M L u : Int) (hM : M=98*L) (hL : 0<L) : ((u%M)/L).toNat < 98 := by
  have hm : 0<M := by omega
  have hu := Int.emod_lt_of_pos u hm
  have hq := Int.ediv_lt_of_lt_mul (a:=u%M) (b:=98) (c:=L) hL (by omega)
  omega

-- The projected packing is incompatible with exact full-group bijectivity.
theorem ordinary_packing_impossible (cyc : Bool) (a b : Nat → Int)
    (hc : ordRowTest=true) (hmask : ordMaskAll=true)
    (hlabels : ∀ j < 64, a j%21=(qlabel ordinaryN j:Int)) :
    ¬ PerfectPair a b (List.range 64) 21 (ordC cyc) (ordD cyc) := by
  intro hp
  obtain ⟨hrx,hry⟩ := ordinary_reflections cyc a b hc hlabels hp
  unfold ordMaskAll at hmask
  simp only [Bool.and_eq_true,beq_iff_eq] at hmask
  obtain ⟨hlen,hall⟩ := hmask
  have htest : ∀ m ∈ ordMasks, ordMaskTest m=true := fun m hm => List.all_eq_true.mp hall m hm
  let digit := fun m => ((isum a (ordChoice m)%ordM cyc)/ordL cyc).toNat
  have hdigit : ∀ m∈ordMasks, ∀ n∈ordMasks, digit m=digit n → m=n := by
    intro m hm n hn he
    have hx : isum a (ordChoice m)%ordL cyc=isum a (ordChoice n)%ordL cyc :=
      (ordChoice_mod _ m (htest m hm) a hrx).trans (ordChoice_mod _ n (htest n hn) a hrx).symm
    have hy : isum b (ordChoice m)%(ordD cyc:Int)=isum b (ordChoice n)%(ordD cyc:Int) :=
      (ordChoice_mod _ m (htest m hm) b hry).trans (ordChoice_mod _ n (htest n hn) b hry).symm
    have hfull := quotientDigit_inj (ordM cyc) (ordL cyc) _ _ (ord_mod_params cyc).2.2.1 (ord_mod_params cyc).2.1 hx he
    have hm' := htest m hm
    have hn' := htest n hn
    unfold ordMaskTest at hm' hn'
    simp only [Bool.and_eq_true,beq_iff_eq] at hm' hn'
    have hmem : ∀ k, (ordChoice k).length=32 → ordChoice k∈choices (List.range 64) 32 := by
      intro k hk
      have h := choices_complete (ordChoice_sublist k)
      rwa [hk] at h
    have hs := perfectPair_inj a b (List.range 64) 21 (ordC cyc) (ordD cyc) hp
      (hmem m hm'.1.1) (hmem n hn'.1.1) (Prod.ext hfull hy)
    rw [← hm'.1.2,← hn'.1.2,hs]
  have hn := nodup_map_on ordMasks digit ordMasks_nodup hdigit
  have hsubset : ordMasks.map digit ⊆ List.range 98 := by
    intro j hj
    obtain ⟨m,hm,rfl⟩ := List.mem_map.mp hj
    exact List.mem_range.mpr (quotientDigit_lt _ _ _ (ord_mod_params cyc).2.2.1 (ord_mod_params cyc).2.1)
  have hbound := hn.length_le_of_subset hsubset
  simp [hlen] at hbound

#print axioms ordinary_packing_impossible
end R32Agent49
