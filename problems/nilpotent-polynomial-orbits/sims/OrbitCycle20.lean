import Std

namespace OrbitCycle20

-- A finite f-invariant nodup list with only 3-cycles has size divisible by 3.
theorem cycle3_count (f : Nat → Nat) (l : List Nat) (hn : l.Nodup)
    (hc : ∀ x ∈ l, f x ∈ l)
    (h3 : ∀ x ∈ l, f (f (f x)) = x)
    (hf : ∀ x ∈ l, f x ≠ x) : l.length % 3 = 0 := by
  cases hEq : l with
  | nil => simp
  | cons x xs =>
    rw [hEq] at hn hc h3 hf
    let L := x :: xs
    have hx : x ∈ L := by simp [L]
    have hy : f x ∈ L := hc x hx
    have hz : f (f x) ∈ L := hc _ hy
    have hxy : f x ≠ x := hf _ hx
    have hyz : f (f x) ≠ f x := hf _ hy
    have hxz : f (f x) ≠ x := by
      intro h
      have h' := congrArg f h
      rw [h3 x hx] at h'
      exact hxy h'.symm
    let L1 := L.erase x
    let L2 := L1.erase (f x)
    let L3 := L2.erase (f (f x))
    have hn1 : L1.Nodup := hn.erase _
    have hn2 : L2.Nodup := hn1.erase _
    have hn3 : L3.Nodup := hn2.erase _
    have hy1 : f x ∈ L1 := hn.mem_erase_iff.mpr ⟨hxy,hy⟩
    have hz1 : f (f x) ∈ L1 := hn.mem_erase_iff.mpr ⟨hxz,hz⟩
    have hz2 : f (f x) ∈ L2 := hn1.mem_erase_iff.mpr ⟨hyz,hz1⟩
    have hlen1 : L1.length = L.length-1 := List.length_erase_of_mem hx
    have hlen2 : L2.length = L1.length-1 := List.length_erase_of_mem hy1
    have hlen3 : L3.length = L2.length-1 := List.length_erase_of_mem hz2
    have hpos1 : 0 < L1.length := List.length_pos_of_mem hy1
    have hpos2 : 0 < L2.length := List.length_pos_of_mem hz2
    have hpos : 0 < L.length := List.length_pos_of_mem hx
    have hmem : ∀ u, u ∈ L3 ↔ u ≠ f (f x) ∧ u ≠ f x ∧ u ≠ x ∧ u ∈ L := by
      intro u
      change u ∈ L2.erase (f (f x)) ↔ _
      rw [hn2.mem_erase_iff]
      change (_ ∧ u ∈ L1.erase (f x)) ↔ _
      rw [hn1.mem_erase_iff]
      change (_ ∧ _ ∧ u ∈ L.erase x) ↔ _
      rw [hn.mem_erase_iff]
    have hc3 : ∀ u ∈ L3, f u ∈ L3 := by
      intro u hu
      obtain ⟨hu2,hu1,hu0,huL⟩ := (hmem u).mp hu
      refine (hmem (f u)).mpr ⟨?_,?_,?_,hc u huL⟩
      · intro he
        have hh := congrArg (fun z => f (f z)) he
        change f (f (f u)) = f (f (f (f x))) at hh
        rw [h3 u huL, h3 x hx] at hh
        exact hu1 hh
      · intro he
        have hh := congrArg (fun z => f (f z)) he
        change f (f (f u)) = f (f (f x)) at hh
        rw [h3 u huL,h3 x hx] at hh
        exact hu0 hh
      · intro he
        have hh := congrArg (fun z => f (f z)) he
        change f (f (f u)) = f (f x) at hh
        rw [h3 u huL] at hh
        exact hu2 hh
    have h3' : ∀ u ∈ L3, f (f (f u)) = u := fun u hu => h3 u ((hmem u).mp hu).2.2.2
    have hf' : ∀ u ∈ L3, f u ≠ u := fun u hu => hf u ((hmem u).mp hu).2.2.2
    have hsmall : L3.length < (x :: xs).length := by
      change L3.length < L.length
      omega
    have hi := cycle3_count f L3 hn3 hc3 h3' hf'
    change L.length % 3 = 0
    omega
termination_by l.length
decreasing_by simpa [hEq,L3,L2,L1,L] using hsmall

