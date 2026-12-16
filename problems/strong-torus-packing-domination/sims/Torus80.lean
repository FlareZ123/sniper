import Std

namespace Torus80

/-! Finite cycles and their iterated strong products. A signed displacement
of absolute value at most p is exactly a walk of length at most p on a cycle.
The product predicate is the maximum of the coordinate distances. -/
@[reducible] def Tor (N : Nat) : Nat → Type
  | 0 => Unit
  | j+1 => Fin N × Tor N j

def Near (N : Nat) (p : Int) (u v : Fin N) : Prop :=
  ∃ e : Int, -p ≤ e ∧ e ≤ p ∧ ((u.val : Int) + e) % N = (v.val : Int)

def Close (N : Nat) (p : Int) : (j : Nat) → Tor N j → Tor N j → Prop
  | 0, _, _ => True
  | j+1, u, v => Near N p u.1 v.1 ∧ Close N p j u.2 v.2

def W (L : Int) : Nat → Int
  | 0 => 1
  | j+1 => L * W L j

def R (L p : Int) : Nat → Int
  | 0 => 0
  | j+1 => p + L * R L p j

def enc (L : Int) (N : Nat) : (j : Nat) → Tor N j → Int
  | 0, _ => 0
  | j+1, u => (u.1.val : Int) + L * enc L N j u.2

def red (N : Nat) (hN : 0 < N) (z : Int) : Fin N :=
  ⟨(z % (N : Int)).toNat, by
    have h : (0 : Int) < N := by omega
    have h0 := Int.emod_nonneg z (by omega : (N : Int) ≠ 0)
    have h1 := Int.emod_lt_of_pos z h
    have hh := Int.toNat_of_nonneg h0
    omega⟩

@[simp] theorem red_val {N : Nat} (hN : 0 < N) (z : Int) :
    ((red N hN z).val : Int) = z % N := by
  have h : (0 : Int) < N := by omega
  exact Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega))

theorem residue {N : Nat} (x : Fin N) : (x.val : Int) % N = (x.val : Int) := by
  exact Int.emod_eq_of_lt (by omega) (by have := x.isLt; omega)

theorem W_pos {L : Int} (hL : 0 < L) (j : Nat) : 0 < W L j := by
  induction j with
  | zero => simp [W,R]
  | succ j ih => exact Int.mul_pos hL ih

theorem R_nonneg {L p : Int} (hL : 0 ≤ L) (hp : 0 ≤ p) (j : Nat) : 0 ≤ R L p j := by
  induction j with
  | zero => simp [W,R]
  | succ j ih => exact Int.add_nonneg hp (Int.mul_nonneg hL ih)

theorem R_mono {L p q : Int} (hL : 0 ≤ L) (hp : p ≤ q) (j : Nat) : R L p j ≤ R L q j := by
  induction j with
  | zero => simp [W,R]
  | succ j ih => exact Int.add_le_add hp (Int.mul_le_mul_of_nonneg_left ih hL)

theorem span {d : Int} (hd : 0 ≤ d) (j : Nat) :
    W (2*d+1) j = 2 * R (2*d+1) d j + 1 := by
  induction j with
  | zero => simp [W,R]
  | succ j ih =>
    simp only [W, R, ih, Int.mul_add, Int.mul_one]
    grind

theorem packing_bound {L : Int} (hL : 3 ≤ L) (j : Nat) :
    R L (L-2) (j+2) ≤ W L (j+2) - L - 2 := by
  induction j with
  | zero => simp [W,R]; grind
  | succ j ih =>
    change (L-2) + L * R L (L-2) (j+2) ≤ L * W L (j+2) - L - 2
    have h := Int.mul_le_mul_of_nonneg_left ih (by omega : 0 ≤ L)
    rw [Int.mul_sub, Int.mul_sub] at h
    have hsq := Int.mul_nonneg (by omega : 0 ≤ L) (by omega : 0 ≤ L-2)
    rw [Int.mul_sub] at hsq
    grind

-- A difference between canonical representatives that is congruent to zero
-- and strictly smaller than the modulus in absolute value must be zero.
theorem small_divisible {N z : Int} (hN : 0 < N) (hz0 : -N < z) (hz1 : z < N)
    (h : z % N = 0) : z = 0 := by
  have he := Int.emod_add_mul_ediv z N
  rw [h,Int.zero_add] at he
  by_cases hq : z / N ≤ 0
  · by_cases hq0 : z / N = 0
    · simp [hq0] at he; omega
    · have hq1 : z / N ≤ -1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hq1 (by omega : 0 ≤ N)
      simp at hm
      omega
  · have hq1 : 1 ≤ z / N := by omega
    have hm := Int.mul_le_mul_of_nonneg_left hq1 (by omega : 0 ≤ N)
    simp at hm
    omega

theorem congr_add_mul {N L a b c e : Int}
    (ha : a % N = b % N) (hc : c % N = e % N) :
    (a + L*c) % N = (b + L*e) % N := by
  rw [Int.add_emod, Int.add_emod b, Int.mul_emod L c, Int.mul_emod L e, ha, hc]

-- All geometrically short displacements have a small mixed-radix encoding.
-- At radii p < L, an encoding of zero implies equality of the vertices.
theorem close_encode {N : Nat} {L p : Int} (hN : 0 < N) (hL : 0 < L)
    (hp0 : 0 ≤ p) (hpL : p < L) (j : Nat) (u v : Tor N j)
    (h : Close N p j u v) : ∃ E : Int, -R L p j ≤ E ∧ E ≤ R L p j ∧
      (enc L N j u + E) % N = enc L N j v % N ∧ (E = 0 → u = v) := by
  induction j with
  | zero =>
    cases u; cases v
    exact ⟨0, by simp [R], by simp [R], rfl, fun _ => rfl⟩
  | succ j ih =>
    obtain ⟨⟨e,he0,he1,he⟩, ht⟩ := h
    obtain ⟨E,hE0,hE1,hE,hinj⟩ := ih u.2 v.2 ht
    refine ⟨e+L*E, ?_, ?_, ?_, ?_⟩
    · have hm := Int.mul_le_mul_of_nonneg_left hE0 (by omega : 0 ≤ L)
      rw [Int.mul_neg] at hm
      simp only [R]; omega
    · have hm := Int.mul_le_mul_of_nonneg_left hE1 (by omega : 0 ≤ L)
      simp only [R]; omega
    · simp only [enc]
      have hfirst : ((u.1.val : Int) + e) % N = (v.1.val : Int) % N := he.trans (residue v.1).symm
      have hh := congr_add_mul (L := L) hfirst hE
      rw [Int.mul_add] at hh
      rw [show ((u.1.val : Int) + L * enc L N j u.2 + (e + L*E)) =
          ((u.1.val : Int) + e + (L * enc L N j u.2 + L*E)) by omega]
      exact hh
    · intro hz
      have hemod : e % L = 0 := by
        have hh := congrArg (fun z : Int => z % L) hz
        rw [Int.add_mul_emod_self_left] at hh
        simpa using hh
      have hezero := small_divisible hL (by omega : -L < e) (by omega : e < L) hemod
      have hmul : L*E=0 := by omega
      have hEz : E=0 := (Int.mul_eq_zero.mp hmul).resolve_left (by omega)
      apply Prod.ext
      · apply Fin.ext
        rw [hezero,Int.add_zero,residue] at he
        omega
      · exact hinj hEz

