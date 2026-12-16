import Scalar39Bridge

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

-- A second modulus is used only for the literal exceptional profile.
theorem byteFlag3 (s : Nat) (hs : s<6) : (s+125)&&&128=128*(if 3≤s then 1 else 0) :=
  (show ∀ k:Fin 6,(k.val+125)&&&128=128*(if 3≤k.val then 1 else 0) by decide +kernel) ⟨s,hs⟩

theorem pack_flags3 (xs : List Nat) (hx : ∀ x∈xs,x<6) :
    (pack xs + 125*pack (List.replicate xs.length 1)) &&&
      (128*pack (List.replicate xs.length 1)) = 128*pack (flags 3 xs) := by
  rw [← pack_add_const, ← pack_repeat xs.length 128]
  have hv : ∀ x∈xs.map (·+125), x<256 := by
    intro x h
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp h
    have hh := hx y hy; omega
  have hw : ∀ x∈List.replicate xs.length 128, x<256 := by simp
  rw [pack_and _ _ (by simp) hv hw]
  rw [show (List.replicate xs.length 128 : List Nat) = List.replicate (xs.map (·+125)).length 128 by simp]
  rw [zip_replicate_and]
  simp only [List.map_map,flags]
  rw [← pack_mul,List.map_map]
  congr 1
  apply List.map_congr_left
  intro x h
  exact byteFlag3 x (hx x h)

theorem pack_reduce3 (xs : List Nat) (hx : ∀ x∈xs,x<6) :
    pack xs = pack (xs.map (·%3)) + 3*pack (flags 3 xs) := by
  induction xs with
  | nil => simp [pack,flags]
  | cons x xs ih =>
    have hh := hx x (by simp)
    have ht := ih (fun y hy => hx y (by simp [hy]))
    have hsingle : x = x%3 + 3*(if 3≤x then 1 else 0) := by split <;> omega
    simp only [pack,flags,List.map_cons]
    unfold flags at ht
    rw [ht,Nat.mul_add,Nat.mul_add,Nat.mul_left_comm 3 256]
    omega

theorem packedAdd3_correct (xs ys : List Nat) (hl:xs.length=ys.length)
    (hx:∀ x∈xs,x<3) (hy:∀ y∈ys,y<3) :
    packedAdd 3 xs.length (pack xs) (pack ys)=pack ((List.zipWith (·+·) xs ys).map (·%3)) := by
  let w := List.zipWith (·+·) xs ys
  have hw : ∀ z∈w,z<6 := zip_add_bound 3 xs ys hx hy
  have hlen : w.length=xs.length := zip_len xs ys hl
  have hs : pack xs+pack ys=pack w := (pack_add xs ys hl).symm
  unfold packedAdd
  rw [hs,← hlen,← pack_ones]
  dsimp only
  rw [pack_flags3 w hw,Nat.shiftRight_eq_div_pow]
  have hf : 128*pack (flags 3 w)/2^7=pack (flags 3 w) := by omega
  rw [hf]
  change pack w - 3*pack (flags 3 w) = pack (w.map (·%3))
  rw [pack_reduce3 w hw]
  exact Nat.add_sub_cancel _ _

theorem packedAdd3_bytes (n a b : Nat) (ha:PackedValid 3 n a) (hb:PackedValid 3 n b) :
    PackedValid 3 n (packedAdd 3 n a b) ∧ ∀ i<n,byte (packedAdd 3 n a b) i=(byte a i+byte b i)%3 := by
  let xs := unpack n a
  let ys := unpack n b
  let w := List.zipWith (·+·) xs ys
  have hxs : xs.length=n := unpack_length n a
  have hys : ys.length=n := unpack_length n b
  have hw : w.length=n := by simp [w,hxs,hys,List.length_zipWith]
  have he : packedAdd 3 n a b=pack (w.map (·%3)) := by
    have h := packedAdd3_correct xs ys (hxs.trans hys.symm) (unpack_small 3 n a ha) (unpack_small 3 n b hb)
    rw [hxs,show pack xs=a from pack_unpack n a ha.1,show pack ys=b from pack_unpack n b hb.1] at h
    exact h
  have hbound : ∀ z∈w.map (·%3),z<3 := by
    intro z hz; obtain ⟨t,ht,rfl⟩ := List.mem_map.mp hz; exact Nat.mod_lt _ (by decide)
  have hsmall : ∀ z∈w.map (·%3),z<256 := fun z hz => Nat.lt_trans (hbound z hz) (by decide)
  have hlen : (w.map (·%3)).length=n := by simp [hw]
  have hbyte : ∀ i<n,byte (packedAdd 3 n a b) i=(byte a i+byte b i)%3 := by
    intro i hi
    rw [he,byte_pack _ hsmall _ (by omega),getD_map_in _ _ _ (by omega)]
    rw [show w=List.zipWith (·+·) xs ys by rfl,getD_zip_add _ _ _ (by omega) (by omega)]
    rw [show xs=unpack n a by rfl,show ys=unpack n b by rfl,get_unpack _ _ _ hi,get_unpack _ _ _ hi]
  refine ⟨⟨?_,?_⟩,hbyte⟩
  · rw [he]; simpa [hlen] using pack_lt _ hsmall
  · intro i hi; rw [hbyte i hi]; exact Nat.mod_lt _ (by decide)

