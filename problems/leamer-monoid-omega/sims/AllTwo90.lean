import Std

namespace AllTwo

/-- The canonical deficit of any progression step is strictly below w.
  This is the crucial global infinite-column bound, independent of the
  first-wrap condition. -/
theorem deficit_lt_w (m w b d j : Nat) (hm : 0<m) (hw : 0<w)
    (hs : d*m < b*w) : j*d < w*(j*b/m+1) := by
  have hdiv : m*(j*b/m)+(j*b)%m=j*b := Nat.div_add_mod (j*b) m
  have hrem := Nat.mod_lt (j*b) hm
  have hj : j*b < m*(j*b/m+1) := by rw [Nat.mul_add, Nat.mul_one]; omega
  have h1 := Nat.mul_le_mul_left j (Nat.le_of_lt hs)
  have h2 := Nat.mul_lt_mul_of_pos_right hj hw
  have h3 : (j*d)*m < (w*(j*b/m+1))*m := by
    have h1' : (j*d)*m <= (j*b)*w := by simpa [Nat.mul_assoc] using h1
    have h2' : (j*b)*w < (w*(j*b/m+1))*m := by
      simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h2
    exact Nat.lt_of_le_of_lt h1' h2'
  exact Nat.lt_of_mul_lt_mul_right h3

/-- Positivity of the gap places w strictly above d times the maximal
  number of consecutive nonwrapping steps. -/
theorem tau_budget (m w b d : Nat) (_hb : 0<b) (hm : 0<m)
    (hd : 0<d) (hs : d*m<b*w) : d*((m-1)/b)<w := by
  have h : b*((m-1)/b)<=m-1 := Nat.mul_div_le (m-1) b
  have h1 : d*(b*((m-1)/b))<d*m := Nat.mul_lt_mul_of_pos_left (by omega) hd
  have h2 : (d*((m-1)/b))*b<w*b := by
    have h1' : (d*((m-1)/b))*b<d*m := by
      simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h1
    have hs' : d*m<w*b := by simpa [Nat.mul_comm] using hs
    exact Nat.lt_trans h1' hs'
  exact Nat.lt_of_mul_lt_mul_right h2

/-- A gap witness with j+2 heavy slots cannot have a factorization of
  length >=3 using a residue carry. H and J count heavy/light terms. -/
theorem carried_gap_witness (m w b d L tau j B c H J : Nat)
    (_hd : 0<d) (_hb : 0<b) (ht : 2<=tau) (hj : 1<=j) (hjt : j<=tau)
    (hm : L+b=m) (hL : m<2*L) (hB : B+b*j+1=m)
    (hw : d*tau<w) (hc : 1<=c)
    (ha : d*H+w*c<=d*(j+2)) (hres : L*J<=B+m*c) : H+J<=2 := by
  have hA : d*(j+2)<=d*(tau+2) := Nat.mul_le_mul_left d (by omega)
  have hD : d*(tau+2)<=2*(d*tau) := by
    have h := Nat.mul_le_mul_left d (show tau+2<=tau*2 by omega)
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
  have hc1 : c=1 := by
    by_cases h : c=1
    · exact h
    · have hh : w*2<=w*c := Nat.mul_le_mul_left w (by omega)
      omega
  subst c
  simp only [Nat.mul_one] at ha hres
  have hBlt : B<L := by
    have hh : b*1<=b*j := Nat.mul_le_mul_left b hj
    simp only [Nat.mul_one] at hh
    omega
  by_cases hlt : j<tau
  · have hh : d*(j+2)<=d*(tau+1) := Nat.mul_le_mul_left d (by omega)
    simp only [Nat.mul_add, Nat.mul_one] at hh ha
    have hH : H=0 := by
      by_cases hh0 : H=0
      · exact hh0
      · have h := Nat.mul_le_mul_left d (show 1<=H by omega)
        simp only [Nat.mul_one] at h
        omega
    have hJ : J<=2 := by
      by_cases hj0 : J<=2
      · exact hj0
      · have h := Nat.mul_le_mul_left L (show 3<=J by omega)
        omega
    omega
  · have hje : j=tau := by omega
    subst j
    rw [Nat.mul_add] at ha
    have hH : H<=1 := by
      by_cases hh0 : H<=1
      · exact hh0
      · have h := Nat.mul_le_mul_left d (show 2<=H by omega)
        omega
    have hBm : B+m<2*L := by
      have h := Nat.mul_le_mul_left b ht
      omega
    have hJ : J<=1 := by
      by_cases hj0 : J<=1
      · exact hj0
      · have h := Nat.mul_le_mul_left L (show 2<=J by omega)
        omega
    omega

/-- At the sharp minimum-length witness a carry cannot coexist with two
  positive summands. -/
theorem carried_mu_witness (m w d L tau c H J : Nat)
    (_hd : 0<d) (ht : 2<=tau) (hL : m<2*L)
    (hw : d*tau<w) (hc : 1<=c)
    (ha : d*H+w*c<=d*(tau+1)) (hres : L*J<=m*c) : H+J<=1 := by
  have hA : d*(tau+1)<=2*(d*tau) := by
    have h := Nat.mul_le_mul_left d (show tau+1<=tau*2 by omega)
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
  have hc1 : c=1 := by
    by_cases h : c=1
    · exact h
    · have hh := Nat.mul_le_mul_left w (show 2<=c by omega)
      omega
  subst c
  simp only [Nat.mul_one, Nat.mul_add] at ha hres
  have hH : H=0 := by
    by_cases hh0 : H=0
    · exact hh0
    · have h := Nat.mul_le_mul_left d (show 1<=H by omega)
      simp only [Nat.mul_one] at h
      omega
  have hJ : J<=1 := by
    by_cases hj0 : J<=1
    · exact hj0
    · have h := Nat.mul_le_mul_left L (show 2<=J by omega)
      omega
  omega

/-- Whenever a factorization has >=tau+2 starts, removing the universal
  residue-zero ray of cost f leaves a positive start. -/
theorem long_factor_residual (A B d L tau f : Nat)
    (hd : 0<d) (hf : f<d*(tau+1))
    (hcap : tau+2<=A/d+(if L<=B then 1 else 0)) :
    f<=A ∧ (d<=A-f ∨ L<=B) := by
  split at hcap
  · rename_i hB
    have hh : d*(tau+1)<=A := by
      have hh' : tau+1<=A/d := by omega
      have h := (Nat.le_div_iff_mul_le hd).1 hh'
      simpa [Nat.mul_comm] using h
    exact ⟨by omega, Or.inr hB⟩
  · rename_i hB
    have hh : d*(tau+2)<=A := by
      have hh' : tau+2<=A/d := by omega
      have h := (Nat.le_div_iff_mul_le hd).1 hh'
      simpa [Nat.mul_comm] using h
    have hsplit : d*(tau+2)=d*(tau+1)+d := by rw [show tau+2=(tau+1)+1 by omega,Nat.mul_add,Nat.mul_one]
    rw [hsplit] at hh
    exact ⟨by omega, Or.inl (by omega)⟩

#print axioms deficit_lt_w
#print axioms tau_budget
#print axioms carried_gap_witness
#print axioms carried_mu_witness
#print axioms long_factor_residual

end AllTwo
