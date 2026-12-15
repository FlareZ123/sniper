import Std
namespace Chu139Fiber

def BoundedSum (a b n m x : Int) : Prop :=
  ∃ i j : Int, 0 ≤ i ∧ i ≤ n ∧ 0 ≤ j ∧ j ≤ m ∧ x = a*i+b*j

private theorem coprime_kernel (a b u v : Int) (hb : b ≠ 0) (hg : Int.gcd a b=1)
    (he : a*u+b*v=0) : ∃ k : Int, u=b*k ∧ v= -(a*k) := by
  have hdiv : b ∣ a*u := by
    refine ⟨-v, ?_⟩
    rw [Int.mul_neg]
    omega
  have h := (Int.dvd_gcd_mul_iff_dvd_mul (k:=b) (n:=a) (m:=u)).2 hdiv
  rw [Int.gcd_comm b a, hg] at h
  simp at h
  obtain ⟨k,hk⟩ := h
  have hcancel : b*v = b*(-(a*k)) := by
    rw [hk, <- Int.mul_assoc, Int.mul_comm a b, Int.mul_assoc] at he
    rw [Int.mul_neg]
    omega
  exact ⟨k,hk,Int.eq_of_mul_eq_mul_left hb hcancel⟩

-- A nonnegative index in a canonical congruence class is exactly a
-- nonnegative quotient with the usual floor upper bound.
theorem bounded_index (b n i I : Int) (hb : 0 < b) (hi : 0 ≤ i ∧ i < b) :
    (0 ≤ i+b*I ∧ i+b*I ≤ n) ↔ (0 ≤ I ∧ I ≤ (n-i)/b) := by
  constructor
  · intro ⟨h0,h1⟩
    constructor
    · by_cases hI0 : 0 ≤ I
      · exact hI0
      have hI : I ≤ -1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hI (Int.le_of_lt hb)
      simp at hm
      omega
    · apply (Int.le_ediv_iff_mul_le hb).2
      rw [Int.mul_comm]
      omega
  · intro ⟨h0,h1⟩
    have hm := Int.mul_nonneg (Int.le_of_lt hb) h0
    have hu := (Int.le_ediv_iff_mul_le hb).1 h1
    rw [Int.mul_comm] at hu
    omega

-- Main statement: an actual bounded sum, not a model that assumes fibers.
-- The two index-range tests make the fiber empty when a residue is absent.
theorem actual_fiber (a b n m i j k : Int)
    (ha : 0 < a) (hb : 0 < b) (hg : Int.gcd a b=1)
    (hi : 0 ≤ i ∧ i < b) (hj : 0 ≤ j ∧ j < a) :
    BoundedSum a b n m (a*i+b*j+(a*b)*k) ↔
      i ≤ n ∧ j ≤ m ∧ 0 ≤ k ∧ k ≤ (n-i)/b+(m-j)/a := by
  constructor
  · intro hs
    obtain ⟨u,v,hu0,hu1,hv0,hv1,he⟩ := hs
    have he' : a*(u-i-b*k)+b*(v-j)=0 := by grind
    obtain ⟨l,hl1,hl2⟩ := coprime_kernel a b (u-i-b*k) (v-j) (by omega) hg he'
    let I := k+l
    let J := -l
    have hu : u=i+b*I := by dsimp [I]; grind
    have hv : v=j+a*J := by dsimp [J]; grind
    have hI := (bounded_index b n i I hb hi).1 (by rw [← hu]; exact ⟨hu0,hu1⟩)
    have hJ := (bounded_index a m j J ha hj).1 (by rw [← hv]; exact ⟨hv0,hv1⟩)
    have hsum : I+J=k := by dsimp [I,J]; omega
    have hI0 := Int.mul_nonneg (Int.le_of_lt hb) hI.1
    have hJ0 := Int.mul_nonneg (Int.le_of_lt ha) hJ.1
    omega
  · intro ⟨hin,hjm,hk0,hk1⟩
    let I := min k ((n-i)/b)
    let J := k-I
    have hf := Int.ediv_nonneg (show 0 ≤ n-i by omega) (Int.le_of_lt hb)
    have hg' := Int.ediv_nonneg (show 0 ≤ m-j by omega) (Int.le_of_lt ha)
    have hI : 0 ≤ I ∧ I ≤ (n-i)/b := by dsimp [I]; omega
    have hJ : 0 ≤ J ∧ J ≤ (m-j)/a := by dsimp [J,I]; omega
    have hu := (bounded_index b n i I hb hi).2 hI
    have hv := (bounded_index a m j J ha hj).2 hJ
    refine ⟨i+b*I,j+a*J,hu.1,hu.2,hv.1,hv.2,?_⟩
    have hsum : I+J=k := by dsimp [J]; omega
    grind