-- Centered mixed-radix digits describe every integer in the full interval.
theorem decode_shift {N : Nat} {d : Int} (hN : 0 < N) (hd : 0 ≤ d)
    (j : Nat) (u : Tor N j) (E : Int)
    (h0 : -R (2*d+1) d j ≤ E) (h1 : E ≤ R (2*d+1) d j) :
    ∃ v : Tor N j, Close N d j u v ∧
      enc (2*d+1) N j v % N = (enc (2*d+1) N j u + E) % N := by
  induction j generalizing E with
  | zero =>
    simp only [R] at h0 h1
    have : E=0 := by omega
    subst E
    exact ⟨u, trivial, by simp [enc]⟩
  | succ j ih =>
    let L := 2*d+1
    let e := (E+d)%L-d
    let q := (E+d)/L
    have hL : 0 < L := by dsimp [L]; omega
    have he0 : -d ≤ e := by dsimp [e]; have := Int.emod_nonneg (E+d) (by omega : L ≠ 0); omega
    have he1 : e ≤ d := by dsimp [e]; have := Int.emod_lt_of_pos (E+d) hL; dsimp [L] at *; omega
    have hEq : E = e + L*q := by
      have hh := Int.emod_add_mul_ediv (E+d) L
      dsimp [e,q]; omega
    have hq0 : -R L d j ≤ q := by
      apply Int.le_ediv_of_mul_le hL
      change -(R L d j) * L ≤ E+d
      rw [Int.neg_mul, Int.mul_comm (R L d j) L]
      change -(d+L*R L d j) ≤ E at h0
      omega
    have hq1 : q ≤ R L d j := by
      apply (Int.ediv_le_iff_le_mul hL).mpr
      change E+d < R L d j * L + L
      change E ≤ d+L*R L d j at h1
      rw [Int.mul_comm (R L d j) L]
      change E+d < L * R L d j + L
      have hLdef : L = 2*d+1 := rfl
      omega
    obtain ⟨v,hv,hvenc⟩ := ih u.2 q hq0 hq1
    let w : Tor N (j+1) := (red N hN ((u.1.val : Int) + e), v)
    refine ⟨w, ⟨⟨e,he0,he1,?_,⟩,hv⟩,?_⟩
    · exact (red_val hN _).symm
    · change (((red N hN ((u.1.val : Int) + e)).val : Int) + L*enc L N j v) % N =
        ((u.1.val : Int) + L*enc L N j u.2 + E) % N
      have hfirst : ((red N hN ((u.1.val : Int) + e)).val : Int) % N = ((u.1.val : Int) + e)%N := by simp [red_val,Int.emod_emod]
      have hh := congr_add_mul (L:=L) hfirst hvenc
      rw [Int.mul_add] at hh
      rw [hEq]
      rw [show (u.1.val : Int) + L*enc L N j u.2 + (e+L*q) =
          (u.1.val : Int) + e + (L*enc L N j u.2 + L*q) by omega]
      exact hh


-- Every canonical residue is within the centered interval of one of
-- the arithmetic progression residues, including the shortened wrap gap.
theorem residue_cover {N B D r : Int} {k : Nat} (hN : 0 < N)
    (hB : B = 2*D+1) (hD : 0 ≤ D) (hk : 0 < k)
    (hr : 0 ≤ r) (hrB : r < B) (hsize : N = B*(k : Int)-r)
    (z : Int) (hz0 : 0 ≤ z) (hz1 : z < N) :
    ∃ i : Fin k, ∃ E : Int, -D ≤ E ∧ E ≤ D ∧ (z+E)%N = B*(i.val : Int) := by
  have hBp : 0 < B := by omega
  let q := (z+D)/B
  have hq0 : 0 ≤ q := Int.ediv_nonneg (by omega) (by omega)
  have hqk : q ≤ (k : Int) := by
    apply (Int.ediv_le_iff_le_mul hBp).mpr
    rw [Int.mul_comm (k : Int) B]
    omega
  have hm := Int.emod_add_mul_ediv (z+D) B
  have hmod0 := Int.emod_nonneg (z+D) (by omega : B ≠ 0)
  have hmod1 := Int.emod_lt_of_pos (z+D) hBp
  by_cases hq : q < (k : Int)
  · let i : Fin k := ⟨q.toNat,by have := Int.toNat_of_nonneg hq0; omega⟩
    have hi : (i.val : Int)=q := Int.toNat_of_nonneg hq0
    have hi' : (i.val : Int) ≤ (k : Int)-1 := by have := i.isLt; omega
    have hml := Int.mul_le_mul_of_nonneg_left hi' (by omega : 0 ≤ B)
    rw [Int.mul_sub, Int.mul_one] at hml
    have hmi := Int.mul_nonneg (by omega : 0 ≤ B) (by omega : 0 ≤ (i.val : Int))
    refine ⟨i,B*q-z,?_,?_,?_⟩
    · change (z+D)%B+B*q=z+D at hm
      omega
    · change (z+D)%B+B*q=z+D at hm
      omega
    · rw [show z+(B*q-z)=B*(i.val : Int) by rw [hi]; omega]
      exact Int.emod_eq_of_lt hmi (by omega)
  · have hqEq : q=(k : Int) := by omega
    let i : Fin k := ⟨0,hk⟩
    refine ⟨i,N-z,by omega,?_,?_⟩
    · change (z+D)%B+B*q=z+D at hm
      rw [hqEq] at hm
      omega
    · rw [show z+(N-z)=N by omega]
      simp [i]

def Center (N : Nat) (L : Int) (j k : Nat) (u : Tor N j) : Prop :=
  ∃ i : Fin k, enc L N j u % N = W L j * (i.val : Int)

theorem centers_cover {N : Nat} {d r : Int} {j k : Nat}
    (hN : 0 < N) (hd : 0 ≤ d) (hk : 0 < k) (hr : 0 ≤ r)
    (hrB : r < W (2*d+1) j) (hsize : (N : Int)=W (2*d+1) j*(k : Int)-r)
    (u : Tor N j) : ∃ v, Center N (2*d+1) j k v ∧ Close N d j u v := by
  let L := 2*d+1
  let B := W L j
  let D := R L d j
  let z := enc L N j u % N
  have hL : 0 < L := by dsimp [L]; omega
  have hD : 0 ≤ D := R_nonneg (by omega) hd j
  have hspan : B = 2*D+1 := span hd j
  have hN' : (0 : Int) < N := by omega
  have hz0 : 0 ≤ z := Int.emod_nonneg _ (by omega)
  have hz1 : z < N := Int.emod_lt_of_pos _ hN'
  obtain ⟨i,E,hE0,hE1,he⟩ := residue_cover hN' hspan hD hk hr hrB hsize z hz0 hz1
  obtain ⟨v,hv,hvenc⟩ := decode_shift hN hd j u E hE0 hE1
  refine ⟨v,⟨i,?_⟩,hv⟩
  change enc L N j v % N = B*(i.val : Int)
  rw [hvenc, ← Int.emod_add_emod]
  exact he

