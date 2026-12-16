import Std

namespace Dyadic113

/-- Narrow congruence and the divisibility of the private count difference.
    The Bezout premise expresses gcd(t,h)=1 without any library assumptions. -/
theorem blockInvariant (p h c b t dc db x y z a e : Int)
    (hp : p=h*c) (hc : 0<c)
    (hb : 1+2*b=c*t) (hd : db=b*dc+p*z)
    (hxy : x-y=2*db+dc)
    (hx : 0≤x ∧ x<c) (hy : 0≤y ∧ y<c)
    (hbez : t*a+h*e=1) : x=y ∧ h ∣ db := by
  have eq1 : x-y=c*(t*dc+2*h*z) := by
    calc
      x-y=2*(b*dc+p*z)+dc := by rw [←hd,hxy]
      _=(1+2*b)*dc+2*p*z := by
        simp only [Int.mul_add,Int.add_mul,Int.one_mul]
        ac_rfl
      _=c*(t*dc+2*h*z) := by
        rw [hb,hp,Int.mul_add]
        congr 1 <;> ac_rfl
  have hdvd : c ∣ x-y := ⟨t*dc+2*h*z,eq1⟩
  have hn : (x-y).natAbs < c.natAbs := by omega
  have hz : x-y=0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hdvd hn
  have hdc : dc = -2*db := by omega
  have hbd : (1+2*b)*db=p*z := by
    calc
      (1+2*b)*db=db+2*b*db := by rw [Int.add_mul,Int.one_mul]
      _=db-b*dc := by
        rw [hdc,Int.neg_mul,Int.mul_neg]
        have ee : b*(2*db)=2*b*db := by ac_rfl
        omega
      _=p*z := by omega
  have hcanc : c*(t*db-h*z)=0 := by
    calc
      c*(t*db-h*z)=c*(t*db)-c*(h*z) := by rw [Int.mul_sub]
      _=(c*t)*db-(h*c)*z := by congr 1 <;> ac_rfl
      _=0 := by rw [←hb,←hp,hbd,Int.sub_self]
  have hte : t*db=h*z := by
    rcases Int.mul_eq_zero.mp hcanc with h0|h1
    · omega
    · omega
  refine ⟨by omega,⟨a*z+e*db,?_⟩⟩
  calc
    db=(t*a+h*e)*db := by rw [hbez,Int.one_mul]
    _=a*(t*db)+(h*e)*db := by rw [Int.add_mul]; congr 1 <;> ac_rfl
    _=h*(a*z+e*db) := by rw [hte,Int.mul_add]; congr 1 <;> ac_rfl

/-- An interior positive B,C and a block sum divisible by 2h force N≥4h. -/
theorem firstBlock (h N B C : Int) (hh : 0<h) (hB : h≤B)
    (hC : 0<C) (hN : N=2*B+C) (hdiv : 2*h ∣ N) : 4*h≤N := by
  obtain ⟨n,hn⟩ := hdiv
  have h2 : 2≤n := by
    by_cases h0 : 2≤n
    · exact h0
    · have hle := Int.mul_le_mul_of_nonneg_left (by omega : n≤1) (by omega : 0≤2*h)
      simp only [Int.mul_one] at hle
      omega
  have hh2 := Int.mul_le_mul_of_nonneg_left h2 (by omega : 0≤2*h)
  have ee : 2*h*2=4*h := by omega
  omega

/-- If hq≥p, the next allowed block N≥6h exceeds the candidate budget. -/
theorem blockBudget (p q h N M : Int) (hp : 0<p) (hq : 0<q) (hh : 0<h)
    (hratio : p≤h*q) (hN : 4*h≤N) (hdiv : 2*h ∣ N)
    (hl : 2*p+q*N+1≤M) (hu : M≤4*p+4*h*q) : N=4*h := by
  obtain ⟨n,hn⟩ := hdiv
  by_cases h0 : N=4*h
  · exact h0
  · have h3 : 3≤n := by
      by_cases h1 : 3≤n
      · exact h1
      · have hb := Int.mul_le_mul_of_nonneg_left (by omega : n≤2) (by omega : 0≤2*h)
        have e1 : 2*h*2=4*h := by omega
        omega
    have hb := Int.mul_le_mul_of_nonneg_left h3 (by omega : 0≤2*h)
    have e2 : 2*h*3=6*h := by omega
    have hN' : 6*h≤N := by omega
    have hx := Int.mul_le_mul_of_nonneg_left hN' (by omega : 0≤q)
    have he : q*(6*h)=6*(h*q) := by ac_rfl
    have he' : 4*h*q=4*(h*q) := by ac_rfl
    omega

/-- At the final shared hit, A=2 is the first spacing that can fit the lower
    bound from either private/other-shared hit. -/
theorem exactBudget (p q h A M : Int) (hp : 0<p)
    (hM : M=2*p*A+4*h*q) (hl : 2*p+4*h*q+1≤M)
    (hu : M≤4*p+4*h*q) : A=2 ∧ M=4*p+4*h*q := by
  have h1 : A≥2 := by
    by_cases h0 : A≥2
    · exact h0
    · have hx := Int.mul_le_mul_of_nonneg_left (by omega : A≤1) (by omega : 0≤2*p)
      simp only [Int.mul_one] at hx
      omega
  have h2 : A≤2 := by
    by_cases h0 : A≤2
    · exact h0
    · have hx := Int.mul_lt_mul_of_pos_left (by omega : 2<A) (by omega : 0<2*p)
      have e1 : 2*p*2=4*p := by omega
      omega
  have h : A=2 := by omega
  subst A
  exact ⟨rfl,by omega⟩

/-- The nonnegative ordinary block has the unique integer solution B=h,C=2h
    when B is divisible by h. -/
theorem uniqueInterior (h B C : Int) (hh : 0<h) (hB : 0<B) (hC : 0<C)
    (hN : 2*B+C=4*h) (hdiv : h ∣ B) : B=h ∧ C=2*h := by
  obtain ⟨b,hb⟩ := hdiv
  have hb1 : 1≤b := by
    by_cases h0 : 1≤b
    · exact h0
    · have hx := Int.mul_le_mul_of_nonneg_left (by omega : b≤0) (by omega : 0≤h)
      simp only [Int.mul_zero] at hx
      omega
  have hb2 : b≤1 := by
    by_cases h0 : b≤1
    · exact h0
    · have hx := Int.mul_le_mul_of_nonneg_left (by omega : 2≤b) (by omega : 0≤h)
      have e1 : h*2=2*h := by ac_rfl
      omega
  have he : b=1 := by omega
  subst b
  simp only [Int.mul_one] at hb
  omega

/-- Count-envelope degree and pointwise extremal gap. -/
theorem onset (p q h i j ep et : Int)
    (hi : i=p-2*h+ep) (hj : j=q-2+et) (he : 0≤ep) (ht : 0≤et) :
    i+j+p+q-2*h-3=2*p+2*q-4*h-5+ep+et := by omega

theorem pointwiseGap (p q h R K : Int) (hr : R=2*q+p-2)
    (hk : K=2*p+2*q-4*h-5) : 4*R-3*K=2*(q-p)+12*h+7 := by omega

#print axioms blockInvariant
#print axioms firstBlock
#print axioms blockBudget
#print axioms exactBudget
#print axioms uniqueInterior
#print axioms onset
#print axioms pointwiseGap

end Dyadic113
