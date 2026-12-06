import R32LiftCertAgent49
namespace R32Agent49
set_option maxHeartbeats 1000000

def labelsFrom (n : List Nat) (k : Nat) : List Nat := n.zipIdx k |>.flatMap (fun (c,i) => List.replicate c i)

theorem labelsFrom_count (n : List Nat) (k i : Nat) : (labelsFrom n k).count i = if k≤i then n.getD (i-k) 0 else 0 := by
  induction n generalizing k with
  | nil => simp [labelsFrom]
  | cons c n ih =>
    simp only [labelsFrom,List.zipIdx_cons,List.flatMap_cons,List.count_append,List.count_replicate]
    change (if k==i then c else 0)+(labelsFrom n (k+1)).count i = _
    rw [ih]
    by_cases h : k=i
    · subst k; simp; omega
    · by_cases h' : k<i
      · have hk : k≤i := by omega
        have hk' : k+1≤i := by omega
        have he : i-k=(i-(k+1))+1 := by omega
        simp [h,hk,hk',he]
      · have hk : ¬ k≤i := by omega
        have hk' : ¬ k+1≤i := by omega
        simp [h,hk,hk']

theorem labels_count (n : List Nat) (i : Nat) : (labels n).count i=n.getD i 0 := by
  simpa [labelsFrom,labels] using labelsFrom_count n 0 i

theorem labels_mem_bounds (n : List Nat) (i : Nat) (h:i∈labels n) : i<n.length ∧ n.getD i 0≠0 := by
  have hcnt : 0<(labels n).count i := List.count_pos_iff.mpr h
  rw [labels_count] at hcnt
  have hlt : i<n.length := by
    by_cases hn : i<n.length
    · exact hn
    · have he : n[i]?=none := List.getElem?_eq_none (by omega)
      rw [List.getD_eq_getElem?_getD,he] at hcnt
      simp at hcnt
  exact ⟨hlt,by omega⟩

def liftC (cyc : Bool) : Nat := if cyc then cofactor else 14544636039226909

theorem liftC_div (cyc : Bool) : (49:Int)∣42*(liftC cyc:Int) := by cases cyc <;> decide

theorem lift_cond_arith (cyc : Bool) (y : Nat) :
  ((ordD cyc:Int)*sumN (liftC cyc) (fun t => 42*(t:Int)+(y:Int))) %49 = (totalN/42*((y:Int)%7))%49 := by
  rw [sumN_add,sumN_mul,sumN_const]
  cases cyc with
  | false =>
    change (3*(42*sumN (2*7272318019613454+1) (fun t => (t:Int)) + ((14544636039226909:Nat):Int)*(y:Int)))%49=(43633908117680727*((y:Int)%7))%49
    rw [sumN_odd]
    omega
  | true =>
    change (1*(42*sumN (2*21816954058840363+1) (fun t => (t:Int)) + ((43633908117680727:Nat):Int)*(y:Int)))%49=(43633908117680727*((y:Int)%7))%49
    rw [sumN_odd]
    omega

-- The actual exact-sum bijectivity in either finite abelian primary type
-- implies the two arithmetic conditions used in the lift certificate.
-- No sorting or extra first-moment assumptions are needed.
theorem lift_from_actual (cyc : Bool) (b : List Int) (a c : Nat → Int)
    (hb : b∈signedCensus)
    (hlabels : ((List.range 64).map (fun j=>residueNat 42 (a j))).Perm (labels (sign42 b)))
    (hp : PerfectPair a c (List.range 64) 42 (liftC cyc) (ordD cyc)) : b∈liftedProfiles := by
  let n := sign42 b
  let xs := List.range 64
  let q := fun j=>residueNat 42 (a j)
  let S := fibreSum xs q a
  have hn : n.length=42 := by simp [n,sign42]
  have hq : ∀ j∈xs,q j<n.length ∧ n.getD (q j) 0≠0 := by
    intro j hj
    exact labels_mem_bounds n (q j) (hlabels.mem_iff.mp (List.mem_map.mpr ⟨j,hj,rfl⟩))
  have hl : ∀ j∈xs,a j%42=(q j:Int) := fun j _=>(residueNat_correct 42 (by decide) (a j)).symm
  apply final_lift_classification b S hb
  · intro i hi
    have hq7 : ∀ j∈xs,a j%7=(q j:Int)%7 := by
      intro j hj
      have he := congrArg (fun z:Int=>z%7) (hl j hj)
      rw [Int.emod_emod_of_dvd _ (by decide : (7:Int)∣42)] at he
      exact he
    have hc : (xs.map q).count i=n.getD i 0 := by
      have he := hlabels.count_eq i
      rw [labels_count] at he
      exact he
    have h := fibreSum_mod n xs q a i 7 hq7 hc
    change S i%7=(n.getD i 0*(i:Int))%7 at h
    rw [h,low,Int.mul_emod,Int.mul_emod (n.getD i 0 : Int) ((i:Int)%7),Int.emod_emod]
  · intro y hy
    have h := weighted_profile n xs q a y List.nodup_range (by omega) hq hlabels.symm
    rw [hn] at h
    change sumN 42 (fun i=>entry (incMat n) y i*S i)%49=_
    rw [← h]
    exact (perfectPair_cond_x a c q xs 42 (liftC cyc) (ordD cyc) y 49 hy (liftC_div cyc) hl hp).trans (lift_cond_arith cyc y)

#print axioms lift_from_actual
end R32Agent49
