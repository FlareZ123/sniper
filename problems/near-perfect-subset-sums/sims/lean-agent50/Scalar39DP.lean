import Scalar39Rotation

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

/-- Valid modular digit representation: no hidden extra high lanes. -/
def PackedValid (p n a : Nat) : Prop := a<256^n ∧ ∀ i<n, byte a i<p

theorem unpack_small (p n a : Nat) (h : PackedValid p n a) : ∀ x∈unpack n a,x<p := by
  intro x hx
  obtain ⟨i,hi,he⟩ := List.getElem_of_mem hx
  have hi' : i<n := by rw [unpack_length] at hi; exact hi
  have he' : (unpack n a).getD i 0=x := by
    simpa [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hi] using he
  rw [← he',get_unpack _ _ _ hi']
  exact h.2 i hi'

theorem getD_map_in (f : Nat → Nat) (xs : List Nat) (i : Nat) (hi:i<xs.length) :
    (xs.map f).getD i 0 = f (xs.getD i 0) := by
  induction xs generalizing i with
  | nil => simp at hi
  | cons x xs ih =>
    cases i with
    | zero => rfl
    | succ i => exact ih i (by simpa using hi)

theorem packedAdd_bytes (p n a b : Nat) (hp:p=121 ∨ p=11)
    (ha:PackedValid p n a) (hb:PackedValid p n b) :
    PackedValid p n (packedAdd p n a b) ∧ ∀ i<n, byte (packedAdd p n a b) i = (byte a i+byte b i)%p := by
  let xs := unpack n a
  let ys := unpack n b
  let w := List.zipWith (·+·) xs ys
  have hxs : xs.length=n := unpack_length n a
  have hys : ys.length=n := unpack_length n b
  have hw : w.length=n := by simp [w,hxs,hys,List.length_zipWith]
  have he : packedAdd p n a b = pack (w.map (·%p)) := by
    have h := packedAdd_correct p hp xs ys (hxs.trans hys.symm) (unpack_small p n a ha) (unpack_small p n b hb)
    rw [hxs,show pack xs=a from pack_unpack n a ha.1,show pack ys=b from pack_unpack n b hb.1] at h
    exact h
  have hpos:p>0 := by rcases hp with rfl|rfl <;> decide
  have hbound : ∀ z∈w.map (·%p),z<p := by
    intro z hz
    obtain ⟨t,ht,rfl⟩ := List.mem_map.mp hz
    exact Nat.mod_lt _ hpos
  have hsmall : ∀ z∈w.map (·%p),z<256 := by
    intro z hz
    have hz' := hbound z hz
    rcases hp with rfl|rfl <;> omega
  have hlen : (w.map (·%p)).length=n := by simp [hw]
  have hbyte : ∀ i<n, byte (packedAdd p n a b) i=(byte a i+byte b i)%p := by
    intro i hi
    rw [he,byte_pack _ hsmall _ (by omega),getD_map_in _ _ _ (by omega)]
    rw [show w=List.zipWith (·+·) xs ys by rfl,getD_zip_add _ _ _ (by omega) (by omega)]
    rw [show xs=unpack n a by rfl,show ys=unpack n b by rfl,get_unpack _ _ _ hi,get_unpack _ _ _ hi]
  refine ⟨⟨?_,?_⟩,hbyte⟩
  · rw [he]; simpa [hlen] using pack_lt _ hsmall
  · intro i hi; rw [hbyte i hi]; exact Nat.mod_lt _ hpos

theorem laneAdd_bytes (a b : Nat) (ha:PackedValid 121 440 a) (hb:PackedValid 121 440 b) :
    PackedValid 121 440 (laneAdd a b) ∧ ∀ i<440,byte (laneAdd a b) i=(byte a i+byte b i)%121 :=
  packedAdd_bytes 121 440 a b (Or.inl rfl) ha hb

theorem plus11_bytes (a b : Nat) (ha:PackedValid 11 5 a) (hb:PackedValid 11 5 b) :
    PackedValid 11 5 (plus11 a b) ∧ ∀ i<5,byte (plus11 a b) i=(byte a i+byte b i)%11 :=
  packedAdd_bytes 11 5 a b (Or.inr rfl) ha hb

def shifted (x a : Nat) : Nat := (rowRadix*laneRotate x a)%totalRadix

theorem shifted_bytes (x a i : Nat) (hi:i<440) :
    byte (shifted x a) i=if 11≤i then byte a (11*((i-11)/11)+((i-11)%11+11-x%11)%11) else 0 := by
  unfold shifted
  rw [show totalRadix=256^440 by rfl,byte_modPow,if_pos hi,show rowRadix=256^11 by rfl,Nat.mul_comm,byte_mulPow]
  by_cases h : 11≤i
  · rw [if_pos h,(laneRotate_correct a x).2 _ (by omega),if_pos h]
  · simp [h]

theorem shifted_valid (x a : Nat) (ha : PackedValid 121 440 a) : PackedValid 121 440 (shifted x a) := by
  constructor
  · exact Nat.mod_lt _ (by decide)
  · intro i hi
    rw [shifted_bytes x a i hi]
    split
    · apply ha.2; omega
    · decide

theorem addIndex_valid (x a : Nat) (ha : PackedValid 121 440 a) : PackedValid 121 440 (addIndex x a) :=
  (laneAdd_bytes a (shifted x a) ha (shifted_valid x a ha)).1

theorem addIndex_lanes (x a k y : Nat) (ha : PackedValid 121 440 a) (hk:k<40) (hy:y<11) :
    lane (addIndex x a) k y = (lane a k y + (if k=0 then 0 else lane a (k-1) ((y+11-x%11)%11)))%121 := by
  have hi : 11*k+y<440 := by omega
  change byte (laneAdd a (shifted x a)) (11*k+y%11)=_
  rw [Nat.mod_eq_of_lt hy,(laneAdd_bytes a (shifted x a) ha (shifted_valid x a ha)).2 _ hi,shifted_bytes _ _ _ hi]
  unfold lane
  rw [Nat.mod_eq_of_lt hy]
  by_cases hz:k=0
  · subst k; simp [show ¬11≤y by omega,byte]
  · have hs : 11≤11*k+y := by omega
    have hd : (11*k+y-11)/11=k-1 := by omega
    have hm : (11*k+y-11)%11=y := by omega
    simp only [if_pos hs,if_neg hz,hd,hm,Nat.mod_mod,byte]

#print axioms packedAdd_bytes
#print axioms shifted_bytes
#print axioms addIndex_lanes
end Scalar39Agent50
