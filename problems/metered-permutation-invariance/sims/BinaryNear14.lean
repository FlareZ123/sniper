import Std
namespace BinaryNear14

theorem full_near (T A q r J U : Nat)
    (hr : r<T) (hA : A+2≤T) (hlen : J*T+U=q*T+r)
    (hc : J*A+U≤q*A+min r A+1) : J=q ∧ U=r ∧ r≤A+1 := by
  have hJ : J≤q := by
    by_cases h : J≤q
    · exact h
    · have h' : q+1≤J := by omega
      have hm := Nat.mul_le_mul_right T h'
      rw [Nat.add_mul,Nat.one_mul] at hm
      omega
  obtain ⟨z,hz⟩ := Nat.exists_eq_add_of_le hJ
  subst q
  simp [Nat.add_mul] at hlen hc ⊢
  have hm := Nat.mul_le_mul_left z hA
  rw [Nat.mul_add] at hm
  have hz0 : z=0 := by omega
  subst z
  simp_all
  omega

theorem short_near (T A q r J U e : Nat)
    (hr : r<T) (hA : A+2≤T) (he : e<T) (hepos : e>0)
    (hlen : J*T+U=q*T+r+e) (hu : U≥2)
    (hc : J*A+U≤q*A+min r A+1) : J=q ∧ e=1 ∧ r≤A ∧ U=r+1 := by
  have hJ : J≤q := by
    by_cases h : J≤q
    · exact h
    · have h' : q+1≤J := by omega
      have h'' : J≤q+1 := by
        by_cases h'' : J≤q+1
        · exact h''
        · have hm := Nat.mul_le_mul_right T (show q+2≤J by omega)
          rw [Nat.add_mul] at hm
          omega
      have hj : J=q+1 := by omega
      subst J
      rw [Nat.add_mul,Nat.one_mul] at hc
      omega
  obtain ⟨z,hz⟩ := Nat.exists_eq_add_of_le hJ
  subst q
  simp [Nat.add_mul] at hlen hc ⊢
  have hm := Nat.mul_le_mul_left z hA
  rw [Nat.mul_add] at hm
  have hz0 : z=0 := by omega
  subst z
  simp_all
  omega

theorem near_deficit (base cost hits h : Nat)
    (hc : base≤cost) (hh : hits≤h) (hcost : hits≤cost)
    (heq : cost-hits+(h-1)=base) (hpos : h≥1) :
    (cost=base ∧ hits=h-1) ∨ (cost=base+1 ∧ hits=h) := by omega

theorem far_layer (j A X Y : Nat) (hj : 3≤j) (h : 3*X≤A*Y) :
    2*j*X ≤ 3*X+(j-2)*(A*Y) := by
  have h1 := Nat.mul_le_mul_left (j-2) h
  have h2 := Nat.mul_le_mul_right X (show 2*j≤3+(j-2)*3 by omega)
  simp only [Nat.add_mul,Nat.mul_assoc] at h2
  rw [Nat.mul_assoc 2 j X]
  omega

theorem second_block (A z D X Y Xz Yz : Nat)
    (hb : Xz+(A-z)*Yz≤X) (hm : Yz≤Y) (hr : Xz≤z*Y) :
    X+3*Xz+2*((A-z)+D)*Yz ≤ 3*X+(2*D+z+2)*Y := by
  have h1 := Nat.mul_le_mul_left 2 hb
  have h2 := Nat.mul_le_mul_left (2*D) hm
  simp only [Nat.mul_add,Nat.mul_assoc] at h1 h2
  simp only [Nat.mul_add,Nat.add_mul,Nat.mul_assoc]
  omega

theorem exceptional (j A z X Y Xz : Nat) (hj : 2≤j)
    (h1 : 2*X≤A*Y) (h2 : 2*Xz≤z*Y) :
    (2*j-1)*X+2*Xz ≤ 3*X+((j-2)*A+j+z)*Y := by
  have h3 := Nat.mul_le_mul_left (j-2) h1
  have h4 : 2*j-1=3+(j-2)*2 := by omega
  rw [h4]
  simp only [Nat.add_mul,Nat.mul_assoc]
  omega

#print axioms full_near
#print axioms short_near
#print axioms near_deficit
#print axioms far_layer
#print axioms second_block
#print axioms exceptional
end BinaryNear14
