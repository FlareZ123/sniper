import R32OrdinaryTransportAgent49
namespace R32Agent49
set_option maxHeartbeats 1000000

-- Kronecker packing of one coefficient row. The base is deliberately
-- larger than all subset counts for at most 64 indexed occurrences.
def radix : Nat := 2^65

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

theorem row_coeff_bound (m : Nat) (xs : List Nat) (k : Nat) (h:xs.length≤64) :
    ∀ a∈row m (countCoeff m xs k), a<radix := by
  intro a ha
  obtain ⟨y,_,rfl⟩:=List.mem_map.mp ha
  have hc := countCoeff_bound m xs k y
  have hb : (2:Nat)^xs.length≤2^64 := Nat.pow_le_pow_right (by decide) h
  unfold radix; omega

def packedTab (m R : Nat) : List Nat → List Nat
  | [] => 1::List.replicate R 0
  | x::xs => let t:=packedTab m R xs
             1::List.zipWith (fun a b => a+packedRotate m x b) t.tail t

theorem packedTab_get (m R : Nat) (xs : List Nat) (k : Nat) (hk:k≤R) (hm:0<m) (hlen:xs.length≤64) :
    (packedTab m R xs)[k]?=some (packB (row m (countCoeff m xs k))) := by
  induction xs generalizing k with
  | nil =>
    cases k with
    | zero => simpa [packedTab,countCoeff,oneRow] using (pack_row_one m hm).symm
    | succ k =>
      change (packedTab m R [])[k+1]?=some (packB (zeroRow m))
      simp [packedTab,pack_row_zero,List.getElem?_replicate_of_lt (show k<R by omega)]
  | cons x xs ih =>
    have hh : xs.length≤64 := by simp at hlen; omega
    cases k with
    | zero => simpa [packedTab,countCoeff,oneRow] using (pack_row_one m hm).symm
    | succ k =>
      simp only [packedTab,List.getElem?_cons_succ,List.getElem?_zipWith,List.getElem?_tail]
      rw [ih (k+1) hk hh,ih k (by omega) hh]
      simp only [Option.some.injEq]
      rw [← pack_rotate m x _ hm (by simp [row]) (row_coeff_bound _ _ _ hh)]
      rw [← pack_zip_add _ _ (by simp [rotate,row]),rotate_row _ _ _ hm,row_zip]
      rfl

theorem packedTab_length (m R : Nat) (xs : List Nat) : (packedTab m R xs).length=R+1 := by
  induction xs with
  | nil => simp [packedTab]
  | cons x xs ih => simp [packedTab,ih]

def packedDivideRows (m i prev : Nat) : List Nat → List Nat
  | [] => []
  | p::ps => let q:=p-packedRotate m i prev
             q::packedDivideRows m i q ps

def packedDivide (m i : Nat) (p : List Nat) : List Nat := 1::packedDivideRows m i 1 p.tail

theorem packedDivideRows_correct (m i : Nat) (hm:0<m) (xs : List Nat) (hlen:xs.length≤64)
    (ps : List Nat) (start : Nat)
    (hp:∀ j<ps.length,ps[j]?=some (packB (row m (countCoeff m (i::xs) (start+j+1))))) :
    ∀ j<ps.length,(packedDivideRows m i (packB (row m (countCoeff m xs start))) ps)[j]?=
      some (packB (row m (countCoeff m xs (start+j+1)))) := by
  induction ps generalizing start with
  | nil => simp
  | cons p ps ih =>
    have hp0 : p=packB (row m (countCoeff m (i::xs) (start+1))) := by simpa using hp 0 (by simp)
    have hq : p-packedRotate m i (packB (row m (countCoeff m xs start)))=packB (row m (countCoeff m xs (start+1))) := by
      rw [hp0,← pack_rotate m i _ hm (by simp [row]) (row_coeff_bound _ _ _ hlen)]
      have he : packB (row m (countCoeff m (i::xs) (start+1))) = packB (row m (countCoeff m xs (start+1)))+packB (rotate m i (row m (countCoeff m xs start))) := by
        rw [← pack_zip_add _ _ (by simp [rotate,row]),rotate_row _ _ _ hm,row_zip]
        rfl
      rw [he,Nat.add_sub_cancel]
    intro j hj
    cases j with
    | zero => simp [packedDivideRows,hq]
    | succ j =>
      simp only [packedDivideRows,List.getElem?_cons_succ,hq]
      have hp' : ∀ k<ps.length,ps[k]?=some (packB (row m (countCoeff m (i::xs) (start+1+k+1)))) := by
        intro k hk
        have h := hp (k+1) (by simp; omega)
        simp only [List.getElem?_cons_succ] at h
        simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using h
      have hh := ih (start+1) hp' j (by simp at hj; omega)
      simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using hh

