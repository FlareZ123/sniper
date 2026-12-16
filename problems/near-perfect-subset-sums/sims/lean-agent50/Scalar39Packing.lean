import Scalar39Bool

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def pack : List Nat → Nat
  | [] => 0
  | x::xs => x + 256*pack xs

def unpack : Nat → Nat → List Nat
  | 0, _ => []
  | n+1, a => a%256 :: unpack n (a/256)

def byte (a i : Nat) : Nat := a/256^i%256

theorem unpack_length (n a : Nat) : (unpack n a).length = n := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih => simp [unpack,ih]

theorem unpack_valid (n a : Nat) : ∀ x ∈ unpack n a, x < 256 := by
  induction n generalizing a with
  | zero => simp [unpack]
  | succ n ih =>
    intro x hx
    simp only [unpack,List.mem_cons] at hx
    rcases hx with rfl|hx
    · exact Nat.mod_lt _ (by decide)
    · exact ih _ _ hx

theorem pack_lt (xs : List Nat) (hv : ∀ x∈xs,x<256) : pack xs < 256^xs.length := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx := hv x (by simp)
    have hh := ih (fun y hy => hv y (by simp [hy]))
    simp only [pack,List.length_cons,Nat.pow_succ]
    omega

theorem pack_unpack (n a : Nat) (ha : a<256^n) : pack (unpack n a) = a := by
  induction n generalizing a with
  | zero => simp [unpack,pack] at *; omega
  | succ n ih =>
    have hd : a/256 < 256^n := (Nat.div_lt_iff_lt_mul (by decide)).2 (by simpa [Nat.pow_succ] using ha)
    simp [unpack,pack,ih _ hd,Nat.mod_add_div]

theorem unpack_pack (xs : List Nat) (hv : ∀ x∈xs,x<256) : unpack xs.length (pack xs) = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := hv x (by simp)
    have ht := ih (fun y hy => hv y (by simp [hy]))
    have hm : (x+256*pack xs)%256=x := by omega
    have hd : (x+256*pack xs)/256=pack xs := by omega
    simp [unpack,pack,hm,hd,ht]

theorem get_unpack (n a i : Nat) (hi : i<n) : (unpack n a).getD i 0 = byte a i := by
  induction n generalizing a i with
  | zero => omega
  | succ n ih =>
    cases i with
    | zero => simp [unpack,byte]
    | succ i =>
      have hh : i<n := by omega
      simp only [unpack,List.getD_cons_succ,ih _ _ hh,byte,Nat.div_div_eq_div_mul,Nat.pow_succ]
      rw [Nat.mul_comm 256]

theorem byte_pack (xs : List Nat) (hv : ∀ x∈xs,x<256) (i : Nat) (hi : i<xs.length) :
    byte (pack xs) i = xs.getD i 0 := by
  rw [← get_unpack xs.length _ i hi,unpack_pack xs hv]

theorem pack_append (xs ys : List Nat) : pack (xs++ys) = pack xs + 256^xs.length * pack ys := by
  induction xs with
  | nil => simp [pack]
  | cons x xs ih => simp [pack,ih,Nat.pow_succ,Nat.mul_add,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm,Nat.add_assoc]

theorem pack_mul (xs : List Nat) (c : Nat) : pack (xs.map (c*·)) = c*pack xs := by
  induction xs with
  | nil => simp [pack]
  | cons x xs ih => simp [pack,ih,Nat.mul_add,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]

theorem pack_add (xs ys : List Nat) (hl : xs.length=ys.length) :
    pack (List.zipWith (·+·) xs ys) = pack xs+pack ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [pack]
  | cons x xs ih =>
    cases ys with
    | nil => simp at hl
    | cons y ys =>
      simp only [List.length_cons,Nat.add_right_cancel_iff] at hl
      simp [pack,ih ys hl,Nat.mul_add]
      omega

theorem low_bit (a A i : Nat) (ha : a<256) (hi : i<8) :
    (a+256*A).testBit i = a.testBit i := by
  have hm : (a+256*A)%2^8=a := by omega
  have h := Nat.testBit_mod_two_pow (a+256*A) 8 i
  rw [hm] at h
  simp [hi] at h
  exact h.symm

theorem high_bit (a A i : Nat) (ha : a<256) (hi : 8≤i) :
    (a+256*A).testBit i = A.testBit (i-8) := by
  have hd : (a+256*A)/2^8=A := by omega
  have h := Nat.testBit_div_two_pow (n:=8) (a+256*A) (i-8)
  rw [hd,show i-8+8=i by omega] at h
  exact h.symm

