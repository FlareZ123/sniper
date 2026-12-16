import RotationProfileCert
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace RotationSaturation

theorem good_sound (f : Nat) (ids : List I) (q : J) (h : fastGood f ids q = true) : validFiber f ids (qOf q) = true ∧ cap (qOf q) (types f ids) < 7 := by
  simpa [fastGood,fastCap_correct,validFast_correct] using h

theorem profile_certificate (f : Nat) (ids : List I) (hs : ids.Pairwise (· ≤ ·))
    (hsize : (f = 7 ∧ ids.length = 2) ∨ (f = 4 ∧ ids.length = 3) ∨ (f = 1 ∧ ids.length = 4)) : ∃ q : P, validFiber f ids q = true ∧ cap q (types f ids) < 7 := by
  rcases hsize with ⟨rfl,hlen⟩ | ⟨rfl,hlen⟩ | ⟨rfl,hlen⟩
  · have he := List.eq_getElem_of_length_eq_two ids hlen
    generalize ids[0] = a at he
    generalize ids[1] = b at he
    subst ids
    have hab : a ≤ b := (List.pairwise_cons.mp hs).1 _ (by simp)
    exact ⟨qOf _,good_sound _ _ _ (check2 a b hab)⟩
  · have he := List.eq_getElem_of_length_eq_three ids hlen
    generalize ids[0] = a at he
    generalize ids[1] = b at he
    generalize ids[2] = c at he
    subst ids
    have hab : a ≤ b := (List.pairwise_cons.mp hs).1 _ (by simp)
    have hbc : b ≤ c := (List.pairwise_cons.mp (List.pairwise_cons.mp hs).2).1 _ (by simp)
    exact ⟨qOf _,good_sound _ _ _ (check3 a b c hab hbc)⟩
  · have he := List.eq_getElem_of_length_eq_four ids hlen
    generalize ids[0] = a at he
    generalize ids[1] = b at he
    generalize ids[2] = c at he
    generalize ids[3] = d at he
    subst ids
    have hab : a ≤ b := (List.pairwise_cons.mp hs).1 _ (by simp)
    have hbc : b ≤ c := (List.pairwise_cons.mp (List.pairwise_cons.mp hs).2).1 _ (by simp)
    have hcd : c ≤ d := (List.pairwise_cons.mp (List.pairwise_cons.mp (List.pairwise_cons.mp hs).2).2).1 _ (by simp)
    exact ⟨qOf _,good_sound _ _ _ (check4 a b c d hab hbc hcd)⟩

def keyLe (a b : Key) : Bool := decide (a.2 ≤ b.2)
def sortKeys (os : List Key) : List Key := os.mergeSort keyLe

theorem sortKeys_perm (os : List Key) : (sortKeys os).Perm os := List.mergeSort_perm _ _
theorem sortKeys_sorted (os : List Key) : ((sortKeys os).map Prod.snd).Pairwise (· ≤ ·) := by
  apply List.pairwise_map.mpr
  have ht (a b c : Key) : keyLe a b = true → keyLe b c = true → keyLe a c = true := by simp [keyLe]; exact fun hab hbc => Fin.le_trans hab hbc
  have htotal (a b : Key) : (keyLe a b || keyLe b a) = true := by simp [keyLe,Fin.le_total]
  exact (List.pairwise_mergeSort ht htotal os).imp (fun h => of_decide_eq_true h)

theorem no_small_build (fs : List F) (os : List Key) (hf : fs.length ≤ 7) (hsize : fs.length+3*os.length ≤ 13) : ¬ Saturates (build fs os) := by
  intro hs
  let k := max os.length 2
  let f := 13-3*k
  have hk : k = 2 ∨ k = 3 ∨ k = 4 := by dsimp [k]; omega
  have hk' : os.length ≤ k := by dsimp [k]; omega
  have hf' : fs.length ≤ f := by dsimp [f,k]; omega
  let fs' := fs ++ List.replicate (f-fs.length) (0:F)
  let os' := os ++ List.replicate (k-os.length) ((0:F),(0:I))
  let os'' := sortKeys os'
  have hs' : Saturates (build fs' os'') := by
    apply build_sat_of_sub (fs:=fs) (os:=os) _ _ hs
    · intro a ha; exact List.mem_append.mpr (Or.inl ha)
    · intro a ha; exact (sortKeys_perm os').mem_iff.mpr (List.mem_append.mpr (Or.inl ha))
  have hflen : fs'.length = f := by dsimp [fs']; simp; omega
  have holen : os''.length = k := by
    have hperm := (sortKeys_perm os').length_eq
    change os''.length = os'.length at hperm
    rw [hperm]
    dsimp [os']; simp; omega
  have hsorted := sortKeys_sorted os'
  have hcases : (fs'.length=7 ∧ (os''.map Prod.snd).length=2) ∨ (fs'.length=4 ∧ (os''.map Prod.snd).length=3) ∨ (fs'.length=1 ∧ (os''.map Prod.snd).length=4) := by
    rw [List.length_map,hflen,holen]
    rcases hk with h|h|h <;> simp [f,h]
  obtain ⟨q,hv,hc⟩ := profile_certificate _ _ hsorted hcases
  exact exclude_by_cap fs' os'' q hv hc hs'

theorem eig_lower (S : List V) (hi : Invariant rotEig S) (hs : Saturates S) : 14 ≤ S.length := by
  let fs := selectedFixed S
  let os := selectedOrbits S
  have hsub := selected_subset S hi
  have hlen := (selected_nodup S).length_le_of_subset hsub
  change (build fs os).length ≤ S.length at hlen
  rw [build_length] at hlen
  have hf : fs.length ≤ 7 := by
    have h := (List.filter_sublist (p:=fun a => decide (fixed a ∈ S)) (l:=List.finRange 7)).length_le
    simpa [fs,selectedFixed] using h
  have hs' : Saturates (build fs os) := saturation_mono hs (subset_selected S hi)
  by_cases h : 14 ≤ S.length
  · exact h
  · have hl : fs.length+3*os.length ≤ 13 := by omega
    exact False.elim (no_small_build fs os hf hl hs')

theorem cart_lower (S : List V) (hi : Invariant rotCart S) (hs : Saturates S) : 14 ≤ S.length := by
  let T := S.map fromCart
  have hit : Invariant rotEig T := by
    intro p hp
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hp
    exact List.mem_map.mpr ⟨rotCart u,hi u hu,from_rot u⟩
  have hst : Saturates T := by
    intro p
    obtain ⟨u,hu,v,hv,hn,t,ht⟩ := hs (toCart p)
    refine ⟨fromCart u,List.mem_map.mpr ⟨u,hu,rfl⟩,fromCart v,List.mem_map.mpr ⟨v,hv,rfl⟩,?_,t,?_⟩
    · intro he
      have he' := congrArg toCart he
      rw [to_from,to_from] at he'
      exact hn he'
    · rw [← from_lerp,ht,from_to]
  have h := eig_lower T hit hst
  simpa [T] using h

theorem exact_minimum : (∃ S : List V, S.Nodup ∧ Invariant rotCart S ∧ Saturates S ∧ S.length = 14) ∧
    (∀ S : List V, S.Nodup → Invariant rotCart S → Saturates S → 14 ≤ S.length) := by
  exact ⟨⟨witness,witness_nodup,witness_rot,witness_sat,witness_size⟩,fun S _ hi hs => cart_lower S hi hs⟩

#print axioms exact_minimum
end RotationSaturation