theorem packedDivide_get (m i R : Nat) (hm:0<m) {xs ys : List Nat} (h:xs.Perm (i::ys)) (hlen:xs.length≤64)
    (k : Nat) (hk:k≤R) : (packedDivide m i (packedTab m R xs))[k]?=some (packB (row m (countCoeff m ys k))) := by
  have hzero : packB (row m (countCoeff m ys 0))=1 := by
    cases ys <;> exact pack_row_one m hm
  have hly : ys.length≤64 := by have h' := h.length_eq; simp at h'; omega
  cases k with
  | zero => simp [packedDivide,hzero]
  | succ k =>
    have hp : ∀ j<(packedTab m R xs).tail.length,
        (packedTab m R xs).tail[j]?=some (packB (row m (countCoeff m (i::ys) (0+j+1)))) := by
      intro j hj
      rw [List.length_tail,packedTab_length] at hj
      rw [List.getElem?_tail,packedTab_get _ _ _ _ (by omega) hm hlen]
      simp only [Nat.zero_add,Option.some.injEq]
      congr 1
      unfold row; apply List.map_congr_left; intro y hy
      exact countCoeff_perm m hm h _ _ (List.mem_range.mp hy)
    have hj : k<(packedTab m R xs).tail.length := by rw [List.length_tail,packedTab_length]; omega
    simpa [packedDivide,hzero] using packedDivideRows_correct m i hm ys hly (packedTab m R xs).tail 0 hp k hj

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

-- Fast executable incidence matrix, extensionally identical to the exact
-- factor-deletion DP; the arithmetic never truncates any coefficient.
def packedIncMat (n : List Nat) : List (List Nat) :=
  let m := n.length
  let P := packedTab m 31 (labels n)
  (List.range m).map fun i =>
    if n.getD i 0=0 then zeroRow m else
      let a := packedRotate m i ((packedDivide m i P).getD 31 0)
      row m (fun y => unpackDigit a y)

theorem packedIncMat_eq (n : List Nat) (hlen : (labels n).length≤64)
    (hocc : ∀ i<n.length,n.getD i 0≠0 → i∈labels n) : packedIncMat n=incMat n := by
  unfold packedIncMat incMat
  apply List.map_congr_left
  intro i hi
  have hi' := List.mem_range.mp hi
  have hm : 0<n.length := by omega
  by_cases hn : n.getD i 0=0
  · simp only [hn,ite_true]
  · simp only [hn,ite_false]
    have hp := List.perm_cons_erase (hocc i hi' hn)
    let ys := (labels n).erase i
    have hl : ys.length≤64 := by unfold ys; have h := hp.length_eq; simp at h; omega
    have hp1 := packedDivide_get n.length i 31 hm hp hlen 31 (by decide)
    have hp2 := divide_get n.length i 31 hm hp 31 (by decide)
    simp only [List.getD_eq_getElem?_getD,hp1,hp2,Option.getD_some]
    rw [← pack_rotate _ _ _ hm (by simp [row]) (row_coeff_bound _ _ _ hl),rotate_row _ _ _ hm]
    unfold row
    apply List.map_congr_left
    intro y hy
    have hb : ∀ a∈row n.length (fun j => countCoeff n.length ys 31 (shift n.length i j)), a<radix := by
      intro a ha
      obtain ⟨j,_,rfl⟩:=List.mem_map.mp ha
      have hc := countCoeff_bound n.length ys 31 (shift n.length i j)
      have hb : (2:Nat)^ys.length≤2^64 := Nat.pow_le_pow_right (by decide) hl
      unfold radix; omega
    have h := pack_digit (row n.length (fun j => countCoeff n.length ys 31 (shift n.length i j))) hb y (by simpa [row] using hy)
    rw [List.getD_eq_getElem?_getD,row_get _ _ _ (List.mem_range.mp hy)] at h
    exact h

#print axioms packedIncMat_eq
#print axioms packedTab_get
#print axioms packedDivide_get
#print axioms pack_digit
end R32Agent49