theorem and_concat (a A b B : Nat) (ha:a<256) (hb:b<256) :
    (a+256*A) &&& (b+256*B) = (a&&&b)+256*(A&&&B) := by
  have hc : a&&&b<256 := Nat.and_lt_two_pow a (n:=8) hb
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i<8
  · simp only [Nat.testBit_and,low_bit _ _ _ ha hi,low_bit _ _ _ hb hi,low_bit _ _ _ hc hi]
  · have hh : 8≤i := by omega
    simp only [Nat.testBit_and,high_bit _ _ _ ha hh,high_bit _ _ _ hb hh,high_bit _ _ _ hc hh]

theorem pack_and (xs ys : List Nat) (hl : xs.length=ys.length)
    (hx : ∀ x∈xs,x<256) (hy : ∀ y∈ys,y<256) :
    pack xs &&& pack ys = pack (List.zipWith (·&&&·) xs ys) := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [pack]
  | cons x xs ih =>
    cases ys with
    | nil => simp at hl
    | cons y ys =>
      have hxt := hx x (by simp)
      have hyt := hy y (by simp)
      simp only [List.length_cons,Nat.add_right_cancel_iff] at hl
      simp only [pack,List.zipWith_cons_cons]
      rw [and_concat _ _ _ _ hxt hyt,ih ys hl (fun z hz => hx z (by simp [hz])) (fun z hz => hy z (by simp [hz]))]

theorem pack_repeat_one (n : Nat) : 255 * pack (List.replicate n 1) = 256^n-1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [List.replicate_succ,pack,Nat.mul_add,Nat.pow_succ]
    have hp : 1≤256^n := Nat.one_le_pow _ _ (by decide)
    have h : 255*(256*pack (List.replicate n 1)) = 256*(255*pack (List.replicate n 1)) := by ac_rfl
    rw [h,ih]
    omega

theorem pack_ones (n : Nat) : pack (List.replicate n 1) = (256^n-1)/255 := by
  have h := pack_repeat_one n
  omega

theorem pack_repeat (n c : Nat) : pack (List.replicate n c) = c*pack (List.replicate n 1) := by
  rw [← pack_mul]
  simp

-- A single-byte truth table, checked by the kernel for all admissible sums.
theorem byteFlag121 (s : Nat) (hs : s≤241) :
    (s+7)&&&128 = 128*(if 121≤s then 1 else 0) := by
  let k : Fin 242 := ⟨s,by omega⟩
  exact (show ∀ k:Fin 242, (k.val+7)&&&128 = 128*(if 121≤k.val then 1 else 0) by decide +kernel) k

theorem byteFlag11 (s : Nat) (hs : s≤21) :
    (s+117)&&&128 = 128*(if 11≤s then 1 else 0) := by
  let k : Fin 22 := ⟨s,by omega⟩
  exact (show ∀ k:Fin 22, (k.val+117)&&&128 = 128*(if 11≤k.val then 1 else 0) by decide +kernel) k

def packedAdd (p n a b : Nat) : Nat :=
  let s := a+b
  let o := (256^n-1)/255
  let f := (((s+(128-p)*o) &&& (128*o)) >>> 7)
  s-p*f

def flags (p : Nat) (xs : List Nat) : List Nat := xs.map fun x => if p≤x then 1 else 0

theorem pack_add_const (xs : List Nat) (c : Nat) :
    pack (xs.map (·+c)) = pack xs + c*pack (List.replicate xs.length 1) := by
  induction xs with
  | nil => simp [pack]
  | cons x xs ih =>
    simp only [List.map_cons,List.length_cons,List.replicate_succ,pack,ih,Nat.mul_add]
    rw [Nat.mul_left_comm c 256]
    omega

theorem zip_replicate_and (xs : List Nat) :
    List.zipWith (·&&&·) xs (List.replicate xs.length 128) = xs.map (·&&&128) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.length_cons,List.replicate_succ,List.zipWith_cons_cons,List.map_cons,ih]

theorem pack_flags (p : Nat) (hp : p=121 ∨ p=11) (xs : List Nat)
    (hx : ∀ x∈xs,x<2*p) :
    (pack xs + (128-p)*pack (List.replicate xs.length 1)) &&&
      (128*pack (List.replicate xs.length 1)) = 128*pack (flags p xs) := by
  rw [← pack_add_const, ← pack_repeat xs.length 128]
  have hv : ∀ x∈xs.map (·+(128-p)), x<256 := by
    intro x h
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp h
    have hh := hx y hy
    rcases hp with rfl|rfl <;> omega
  have hw : ∀ x∈List.replicate xs.length 128, x<256 := by simp
  rw [pack_and _ _ (by simp) hv hw]
  rw [show (List.replicate xs.length 128 : List Nat) = List.replicate (xs.map (·+(128-p))).length 128 by simp]
  rw [zip_replicate_and]
  simp only [List.map_map,flags]
  rw [← pack_mul,List.map_map]
  congr 1
  apply List.map_congr_left
  intro x h
  have hh := hx x h
  rcases hp with rfl|rfl
  · have hh' : x<242 := hx x h
    exact byteFlag121 x (by omega)
  · have hh' : x<22 := hx x h
    exact byteFlag11 x (by omega)