theorem center_residue_separation {N B r E : Int} {k : Nat}
    (hN : 0 < N) (hB : 0 < B) (hr : 0 ≤ r) (hrB : r < B)
    (hsize : N=B*(k : Int)-r)
    (i j : Fin k) (hE0 : -(B-r) < E) (hE1 : E < B-r)
    (h : (B*(i.val : Int)+E)%N = B*(j.val : Int)) : E=0 := by
  have hi : (i.val : Int) ≤ (k : Int)-1 := by have := i.isLt; omega
  have hj : (j.val : Int) ≤ (k : Int)-1 := by have := j.isLt; omega
  have hmi := Int.mul_le_mul_of_nonneg_left hi (by omega : 0 ≤ B)
  have hmj := Int.mul_le_mul_of_nonneg_left hj (by omega : 0 ≤ B)
  rw [Int.mul_sub,Int.mul_one] at hmi hmj
  have hmi0 := Int.mul_nonneg (by omega : 0 ≤ B) (by omega : 0 ≤ (i.val : Int))
  have hmj0 := Int.mul_nonneg (by omega : 0 ≤ B) (by omega : 0 ≤ (j.val : Int))
  have hjred : B*(j.val : Int)%N=B*(j.val : Int) := Int.emod_eq_of_lt hmj0 (by omega)
  have hd := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp (h.trans hjred.symm)
  have heq := small_divisible hN (by omega : -N < B*(i.val : Int)+E-B*(j.val : Int))
      (by omega : B*(i.val : Int)+E-B*(j.val : Int)<N) hd
  have heq2 : E=B*((j.val : Int)-(i.val : Int)) := by rw [Int.mul_sub]; omega
  have hE : E%B=0 := by rw [heq2, Int.mul_emod_right]
  exact small_divisible hB (by omega) (by omega) hE

theorem centers_pack {N : Nat} {L p r : Int} {j k : Nat}
    (hN : 0 < N) (hL : 0 < L) (hp0 : 0 ≤ p) (hpL : p < L)
    (hr : 0 ≤ r) (hrB : r < W L j) (hsize : (N : Int)=W L j*(k : Int)-r)
    (hbound : R L p j < W L j-r) (u v : Tor N j)
    (hu : Center N L j k u) (hv : Center N L j k v)
    (hc : Close N p j u v) : u=v := by
  obtain ⟨i,hi⟩ := hu
  obtain ⟨l,hl⟩ := hv
  obtain ⟨E,hE0,hE1,hcon,hinj⟩ := close_encode hN hL hp0 hpL j u v hc
  have hh : (W L j*(i.val : Int)+E)%N=W L j*(l.val : Int) := by
    rw [← hi,Int.emod_add_emod,hcon,hl]
  have hz := center_residue_separation (by omega : (0 : Int)<N) (W_pos hL j) hr hrB hsize i l (by omega) (by omega) hh
  exact hinj hz

-- The actual finite center list, with one preimage of every progression
-- residue for each choice of the remaining coordinates.
def all (N : Nat) : (j : Nat) → List (Tor N j)
  | 0 => [()]
  | j+1 => (all N j).flatMap (fun t => (List.finRange N).map (fun x => (x,t)))

theorem all_mem (N j : Nat) (u : Tor N j) : u ∈ all N j := by
  induction j with
  | zero => cases u; exact List.mem_cons_self
  | succ j ih =>
    exact List.mem_flatMap.mpr ⟨u.2,ih u.2,List.mem_map.mpr ⟨u.1,List.mem_finRange _,rfl⟩⟩

theorem sum_const {α : Type} (l : List α) (n : Nat) :
    (l.map (fun _ => n)).sum = l.length*n := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih,Nat.succ_mul,Nat.add_comm]

theorem all_length (N j : Nat) : (all N j).length=N^j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    unfold all
    rw [List.length_flatMap]
    simp only [List.length_map,List.length_finRange,sum_const,ih,Nat.pow_succ]

def centerList (N : Nat) (hN : 0 < N) (L : Int) (j k : Nat) : List (Tor N (j+1)) :=
  (all N j).flatMap (fun t => (List.finRange k).map
    (fun i => (red N hN (W L (j+1)*(i.val : Int)-L*enc L N j t),t)))

theorem centerList_length (N : Nat) (hN : 0 < N) (L : Int) (j k : Nat) :
    (centerList N hN L j k).length=N^j*k := by
  unfold centerList
  rw [List.length_flatMap]
  simp only [List.length_map,List.length_finRange,sum_const,all_length]

theorem centerList_mem_iff {N : Nat} {hN : 0 < N} {L r : Int} {j k : Nat}
    (hL : 0 < L) (hr : 0 ≤ r) (hrB : r < W L (j+1))
    (hsize : (N : Int)=W L (j+1)*(k : Int)-r) (u : Tor N (j+1)) :
    u ∈ centerList N hN L j k ↔ Center N L (j+1) k u := by
  let B := W L (j+1)
  have hB := W_pos hL (j+1)
  have target_range (i : Fin k) : 0 ≤ B*(i.val : Int) ∧ B*(i.val : Int)<N := by
    have hi : (i.val : Int) ≤ (k : Int)-1 := by have := i.isLt; omega
    have hh := Int.mul_le_mul_of_nonneg_left hi (by omega : 0 ≤ B)
    rw [Int.mul_sub,Int.mul_one] at hh
    exact ⟨Int.mul_nonneg (by omega) (by omega),by change (N : Int)=B*(k : Int)-r at hsize; change r<B at hrB; omega⟩
  constructor
  · intro hm
    obtain ⟨t,ht,hm⟩ := List.mem_flatMap.mp hm
    obtain ⟨i,hi,hu⟩ := List.mem_map.mp hm
    have he : u=(red N hN (B*(i.val : Int)-L*enc L N j t),t) := hu.symm
    subst u
    refine ⟨i,?_⟩
    simp only [enc,red_val]
    rw [Int.emod_add_emod,Int.sub_add_cancel]
    exact Int.emod_eq_of_lt (target_range i).1 (target_range i).2
  · intro ⟨i,hi⟩
    apply List.mem_flatMap.mpr
    refine ⟨u.2,all_mem N j u.2,List.mem_map.mpr ⟨i,List.mem_finRange _,?_⟩⟩
    apply Prod.ext
    · apply Fin.ext
      have hh := congrArg (fun z : Int => (z-L*enc L N j u.2)%N) hi
      change (( (u.1.val : Int)+L*enc L N j u.2)%N-L*enc L N j u.2)%N = (B*(i.val : Int)-L*enc L N j u.2)%N at hh
      rw [Int.emod_sub_emod,Int.add_sub_cancel,residue] at hh
      change (red N hN (B*(i.val : Int)-L*enc L N j u.2)).val = u.1.val
      have h := red_val hN (B*(i.val : Int)-L*enc L N j u.2)
      omega
    · rfl