-- For 4-cycles it suffices that the square has no fixed points.
theorem cycle4_count (f : Nat → Nat) (l : List Nat) (hn : l.Nodup)
    (hc : ∀ x ∈ l, f x ∈ l)
    (h4 : ∀ x ∈ l, f (f (f (f x))) = x)
    (hf : ∀ x ∈ l, f (f x) ≠ x) : l.length % 4 = 0 := by
  cases hEq : l with
  | nil => simp
  | cons x xs =>
    rw [hEq] at hn hc h4 hf
    let L := x :: xs
    have hx : x ∈ L := by simp [L]
    have hy : f x ∈ L := hc x hx
    have hz : f (f x) ∈ L := hc _ hy
    have hw : f (f (f x)) ∈ L := hc _ hz
    have h1 : ∀ u ∈ L, f u ≠ u := by
      intro u hu he
      have hh := congrArg f he
      rw [he] at hh
      exact hf u hu (by simp [he])
    have hxy : f x ≠ x := h1 _ hx
    have hxz : f (f x) ≠ x := hf _ hx
    have hyz : f (f x) ≠ f x := h1 _ hy
    have hzw : f (f (f x)) ≠ f (f x) := h1 _ hz
    have hyw : f (f (f x)) ≠ f x := hf _ hy
    have hxw : f (f (f x)) ≠ x := by
      intro he
      have hh := congrArg f he
      rw [h4 x hx] at hh
      exact hxy hh.symm
    let L1 := L.erase x
    let L2 := L1.erase (f x)
    let L3 := L2.erase (f (f x))
    let L4 := L3.erase (f (f (f x)))
    have hn1 : L1.Nodup := hn.erase _
    have hn2 : L2.Nodup := hn1.erase _
    have hn3 : L3.Nodup := hn2.erase _
    have hn4 : L4.Nodup := hn3.erase _
    have hy1 : f x ∈ L1 := hn.mem_erase_iff.mpr ⟨hxy,hy⟩
    have hz1 : f (f x) ∈ L1 := hn.mem_erase_iff.mpr ⟨hxz,hz⟩
    have hz2 : f (f x) ∈ L2 := hn1.mem_erase_iff.mpr ⟨hyz,hz1⟩
    have hw1 : f (f (f x)) ∈ L1 := hn.mem_erase_iff.mpr ⟨hxw,hw⟩
    have hw2 : f (f (f x)) ∈ L2 := hn1.mem_erase_iff.mpr ⟨hyw,hw1⟩
    have hw3 : f (f (f x)) ∈ L3 := hn2.mem_erase_iff.mpr ⟨hzw,hw2⟩
    have hlen1 : L1.length = L.length-1 := List.length_erase_of_mem hx
    have hlen2 : L2.length = L1.length-1 := List.length_erase_of_mem hy1
    have hlen3 : L3.length = L2.length-1 := List.length_erase_of_mem hz2
    have hlen4 : L4.length = L3.length-1 := List.length_erase_of_mem hw3
    have hpos1 : 0 < L1.length := List.length_pos_of_mem hy1
    have hpos2 : 0 < L2.length := List.length_pos_of_mem hz2
    have hpos3 : 0 < L3.length := List.length_pos_of_mem hw3
    have hpos : 0 < L.length := List.length_pos_of_mem hx
    have hmem : ∀ u, u ∈ L4 ↔ u ≠ f (f (f x)) ∧ u ≠ f (f x) ∧ u ≠ f x ∧ u ≠ x ∧ u ∈ L := by
      intro u
      change u ∈ L3.erase (f (f (f x))) ↔ _
      rw [hn3.mem_erase_iff]
      change (_ ∧ u ∈ L2.erase (f (f x))) ↔ _
      rw [hn2.mem_erase_iff]
      change (_ ∧ _ ∧ u ∈ L1.erase (f x)) ↔ _
      rw [hn1.mem_erase_iff]
      change (_ ∧ _ ∧ _ ∧ u ∈ L.erase x) ↔ _
      rw [hn.mem_erase_iff]
    have hc4 : ∀ u ∈ L4, f u ∈ L4 := by
      intro u hu
      obtain ⟨hu3,hu2,hu1,hu0,huL⟩ := (hmem u).mp hu
      refine (hmem (f u)).mpr ⟨?_,?_,?_,?_,hc u huL⟩
      · intro he
        have hh := congrArg (fun z => f (f (f z))) he
        change f (f (f (f u))) = f (f (f (f (f (f x))))) at hh
        rw [h4 u huL,h4 x hx] at hh
        exact hu2 hh
      · intro he
        have hh := congrArg (fun z => f (f (f z))) he
        change f (f (f (f u))) = f (f (f (f (f x)))) at hh
        rw [h4 u huL,h4 x hx] at hh
        exact hu1 hh
      · intro he
        have hh := congrArg (fun z => f (f (f z))) he
        change f (f (f (f u))) = f (f (f (f x))) at hh
        rw [h4 u huL,h4 x hx] at hh
        exact hu0 hh
      · intro he
        have hh := congrArg (fun z => f (f (f z))) he
        change f (f (f (f u))) = f (f (f x)) at hh
        rw [h4 u huL] at hh
        exact hu3 hh
    have h4' : ∀ u ∈ L4, f (f (f (f u))) = u := fun u hu => h4 u ((hmem u).mp hu).2.2.2.2
    have hf' : ∀ u ∈ L4, f (f u) ≠ u := fun u hu => hf u ((hmem u).mp hu).2.2.2.2
    have hsmall : L4.length < (x :: xs).length := by
      change L4.length < L.length
      omega
    have hi := cycle4_count f L4 hn4 hc4 h4' hf'
    change L.length % 4 = 0
    omega
