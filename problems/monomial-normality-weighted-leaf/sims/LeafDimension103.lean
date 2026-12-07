import Std
namespace LeafDimension103
def Mem (a b c k : Nat) : Prop :=
  ∃ i j h : Nat, i+j+h=k ∧ i≤c ∧ 2*j+h≤a ∧ 2*h≤b
theorem mem_iff (a b c k : Nat) :
    Mem a b c k ↔ a+c≥k ∧ 2*a+b+4*c≥4*k := by
  constructor
  · rintro ⟨i,j,h,hs,hc,ha,hb⟩
    omega
  · intro ⟨h1,h2⟩
    let i := min c k
    let m := k-i
    have hi : i ≤ c := Nat.min_le_left _ _
    have hik : i ≤ k := Nat.min_le_right _ _
    have ham : m ≤ a := by
      dsimp [m,i]
      omega
    have hab : 4*m ≤ 2*a+b := by
      dsimp [m,i]
      omega
    let j := min m (a-m)
    let h := m-j
    have hj : j ≤ m := Nat.min_le_left _ _
    have hja : j ≤ a-m := Nat.min_le_right _ _
    refine ⟨i,j,h,?_,hi,?_,?_⟩
    · dsimp [h,m]; omega
    · dsimp [h]; omega
    · dsimp [h,j]; omega
theorem root_saturation (a b c k q : Nat) (hq : 0<q)
    (hr : Mem (q*a) (q*b) (q*c) (q*k)) : Mem a b c k := by
  rw [mem_iff] at hr ⊢
  constructor
  · apply Nat.le_of_mul_le_mul_left _ hq
    simpa [Nat.mul_add] using hr.1
  · apply Nat.le_of_mul_le_mul_left _ hq
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hr.2
def LeafMem (ell a b c d k : Nat) : Prop :=
  ∃ i j h t : Nat, i+j+h+t=k ∧ i+2*j+h≤a ∧ 2*h≤b ∧ i+t≤c ∧ ell*t≤d
theorem leaf_hole (ell d : Nat) (hd : d<ell) :
    ¬ LeafMem ell 2 1 1 d 2 := by
  rintro ⟨i,j,h,t,hs,ha,hb,hc,hy⟩
  have ht : t=0 := by
    by_cases hn : t=0
    · exact hn
    · have ht1 : 1≤t := by omega
      have hle := Nat.mul_le_mul_left ell ht1
      simp at hle
      omega
  omega
theorem leaf_root (ell d : Nat) (hd : ell≤2*d) :
    LeafMem ell 4 2 2 (2*d) 4 := by
  refine ⟨1,1,1,1,by decide,by decide,by decide,by decide,?_⟩
  simpa using hd
theorem ceiling_valid (ell : Nat) (he : 2≤ell) :
    (ell+1)/2<ell ∧ ell≤2*((ell+1)/2) := by omega
theorem floor_single (c k b a d r : Nat) (_hd : 0<d) (_hr : r<d)
    (hsmall : c*r<d) (h : d*k*b≤c*(d*a+r)) : k*b≤c*a := by
  by_cases hn : k*b≤c*a
  · exact hn
  · exfalso
    have hlt : c*a+1≤k*b := by omega
    have hmul := Nat.mul_le_mul_left d hlt
    rw [Nat.mul_add] at hmul
    simp only [Nat.mul_one] at hmul
    have h1 : d*(c*a)=c*(d*a) := by ac_rfl
    have h2 : d*(k*b)=d*k*b := by ac_rfl
    rw [h1,h2] at hmul
    rw [Nat.mul_add] at h
    omega
#print axioms mem_iff
#print axioms root_saturation
#print axioms leaf_hole
#print axioms leaf_root
#print axioms ceiling_valid
#print axioms floor_single
end LeafDimension103