def Covers (N d j : Nat) (S : List (Tor N j)) : Prop :=
  ∀ u : Tor N j, ∃ v, v ∈ S ∧ Close N d j u v

def Packed (N p j : Nat) (S : List (Tor N j)) : Prop :=
  ∀ u v : Tor N j, u ∈ S → v ∈ S → Close N p j u v → u=v

theorem near_symm {N : Nat} {p : Int} {u v : Fin N} (h : Near N p u v) : Near N p v u := by
  obtain ⟨e,h0,h1,he⟩ := h
  refine ⟨-e,by omega,by omega,?_⟩
  have hh := congrArg (fun z : Int => (z-e)%N) he
  rw [Int.emod_sub_emod,Int.add_sub_cancel,residue] at hh
  simpa [Int.sub_eq_add_neg] using hh.symm

theorem rowCount_le {N d : Nat} (hN : 0 < N) (v : Fin N) :
    ∀ (test : Fin N → Bool), (∀ u, test u=true → Near N (d : Int) u v) →
      ((List.finRange N).filter test).length ≤ 2*d+1 := by
  intro test htest
  let B : List (Fin N) := (List.finRange (2*d+1)).map (fun i => red N hN ((v.val : Int)+(i.val : Int)-(d : Int)))
  have hn := (List.filter_sublist (p:=test) (l:=List.finRange N)).nodup (List.nodup_finRange N)
  have hs : (List.finRange N).filter test ⊆ B := by
    intro u hu
    obtain ⟨e,h0,h1,he⟩ := near_symm (htest u (List.mem_filter.mp hu).2)
    let i : Fin (2*d+1) := ⟨(e+d).toNat,by have := Int.toNat_of_nonneg (by omega : 0 ≤ e+(d : Int)); omega⟩
    have hi : (i.val : Int) = e+(d : Int) := Int.toNat_of_nonneg (by omega)
    apply List.mem_map.mpr
    refine ⟨i,List.mem_finRange _,?_⟩
    apply Fin.ext
    change (red N hN ((v.val : Int)+(i.val : Int)-(d : Int))).val=u.val
    apply Int.natCast_inj.mp
    rw [red_val,hi,show (v.val : Int)+(e+(d : Int))-(d : Int)=(v.val : Int)+e by omega,he]
  have hh := hn.length_le_of_subset hs
  simpa [B] using hh

theorem sum_map_add {α : Type} (l : List α) (f g : α → Nat) :
    (l.map (fun x => f x + g x)).sum = (l.map f).sum+(l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_map_bound {α : Type} (l : List α) (f : α → Nat) (B : Nat)
    (h : ∀ a, a ∈ l → f a ≤ B) : (l.map f).sum ≤ l.length*B := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.succ_mul]
    omega

theorem sum_map_lower {α : Type} (l : List α) (f : α → Nat) (B : Nat)
    (h : ∀ a, a ∈ l → B ≤ f a) : l.length*B ≤ (l.map f).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.succ_mul]
    omega

theorem sum_indicator {α : Type} (l : List α) (p : α → Bool) :
    (l.map (fun x => if p x then 1 else 0)).sum = (l.filter p).length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons,List.sum_cons,List.filter_cons]
    cases hp : p a <;> simp [hp,ih,Nat.add_comm]

theorem sum_filter_swap {α β : Type} (xs : List α) (ys : List β) (p : α → β → Bool) :
    (xs.map (fun x => (ys.filter (p x)).length)).sum =
    (ys.map (fun y => (xs.filter (fun x => p x y)).length)).sum := by
  induction ys with
  | nil =>
    simp only [List.filter_nil,List.length_nil,List.map_nil,List.sum_nil]
    rw [sum_const,Nat.mul_zero]
  | cons y ys ih =>
    simp only [List.map_cons,List.sum_cons]
    have hf : (fun x => ((y::ys).filter (p x)).length) =
        fun x => (if p x y then 1 else 0) + (ys.filter (p x)).length := by
      funext x
      simp only [List.filter_cons]
      cases hp : p x y <;> simp [hp,Nat.add_comm]
    rw [hf,sum_map_add,sum_indicator,ih]

theorem slice_count {N d j B : Nat} (hN : 0 < N) (S : List (Tor N (j+1)))
    (hcov : Covers N d (j+1) S)
    (hbase : ∀ T : List (Tor N j), Covers N d j T → B ≤ T.length) :
    N*B ≤ (2*d+1)*S.length := by
  classical
  let test (u : Fin N) (v : Tor N (j+1)) : Bool := decide (Near N (d : Int) u v.1)
  have hrow (u : Fin N) : B ≤ (S.filter (test u)).length := by
    let T := (S.filter (test u)).map (fun v => v.2)
    have hT : Covers N d j T := by
      intro w
      obtain ⟨v,hv,hclose⟩ := hcov (u,w)
      exact ⟨v.2,List.mem_map.mpr ⟨v,List.mem_filter.mpr ⟨hv,by simpa [test] using hclose.1⟩,rfl⟩,hclose.2⟩
    simpa [T] using hbase T hT
  have h0 := sum_map_lower (List.finRange N) (fun u => (S.filter (test u)).length) B (fun u _ => hrow u)
  have h1 := sum_map_bound S (fun v => ((List.finRange N).filter (fun u => test u v)).length) (2*d+1)
    (fun v _ => rowCount_le hN v.1 (fun u => test u v) (fun u hu => by simpa [test] using hu))
  rw [List.length_finRange,sum_filter_swap] at h0
  exact Nat.le_trans h0 (by simpa [Nat.mul_comm] using h1)

theorem dimension_zero_lower {N d : Nat} (S : List (Tor N 0))
    (h : Covers N d 0 S) : 1 ≤ S.length := by
  obtain ⟨v,hv,_⟩ := h ()
  cases S with
  | nil => simp at hv
  | cons => simp

theorem base_count {N d : Nat} (hN : 0 < N) (S : List (Tor N 1))
    (h : Covers N d 1 S) : N ≤ (2*d+1)*S.length := by
  simpa using slice_count hN S h dimension_zero_lower

