import Scalar39Operators

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

def Bstep (F : CountRow) : CountRow := rowAdd F (shiftRow 11 0 F)
def Bpow (n : Nat) (F : CountRow) : CountRow := powerRow 11 0 n F

def correction (x : Nat) (F : CountRow) : CountRow := rowSum ((List.range 10).map fun i =>
  rowScale (choose11[i+1]!/11) (shiftRow (i+1) ((i+1)*x) F))

def block (x : Nat) (F : CountRow) : CountRow := powerRow 1 x 11 F

theorem one_scale (F : CountRow) : rowScale 1 F=F := by funext k y; simp [rowScale]
theorem nested_scale (a b : Nat) (F : CountRow) : rowScale a (rowScale b F)=rowScale (a*b) F := by funext k y; simp [rowScale,Nat.mul_assoc]
theorem scale_add (a : Nat) (F G : CountRow) : rowScale a (rowAdd F G)=rowAdd (rowScale a F) (rowScale a G) := by funext k y; simp [rowScale,rowAdd,Nat.mul_add]

theorem choose11_eq (j : Nat) (hj:j≤11) : choose 11 j=choose11[j]! :=
  (show ∀ j:Fin 12,choose 11 j.val=choose11[j.val]! by decide +kernel) ⟨j,by omega⟩

theorem choose11_middle (i : Nat) (hi:i<10) : choose 11 (i+1)=11*(choose11[i+1]!/11) :=
  (show ∀ i:Fin 10,choose 11 (i.val+1)=11*(choose11[i.val+1]!/11) by decide +kernel) ⟨i,hi⟩

theorem shift_multiple (d z : Nat) (F : CountRow) : shiftRow d (11*z) F=shiftRow d 0 F := by
  funext k y
  simp [shiftRow,back,Nat.mul_mod]

theorem block_expansion (x : Nat) (F : CountRow) : block x F = rowAdd (Bstep F) (rowScale 11 (correction x F)) := by
  unfold block
  rw [power_weighted _ _ _ _ (by decide)]
  rw [show List.range (11+1)=[0]++(List.range 10).map (·+1)++[11] by decide]
  simp only [List.map_append,rowSum_append,List.map_map]
  have hm : rowSum ((List.range 10).map ((fun j => rowScale (choose 11 j) (shiftRow (1*j) (x*j) F)) ∘ (·+1))) = rowScale 11 (correction x F) := by
    unfold correction
    rw [← sum_rowScale]
    congr 1
    apply List.map_congr_left
    intro i hi
    simp only [Function.comp_apply,Nat.one_mul,nested_scale,Nat.mul_comm x]
    rw [choose11_middle i (List.mem_range.mp hi)]
  rw [hm]
  simp [Bstep,rowSum,rowScale,rowAdd,shift_zero,show choose 11 0=1 by decide,show choose 11 11=1 by decide,Nat.mul_comm x 11,shift_multiple,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
  funext k y
  simp [rowSum,rowScale,rowAdd,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]

theorem correction_add (x : Nat) (F G : CountRow) : correction x (rowAdd F G)=rowAdd (correction x F) (correction x G) := by
  unfold correction
  simp only [shift_add,scale_add,sum_rowAdd]

theorem correction_scale (x c : Nat) (F : CountRow) : correction x (rowScale c F)=rowScale c (correction x F) := by
  unfold correction
  rw [← sum_rowScale]
  congr 1
  apply List.map_congr_left
  intro i hi
  rw [shift_scale,nested_scale,nested_scale,Nat.mul_comm c]

theorem correction_shift (x d z : Nat) (F : CountRow) : shiftRow d z (correction x F)=correction x (shiftRow d z F) := by
  unfold correction
  rw [shift_sum,List.map_map]
  congr 1
  apply List.map_congr_left
  intro i hi
  simp only [Function.comp_apply,shift_scale,shift_comm d z]

theorem bstep_correction (x : Nat) (F : CountRow) : Bstep (correction x F)=correction x (Bstep F) := by
  unfold Bstep
  rw [correction_add,correction_shift]

theorem bstep_sum (xs : List α) (F : α → CountRow) : Bstep (rowSum (xs.map F))=rowSum (xs.map fun x => Bstep (F x)) := by
  unfold Bstep
  rw [shift_sum,List.map_map,sum_rowAdd]
  rfl

theorem Bpow_succ (n : Nat) (F : CountRow) : Bpow (n+1) F=Bstep (Bpow n F) := power_succ 11 0 n F

theorem bstep_old_corrections (hi : List Nat) (F : CountRow) :
    Bstep (rowSum (hi.map fun x => correction x (Bpow (hi.length-1) F))) =
      rowSum (hi.map fun x => correction x (Bpow hi.length F)) := by
  rw [bstep_sum]
  congr 1
  apply List.map_congr_left
  intro x hx
  rw [bstep_correction,← Bpow_succ,show hi.length-1+1=hi.length by
    have h := List.length_pos_of_mem hx; omega]

def expandHigh : List Nat → CountRow → CountRow
  | [], F => F
  | x::xs, F => block x (expandHigh xs F)

def highBlocks (xs : List Nat) : List Nat := xs.flatMap (fun x => List.replicate 11 x)

theorem expandHigh_counts (hi a : List Nat) : counts (highBlocks hi ++ a)=expandHigh hi (counts a) := by
  induction hi with
  | nil => rfl
  | cons x xs ih =>
    simp only [highBlocks,List.flatMap_cons,List.append_assoc,expandHigh,block]
    rw [counts_repeat,← highBlocks,ih]

-- Modulo 121 the product of two correction terms, each divisible by 11,
-- vanishes. The proof uses only exact indexed choices and integer identities.
theorem high_expansion (hi : List Nat) (F : CountRow) :
    rowModEq 121 (expandHigh hi F)
      (rowAdd (Bpow hi.length F) (rowScale 11 (rowSum (hi.map fun x => correction x (Bpow (hi.length-1) F))))) := by
  induction hi with
  | nil =>
    intro k y
    simp [expandHigh,Bpow,power_zero,rowAdd,rowScale,rowSum]
  | cons x xs ih =>
    let A := Bpow xs.length F
    let H := rowSum (xs.map fun x => correction x (Bpow (xs.length-1) F))
    have he := power_modEq 121 1 x 11 _ _ ih
    intro k y
    change block x (expandHigh xs F) k y %121 = _
    rw [show block x (expandHigh xs F) k y %121 = block x (rowAdd A (rowScale 11 H)) k y%121 from he k y]
    rw [block_expansion,correction_add,correction_scale]
    have hB : Bstep (rowAdd A (rowScale 11 H)) = rowAdd (Bstep A) (rowScale 11 (Bstep H)) := by
      unfold Bstep; rw [shift_add,shift_scale]
      funext k y; simp [rowAdd,rowScale,Nat.mul_add]; omega
    rw [hB]
    have hH : Bstep H = rowSum (xs.map fun x => correction x A) := bstep_old_corrections xs F
    rw [hH]
    simp only [List.length_cons,show xs.length+1-1=xs.length by omega,List.map_cons,rowSum_cons,Bpow_succ]
    unfold A
    simp only [rowAdd,rowScale,Nat.mul_add]
    omega

#print axioms block_expansion
#print axioms expandHigh_counts
#print axioms high_expansion
end Scalar39Agent50