-- Two canonical fibers never share a point. This verifies the actual
-- injectivity used when summing their counts over CRT residue pairs.
theorem canonical_injective (a b i j k i' j' k' : Int)
    (ha : 0 < a) (hb : 0 < b) (hg : Int.gcd a b=1)
    (hi : 0 ≤ i ∧ i < b) (hj : 0 ≤ j ∧ j < a)
    (hi' : 0 ≤ i' ∧ i' < b) (hj' : 0 ≤ j' ∧ j' < a)
    (he : a*i+b*j+(a*b)*k = a*i'+b*j'+(a*b)*k') :
    i=i' ∧ j=j' ∧ k=k' := by
  have he' : a*(i-i'+b*(k-k'))+b*(j-j')=0 := by grind
  obtain ⟨l,hl1,hl2⟩ := coprime_kernel a b (i-i'+b*(k-k')) (j-j') (by omega) hg he'
  have hl : l=0 := by
    by_cases hz : l=0
    · exact hz
    rcases (show l≤ -1 ∨ 1≤l by omega) with h|h
    · have hmul := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt ha)
      simp at hmul
      omega
    · have hmul := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt ha)
      simp at hmul
      omega
  have hk : k=k' := by
    by_cases hz : k=k'
    · exact hz
    rcases (show k-k'≤ -1 ∨ 1≤k-k' by omega) with h|h
    · have hmul := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt hb)
      simp at hmul
      rw [hl] at hl1
      simp at hl1
      omega
    · have hmul := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt hb)
      simp at hmul
      rw [hl] at hl1
      simp at hl1
      omega
  subst l
  subst k'
  simp at hl1 hl2
  omega

-- Carry correction for the canonical representative of a shifted residue.
theorem wrap_add (b i p : Int) (hb : 0 < b)
    (hi : 0 ≤ i ∧ i < b) (hp : 0 ≤ p ∧ p < b) :
    (i+p)%b = i+p-b*(if i+p≥b then 1 else 0) := by
  by_cases h : i+p≥b
  · simp [h]
    have hh : 0 ≤ i+p-b ∧ i+p-b<b := by omega
    calc
      (i+p)%b = ((i+p-b)+b)%b := by congr 1; omega
      _ = (i+p-b)%b := by simp
      _ = i+p-b := Int.emod_eq_of_lt hh.1 hh.2
  · simp [h,Int.emod_eq_of_lt (by omega : 0≤i+p) (by omega : i+p<b)]

-- Shift by d = a*p+b*q+ab*h. For x in the canonical (i,j) residue,
-- x+d has canonical residues i',j' with quotient k+h+two carries.
theorem actual_shifted_fiber (a b n m i j k p q h : Int)
    (ha : 0 < a) (hb : 0 < b) (hg : Int.gcd a b=1)
    (hi : 0 ≤ i ∧ i < b) (hj : 0 ≤ j ∧ j < a)
    (hp : 0 ≤ p ∧ p < b) (hq : 0 ≤ q ∧ q < a) :
    let ip := (i+p)%b
    let jp := (j+q)%a
    let kp := k+h+(if i+p≥b then 1 else 0)+(if j+q≥a then 1 else 0)
    BoundedSum a b n m (a*i+b*j+(a*b)*k+(a*p+b*q+(a*b)*h)) ↔
       ip≤n ∧ jp≤m ∧ 0≤kp ∧ kp≤(n-ip)/b+(m-jp)/a := by
  dsimp
  have h1 := wrap_add b i p hb hi hp
  have h2 := wrap_add a j q ha hj hq
  have he : a*i+b*j+(a*b)*k+(a*p+b*q+(a*b)*h) =
      a*((i+p)%b)+b*((j+q)%a)+(a*b)*(k+h+(if i+p≥b then 1 else 0)+(if j+q≥a then 1 else 0)) := by
    rw [h1,h2]
    grind
  rw [he]
  apply actual_fiber a b n m _ _ _ ha hb hg
  · exact ⟨Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ hb⟩
  · exact ⟨Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ ha⟩

-- The quotient is constant on the two residue intervals cut by r+1.
theorem quotient_step (n b i : Int) (hb : 0 < b) (hi : 0≤i ∧ i<b) :
    (n-i)/b = n/b - (if i>n%b then 1 else 0) := by
  have hmod0 := Int.emod_nonneg n (show b≠0 by omega)
  have hmod1 := Int.emod_lt_of_pos n hb
  have hdecomp : n%b + b*(n/b) = n := Int.emod_add_mul_ediv n b
  by_cases h : i>n%b
  · simp [h]
    have hx : n-i = (n%b-i+b)+(n/b-1)*b := by grind
    rw [hx,Int.add_mul_ediv_right _ _ (show b≠0 by omega)]
    have hsmall : (n%b-i+b)/b=0 := by
      apply Int.ediv_eq_zero_of_lt <;> omega
    omega
  · simp [h]
    have hx : n-i = (n%b-i)+(n/b)*b := by grind
    rw [hx,Int.add_mul_ediv_right _ _ (show b≠0 by omega)]
    have hsmall : (n%b-i)/b=0 := by
      apply Int.ediv_eq_zero_of_lt <;> omega
    omega

#print axioms bounded_index
#print axioms actual_fiber
#print axioms canonical_injective
#print axioms wrap_add
#print axioms actual_shifted_fiber
#print axioms quotient_step
end Chu139Fiber
