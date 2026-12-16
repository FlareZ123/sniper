import Std

namespace NearPure113

/-- Narrow integral coset key cannot wrap. -/
theorem narrowKey (p x y : Int) (hp : 0 < p) (hx : 0 ≤ x ∧ x < p)
    (hy : 0 ≤ y ∧ y < p) (hd : p ∣ x-y) : x=y := by
  have hn : (x-y).natAbs < p.natAbs := by omega
  have h0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd hn
  omega

/-- The two axes and a Bezout relation give divisibility of the interior counts. -/
theorem interiorDiv (a r B C N x y k : Int)
    (hbez : a*x+r*y=1) (hN : N=a*r*k) (hEq : N=a*B+r*C) :
    r ∣ B ∧ a ∣ C := by
  have hr : a*B=r*(a*k-C) := by
    have e : a*r*k=r*(a*k) := by ac_rfl
    rw [Int.mul_sub]
    omega
  have ha : r*C=a*(r*k-B) := by
    rw [Int.mul_sub, ← Int.mul_assoc]
    omega
  constructor
  · refine ⟨x*(a*k-C)+y*B,?_⟩
    calc
      B=(a*x+r*y)*B := by rw [hbez,Int.one_mul]
      _=x*(a*B)+(r*y)*B := by rw [Int.add_mul];congr 1 <;> ac_rfl
      _=r*(x*(a*k-C)+y*B) := by rw [hr,Int.mul_add];congr 1 <;> ac_rfl
  · refine ⟨x*C+y*(r*k-B),?_⟩
    calc
      C=(a*x+r*y)*C := by rw [hbez,Int.one_mul]
      _=(a*x)*C+y*(r*C) := by rw [Int.add_mul];congr 1 <;> ac_rfl
      _=a*(x*C+y*(r*k-B)) := by rw [ha,Int.mul_add];congr 1 <;> ac_rfl

/-- Positive interior counts force the second block, and equality is unique. -/
theorem firstInterior (a r B C N : Int) (ha : 0<a) (hr : 0<r)
    (hB : 0<B) (hC : 0<C) (hEq : N=a*B+r*C)
    (hdivB : r ∣ B) (hdivC : a ∣ C) :
    2*(a*r)≤N ∧ (N=2*(a*r) → B=r ∧ C=a) := by
  obtain ⟨b,hb⟩ := hdivB
  obtain ⟨c,hc⟩ := hdivC
  have hb1 : 1≤b := by
    by_cases hn : 1≤b
    · exact hn
    · have hh := Int.mul_le_mul_of_nonneg_left (by omega : b≤0) (by omega : 0≤r)
      simp only [Int.mul_zero] at hh
      omega
  have hc1 : 1≤c := by
    by_cases hn : 1≤c
    · exact hn
    · have hh := Int.mul_le_mul_of_nonneg_left (by omega : c≤0) (by omega : 0≤a)
      simp only [Int.mul_zero] at hh
      omega
  have e : N=(a*r)*(b+c) := by rw [hEq,hb,hc,Int.mul_add];congr 1 <;> ac_rfl
  have hp : 0<a*r := Int.mul_pos ha hr
  have hle := Int.mul_le_mul_of_nonneg_left (by omega : 2≤b+c) (by omega : 0≤a*r)
  have e2 : (a*r)*2=2*(a*r) := by ac_rfl
  refine ⟨by omega,?_⟩
  intro hn
  have hbc : b+c≤2 := by
    by_cases hh : b+c≤2
    · exact hh
    · have ht := Int.mul_lt_mul_of_pos_left (by omega : 2<b+c) hp
      omega
  have hb' : b=1 := by omega
  have hc' : c=1 := by omega
  rw [hb',Int.mul_one] at hb
  rw [hc',Int.mul_one] at hc
  exact ⟨hb,hc⟩

/-- Exact budget from the first shared hit and final shared hit, for close orders. -/
theorem exactBudget (p q h A M : Int) (hp : 0<p) (hh : 1≤h)
    (hq : p-1≤q ∧ q≤p+1) (hbig : p>2*h)
    (hM : M=2*p*A+(2*h-1)*q)
    (hl : 2*p+2*(2*h-1)*q+1≤M)
    (hu : M≤2*p*(h+1)+(2*h-1)*q) : A=h+1 := by
  have ha : A≥h+1 := by
    by_cases h0 : h+1≤A
    · exact h0
    · have hx := Int.mul_le_mul_of_nonneg_left (by omega : A≤h) (by omega : 0≤2*p)
      have hy := Int.mul_le_mul_of_nonneg_left hq.1 (by omega : 0≤2*h-1)
      have e1 : 2*p*h=2*(p*h) := by ac_rfl
      have e3 : 2*(2*h-1)*q=2*((2*h-1)*q) := by ac_rfl
      have e2 : (2*h-1)*(p-1)=2*(p*h)-p-(2*h-1) := by
        rw [Int.mul_sub,Int.mul_one,Int.sub_mul,Int.one_mul]
        have e : 2*h*p=2*(p*h) := by ac_rfl
        omega
      omega
  have ha' : A≤h+1 := by
    by_cases h0 : A≤h+1
    · exact h0
    · have hx := Int.mul_lt_mul_of_pos_left (by omega : h+1<A) (by omega : 0<2*p)
      omega
  omega

/-- Consecutive-order comparison for the two possible parent lengths. -/
theorem onset (p q h eta : Int) (hq : p-1≤q ∧ q≤p+1) (he : 0≤eta) :
    p+2*q-2*h-4≤(p-1)+(q-2*h+eta)+min p q-2 := by omega

#print axioms narrowKey
#print axioms interiorDiv
#print axioms firstInterior
#print axioms exactBudget
#print axioms onset

end NearPure113
