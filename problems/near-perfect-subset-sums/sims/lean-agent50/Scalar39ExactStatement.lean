import Scalar39Theorem

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

/-- Truncated exact Pascal recurrence: no modular arithmetic. -/
def exactPascalStep (a : Array Nat) : Array Nat := Array.ofFn fun i : Fin 40 => a[i.val]!+(if i.val=0 then 0 else a[i.val-1]!)
def exactPascalRow : Nat → Array Nat
  | 0 => pascalInitial
  | n+1 => exactPascalStep (exactPascalRow n)

theorem indexedSums_length (xs : List Nat) (k : Nat) (hk:k<40) : (indexedSums xs k).length=(exactPascalRow xs.length)[k]! := by
  induction xs generalizing k with
  | nil => by_cases h:k=0 <;> simp [indexedSums,exactPascalRow,pascalInitial,h,hk]
  | cons x xs ih =>
    rw [List.length_cons,exactPascalRow,show (exactPascalStep (exactPascalRow xs.length))[k]! = (exactPascalRow xs.length)[k]! + (if k=0 then 0 else (exactPascalRow xs.length)[k-1]!) by simp [exactPascalStep,hk]]
    by_cases h:k=0
    · subst k; simpa [indexedSums] using ih 0 (by decide)
    · simp [indexedSums,h,ih k hk,ih (k-1) (by omega)]

theorem exact_count78_39 : (exactPascalRow 78)[39]! = 11*target := by decide +kernel

/-- Uniformity with no prespecified numerical target. -/
def Uniform39 (xs : List Nat) : Prop := ∀ y<11,countAt xs 39 y=countAt xs 39 0

theorem uniform39_target (xs : List Nat) (hm:xs.length=78) (hU:Uniform39 xs) : ∀ y<11,countAt xs 39 y=target := by
  have hsum := profile_sum (indexedSums xs 39) (indexedSums_bound xs 39)
  have he : profile (indexedSums xs 39) = (List.range 11).map (fun _ => countAt xs 39 0) := by
    unfold profile
    apply List.map_congr_left
    intro y hy
    exact hU y (List.mem_range.mp hy)
  rw [he,indexedSums_length xs 39 (by decide),hm,exact_count78_39] at hsum
  have hconstant : ((List.range 11).map (fun _ => countAt xs 39 0)).sum = 11*countAt xs 39 0 := by
    rw [show List.range 11=[0,1,2,3,4,5,6,7,8,9,10] by decide]
    simp only [List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
    omega
  rw [hconstant] at hsum
  intro y hy
  have h0 := hU y hy
  omega

def fullCycles : List Nat := labels (List.replicate 11 7)

theorem fullCycles_count (y : Nat) (hy:y<11) : fullCycles.count y=7 := by
  rw [fullCycles,labels_count]
  simp only [List.getD_eq_getElem?_getD,List.getElem?_replicate,if_pos hy,Option.getD_some]

theorem fullCycles_valid : ∀ y∈fullCycles,y<11 := by
  intro y hy
  by_cases hn : y<11
  · exact hn
  · exfalso
    have h : fullCycles.count y=0 := by
      rw [fullCycles,labels_count]
      simp only [List.getD_eq_getElem?_getD,List.getElem?_replicate,if_neg hn,Option.getD_none]
    have hp := List.count_pos_iff.mpr hy
    omega

theorem fullCycles_translate_perm (t : Nat) : (fullCycles.map (affine 1 t)).Perm fullCycles := by
  apply List.perm_iff_count.mpr
  intro y
  by_cases hy:y<11
  · obtain ⟨a,ha,he⟩ := affine_surj 1 t y (by decide) (by decide) hy
    rw [← he,affine_count fullCycles 1 t a (by decide) (by decide) ha fullCycles_valid,fullCycles_count a ha,he,fullCycles_count y hy]
  · have h1 : y∉fullCycles.map (affine 1 t) := fun h => hy (affine_valid fullCycles 1 t y h)
    have h2 : y∉fullCycles := fun h => hy (fullCycles_valid y h)
    rw [List.count_eq_zero.mpr h1,List.count_eq_zero.mpr h2]

theorem cycle_uniform (k : Nat) (hk:k%11≠0) (y : Nat) (hy:y<11) : countAt fullCycles k y=countAt fullCycles k 0 := by
  obtain ⟨t,ht,he⟩ := affine_surj (k%11) 0 y (by omega) (Nat.mod_lt _ (by decide)) hy
  have hshift : affine 1 (k*t) 0=y := by
    simpa [affine,Nat.mod_mul_mod] using he
  have hp := congrFun (congrFun (counts_perm (fullCycles_translate_perm t)) k) ⟨y,hy⟩
  change countAt (fullCycles.map (affine 1 t)) k y=countAt fullCycles k y at hp
  unfold countAt at hp
  rw [affine_sums,← hshift,affine_count _ _ _ _ (by decide) (by decide) (by decide) (indexedSums_bound fullCycles k)] at hp
  rw [hshift] at hp
  exact hp.symm

theorem balanced_uniform39 (xs : List Nat) (hv:∀ a∈xs,a<11) (c : Nat) (hc:c<11)
    (h:∀ x<11,xs.count x=(if x=c then 8 else 7)) : Uniform39 xs := by
  have hp : xs.Perm (c::fullCycles) := by
    apply List.perm_iff_count.mpr
    intro y
    by_cases hy:y<11
    · rw [h y hy,List.count_cons,fullCycles_count y hy]
      by_cases he:y=c
      · subst y; simp
      · simp [he,Ne.symm he]
    · have h1 : y∉xs := fun hh => hy (hv y hh)
      have h2 : y∉c::fullCycles := by
        intro hh
        rcases List.mem_cons.mp hh with he|he
        · exact hy (he ▸ hc)
        · exact hy (fullCycles_valid y he)
      rw [List.count_eq_zero.mpr h1,List.count_eq_zero.mpr h2]
  intro y hy
  have h1 := congrFun (congrFun (counts_perm hp) 39) ⟨y,hy⟩
  have h0 := congrFun (congrFun (counts_perm hp) 39) ⟨0,by decide⟩
  change countAt xs 39 y=countAt (c::fullCycles) 39 y at h1
  change countAt xs 39 0=countAt (c::fullCycles) 39 0 at h0
  rw [h1,h0,countAt_step _ _ _ _ hy,countAt_step _ _ _ _ (by decide)]
  simp only [show (39:Nat)≠0 by decide,ite_false,show (39:Nat)-1=38 by decide]
  rw [cycle_uniform 39 (by decide) y hy,cycle_uniform 38 (by decide) _ (Nat.mod_lt _ (by decide)),cycle_uniform 38 (by decide) _ (Nat.mod_lt _ (by decide))]

/-- Complete classification of the uniform 39-subset-sum lists of length 78 in C11. -/
theorem scalar39_uniform_iff (xs : List Nat) (hm:xs.length=78) (hv:∀ a∈xs,a<11) :
    Uniform39 xs ↔ ∃ c<11,∀ x<11,xs.count x=(if x=c then 8 else 7) := by
  constructor
  · intro hU; exact scalar39_uniform xs hm hv (uniform39_target xs hm hU)
  · rintro ⟨c,hc,h⟩; exact balanced_uniform39 xs hv c hc h

#print axioms indexedSums_length
#print axioms exact_count78_39
#print axioms uniform39_target
#print axioms cycle_uniform
#print axioms scalar39_uniform_iff
end Scalar39Agent50
