import R32Agent49
open R32Agent49
namespace Packed39Agent58
set_option maxHeartbeats 1000000
set_option maxRecDepth 100000

-- Adapted from A49's proved packed arithmetic; 80 bits per count for up to 78 occurrences.
def radix : Nat := 2^80

def packB : List Nat → Nat
  | [] => 0
  | a::as => a+radix*packB as

theorem pack_append (as bs : List Nat) : packB (as++bs)=packB as+radix^as.length*packB bs := by
  induction as with
  | nil => simp [packB]
  | cons a as ih =>
    simp only [List.cons_append,packB,List.length_cons,ih,Nat.pow_succ',Nat.mul_add,Nat.mul_assoc]
    ac_rfl

theorem pack_bound (as : List Nat) (h : ∀ a∈as,a<radix) : packB as < radix^as.length := by
  induction as with
  | nil => decide
  | cons a as ih =>
    have ha := h a (by simp)
    have hb := ih (fun x hx=>h x (by simp [hx]))
    have he : packB as+1 ≤ radix^as.length := by omega
    have hm := Nat.mul_le_mul_left radix he
    simp only [packB,List.length_cons,Nat.pow_succ',Nat.mul_add,Nat.mul_one] at *
    omega

theorem pack_split (as : List Nat) (h : ∀ a∈as,a<radix) (k : Nat) (hk:k≤as.length) :
    packB (as.take k)=packB as%radix^k ∧ packB (as.drop k)=packB as/radix^k := by
  have hp := pack_append (as.take k) (as.drop k)
  rw [List.take_append_drop,List.length_take,Nat.min_eq_left hk] at hp
  have hb := pack_bound (as.take k) (fun a ha=>h a (List.mem_of_mem_take ha))
  rw [List.length_take,Nat.min_eq_left hk] at hb
  constructor
  · rw [hp,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hb]
  · rw [hp,Nat.add_mul_div_left _ _ (Nat.pow_pos (by decide : 0<radix)),Nat.div_eq_of_lt hb,Nat.zero_add]

def packedRotate (m x a : Nat) : Nat :=
  let k := m-x%m
  a/radix^k+radix^(x%m)*(a%radix^k)

theorem pack_rotate (m x : Nat) (as : List Nat) (hm:0<m) (hlen:as.length=m) (h:∀ a∈as,a<radix) :
    packB (rotate m x as)=packedRotate m x (packB as) := by
  unfold rotate packedRotate
  rw [pack_append,List.length_drop,hlen]
  have he : m-(m-x%m)=x%m := by have hx:=Nat.mod_lt x hm; omega
  rw [he]
  obtain ⟨h1,h2⟩:=pack_split as h (m-x%m) (by omega)
  rw [h1,h2]

theorem pack_zip_add (as bs : List Nat) (h:as.length=bs.length) :
    packB (List.zipWith (·+·) as bs)=packB as+packB bs := by
  induction as generalizing bs with
  | nil => cases bs <;> simp_all [packB]
  | cons a as ih =>
    cases bs with
    | nil => simp at h
    | cons b bs =>
      simp only [List.length_cons,Nat.succ.injEq] at h
      simp only [List.zipWith_cons_cons,packB,ih bs h,Nat.mul_add]
      ac_rfl

theorem pack_row_zero (m : Nat) : packB (zeroRow m)=0 := by
  unfold zeroRow row
  generalize List.range m = xs
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [packB,ih]

theorem pack_row_one (m : Nat) (hm:0<m) : packB (oneRow m)=1 := by
  have he : m=(m-1)+1 := by omega
  unfold oneRow row
  rw [he,List.range_succ_eq_map]
  simp only [List.map_cons,List.map_map,Function.comp_def,packB]
  have hz : packB (List.map (fun x=>if x+1=0 then 1 else 0) (List.range (m-1)))=0 := by
    simp only [Nat.succ_ne_zero,ite_false]
    exact pack_row_zero (m-1)
  rw [hz]; simp

theorem countCoeff_bound (m : Nat) (xs : List Nat) (k y : Nat) : countCoeff m xs k y ≤ 2^xs.length := by
  induction xs generalizing k y with
  | nil => cases k <;> simp [countCoeff] <;> split <;> decide
  | cons x xs ih =>
    cases k with
    | zero => simp only [countCoeff]; split <;> simp [Nat.one_le_pow]
    | succ k =>
      simp only [countCoeff,List.length_cons,Nat.pow_succ]
      have h1 := ih (k+1) y; have h2 := ih k (shift m x y)
      omega

theorem row_coeff_bound (m : Nat) (xs : List Nat) (k : Nat) (h:xs.length≤78) :
    ∀ a∈row m (countCoeff m xs k), a<radix := by
  intro a ha
  obtain ⟨y,_,rfl⟩:=List.mem_map.mp ha
  have hc := countCoeff_bound m xs k y
  have hb : (2:Nat)^xs.length≤2^78 := Nat.pow_le_pow_right (by decide) h
  unfold radix; omega

def packedTab (m R : Nat) : List Nat → List Nat
  | [] => 1::List.replicate R 0
  | x::xs => let t:=packedTab m R xs
             1::List.zipWith (fun a b => a+packedRotate m x b) t.tail t

theorem packedTab_get (m R : Nat) (xs : List Nat) (k : Nat) (hk:k≤R) (hm:0<m) (hlen:xs.length≤78) :
    (packedTab m R xs)[k]?=some (packB (row m (countCoeff m xs k))) := by
  induction xs generalizing k with
  | nil =>
    cases k with
    | zero => simpa [packedTab,countCoeff,oneRow] using (pack_row_one m hm).symm
    | succ k =>
      change (packedTab m R [])[k+1]?=some (packB (zeroRow m))
      simp [packedTab,pack_row_zero,List.getElem?_replicate_of_lt (show k<R by omega)]
  | cons x xs ih =>
    have hh : xs.length≤78 := by simp at hlen; omega
    cases k with
    | zero => simpa [packedTab,countCoeff,oneRow] using (pack_row_one m hm).symm
    | succ k =>
      simp only [packedTab,List.getElem?_cons_succ,List.getElem?_zipWith,List.getElem?_tail]
      rw [ih (k+1) hk hh,ih k (by omega) hh]
      simp only [Option.some.injEq]
      rw [← pack_rotate m x _ hm (by simp [row]) (row_coeff_bound _ _ _ hh)]
      rw [← pack_zip_add _ _ (by simp [rotate,row]),rotate_row _ _ _ hm,row_zip]
      rfl

def unpackDigit (a j : Nat) : Nat := (a/radix^j)%radix

theorem pack_digit (as : List Nat) (h:∀ a∈as,a<radix) (j : Nat) (hj:j<as.length) :
    unpackDigit (packB as) j=as.getD j 0 := by
  induction as generalizing j with
  | nil => simp at hj
  | cons a as ih =>
    have ha:=h a (by simp)
    cases j with
    | zero => simp [unpackDigit,packB,Nat.mod_eq_of_lt ha]
    | succ j =>
      have hh := ih (fun b hb=>h b (by simp [hb])) j (by simp at hj; omega)
      unfold unpackDigit at hh ⊢
      rw [Nat.pow_succ',← Nat.div_div_eq_div_mul,packB,Nat.add_mul_div_left _ _ (by decide : 0<radix),Nat.div_eq_of_lt ha,Nat.zero_add,hh]
      rfl


-- Direct deletion (recompute the polynomial of all the other occurrences).
def packedColumn (m r i : Nat) (xs : List Nat) : List Nat :=
  let a := packedRotate m i ((packedTab m r (xs.erase i)).getD r 0)
  row m (fun y => unpackDigit a y)

theorem packedColumn_correct (m r i y : Nat) (xs : List Nat)
    (hm:0<m) (hy:y<m) (hlen:xs.length≤78) :
    (packedColumn m r i xs).getD y 0 = countCoeff m (xs.erase i) r (shift m i y) := by
  have hl : (xs.erase i).length ≤ 78 := Nat.le_trans (List.length_erase_le) hlen
  have ht := packedTab_get m r (xs.erase i) r (by omega) hm hl
  unfold packedColumn
  rw [List.getD_eq_getElem?_getD, row_get _ _ _ hy, Option.getD_some]
  rw [List.getD_eq_getElem?_getD,ht,Option.getD_some]
  rw [← pack_rotate _ _ _ hm (by simp [row]) (row_coeff_bound _ _ _ hl),rotate_row _ _ _ hm]
  have hb : ∀ a ∈ row m (fun j => countCoeff m (xs.erase i) r (shift m i j)), a<radix := by
    intro a ha
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp ha
    have hc := countCoeff_bound m (xs.erase i) r (shift m i j)
    have h := (Nat.pow_le_pow_right (by decide : 0<2) hl)
    unfold radix; omega
  rw [pack_digit _ hb y (by simpa [row] using hy),List.getD_eq_getElem?_getD,row_get _ _ _ hy,Option.getD_some]

#print axioms packedColumn_correct
end Packed39Agent58
