import Scalar39Packing

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

theorem pow_byte (i : Nat) : 256^i = 2^(8*i) := by rw [Nat.pow_mul]

theorem byte_bit (a i k : Nat) : (byte a i).testBit k = (decide (k<8) && a.testBit (k+8*i)) := by
  unfold byte
  rw [pow_byte i,show (256:Nat)=2^8 by rfl,Nat.testBit_mod_two_pow,Nat.testBit_div_two_pow]

theorem byte_and (a b i : Nat) : byte (a&&&b) i = byte a i &&& byte b i := by
  apply Nat.eq_of_testBit_eq
  intro k
  simp only [byte_bit,Nat.testBit_and]
  by_cases h : k<8 <;> simp [h]

theorem byte_mulPow (a s i : Nat) : byte (a*256^s) i = if s≤i then byte a (i-s) else 0 := by
  apply Nat.eq_of_testBit_eq
  intro k
  rw [byte_bit,pow_byte s,Nat.testBit_mul_two_pow]
  by_cases hk : k<8
  · by_cases hi : s≤i
    · have h1 : 8*s≤k+8*i := by omega
      have h2 : k+8*i-8*s=k+8*(i-s) := by omega
      simp [hk,hi,h1,h2,byte_bit]
    · have hh : ¬8*s≤k+8*i := by omega
      simp [hk,hi,hh]
  · by_cases hi : s≤i <;> simp [hk,hi,byte_bit]

theorem byte_divPow (a s i : Nat) : byte (a/256^s) i = byte a (i+s) := by
  simp [byte,Nat.div_div_eq_div_mul,Nat.pow_add,Nat.mul_comm]

theorem byte_modPow (a n i : Nat) : byte (a%256^n) i = if i<n then byte a i else 0 := by
  apply Nat.eq_of_testBit_eq
  intro k
  rw [byte_bit,pow_byte n,Nat.testBit_mod_two_pow]
  by_cases hk : k<8
  · by_cases hi : i<n
    · have h1 : k+8*i<8*n := by omega
      simp [hk,hi,h1,byte_bit]
    · have h1 : ¬k+8*i<8*n := by omega
      simp [hk,hi,h1]
  · by_cases hi : i<n <;> simp [hk,hi,byte_bit]

theorem byte_lt (a i : Nat) : byte a i < 256 := Nat.mod_lt _ (by decide)

theorem and_255 (a : Nat) (ha:a<256) : a &&& 255 = a := by
  change a &&& (2^8-1) = a
  rw [Nat.and_two_pow_sub_one_eq_mod]
  exact Nat.mod_eq_of_lt ha

theorem byte_zero (i : Nat) : byte 0 i = 0 := by simp [byte]

theorem getD_zip_add (xs ys : List Nat) (i : Nat) (hx : i<xs.length) (hy : i<ys.length) :
    (List.zipWith (·+·) xs ys).getD i 0 = xs.getD i 0 + ys.getD i 0 := by
  induction xs generalizing ys i with
  | nil => simp at hx
  | cons x xs ih =>
    cases ys with
    | nil => simp at hy
    | cons y ys =>
      cases i with
      | zero => rfl
      | succ i => exact ih ys i (by simpa using hx) (by simpa using hy)

