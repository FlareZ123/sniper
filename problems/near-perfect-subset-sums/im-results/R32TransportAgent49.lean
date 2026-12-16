import R32Combined0Agent49
import R32Combined1Agent49
namespace R32Agent49
set_option maxHeartbeats 1000000

-- The choice list contains every index subset exactly once if the source
-- index list contains no repetitions.
theorem choices_nodup (xs : List Nat) (k : Nat) (hn : xs.Nodup) : (choices xs k).Nodup := by
  induction xs generalizing k with
  | nil => cases k <;> simp [choices]
  | cons x xs ih =>
    obtain ⟨hx,hn'⟩ := List.nodup_cons.mp hn
    cases k with
    | zero => simp [choices]
    | succ k =>
      simp only [choices,List.nodup_append]
      refine ⟨ih _ hn',?_,?_⟩
      · rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
        exact List.Pairwise.imp (fun h h' => h (List.cons.inj h').2) (ih _ hn')
      · intro s hs t ht he
        obtain ⟨u,hu,rfl⟩ := List.mem_map.mp ht
        have hs' := (choices_spec _ _ _ hs).1
        have hm : x ∈ s := by rw [he]; simp
        exact hx (hs'.subset hm)

-- A requested ordering of image labels can be lifted to a permutation of the
-- indices, even when some image labels are equal.
theorem lift_map_perm (q : Nat → Nat) (xs ls : List Nat) (h : (xs.map q).Perm ls) :
    ∃ ys : List Nat, xs.Perm ys ∧ ys.map q = ls := by
  induction ls generalizing xs with
  | nil =>
    have he := h.length_eq
    simp at he
    subst xs
    exact ⟨[],List.Perm.refl _,rfl⟩
  | cons l ls ih =>
    have hm : l ∈ xs.map q := h.mem_iff.mpr (by simp)
    obtain ⟨x,hx,hqx⟩ := List.mem_map.mp hm
    have hp := List.perm_cons_erase hx
    have hc := (hp.map q).symm.trans h
    simp only [List.map_cons,hqx] at hc
    obtain ⟨ys,hy,he⟩ := ih (xs.erase x) hc.cons_inv
    exact ⟨x::ys,hp.trans (hy.cons x),by simp [hqx,he]⟩

theorem range_getD (xs : List Nat) : (List.range xs.length).map (fun i => xs.getD i 0) = xs := by
  apply List.ext_getElem?
  intro i
  by_cases h : i < xs.length
  · rw [List.getElem?_map,List.getElem?_range h]
    change some (xs.getD i 0) = xs[i]?
    rw [List.getD_eq_getElem?_getD]
    simp [List.getElem?_eq_some_iff,h]
  · have hn := List.getElem?_eq_none (show xs.length ≤ i by omega)
    rw [List.getElem?_map,List.getElem?_eq_none (by simp; omega),hn]
    rfl

-- A list of modular indexed sums depends only on the multiset of input
-- values, not the order of the indexed occurrences.
theorem sumsC_perm (m : Nat) (hm : 0 < m) {xs ys : List Nat} (h : xs.Perm ys) (k : Nat) :
    (sumsC m xs k).Perm (sumsC m ys k) := by
  apply List.perm_iff_count.mpr
  intro y
  by_cases hy : y < m
  · rw [← countCoeff_correct _ hm _ _ _ hy,← countCoeff_correct _ hm _ _ _ hy]
    exact countCoeff_perm _ hm h _ _ hy
  · have h₁ : y ∉ sumsC m xs k := fun he => hy (sums_lt _ hm _ _ _ he)
    have h₂ : y ∉ sumsC m ys k := fun he => hy (sums_lt _ hm _ _ _ he)
    rw [List.count_eq_zero.mpr h₁,List.count_eq_zero.mpr h₂]

theorem isum_qsum_general (m : Nat) (a : Nat → Int) (q : Nat → Nat) (xs : List Nat)
    (hq : ∀ i ∈ xs, a i %(m:Int) = (q i:Int)) : isum a xs %(m:Int) = (qsum m q xs:Int) := by
  have h : lsum xs a %(m:Int) = lsum xs (fun i => (q i:Int)) %(m:Int) := by
    apply lsum_mod_congr
    intro i hi
    rw [hq i hi, ← hq i hi,Int.emod_emod]
  have he : ∀ (ls : List Nat), lsum ls (fun i => (q i:Int)) = ((ls.map q).sum:Int) := by
    intro ls
    induction ls with
    | nil => rfl
    | cons i xs ih =>
      change (q i:Int)+lsum xs (fun j => (q j:Int)) = ((q i+(xs.map q).sum:Nat):Int)
      rw [ih,Int.natCast_add]
  change lsum xs a %(m:Int) = _
  rw [h,he]
  exact (Int.natCast_emod _ _).symm

def residueNat (m : Nat) (a : Int) : Nat := (a%(m:Int)).toNat

theorem residueNat_correct (m : Nat) (hm : 0 < m) (a : Int) : (residueNat m a:Int) = a%(m:Int) :=
  Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega))

