import R32OrdinaryRowCertAgent49
import R32OrdinaryMaskCertAgent49
namespace R32Agent49
set_option maxHeartbeats 1000000

def modPairAdd (M D : Int) (x y : Int × Int) : Int × Int := ((x.1+y.1)%M,(x.2+y.2)%D)

def pairSums (M D : Int) (xs : List (Int × Int)) (k : Nat) : List (Int × Int) :=
  match xs,k with
  | _,0 => [(0,0)]
  | [],_+1 => []
  | x::xs,k+1 => pairSums M D xs (k+1) ++ (pairSums M D xs k).map (modPairAdd M D x)

theorem modPairAdd_swap (M D : Int) (x y z : Int × Int) :
    modPairAdd M D x (modPairAdd M D y z) = modPairAdd M D y (modPairAdd M D x z) := by
  apply Prod.ext <;> simp only [modPairAdd, Int.add_emod_emod] <;> congr 1 <;> ac_rfl

theorem pairSum_cons (a b : Nat → Int) (m C d i : Nat) (s : List Nat) :
    pairSum a b m C d (i::s) = modPairAdd ((m:Int)*(C:Int)) (d:Int) (a i,b i) (pairSum a b m C d s) := by
  apply Prod.ext <;> simp only [pairSum,modPairAdd,isum] <;> rw [Int.add_emod] <;> simp

theorem pairSum_list (a b : Nat → Int) (m C d : Nat) (xs : List Nat) (k : Nat) :
    (choices xs k).map (pairSum a b m C d) = pairSums ((m:Int)*(C:Int)) (d:Int) (xs.map (fun j => (a j,b j))) k := by
  induction xs generalizing k with
  | nil => cases k <;> simp [choices,pairSums,pairSum,isum]
  | cons x xs ih =>
    cases k with
    | zero => simp [choices,pairSums,pairSum,isum]
    | succ k =>
      simp only [choices,pairSums,List.map_cons,List.map_append,List.map_map,Function.comp_def]
      rw [ih]
      congr 1
      rw [← ih,List.map_map]
      apply List.map_congr_left
      intro s _
      exact pairSum_cons a b m C d x s

theorem pairSums_perm (M D : Int) {xs ys : List (Int × Int)} (h : xs.Perm ys) (k : Nat) :
    (pairSums M D xs k).Perm (pairSums M D ys k) := by
  induction h generalizing k with
  | nil => exact List.Perm.refl _
  | cons x h ih =>
    cases k with
    | zero => exact List.Perm.refl _
    | succ k => exact (ih (k+1)).append ((ih k).map (modPairAdd M D x))
  | swap x y xs =>
    cases k with
    | zero => exact List.Perm.refl _
    | succ k =>
      cases k with
      | zero =>
        simp only [pairSums,List.map_singleton]
        simp only [List.append_assoc]
        exact List.Perm.append_left _ (List.Perm.swap _ _ _)
      | succ k =>
        simp only [pairSums,List.map_append,List.map_map,Function.comp_def]
        have he : (pairSums M D xs k).map (fun z => modPairAdd M D y (modPairAdd M D x z)) =
          (pairSums M D xs k).map (fun z => modPairAdd M D x (modPairAdd M D y z)) := by
            apply List.map_congr_left
            intro z _
            exact modPairAdd_swap M D y x z
        rw [he]
        simp only [List.append_assoc]
        apply List.Perm.append_left
        rw [← List.append_assoc, ← List.append_assoc]
        exact List.Perm.append_right _ List.perm_append_comm
  | trans h₁ h₂ ih₁ ih₂ => exact (ih₁ k).trans (ih₂ k)

theorem perfectPair_perm_values (a b a' b' : Nat → Int) (xs ys : List Nat) (m C d : Nat)
    (hp : (xs.map (fun j => (a j,b j))).Perm (ys.map (fun j => (a' j,b' j))))
    (h : PerfectPair a b xs m C d) : PerfectPair a' b' ys m C d := by
  unfold PerfectPair at h ⊢
  rw [pairSum_list] at h ⊢
  exact (pairSums_perm _ _ hp 32).symm.trans h

theorem ordinary_c21_impossible (cyc : Bool) (a b : Nat → Int)
    (hlabels : ((List.range 64).map (fun j => residueNat 21 (a j))).Perm (labels ordinaryN)) :
    ¬ PerfectPair a b (List.range 64) 21 (ordC cyc) (ordD cyc) := by
  intro hperfect
  obtain ⟨ys,hperm,he⟩ := lift_map_perm (fun j => residueNat 21 (a j)) _ _ hlabels
  have hlen : ys.length = 64 := by simpa using hperm.length_eq.symm
  let a' := fun j => a (ys.getD j 0)
  let b' := fun j => b (ys.getD j 0)
  have hmap : (List.range 64).map (fun j => ys.getD j 0) = ys := by
    simpa [hlen] using range_getD ys
  have hv : ((List.range 64).map (fun j => (a j,b j))).Perm ((List.range 64).map (fun j => (a' j,b' j))) := by
    change ((List.range 64).map (fun j => (a j,b j))).Perm ((List.range 64).map (fun j => (a (ys.getD j 0), b (ys.getD j 0))))
    have hh := hperm.map (fun j => (a j,b j))
    rw [← hmap, List.map_map] at hh
    exact hh
  have hp := perfectPair_perm_values a b a' b' _ _ _ _ _ hv hperfect
  have hsort : (List.range 64).map (fun j => residueNat 21 (a' j)) = labels ordinaryN := by
    have hh := congrArg (List.map (fun j => residueNat 21 (a j))) hmap
    rw [List.map_map] at hh
    exact hh.trans he
  have hlabel : ∀ j < 64, a' j %21 = (qlabel ordinaryN j:Int) := by
    intro j hj
    have hh := congrArg (fun ls : List Nat => ls[j]?) hsort
    rw [List.getElem?_map,List.getElem?_range hj] at hh
    have he' : (labels ordinaryN).getD j 0 = residueNat 21 (a' j) := by
      rw [List.getD_eq_getElem?_getD, ← hh]
      rfl
    rw [qlabel,he',residueNat_correct _ (by decide)]
    rfl
  exact ordinary_packing_impossible cyc a' b' ord_row_certificate ord_mask_certificate hlabel hp

#print axioms ordinary_c21_impossible
end R32Agent49