termination_by l.length
decreasing_by simpa [hEq,L4,L3,L2,L1,L] using hsmall

-- Multiplication on positive residues. These lemmas use only list arithmetic,
-- not a prime-factorization theorem, Euler's theorem, or finite-group axioms.
def mmul (m x y : Nat) : Nat := x*y % m

theorem mul_mod_arg (a b m : Nat) : a*(b%m)%m = a*b%m := by
  rw [Nat.mul_mod a (b%m) m, Nat.mod_mod, ← Nat.mul_mod a b m]

theorem mmul2 (m x y : Nat) : mmul m x (mmul m x y) = (x*x*y)%m := by
  unfold mmul
  rw [mul_mod_arg, Nat.mul_assoc]

theorem mmul3 (m x y : Nat) : mmul m x (mmul m x (mmul m x y)) = (x*x*x*y)%m := by
  rw [mmul2]
  unfold mmul
  rw [mul_mod_arg]
  congr 1
  grind

theorem mod_sum_zero (m z y : Nat) (hz : z < m) (hy : 0 < y) (hym : y < m)
    (h : (z+y)%m=0) : z+y=m := by
  by_cases hh : z+y<m
  · rw [Nat.mod_eq_of_lt hh] at h
    omega
  · rw [Nat.mod_eq_sub_mod (show m≤z+y by omega), Nat.mod_eq_of_lt (show z+y-m<m by omega)] at h
    omega