theorem byte_add_no_carry (a b n : Nat) (ha:a<256^n) (hb:b<256^n)
    (h : ∀ i<n, byte a i+byte b i<256) :
    a+b<256^n ∧ ∀ i<n,byte (a+b) i=byte a i+byte b i := by
  let xs := unpack n a
  let ys := unpack n b
  let w := List.zipWith (·+·) xs ys
  have hxs : xs.length=n := unpack_length n a
  have hys : ys.length=n := unpack_length n b
  have hw : w.length=n := by simp [w,hxs,hys,List.length_zipWith]
  have he : pack w=a+b := by rw [show w=List.zipWith (·+·) xs ys by rfl,pack_add _ _ (hxs.trans hys.symm)]; simp [xs,ys,pack_unpack _ _ ha,pack_unpack _ _ hb]
  have hget : ∀ i<n,w.getD i 0=byte a i+byte b i := by
    intro i hi
    rw [show w=List.zipWith (·+·) xs ys by rfl,getD_zip_add _ _ _ (by omega) (by omega)]
    rw [show xs=unpack n a by rfl,show ys=unpack n b by rfl,get_unpack _ _ _ hi,get_unpack _ _ _ hi]
  have hv : ∀ z∈w,z<256 := by
    intro z hz
    obtain ⟨i,hi,heq⟩ := List.getElem_of_mem hz
    have hi' : i<n := by omega
    have hg := hget i hi'
    have heq' : w.getD i 0=z := by simpa [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hi] using heq
    rw [heq'] at hg
    rw [hg]
    exact h i hi'
  constructor
  · simpa [he,hw] using pack_lt w hv
  · intro i hi
    rw [← he,byte_pack _ hv _ (by omega),hget _ hi]

def lowerMask (t : Nat) : Nat := (256^(11-t)-1)*rowOnes
def upperMask (t : Nat) : Nat := (rowRadix-256^(11-t))*rowOnes

-- Constant table for the masks: all 11 rotations and 440 byte locations.
theorem maskBytes (t j : Nat) (ht:t<11) (hj:j<440) :
    byte (lowerMask t) j = (if j%11<11-t then 255 else 0) ∧
    byte (upperMask t) j = (if j%11<11-t then 0 else 255) := by
  let t' : Fin 11 := ⟨t,ht⟩
  let j' : Fin 440 := ⟨j,hj⟩
  exact (show ∀ (t:Fin 11) (j:Fin 440),
    byte (lowerMask t.val) j.val = (if j.val%11<11-t.val then 255 else 0) ∧
    byte (upperMask t.val) j.val = (if j.val%11<11-t.val then 0 else 255) by decide +kernel) t' j'

theorem maskBounds (t : Nat) (ht:t<11) :
    lowerMask t*256^t < 256^440 ∧ upperMask t < 256^440 := by
  exact (show ∀ t:Fin 11, lowerMask t.val*256^t.val<256^440 ∧ upperMask t.val<256^440 by decide +kernel) ⟨t,ht⟩

-- Byte-level form of rotation, with a proof that no addition crosses a lane.
theorem laneRotate_correct (a x : Nat) :
    laneRotate x a < 256^440 ∧ ∀ j<440,
      byte (laneRotate x a) j = byte a (11*(j/11)+(j%11+11-x%11)%11) := by
  let t := x%11
  have ht : t<11 := Nat.mod_lt _ (by decide)
  let A := (a &&& lowerMask t)*256^t
  let B := (a &&& upperMask t)/256^(11-t)
  have he : laneRotate x a = A+B := rfl
  have hb := maskBounds t ht
  have hA : A < 256^440 := Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ Nat.and_le_right) hb.1
  have hB : B < 256^440 := Nat.lt_of_le_of_lt (Nat.le_trans (Nat.div_le_self _ _) Nat.and_le_right) hb.2
  have hAl (j : Nat) (hj:j<440) : byte A j = if t≤j%11 then byte a (j-t) else 0 := by
    dsimp [A]
    rw [byte_mulPow]
    by_cases h : t≤j
    · rw [if_pos h,byte_and,(maskBytes t (j-t) ht (by omega)).1]
      by_cases h' : t≤j%11
      · have hm : (j-t)%11 = j%11-t := by omega
        have hh : (j-t)%11<11-t := by omega
        simp only [if_pos h', if_pos hh, and_255 _ (byte_lt a (j-t))]
      · have hh : ¬(j-t)%11<11-t := by omega
        simp [h',hh]
    · have h' : ¬t≤j%11 := by omega
      simp [h,h']
  have hBl (j : Nat) (hj:j<440) : byte B j = if j%11<t then byte a (j+11-t) else 0 := by
    dsimp [B]
    rw [byte_divPow,byte_and]
    by_cases h : j%11<t
    · have hindex : j+(11-t)<440 := by omega
      have hh : ¬(j+(11-t))%11<11-t := by omega
      rw [(maskBytes t _ ht hindex).2]
      rw [if_neg hh,and_255 _ (byte_lt a (j+(11-t))),if_pos h,show j+(11-t)=j+11-t by omega]
    · by_cases hindex : j+(11-t)<440
      · have hh : (j+(11-t))%11<11-t := by omega
        rw [(maskBytes t _ ht hindex).2]
        simp [h,hh]
      · have hzero : byte (upperMask t) (j+(11-t))=0 := by
          have hh := Nat.pow_le_pow_right (n:=256) (by decide) (show 440≤j+(11-t) by omega)
          simp [byte,Nat.div_eq_of_lt (Nat.lt_of_lt_of_le hb.2 hh)]
        simp [h,hzero]
  have hn : ∀ j<440,byte A j+byte B j<256 := by
    intro j hj
    rw [hAl _ hj,hBl _ hj]
    by_cases h : t≤j%11
    · have h' : ¬j%11<t := by omega
      simp [h,h',byte_lt]
    · have h' : j%11<t := by omega
      simp [h,h',byte_lt]
  have ha := byte_add_no_carry A B 440 hA hB hn
  constructor
  · rw [he]; exact ha.1
  · intro j hj
    rw [he,ha.2 _ hj,hAl _ hj,hBl _ hj]
    by_cases h : t≤j%11
    · have h' : ¬j%11<t := by omega
      have hh : j-t=11*(j/11)+(j%11+11-t)%11 := by omega
      simp [h,h',hh,t]
    · have h' : j%11<t := by omega
      have hh : j+11-t=11*(j/11)+(j%11+11-t)%11 := by omega
      simp [h,h',hh,t]

#print axioms byte_add_no_carry
#print axioms maskBytes
#print axioms laneRotate_correct
end Scalar39Agent50
