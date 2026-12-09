import Scalar39Blocks

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

theorem sum_map_zero (xs : List α) (F : α → Nat) (h:∀ x∈xs,F x=0) : (xs.map F).sum=0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [h x (by simp),ih (fun t ht => h t (by simp [ht]))]

theorem sum_map_modEq (p : Nat) (xs : List α) (F G : α → Nat) (h:∀ x∈xs,F x%p=G x%p) : (xs.map F).sum%p=(xs.map G).sum%p := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons]
    rw [Nat.add_mod,h x (by simp),ih (fun t ht => h t (by simp [ht])),← Nat.add_mod]

theorem sum_range_prefix (n m : Nat) (F : Nat → Nat) (hm:m≤n) (hz:∀ j,m≤j → j<n → F j=0) :
    ((List.range n).map F).sum=((List.range m).map F).sum := by
  have he : List.range n = List.range m ++ List.range' m (n-m) := by
    rw [List.range_eq_range',List.range_eq_range']
    have h := List.range'_append (s:=0) (m:=m) (n:=n-m) (step:=1)
    simpa [show m+(n-m)=n by omega] using h.symm
  have hz' : ((List.range' m (n-m)).map F).sum=0 := by
    apply sum_map_zero
    intro j hj
    obtain ⟨hl,hu⟩ := List.mem_range'_1.mp hj
    exact hz j hl (by omega)
  rw [he,List.map_append,List.sum_append,hz',Nat.add_zero]

theorem Bpow_coeff (b k : Nat) (y : Res) (F : CountRow) (hb:b≤11) :
    Bpow b F k y = ((List.range (min b (k/11)+1)).map fun j => choose b j * F (k-11*j) y).sum := by
  unfold Bpow
  rw [power_weighted _ _ _ _ hb]
  unfold rowSum rowScale
  simp only [List.map_map,Function.comp_apply]
  rw [sum_range_prefix (b+1) (min b (k/11)+1) _ (by omega)]
  · congr 1
    apply List.map_congr_left
    intro j hj
    have hj' := List.mem_range.mp hj
    have h : 11*j≤k := by omega
    simp [shiftRow,h,back_zero]
  · intro j hj hlt
    have h : ¬11*j≤k := by omega
    simp [shiftRow,h]

theorem base_semantics (a : List Nat) (b k : Nat) (y : Res) (hb:b≤11) (hk:k<40) :
    base (lowRows a) b k y.val = Bpow b (counts (labels a).reverse) k y %121 := by
  rw [Bpow_coeff _ _ _ _ hb]
  unfold base
  apply sum_map_modEq
  intro j hj
  have h := (lowRows_correct a).2 (k-11*j) (by omega) y.val y.isLt
  unfold counts
  rw [h]
  calc
    _ = (choose b j%121 * (countAt (labels a).reverse (k-11*j) y.val%121))%121 := by rw [Nat.mul_mod]; simp
    _ = _ := (Nat.mul_mod _ _ _).symm

theorem correction_coeff (x k : Nat) (F : CountRow) (y : Res) : correction x F k y =
    ((List.range 10).map fun i => (choose11[i+1]!/11) * (if i+1≤k then F (k-(i+1)) (back y ((i+1)*x)) else 0)).sum := by
  rfl

theorem col_semantics (a : List Nat) (b x : Nat) (y : Res) (hb:b≤11) (hx:x<11) :
    col (lowRows a) b x y.val = correction x (Bpow (b-1) (counts (labels a).reverse)) 39 y %11 := by
  rw [correction_coeff]
  unfold col
  apply sum_map_modEq
  intro i hi
  have hi' := List.mem_range.mp hi
  have h : i+1≤39 := by omega
  rw [if_pos h]
  dsimp only
  have he : (y.val+110-x*(i+1))%11=(back y ((i+1)*x)).val := by
    unfold back
    have hy := y.isLt
    have hh : x*(i+1)≤100 := Nat.mul_le_mul (show x≤10 by omega) (show i+1≤10 by omega)
    rw [Nat.mul_comm (i+1) x]
    change (y.val+110-x*(i+1))%11=(y.val+11-(x*(i+1))%11)%11
    omega
  rw [he,base_semantics _ _ _ _ (by omega) (by omega)]
  have hmod (v : Nat) : v%121%11=v%11 := by omega
  calc
    _ = (choose11[i+1]!/11%11 * (Bpow (b-1) (counts (labels a).reverse) (39-(i+1)) (back y ((i+1)*x))%11))%11 := by
      rw [Nat.mul_mod,hmod]
    _ = _ := (Nat.mul_mod _ _ _).symm

theorem high_congruences (a hi : List Nat) (hLen:hi.length≤11) (hx:∀ x∈hi,x<11) (y : Res) :
    countAt (highBlocks hi ++ (labels a).reverse) 39 y.val %121 =
    (base (lowRows a) hi.length 39 y.val + 11*(hi.map fun x => col (lowRows a) hi.length x y.val).sum)%121 := by
  let F := counts (labels a).reverse
  have h := high_expansion hi F 39 y
  rw [← expandHigh_counts] at h
  unfold counts at h
  rw [h]
  unfold rowAdd rowScale rowSum
  rw [List.map_map]
  have hb := base_semantics a hi.length 39 y hLen (by decide)
  have hh : (hi.map fun x => col (lowRows a) hi.length x y.val).sum%11 = (hi.map fun x => correction x (Bpow (hi.length-1) F) 39 y).sum%11 := by
    apply sum_map_modEq
    intro x hmem
    rw [col_semantics a hi.length x y hLen (hx x hmem),Nat.mod_mod]
  change (Bpow hi.length F 39 y+11*(hi.map fun x => correction x (Bpow (hi.length-1) F) 39 y).sum)%121 = _
  change base (lowRows a) hi.length 39 y.val = Bpow hi.length F 39 y%121 at hb
  rw [hb]
  omega

theorem counts_perm {xs ys : List Nat} (h:xs.Perm ys) : counts xs=counts ys := by
  induction h with
  | nil => rfl
  | cons x h ih => rw [counts_cons,counts_cons,ih]
  | swap x y l =>
    simp only [counts_cons,shift_add,shift_comm 1 x 1 y]
    funext k r
    simp [rowAdd,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
  | trans p q hp hq => exact hp.trans hq

theorem labels_aux (a : List Nat) (s : Nat) : ((a.zipIdx s).flatMap fun (c,x) => List.replicate c x)=highLabels s a := by
  induction a generalizing s with
  | nil => rfl
  | cons c cs ih => simp [List.zipIdx_cons,List.flatMap_cons,highLabels,ih]

theorem labels_eq (a : List Nat) : labels a = highLabels 0 a := labels_aux a 0

theorem labels_count (a : List Nat) (x : Nat) : (labels a).count x=a.getD x 0 := by
  rw [labels_eq,highLabels_count]; simp

theorem highBlocks_count (hi : List Nat) (x : Nat) : (highBlocks hi).count x=11*hi.count x := by
  induction hi with
  | nil => rfl
  | cons y ys ih =>
    simp only [highBlocks,List.flatMap_cons,List.count_append,List.count_replicate,List.count_cons]
    rw [← highBlocks,ih]
    by_cases h : y=x <;> simp [h,Nat.mul_add,Nat.add_comm]

theorem build_length (a hi : List Nat) : (build a hi).length=a.length := by simp [build]

theorem getD_build (a hi : List Nat) (x : Nat) (hx:x<a.length) :
    (build a hi).getD x 0 = a.getD x 0+11*hi.count x := by
  simp [build,List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hx,List.getElem?_zipIdx,hx]

theorem labels_build_perm (a hi : List Nat) (ha:a.length=11) (hh:∀ x∈hi,x<11) :
    (labels (build a hi)).Perm (highBlocks hi ++ (labels a).reverse) := by
  apply List.perm_iff_count.mpr
  intro x
  rw [labels_count,List.count_append,highBlocks_count,List.count_reverse,labels_count]
  by_cases hx : x<11
  · rw [getD_build _ _ _ (by omega)]; omega
  · have hnot:x∉hi := fun h => hx (hh x h)
    have hcount:hi.count x=0 := List.count_eq_zero.mpr hnot
    have h1 : x≥(build a hi).length := by rw [build_length,ha]; omega
    have h2 : x≥a.length := by omega
    simp [hcount,List.getD_eq_getElem?_getD,List.getElem?_eq_none h1,List.getElem?_eq_none h2]

theorem profile_congruences (a hi : List Nat) (ha:a.length=11) (hb:hi.length≤11) (hh:∀ x∈hi,x<11)
    (hU : ∀ y<11,countAt (labels (build a hi)) 39 y=target) :
    ∀ y,1≤y → y≤5 → (base (lowRows a) hi.length 39 y + 11*(hi.map fun x => col (lowRows a) hi.length x y).sum)%121=target%121 := by
  intro y hl hu
  have he := high_congruences a hi hb hh ⟨y,by omega⟩
  have hc := congrFun (congrFun (counts_perm (labels_build_perm a hi ha hh)) 39) ⟨y,by omega⟩
  change countAt (labels (build a hi)) 39 y = countAt (highBlocks hi ++ (labels a).reverse) 39 y at hc
  rw [← hc,hU y (by omega)] at he
  exact he.symm

#print axioms base_semantics
#print axioms col_semantics
#print axioms high_congruences
#print axioms labels_build_perm
#print axioms profile_congruences
end Scalar39Agent50