theorem shifted_valid3 (x a : Nat) (ha : PackedValid 3 440 a) : PackedValid 3 440 (shifted x a) := by
  constructor
  · exact Nat.mod_lt _ (by decide)
  · intro i hi
    rw [shifted_bytes x a i hi]
    split
    · apply ha.2; omega
    · decide

def addIndex3 (x a : Nat) : Nat := packedAdd 3 440 a (shifted x a)

theorem addIndex3_valid (x a : Nat) (ha : PackedValid 3 440 a) : PackedValid 3 440 (addIndex3 x a) :=
  (packedAdd3_bytes 440 a (shifted x a) ha (shifted_valid3 x a ha)).1

theorem addIndex3_lanes (x a k y : Nat) (ha : PackedValid 3 440 a) (hk:k<40) (hy:y<11) :
    lane (addIndex3 x a) k y=(lane a k y+(if k=0 then 0 else lane a (k-1) ((y+11-x%11)%11)))%3 := by
  have hi : 11*k+y<440 := by omega
  change byte (packedAdd 3 440 a (shifted x a)) (11*k+y%11)=_
  rw [Nat.mod_eq_of_lt hy,(packedAdd3_bytes 440 a (shifted x a) ha (shifted_valid3 x a ha)).2 _ hi,shifted_bytes _ _ _ hi]
  unfold lane
  rw [Nat.mod_eq_of_lt hy]
  by_cases hz:k=0
  · subst k; simp [show ¬11≤y by omega,byte]
  · have hs : 11≤11*k+y := by omega
    have hd : (11*k+y-11)/11=k-1 := by omega
    have hm : (11*k+y-11)%11=y := by omega
    simp only [if_pos hs,if_neg hz,hd,hm,Nat.mod_mod,byte]

def packedRec3 : List Nat → Nat
  | [] => 1
  | x::xs => addIndex3 x (packedRec3 xs)

theorem initialValid3 : PackedValid 3 440 1 := by
  constructor
  · decide
  · intro i hi
    by_cases h : i=0
    · subst i; decide
    · have hp : 1<256^i := by
        have hh := Nat.pow_le_pow_right (n:=256) (by decide) (show 1≤i by omega)
        change 256≤256^i at hh; omega
      simp [byte,Nat.div_eq_of_lt hp]

theorem initialLane3 (k y : Nat) (hk:k<40) (hy:y<11) : lane 1 k y=countAt [] k y%3 := by
  by_cases h : 11*k+y=0
  · have hk' : k=0 := by omega
    have hy' : y=0 := by omega
    subst k; subst y; decide
  · have hp : 1<256^(11*k+y) := by
      have hh := Nat.pow_le_pow_right (n:=256) (by decide) (show 1≤11*k+y by omega)
      change 256≤256^(11*k+y) at hh; omega
    unfold lane countAt
    rw [Nat.mod_eq_of_lt hy,Nat.div_eq_of_lt hp]
    by_cases h0:k=0
    · subst k; have hy' : y≠0 := by omega
      simp [indexedSums,Ne.symm hy']
    · simp [indexedSums,h0]

theorem packedRec3_correct (xs : List Nat) : PackedValid 3 440 (packedRec3 xs) ∧
    ∀ k<40,∀ y<11,lane (packedRec3 xs) k y=countAt xs k y%3 := by
  induction xs with
  | nil => exact ⟨initialValid3,fun k hk y hy => initialLane3 k y hk hy⟩
  | cons x xs ih =>
    refine ⟨addIndex3_valid x _ ih.1,?_⟩
    intro k hk y hy
    rw [packedRec3,addIndex3_lanes _ _ _ _ ih.1 hk hy,countAt_step _ _ _ _ hy,ih.2 _ hk _ hy]
    by_cases hz:k=0
    · simp [hz]
    · rw [if_neg hz,if_neg hz,ih.2 _ (by omega) _ (Nat.mod_lt _ (by decide))]
      exact (Nat.add_mod _ _ _).symm

theorem exceptionalBad : lane (packedRec3 (labels exceptional)) 39 0 ≠ target%3 := by decide +kernel

theorem exceptionalNotUniform : ¬ (∀ y<11,countAt (labels exceptional) 39 y=target) := by
  intro h
  have hc := (packedRec3_correct (labels exceptional)).2 39 (by decide) 0 (by decide)
  rw [h 0 (by decide)] at hc
  exact exceptionalBad hc

#print axioms packedRec3_correct
#print axioms exceptionalBad
#print axioms exceptionalNotUniform
end Scalar39Agent50
