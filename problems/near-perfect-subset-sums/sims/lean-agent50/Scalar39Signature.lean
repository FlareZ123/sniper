import Scalar39Coverage
import Scalar39DP

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

theorem sum_mul_left (xs : List Nat) (c : Nat) : (xs.map (c*·)).sum = c*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih,Nat.mul_add]

theorem sum_map_zipIdx (xs : List Nat) (i : Nat) :
    ((xs.zipIdx i).map (fun (x,j) => x*256^j)).sum = 256^i*pack xs := by
  induction xs generalizing i with
  | nil => simp [pack]
  | cons x xs ih =>
    simp only [List.zipIdx_cons,List.map_cons,List.sum_cons,pack,ih,Nat.pow_succ,Nat.mul_add]
    ac_rfl

theorem sig_eq_pack (xs : List Nat) : sig xs = pack xs := by
  simpa [sig] using sum_map_zipIdx xs 0

theorem sig_valid (xs : List Nat) (hlen:xs.length=5) (hx:∀ x∈xs,x<11) : PackedValid 11 5 (sig xs) := by
  have hsmall : ∀ x∈xs,x<256 := fun x h => Nat.lt_trans (hx x h) (by decide)
  rw [sig_eq_pack]
  constructor
  · simpa [hlen] using pack_lt xs hsmall
  · intro i hi
    rw [byte_pack _ hsmall _ (by omega)]
    apply hx
    rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem (by omega : i<xs.length)]
    exact List.getElem_mem _

theorem sig_byte (xs : List Nat) (hlen:xs.length=5) (hx:∀ x∈xs,x<11) (i : Nat) (hi:i<5) :
    byte (sig xs) i=xs.getD i 0 := by
  rw [sig_eq_pack,byte_pack _ (fun x h => Nat.lt_trans (hx x h) (by decide)) _ (by omega)]

theorem valid_eq_bytes (p n a b : Nat) (ha : PackedValid p n a) (hb : PackedValid p n b)
    (h : ∀ i<n,byte a i=byte b i) : a=b := by
  have hh : unpack n a=unpack n b := by
    apply List.ext_getElem
    · simp [unpack_length]
    · intro i h1 h2
      have hi : i<n := by rwa [unpack_length] at h1
      have ha' := get_unpack n a i hi
      have hb' := get_unpack n b i hi
      simp [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem h1] at ha'
      simp [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem h2] at hb'
      rw [ha',hb',h i hi]
  rw [← pack_unpack n a ha.1,← pack_unpack n b hb.1,hh]

theorem columns_size (f b : Nat) : (columns f b).size=11 := by simp [columns]

theorem col_small (f b x y : Nat) : col f b x y<11 := Nat.mod_lt _ (by decide)

theorem columns_get (f b x : Nat) (hx:x<11) : (columns f b)[x]! = sig ((List.range 5).map fun i => col f b x (i+1)) := by
  simp [columns,hx]

theorem columns_valid (f b x : Nat) (hx:x<11) : PackedValid 11 5 ((columns f b)[x]!) := by
  rw [columns_get _ _ _ hx]
  apply sig_valid _ (by simp)
  intro z hz
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hz
  exact col_small _ _ _ _

theorem columns_byte (f b x i : Nat) (hx:x<11) (hi:i<5) : byte ((columns f b)[x]!) i = col f b x (i+1) := by
  rw [columns_get _ _ _ hx,sig_byte _ (by simp) (by
    intro z hz; obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hz; exact col_small _ _ _ _) _ hi]
  simp [List.getD_eq_getElem?_getD,List.getElem?_map,List.getElem?_range,hi]

theorem zero_valid (p n : Nat) (hp:0<p) : PackedValid p n 0 := by
  constructor
  · exact Nat.pow_pos (by decide)
  · intro i hi; simpa [byte] using hp

theorem sumSig_correct (f b acc : Nat) (ha : PackedValid 11 5 acc) (xs : List Nat)
    (hx : ∀ x∈xs,x<11) : PackedValid 11 5 (sigSum (columns f b) acc xs) ∧
    ∀ i<5, byte (sigSum (columns f b) acc xs) i = (byte acc i + (xs.map fun x => col f b x (i+1)).sum)%11 := by
  induction xs generalizing acc with
  | nil =>
    refine ⟨ha,?_⟩
    intro i hi
    simpa [sigSum] using (Nat.mod_eq_of_lt (ha.2 i hi)).symm
  | cons x xs ih =>
    have hxu := hx x (by simp)
    have hnext := plus11_bytes acc ((columns f b)[x]!) ha (columns_valid _ _ _ hxu)
    have hr := ih _ hnext.1 (fun z hz => hx z (by simp [hz]))
    refine ⟨hr.1,?_⟩
    intro i hi
    change byte (sigSum (columns f b) (plus11 acc ((columns f b)[x]!)) xs) i = _
    rw [hr.2 i hi,hnext.2 i hi,columns_byte _ _ _ _ hxu hi]
    simp only [List.map_cons,List.sum_cons]
    omega

-- A necessary system of five ordinary scalar congruences, not an assumption
-- about the bit representation.
theorem need_of_congruences (f b : Nat) (xs : List Nat) (hx:∀ x∈xs,x<11)
    (h : ∀ y, 1≤y → y≤5 → (base f b 39 y + 11*(xs.map fun x => col f b x y).sum)%121 = target%121) :
    ∃ need, needed f b=some need ∧ sigSum (columns f b) 0 xs=need := by
  let C := (List.range 5).map fun i => base f b 39 (i+1)
  have hres : ∀ i<5, base f b 39 (i+1)%11 = target%11 := by
    intro i hi
    have hh := h (i+1) (by omega) (by omega)
    omega
  have hC : C.all (fun c => c%11 == target%11) = true := by
    apply List.all_eq_true.mpr
    intro c hc
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hc
    exact beq_iff_eq.mpr (hres i (List.mem_range.mp hi))
  let ns := C.map fun c => ((target%121+121-c)%121)/11
  let need := sig ns
  have hlen : ns.length=5 := by simp [ns,C]
  have hv : ∀ z∈ns,z<11 := by
    intro z hz
    obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hz
    have hh : (target%121+121-c)%121<121 := Nat.mod_lt _ (by decide)
    omega
  refine ⟨need,?_,?_⟩
  · change (if C.all (fun c => c%11 == target%11) then some need else none)=some need
    rw [hC]; rfl
  · have hh := sumSig_correct f b 0 (zero_valid 11 5 (by decide)) xs hx
    apply valid_eq_bytes 11 5 _ _ hh.1 (sig_valid _ hlen hv)
    intro i hi
    rw [hh.2 i hi,sig_byte _ hlen hv _ hi,byte_zero]
    dsimp [ns,C]
    simp [List.getD_eq_getElem?_getD,hi]
    have hc : base f b 39 (i+1)<121 := Nat.mod_lt _ (by decide)
    have hT : target%121<121 := Nat.mod_lt _ (by decide)
    have hx' := h (i+1) (by omega) (by omega)
    omega

#print axioms sig_eq_pack
#print axioms sumSig_correct
#print axioms need_of_congruences
end Scalar39Agent50