theorem cyclic_sum_list (a : Nat → Int) (xs : List Nat) (C : Nat) (hC : 0 < C) :
    (choices xs 32).map (fun s => isum a s % (42*(C:Int))) =
    (sumsC (42*C) (xs.map (fun j => residueNat (42*C) (a j))) 32).map Int.ofNat := by
  have hm : 0 < 42*C := by omega
  let q := fun j => residueNat (42*C) (a j)
  change _ = (sumsC (42*C) (xs.map q) 32).map Int.ofNat
  rw [← choices_residues, List.map_map]
  apply List.map_congr_left
  intro s _
  have he := isum_qsum_general (42*C) a q s (fun j _ => (residueNat_correct _ hm _).symm)
  simpa [Int.natCast_mul,Function.comp_def] using he

theorem perfectCyclic_perm_values (a b : Nat → Int) (xs ys : List Nat) (C : Nat) (hC : 0 < C)
    (hp : (xs.map a).Perm (ys.map b)) (h : PerfectCyclic a xs C) : PerfectCyclic b ys C := by
  have hq := hp.map (residueNat (42*C))
  simp only [List.map_map,Function.comp_def] at hq
  have hs := (sumsC_perm (42*C) (by omega) hq 32).map Int.ofNat
  unfold PerfectCyclic at h ⊢
  rw [cyclic_sum_list _ _ _ hC] at h ⊢
  exact hs.symm.trans h

-- Arbitrary ordering of the original 64 indexed elements is allowed.
theorem combined_profile_unordered (n : List Nat) (w : List Int)
    (hp : profileTest n = true) (hc : combinedTest n w = true) (a : Nat → Int)
    (hlabels : ((List.range 64).map (fun j => residueNat 42 (a j))).Perm (labels n)) :
    ¬ PerfectCyclic a (List.range 64) cofactor := by
  intro hperfect
  obtain ⟨ys,hperm,he⟩ := lift_map_perm (fun j => residueNat 42 (a j)) _ _ hlabels
  have hlen : ys.length = 64 := by simpa using hperm.length_eq.symm
  let b := fun j => a (ys.getD j 0)
  have hmap : (List.range 64).map (fun j => ys.getD j 0) = ys := by
    simpa [hlen] using range_getD ys
  have hv : ((List.range 64).map a).Perm ((List.range 64).map b) := by
    change ((List.range 64).map a).Perm ((List.range 64).map (fun j => a (ys.getD j 0)))
    have hh := hperm.map a
    rw [← hmap, List.map_map] at hh
    exact hh
  have hb : PerfectCyclic b (List.range 64) cofactor :=
    perfectCyclic_perm_values a b _ _ _ (by decide) hv hperfect
  have hsort : (List.range 64).map (fun j => residueNat 42 (b j)) = labels n := by
    have hh := congrArg (List.map (fun j => residueNat 42 (a j))) hmap
    rw [List.map_map] at hh
    exact hh.trans he
  have hlabel : ∀ j < 64, b j %42 = (qlabel n j:Int) := by
    intro j hj
    have hh := congrArg (fun ls : List Nat => ls[j]?) hsort
    rw [List.getElem?_map,List.getElem?_range hj] at hh
    have he' : (labels n).getD j 0 = residueNat 42 (b j) := by
      rw [List.getD_eq_getElem?_getD, ← hh]
      rfl
    rw [qlabel,he',residueNat_correct _ (by decide)]
    rfl
  exact combined_profile_impossible n w hp hc b hlabel hb

theorem final_cyclic_profiles_impossible (a : Nat → Int)
    (h : ((List.range 64).map (fun j => residueNat 42 (a j))).Perm (labels combinedN0) ∨
         ((List.range 64).map (fun j => residueNat 42 (a j))).Perm (labels combinedN1)) :
    ¬ PerfectCyclic a (List.range 64) cofactor := by
  rcases h with h | h
  · exact combined_profile_unordered combinedN0 combinedW0 combined_profile0 combined_row0 a h
  · exact combined_profile_unordered combinedN1 combinedW1 combined_profile1 combined_row1 a h

#print axioms choices_nodup
#print axioms lift_map_perm
#print axioms perfectCyclic_perm_values
#print axioms final_cyclic_profiles_impossible
end R32Agent49