theorem exact_lower {N d r k : Nat} (hN : 0 < N) (hr : r < 2*d+1)
    (j : Nat) (hsize : N+r=(2*d+1)^(j+1)*k)
    (S : List (Tor N (j+1))) (h : Covers N d (j+1) S) : N^j*k ≤ S.length := by
  induction j generalizing k with
  | zero =>
    have hcount := base_count hN S h
    rw [show (0:Nat)+1=1 by rfl,Nat.pow_one] at hsize
    simp only [Nat.pow_zero,Nat.one_mul]
    by_cases hn : k ≤ S.length
    · exact hn
    have hk : S.length+1≤k := by omega
    have hm := Nat.mul_le_mul_left (2*d+1) hk
    rw [Nat.mul_add,Nat.mul_one] at hm
    omega
  | succ j ih =>
    let L := 2*d+1
    have hsize' : N+r=L^(j+1)*(L*k) := by
      change N+r=L^(j+2)*k at hsize
      rw [Nat.pow_succ L (j+1),Nat.mul_assoc] at hsize
      exact hsize
    have hb : ∀ T : List (Tor N (j+1)), Covers N d (j+1) T → N^j*(L*k) ≤ T.length :=
      fun T hT => ih hsize' T hT
    have hcount := slice_count hN S h hb
    change N*(N^j*(L*k)) ≤ L*S.length at hcount
    have hcount' : L*(N^(j+1)*k) ≤ L*S.length := by
      simpa only [Nat.pow_succ,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using hcount
    exact Nat.le_of_mul_le_mul_left hcount' (by dsimp [L]; omega)


-- A list of minimum possible length cannot contain repeated vertices.
theorem nodup_of_shortest {α : Type} (S : List α)
    (h : ∀ T : List α, S ⊆ T → S.length ≤ T.length) : S.Nodup := by
  induction S with
  | nil => simp
  | cons a S ih =>
    rw [List.nodup_cons]
    constructor
    · intro ha
      have hs : a::S ⊆ S := by
        intro x hx
        rcases List.mem_cons.mp hx with he|hm
        · simpa [he] using ha
        · exact hm
      have hh := h S hs
      simp at hh
      omega
    · apply ih
      intro T hT
      have hs : a::S ⊆ a::T := by
        intro x hx
        rcases List.mem_cons.mp hx with he|hm
        · exact List.mem_cons.mpr (Or.inl he)
        · exact List.mem_cons.mpr (Or.inr (hT hm))
      simpa using h (a::T) hs

theorem nodup_cover_of_lower {N d j : Nat} (S : List (Tor N j))
    (hcov : Covers N d j S)
    (hlower : ∀ T : List (Tor N j), Covers N d j T → S.length ≤ T.length) : S.Nodup := by
  apply nodup_of_shortest S
  intro T hT
  apply hlower T
  intro u
  obtain ⟨v,hv,hc⟩ := hcov u
  exact ⟨v,hT hv,hc⟩

theorem W_pow (d j : Nat) : W (2*(d : Int)+1) j = (((2*d+1)^j : Nat) : Int) := by
  induction j with
  | zero => rfl
  | succ j ih =>
    simp only [W,ih,Nat.pow_succ,Int.natCast_mul,Int.natCast_add]
    rw [Int.mul_comm]
    rfl

def Exact (N d p j K : Nat) : Prop :=
  (∃ S : List (Tor N j), S.Nodup ∧ S.length=K ∧ Covers N d j S ∧ Packed N p j S) ∧
  (∀ T : List (Tor N j), Covers N d j T → K ≤ T.length)

-- Full exact minimum, not only a constructive upper bound. Even the
-- unrestricted dominating number has the same value in this family.
theorem exact_multi {N d p r k : Nat} (hN : 0 < N) (hd : 1 ≤ d)
    (hp : p ≤ 2*d-1) (hr : r < 2*d+1) (hk : 0 < k) (j : Nat)
    (hsize : N+r=(2*d+1)^(j+2)*k) : Exact N d p (j+2) (N^(j+1)*k) := by
  let L : Int := 2*(d : Int)+1
  have hL : 3 ≤ L := by dsimp [L]; omega
  have hsize' : (N : Int)=W L (j+2)*(k : Int)-(r : Int) := by
    have hh := congrArg (fun x : Nat => (x : Int)) hsize
    simp only [Int.natCast_add,Int.natCast_mul] at hh
    rw [← W_pow] at hh
    change (N : Int)+(r : Int)=W L (j+2)*(k : Int) at hh
    omega
  have hr' : (r : Int)<L := by dsimp [L]; omega
  have hb := packing_bound hL j
  have hR := R_nonneg (by omega : 0≤L) (by omega : 0≤L-2) (j+2)
  have hrB : (r : Int)<W L (j+2) := by omega
  have hpp : (p : Int) ≤ L-2 := by dsimp [L]; omega
  have hm := R_mono (by omega : 0≤L) hpp (j+2)
  have hbound : R L (p : Int) (j+2)<W L (j+2)-(r : Int) := by omega
  let S := centerList N hN L (j+1) k
  have hlen : S.length=N^(j+1)*k := centerList_length N hN L (j+1) k
  have hmem : ∀ u : Tor N (j+2), u∈S ↔ Center N L (j+2) k u :=
    fun u => centerList_mem_iff (by omega : 0<L) (by omega : 0≤(r : Int)) hrB hsize' u
  have hcov : Covers N d (j+2) S := by
    intro u
    obtain ⟨v,hv,hc⟩ := centers_cover hN (by omega : 0≤(d : Int)) hk (by omega : 0≤(r : Int)) hrB hsize' u
    exact ⟨v,(hmem v).mpr hv,hc⟩
  have hpack : Packed N p (j+2) S := by
    intro u v hu hv hc
    exact centers_pack hN (by omega : 0<L) (by omega : 0≤(p : Int)) (by omega : (p : Int)<L)
      (by omega : 0≤(r : Int)) hrB hsize' hbound u v ((hmem u).mp hu) ((hmem v).mp hv) hc
  have hlow : ∀ T : List (Tor N (j+2)), Covers N d (j+2) T → N^(j+1)*k ≤ T.length :=
    fun T hT => exact_lower hN hr (j+1) hsize T hT
  exact ⟨⟨S,nodup_cover_of_lower S hcov (fun T hT => by rw [hlen];exact hlow T hT),hlen,hcov,hpack⟩,hlow⟩


-- A factor cycle with a gaps: r gaps of length 2d, and a-r of length 2d+1.
def cpos (d r i : Nat) : Int := (2*(d : Int)+1)*(i : Int) - (min i r : Nat)

theorem cpos_zero (d r : Nat) : cpos d r 0 = 0 := by simp [cpos]

theorem cpos_gap (d r i : Nat) :
    2*(d : Int) ≤ cpos d r (i+1)-cpos d r i ∧
    cpos d r (i+1)-cpos d r i ≤ 2*(d : Int)+1 := by
  have hmin0 : min i r ≤ min (i+1) r := by omega
  have hmin1 : min (i+1) r ≤ min i r+1 := by omega
  unfold cpos
  rw [Int.natCast_add,Int.mul_add,show ((1:Nat):Int)=1 by rfl,Int.mul_one]
  omega

theorem cpos_sep (d r i j : Nat) (hij : i<j) :
    2*(d : Int) ≤ cpos d r j-cpos d r i := by
  have hdiff : (1 : Int) ≤ (j : Int)-(i : Int) := by omega
  have hmin : (min j r : Nat) ≤ min i r+(j-i) := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left hdiff (by omega : 0≤2*(d : Int))
  unfold cpos
  rw [Int.mul_sub,Int.mul_one] at hmul
  have hh : (2*(d : Int)+1)*(j : Int)=(2*(d : Int))*(j : Int)+(j : Int) := by rw [Int.add_mul,Int.one_mul]
  have hh' : (2*(d : Int)+1)*(i : Int)=(2*(d : Int))*(i : Int)+(i : Int) := by rw [Int.add_mul,Int.one_mul]
  rw [hh,hh']
  omega

theorem cpos_nonneg (d r i : Nat) : 0≤cpos d r i := by
  by_cases hi : i=0
  · simp [hi,cpos_zero]
  · have hh := cpos_sep d r 0 i (by omega)
    rw [cpos_zero] at hh
    omega

theorem cpos_end {N d r a : Nat} (hra : r≤a) (hsize : N+r=(2*d+1)*a) : cpos d r a = (N : Int) := by
  have hh := congrArg (fun x : Nat => (x : Int)) hsize
  simp only [Int.natCast_add,Int.natCast_mul] at hh
  change (N : Int)+(r : Int)=(2*(d : Int)+1)*(a : Int) at hh
  unfold cpos
  rw [Nat.min_eq_right hra]
  omega

theorem cpos_range {N d r a : Nat} (hd : 1≤d) (hra : r≤a)
    (hsize : N+r=(2*d+1)*a) (i : Fin a) : 0≤cpos d r i.val ∧ cpos d r i.val ≤ (N : Int)-2*(d : Int) := by
  have hh := cpos_sep d r i.val a i.isLt
  rw [cpos_end hra hsize] at hh
  exact ⟨cpos_nonneg d r i.val,by omega⟩

-- Locate an integer in one of the half-open consecutive intervals.
theorem interval_index (f : Nat→Int) (a : Nat) (z : Int) (h0 : f 0≤z) (ha : z<f a) :
    ∃ i : Fin a, f i.val≤z ∧ z<f (i.val+1) := by
  induction a with
  | zero => omega
  | succ a ih =>
    by_cases h : z<f a
    · obtain ⟨i,hi0,hi1⟩ := ih h
      exact ⟨⟨i.val,by have := i.isLt; omega⟩,hi0,hi1⟩
    · exact ⟨⟨a,by omega⟩,show f a≤z by omega,ha⟩

def cycleList (N d r a : Nat) (hN : 0<N) : List (Tor N 1) :=
  (List.finRange a).map (fun i => (red N hN (cpos d r i.val),()))

theorem cycleList_length (N d r a : Nat) (hN : 0<N) : (cycleList N d r a hN).length=a := by
  unfold cycleList
  rw [List.length_map,List.length_finRange]

theorem cycle_vertex (N d r a : Nat) (hN : 0<N) (i : Fin a) :
    ((red N hN (cpos d r i.val),()) : Tor N 1) ∈ cycleList N d r a hN :=
  List.mem_map.mpr ⟨i,List.mem_finRange _,rfl⟩

theorem exact_cycle {N d p r a : Nat} (hN : 0<N) (hd : 1≤d) (hp : p≤2*d-1)
    (hr : r<2*d+1) (hra : r≤a) (ha : 0<a) (hsize : N+r=(2*d+1)*a) :
    Exact N d p 1 a := by
  let S := cycleList N d r a hN
  have hlen : S.length=a := cycleList_length N d r a hN
  have hc : Covers N d 1 S := by
    intro u
    let z : Int := u.1.val
    have hz0 : 0≤z := by dsimp [z]; omega
    have hzN : z<(N : Int) := by dsimp [z]; have := u.1.isLt; omega
    obtain ⟨i,hi0,hi1⟩ := interval_index (cpos d r) a z (by rw [cpos_zero];exact hz0) (by rw [cpos_end hra hsize];exact hzN)
    have hg := cpos_gap d r i.val
    by_cases h : z-cpos d r i.val≤(d : Int)
    · refine ⟨(red N hN (cpos d r i.val),()),cycle_vertex N d r a hN i,⟨⟨cpos d r i.val-z,by omega,by omega,?_⟩,trivial⟩⟩
      change ((u.1.val : Int)+(cpos d r i.val-z))%N = ((red N hN (cpos d r i.val)).val : Int)
      rw [red_val]
      have hz : (u.1.val : Int)=z := rfl
      rw [hz,show z+(cpos d r i.val-z)=cpos d r i.val by omega]
    · have hnext : cpos d r (i.val+1)-z≤(d : Int) := by omega
      by_cases hn : i.val+1<a
      · let l : Fin a := ⟨i.val+1,hn⟩
        refine ⟨(red N hN (cpos d r l.val),()),cycle_vertex N d r a hN l,⟨⟨cpos d r (i.val+1)-z,by omega,hnext,?_⟩,trivial⟩⟩
        change ((u.1.val : Int)+(cpos d r (i.val+1)-z))%N = ((red N hN (cpos d r l.val)).val : Int)
        rw [red_val]
        have hz : (u.1.val : Int)=z := rfl
        rw [hz,show z+(cpos d r (i.val+1)-z)=cpos d r (i.val+1) by omega]
      · have hi : i.val+1=a := by have := i.isLt; omega
        rw [hi,cpos_end hra hsize] at hnext
        let l : Fin a := ⟨0,ha⟩
        refine ⟨(red N hN (cpos d r l.val),()),cycle_vertex N d r a hN l,⟨⟨(N : Int)-z,by omega,hnext,?_⟩,trivial⟩⟩
        change ((u.1.val : Int)+((N : Int)-z))%N = ((red N hN (cpos d r 0)).val : Int)
        rw [red_val,cpos_zero]
        have hz : (u.1.val : Int)=z := rfl
        rw [hz,show z+((N : Int)-z)=(N : Int) by omega]
        simp
  have hpack : Packed N p 1 S := by
    intro u v hu hv hclose
    obtain ⟨i,_,hi⟩ := List.mem_map.mp hu
    obtain ⟨j,_,hj⟩ := List.mem_map.mp hv
    have hui : (u.1.val : Int)=cpos d r i.val := by
      rw [← hi]
      change ((red N hN (cpos d r i.val)).val : Int)=cpos d r i.val
      rw [red_val]
      have h := cpos_range hd hra hsize i
      exact Int.emod_eq_of_lt h.1 (by omega)
    have hvj : (v.1.val : Int)=cpos d r j.val := by
      rw [← hj]
      change ((red N hN (cpos d r j.val)).val : Int)=cpos d r j.val
      rw [red_val]
      have h := cpos_range hd hra hsize j
      exact Int.emod_eq_of_lt h.1 (by omega)
    obtain ⟨e,he0,he1,he⟩ := hclose.1
    have hri := cpos_range hd hra hsize i
    have hrj := cpos_range hd hra hsize j
    rw [hui,hvj] at he
    have hredj := Int.emod_eq_of_lt hrj.1 (by omega : cpos d r j.val<(N : Int))
    have hdiff := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp (he.trans hredj.symm)
    have hzero := small_divisible (by omega : (0 : Int)<N) (by omega : -(N : Int)<cpos d r i.val+e-cpos d r j.val)
      (by omega : cpos d r i.val+e-cpos d r j.val<(N : Int)) hdiff
    have hij : i.val=j.val := by
      by_cases h : i.val<j.val
      · have hs := cpos_sep d r i.val j.val h
        omega
      by_cases h' : j.val<i.val
      · have hs := cpos_sep d r j.val i.val h'
        omega
      omega
    have hij' : i=j := Fin.ext hij
    rw [← hi,← hj,hij']
  have hlower : ∀ T : List (Tor N 1), Covers N d 1 T → a≤T.length := by
    intro T hT
    have hh : N+r=(2*d+1)^(0+1)*a := by rw [show (0:Nat)+1=1 by rfl,Nat.pow_one];exact hsize
    simpa using exact_lower hN hr 0 hh T hT
  exact ⟨⟨S,nodup_cover_of_lower S hc (fun T hT => by rw [hlen];exact hlower T hT),hlen,hc,hpack⟩,hlower⟩

-- Exact simultaneous factor and product values for every dimension t=j+2.
theorem exact_family {N d p r k : Nat} (hN : 0<N) (hd : 1≤d) (hp : p≤2*d-1)
    (hr : r<2*d+1) (hk : 0<k) (j : Nat) (hsize : N+r=(2*d+1)^(j+2)*k) :
    Exact N d p 1 ((2*d+1)^(j+1)*k) ∧ Exact N d p (j+2) (N^(j+1)*k) := by
  let L := 2*d+1
  let a := L^(j+1)*k
  have hL : 0<L := by dsimp [L]; omega
  have hpw : 0<L^j := Nat.pow_pos hL
  have hLa : L≤a := by
    have hh := Nat.le_mul_of_pos_left L hpw
    rw [← Nat.pow_succ] at hh
    exact Nat.le_trans hh (Nat.le_mul_of_pos_right _ hk)
  have hs : N+r=L*a := by
    change N+r=L^(j+2)*k at hsize
    rw [Nat.pow_succ L (j+1)] at hsize
    simpa only [a,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hsize
  have hrL : r<L := hr
  have hra : r≤a := by omega
  have ha : 0<a := by omega
  exact ⟨exact_cycle (a:=a) hN hd hp hr hra ha hs,
    exact_multi hN hd hp hr hk j hsize⟩

-- The exact original square-family deficit (unbounded for r>0).
theorem square_deficit {N d p r k : Nat} (hN : 0<N) (hd : 1≤d) (hp : p≤2*d-1)
    (hr : r<2*d+1) (hk : 0<k) (hsize : N+r=(2*d+1)^2*k) :
    Exact N d p 1 ((2*d+1)*k) ∧ Exact N d p 2 (N*k) ∧
    ((2*d+1)*k)^2 - N*k = r*k := by
  obtain ⟨hfac,hprod⟩ := exact_family hN hd hp hr hk 0 hsize
  have hfac' : Exact N d p 1 ((2*d+1)*k) := by simpa [Nat.pow_succ] using hfac
  have hprod' : Exact N d p 2 (N*k) := by simpa [Nat.pow_succ] using hprod
  have hmul := congrArg (fun x : Nat => x*k) hsize
  rw [Nat.add_mul] at hmul
  have hh : ((2*d+1)*k)^2=((2*d+1)^2*k)*k := by
    simp only [Nat.pow_succ,Nat.pow_zero,Nat.one_mul,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
  rw [hh,← hmul,Nat.add_sub_cancel_left]
  exact ⟨hfac',hprod',rfl⟩

-- Literal cycle edges and padded strong-product walks.
def CycleStep (N : Nat) (u v : Fin N) : Prop :=
  u=v ∨ ((u.val : Int)+1)%N=(v.val : Int) ∨ ((u.val : Int)-1)%N=(v.val : Int)

def ProductStep (N : Nat) : (j : Nat) → Tor N j → Tor N j → Prop
  | 0, _, _ => True
  | j+1, u, v => CycleStep N u.1 v.1 ∧ ProductStep N j u.2 v.2

-- The nonloop edges are exactly the standard iterated strong-product edges:
-- each coordinate is equal or a cycle edge, and at least one changes.
def ProductEdge (N j : Nat) (u v : Tor N j) : Prop := u≠v ∧ ProductStep N j u v

def Walk {α : Type} (step : α→α→Prop) : Nat→α→α→Prop
  | 0,u,v => u=v
  | p+1,u,v => ∃ w, Walk step p u w ∧ step w v

theorem near_zero {N : Nat} (u v : Fin N) : Near N 0 u v ↔ u=v := by
  constructor
  · intro ⟨e,h0,h1,he⟩
    have hz : e=0 := by omega
    rw [hz,Int.add_zero,residue] at he
    exact Fin.ext (Int.natCast_inj.mp he)
  · intro h; subst v
    exact ⟨0,by decide,by decide,by simpa using residue u⟩

theorem near_succ {N : Nat} (hN : 0<N) (p : Nat) (u v : Fin N) :
    Near N ((p : Int)+1) u v ↔ ∃ w : Fin N, Near N (p : Int) u w ∧ CycleStep N w v := by
  constructor
  · intro ⟨e,h0,h1,he⟩
    by_cases h : -(p : Int)≤e ∧ e≤(p : Int)
    · exact ⟨v,⟨e,h.1,h.2,he⟩,Or.inl rfl⟩
    by_cases hpos : e=(p : Int)+1
    · let w := red N hN ((u.val : Int)+(p : Int))
      refine ⟨w,⟨(p : Int),by omega,by omega,(red_val hN _).symm⟩,Or.inr (Or.inl ?_)⟩
      change ((w.val : Int)+1)%N=(v.val : Int)
      rw [show (w.val : Int)=((u.val : Int)+(p : Int))%N from red_val hN _,Int.emod_add_emod]
      rw [hpos] at he
      simpa [Int.add_assoc] using he
    · have hneg : e= -(p : Int)-1 := by omega
      let w := red N hN ((u.val : Int)-(p : Int))
      refine ⟨w,⟨-(p : Int),by omega,by omega,?_⟩,Or.inr (Or.inr ?_)⟩
      · change ((u.val : Int)+ -(p : Int))%N=(w.val : Int)
        rw [← Int.sub_eq_add_neg]
        exact (red_val hN _).symm
      · change ((w.val : Int)-1)%N=(v.val : Int)
        rw [show (w.val : Int)=((u.val : Int)-(p : Int))%N from red_val hN _,Int.emod_sub_emod]
        rw [hneg] at he
        simpa [Int.sub_eq_add_neg,Int.add_assoc] using he
  · intro ⟨w,⟨e,h0,h1,he⟩,hs⟩
    rcases hs with h|h|h
    · subst v; exact ⟨e,by omega,by omega,he⟩
    · refine ⟨e+1,by omega,by omega,?_⟩
      rw [← he,Int.emod_add_emod] at h
      simpa [Int.add_assoc] using h
    · refine ⟨e-1,by omega,by omega,?_⟩
      rw [← he,Int.emod_sub_emod] at h
      simpa [Int.sub_eq_add_neg,Int.add_assoc] using h

theorem close_zero {N : Nat} (j : Nat) (u v : Tor N j) : Close N 0 j u v ↔ u=v := by
  induction j with
  | zero => cases u; cases v; simp [Close]
  | succ j ih =>
    constructor
    · intro h
      exact Prod.ext ((near_zero _ _).mp h.1) ((ih _ _).mp h.2)
    · intro h; subst v
      exact ⟨(near_zero _ _).mpr rfl,(ih _ _).mpr rfl⟩

theorem close_succ {N : Nat} (hN : 0<N) (p j : Nat) (u v : Tor N j) :
    Close N ((p : Int)+1) j u v ↔ ∃ w : Tor N j, Close N (p : Int) j u w ∧ ProductStep N j w v := by
  induction j with
  | zero => exact ⟨fun _ => ⟨u,trivial,trivial⟩,fun _ => trivial⟩
  | succ j ih =>
    constructor
    · intro h
      obtain ⟨a,ha,ha'⟩ := (near_succ hN p u.1 v.1).mp h.1
      obtain ⟨b,hb,hb'⟩ := (ih u.2 v.2).mp h.2
      exact ⟨(a,b),⟨ha,hb⟩,⟨ha',hb'⟩⟩
    · intro ⟨w,hw,hw'⟩
      exact ⟨(near_succ hN p u.1 v.1).mpr ⟨w.1,hw.1,hw'.1⟩,(ih u.2 v.2).mpr ⟨w.2,hw.2,hw'.2⟩⟩

theorem step_refl (N j : Nat) (u : Tor N j) : ProductStep N j u u := by
  induction j with
  | zero => trivial
  | succ j ih => exact ⟨Or.inl rfl,ih u.2⟩

theorem step_is_padded_edge {N j : Nat} (u v : Tor N j) : ProductStep N j u v ↔ u=v ∨ ProductEdge N j u v := by
  constructor
  · intro h
    classical
    by_cases he : u=v
    · exact Or.inl he
    · exact Or.inr ⟨he,h⟩
  · intro h
    rcases h with he|he
    · subst v; exact step_refl N j u
    · exact he.2

-- This connects the metric definitions to actual padded edge walks on the
-- literal finite strong product, with no imported graph-distance theorem.
theorem close_walk {N : Nat} (hN : 0<N) (j p : Nat) (u v : Tor N j) :
    Close N (p : Int) j u v ↔ Walk (ProductStep N j) p u v := by
  induction p generalizing v with
  | zero => exact close_zero j u v
  | succ p ih =>
    change Close N ((p : Int)+1) j u v ↔ ∃ w, Walk (ProductStep N j) p u w ∧ ProductStep N j w v
    rw [close_succ hN p j u v]
    constructor
    · intro ⟨w,hw,hs⟩; exact ⟨w,(ih w).mp hw,hs⟩
    · intro ⟨w,hw,hs⟩; exact ⟨w,(ih w).mpr hw,hs⟩

def GraphCovers (N d j : Nat) (S : List (Tor N j)) : Prop :=
  ∀ u, ∃ v, v∈S ∧ Walk (ProductStep N j) d u v

def GraphPacked (N p j : Nat) (S : List (Tor N j)) : Prop :=
  ∀ u v, u∈S → v∈S → Walk (ProductStep N j) p u v → u=v

def GraphExact (N d p j K : Nat) : Prop :=
  (∃ S : List (Tor N j), S.Nodup ∧ S.length=K ∧ GraphCovers N d j S ∧ GraphPacked N p j S) ∧
  (∀ T : List (Tor N j), GraphCovers N d j T → K≤T.length)

theorem graph_cover_iff {N d j : Nat} (hN : 0<N) (S : List (Tor N j)) : GraphCovers N d j S ↔ Covers N d j S := by
  constructor
  · intro h u; obtain ⟨v,hv,hw⟩ := h u; exact ⟨v,hv,(close_walk hN j d u v).mpr hw⟩
  · intro h u; obtain ⟨v,hv,hw⟩ := h u; exact ⟨v,hv,(close_walk hN j d u v).mp hw⟩

theorem graph_pack_iff {N p j : Nat} (hN : 0<N) (S : List (Tor N j)) : GraphPacked N p j S ↔ Packed N p j S := by
  constructor
  · intro h u v hu hv hc; exact h u v hu hv ((close_walk hN j p u v).mp hc)
  · intro h u v hu hv hc; exact h u v hu hv ((close_walk hN j p u v).mpr hc)

theorem graph_exact_iff {N d p j K : Nat} (hN : 0<N) : GraphExact N d p j K ↔ Exact N d p j K := by
  constructor
  · intro ⟨⟨S,hn,hl,hc,hp⟩,hlow⟩
    exact ⟨⟨S,hn,hl,(graph_cover_iff hN S).mp hc,(graph_pack_iff hN S).mp hp⟩,
      fun T hT => hlow T ((graph_cover_iff hN T).mpr hT)⟩
  · intro ⟨⟨S,hn,hl,hc,hp⟩,hlow⟩
    exact ⟨⟨S,hn,hl,(graph_cover_iff hN S).mpr hc,(graph_pack_iff hN S).mpr hp⟩,
      fun T hT => hlow T ((graph_cover_iff hN T).mp hT)⟩

theorem graph_exact_family {N d p r k : Nat} (hN : 0<N) (hd : 1≤d) (hp : p≤2*d-1)
    (hr : r<2*d+1) (hk : 0<k) (j : Nat) (hsize : N+r=(2*d+1)^(j+2)*k) :
    GraphExact N d p 1 ((2*d+1)^(j+1)*k) ∧ GraphExact N d p (j+2) (N^(j+1)*k) := by
  obtain ⟨h1,h2⟩ := exact_family hN hd hp hr hk j hsize
  exact ⟨(graph_exact_iff hN).mpr h1,(graph_exact_iff hN).mpr h2⟩

-- In the actual graph problem, even the fixed positive packing radius p=3
-- and fixed domination radius d=2 have unbounded finite product deficit.
theorem unbounded_positive_deficit (B : Nat) : ∃ N a b : Nat, 3≤N ∧
    GraphExact N 2 3 1 a ∧ GraphExact N 2 3 2 b ∧ B<a*a-b := by
  let k := B+1
  let N := 25*k-1
  have hk : 0<k := by dsimp [k]; omega
  have hN : 3≤N := by dsimp [N]; omega
  have hsize : N+1=(2*2+1)^2*k := by dsimp [N]; omega
  obtain ⟨h1,h2,hd⟩ := square_deficit (N:=N) (d:=2) (p:=3) (r:=1) (k:=k)
    (by omega) (by decide) (by decide) (by decide) hk hsize
  refine ⟨N,5*k,N*k,hN,(graph_exact_iff (by omega)).mpr h1,(graph_exact_iff (by omega)).mpr h2,?_⟩
  have he : (5*k)^2=5*k*(5*k) := by simp [Nat.pow_succ]
  change (5*k)^2-N*k=1*k at hd
  rw [← he,hd]
  dsimp [k]; omega

#print axioms near_succ
#print axioms close_walk
#print axioms graph_exact_family
#print axioms unbounded_positive_deficit
#print axioms span
#print axioms packing_bound
#print axioms close_encode
#print axioms decode_shift
#print axioms residue_cover
#print axioms centers_cover
#print axioms centers_pack
#print axioms centerList_mem_iff
#print axioms slice_count
#print axioms exact_lower
#print axioms exact_multi
#print axioms exact_cycle
#print axioms exact_family
#print axioms square_deficit

end Torus80