theorem pack_reduce (p : Nat) (hp : p=121 ∨ p=11) (xs : List Nat)
    (hx : ∀ x∈xs,x<2*p) :
    pack xs = pack (xs.map (·%p)) + p*pack (flags p xs) := by
  induction xs with
  | nil => simp [pack,flags]
  | cons x xs ih =>
    have hh := hx x (by simp)
    have ht := ih (fun y hy => hx y (by simp [hy]))
    have hsingle : x = x%p + p*(if p≤x then 1 else 0) := by
      rcases hp with rfl|rfl <;> split <;> omega
    simp only [pack,flags,List.map_cons]
    unfold flags at ht
    rw [ht]
    rw [Nat.mul_add,Nat.mul_add,Nat.mul_left_comm p 256]
    omega

theorem zip_add_bound (p : Nat) (xs ys : List Nat)
    (hx : ∀ x∈xs,x<p) (hy : ∀ y∈ys,y<p) :
    ∀ z∈List.zipWith (·+·) xs ys,z<2*p := by
  induction xs generalizing ys with
  | nil => simp
  | cons x xs ih =>
    cases ys with
    | nil => simp
    | cons y ys =>
      intro z hz
      simp only [List.zipWith_cons_cons,List.mem_cons] at hz
      rcases hz with rfl|hz
      · have ha := hx x (by simp)
        have hb := hy y (by simp)
        omega
      · exact ih ys (fun a ha => hx a (by simp [ha])) (fun a ha => hy a (by simp [ha])) z hz

theorem zip_len (xs ys : List Nat) (hl : xs.length=ys.length) :
    (List.zipWith (·+·) xs ys).length=xs.length := by
  simp [List.length_zipWith,hl]

theorem packedAdd_correct (p : Nat) (hp : p=121 ∨ p=11) (xs ys : List Nat)
    (hl : xs.length=ys.length) (hx : ∀ x∈xs,x<p) (hy : ∀ y∈ys,y<p) :
    packedAdd p xs.length (pack xs) (pack ys) =
      pack ((List.zipWith (·+·) xs ys).map (·%p)) := by
  let w := List.zipWith (·+·) xs ys
  have hw : ∀ z∈w,z<2*p := zip_add_bound p xs ys hx hy
  have hlen : w.length=xs.length := zip_len xs ys hl
  have hs : pack xs+pack ys=pack w := (pack_add xs ys hl).symm
  unfold packedAdd
  rw [hs,← hlen,← pack_ones]
  dsimp only
  rw [pack_flags p hp w hw,Nat.shiftRight_eq_div_pow]
  have hf : 128*pack (flags p w)/2^7=pack (flags p w) := by omega
  rw [hf]
  change pack w - p*pack (flags p w) = pack (w.map (·%p))
  have hr := pack_reduce p hp w hw
  rw [hr]
  exact Nat.add_sub_cancel _ _

theorem laneAdd_eq (xs ys : List Nat) (hxlen:xs.length=440) (hylen:ys.length=440)
    (hx:∀ x∈xs,x<121) (hy:∀ y∈ys,y<121) :
    laneAdd (pack xs) (pack ys) = pack ((List.zipWith (·+·) xs ys).map (·%121)) := by
  have hh := packedAdd_correct 121 (Or.inl rfl) xs ys (hxlen.trans hylen.symm) hx hy
  rw [hxlen] at hh
  exact hh

theorem plus11_eq (xs ys : List Nat) (hxlen:xs.length=5) (hylen:ys.length=5)
    (hx:∀ x∈xs,x<11) (hy:∀ y∈ys,y<11) :
    plus11 (pack xs) (pack ys) = pack ((List.zipWith (·+·) xs ys).map (·%11)) := by
  have hh := packedAdd_correct 11 (Or.inr rfl) xs ys (hxlen.trans hylen.symm) hx hy
  rw [hxlen] at hh
  exact hh

#print axioms pack_unpack
#print axioms unpack_pack
#print axioms pack_and
#print axioms pack_ones
#print axioms byteFlag121
#print axioms laneAdd_eq
#print axioms plus11_eq
end Scalar39Agent50