theorem square_neg_one_residue (m x : Nat) (hm : 0 < m) (hodd : m%2=1)
    (h : m ∣ x*x+1) : m%4=1 := by
  let L := List.range' 1 (m-1)
  have hL : ∀ y, y ∈ L ↔ 0<y ∧ y<m := by
    intro y
    simp only [L,List.mem_range'_1]
    omega
  have hn : L.Nodup := List.nodup_range'
  let f := mmul m x
  have hs : ∀ y ∈ L, f (f y)=m-y := by
    intro y hy
    obtain ⟨hy0,hym⟩ := (hL y).mp hy
    have hprod : m ∣ x*x*y+y := by
      have hd : m ∣ (x*x+1)*y := Nat.dvd_trans h (Nat.dvd_mul_right _ _)
      have he : (x*x+1)*y=x*x*y+y := by grind
      rwa [he] at hd
    have hsum := Nat.mod_eq_zero_of_dvd hprod
    rw [Nat.add_mod, Nat.mod_eq_of_lt hym] at hsum
    have hh := mod_sum_zero m (x*x*y%m) y (Nat.mod_lt _ hm) hy0 hym hsum
    change mmul m x (mmul m x y)=m-y
    rw [mmul2]
    omega
  have hc : ∀ y ∈ L, f y ∈ L := by
    intro y hy
    apply (hL _).mpr
    have hyy := (hL y).mp hy
    have hh := hs y hy
    refine ⟨?_,Nat.mod_lt _ hm⟩
    by_cases hz : f y=0
    · rw [hz] at hh
      have hf0 : f 0=0 := by simp [f,mmul]
      rw [hf0] at hh
      omega
    · omega
  have h4 : ∀ y ∈ L, f (f (f (f y)))=y := by
    intro y hy
    calc
      f (f (f (f y))) = m-f (f y) := hs (f (f y)) (hc _ (hc _ hy))
      _ = y := by
        rw [hs y hy]
        have hp := (hL y).mp hy
        omega
  have hf : ∀ y ∈ L, f (f y)≠y := by
    intro y hy he
    rw [hs y hy] at he
    have hp := (hL y).mp hy
    omega
  have hcount := cycle4_count f L hn hc h4 hf
  simp [L] at hcount
  omega

theorem coprime_three (m : Nat) (h : m%3≠0) : m.Coprime 3 := by
  rw [Nat.coprime_iff_gcd_eq_one, Nat.gcd_comm m 3, Nat.gcd_rec]
  have hm : m%3=1 ∨ m%3=2 := by omega
  rcases hm with he|he <;> rw [he] <;> decide

theorem cube_root_residue (m x : Nat) (hm : 0<m) (hc3 : m%3≠0)
    (h : m ∣ x*x+x+1) : m%3=1 := by
  by_cases hsmall : m=1
  · simp [hsmall]
  have hx : 0<x := by
    by_cases h0 : x=0
    · rw [h0] at h
      simp at h
      omega
    · omega
  obtain ⟨q,hq⟩ := h
  have he : x*x*x = 1 + m*(q*(x-1)) := by
    have hh : (x-1)+1=x := by omega
    have h1 : (x-1)*(x*x+x+1)+(x*x+x+1)=x*(x*x+x+1) := by
      calc
        (x-1)*(x*x+x+1)+(x*x+x+1) = ((x-1)+1)*(x*x+x+1) := by rw [Nat.add_mul,Nat.one_mul]
        _ = x*(x*x+x+1) := by rw [hh]
    have h2 : (x-1)*(x*x+x+1)+1=x*x*x := by grind
    rw [hq] at h2
    grind
  let L := List.range' 1 (m-1)
  have hL : ∀ y, y ∈ L ↔ 0<y ∧ y<m := by
    intro y
    simp only [L,List.mem_range'_1]
    omega
  have hn : L.Nodup := List.nodup_range'
  let f := mmul m x
  have h3 : ∀ y ∈ L, f (f (f y))=y := by
    intro y hy
    have hy' := (hL y).mp hy
    change mmul m x (mmul m x (mmul m x y))=y
    rw [mmul3,he,Nat.add_mul,Nat.one_mul,Nat.add_mod]
    rw [Nat.mod_eq_of_lt hy'.2,show m*(q*(x-1))*y %m=0 by rw [Nat.mul_assoc,Nat.mul_mod_right]]
    simp [Nat.mod_eq_of_lt hy'.2]
  have hf0 : f 0=0 := by simp [f,mmul]
  have hc : ∀ y ∈ L, f y ∈ L := by
    intro y hy
    apply (hL _).mpr
    have hyy := (hL y).mp hy
    have hh := h3 y hy
    refine ⟨?_,Nat.mod_lt _ hm⟩
    by_cases hz : f y=0
    · rw [hz,hf0,hf0] at hh
      omega
    · omega
  have hcop := coprime_three m hc3
  have hf : ∀ y ∈ L, f y≠y := by
    intro y hy heq
    have hy' := (hL y).mp hy
    have h2 : f (f y)=y := by rw [heq,heq]
    change x*y%m=y at heq
    change mmul m x (mmul m x y)=y at h2
    rw [mmul2] at h2
    have hprod : (x*x*y+x*y+y)%m=0 := by
      have hd : m ∣ (x*x+x+1)*y := ⟨q*y, by grind⟩
      have he : (x*x+x+1)*y=x*x*y+x*y+y := by grind
      rw [he] at hd
      exact Nat.mod_eq_zero_of_dvd hd
    rw [Nat.add_mod (x*x*y+x*y) y m,Nat.add_mod (x*x*y) (x*y) m,h2,heq,Nat.mod_eq_of_lt hy'.2] at hprod
    have hsum : (y+y+y)%m=0 := by
      rw [Nat.add_mod (y+y) y m, Nat.mod_eq_of_lt hy'.2]
      exact hprod
    have hdiv : m ∣ 3*y := by
      have he3 : 3*y=y+y+y := by omega
      rw [he3]
      exact Nat.dvd_of_mod_eq_zero hsum
    have hdy := hcop.dvd_of_dvd_mul_left hdiv
    have hz := Nat.eq_zero_of_dvd_of_lt hdy hy'.2
    omega
  have hcount := cycle3_count f L hn hc h3 hf
  simp [L] at hcount
  omega

#print axioms cycle3_count
#print axioms cycle4_count
#print axioms square_neg_one_residue
#print axioms cube_root_residue
end OrbitCycle20
