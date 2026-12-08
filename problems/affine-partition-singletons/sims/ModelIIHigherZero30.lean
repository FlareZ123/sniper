import Std

/-! Supporting scalar/size identities for the higher-zero reciprocal-defect obstruction. -/
namespace ModelIIHigherZero30
open Lean.Grind

theorem progression_decomposition (m j : Nat) (hj : 1≤j) (hjm : j≤m) :
    j*(m-1)=(j-1)*m+(m-j) := by
  have hm : 1≤m := by omega
  have e1 : j*(m-1)+j=j*m := by
    calc
      j*(m-1)+j=j*(m-1)+j*1 := by simp
      _ = j*((m-1)+1) := by rw [Nat.mul_add]
      _ = j*m := by congr 1; omega
  have e2 : (j-1)*m+m=j*m := by
    calc
      (j-1)*m+m=(j-1)*m+1*m := by simp
      _ = ((j-1)+1)*m := by rw [Nat.add_mul]
      _ = j*m := by congr 1; omega
  omega

theorem odd_modulus_unit (m : Nat) (hm : 1≤m) :
    2*m*m-1=2*(m-1)*(m+1)+1 := by
  have h : (m-1)+1=m := by omega
  have h2 : (m-1)*(m+1)+m+1=m*m+m := by
    have e : ((m-1)+1)*(m+1)=m*(m+1) := by rw [h]
    rw [Nat.add_mul, Nat.one_mul, Nat.mul_add, Nat.mul_one] at e
    omega
  have h3 : (m-1)*(m+1)+1=m*m := by omega
  have h4 : 2*((m-1)*(m+1))+2=2*(m*m) := by
    calc
      2*((m-1)*(m+1))+2=2*((m-1)*(m+1))+2*1 := by simp
      _=2*((m-1)*(m+1)+1) := (Nat.mul_add 2 ((m-1)*(m+1)) 1).symm
      _=2*(m*m) := by rw [h3]
  rw [Nat.mul_assoc 2 m m, Nat.mul_assoc 2 (m-1) (m+1)]
  omega

theorem trace_defect_cleared {F : Type} [Field F] (char2 : ∀ x : F, x+x=0)
    (w r : F) : (w+r)^2+(w+r)+w^2+w=r^2+r := by
  have h := char2 (1:F)
  grind

/-- The two Möbius values attached to a translated Artin--Schreier pair are reciprocal. -/
theorem mobius_reciprocal {F : Type} [Field F] (x : F)
    (hx : x≠0) (hy : x+1≠0) :
    (x*(x+1)⁻¹)*((x+1)*x⁻¹)=1 := by
  have h1 := Field.inv_mul_cancel hx
  have h2 := Field.inv_mul_cancel hy
  grind

theorem even_size_obstruction (z m u : Nat) (hz : 2*z≤m) (hu : u≤z)
    (h : m+1≤2*(z-u)-1) : False := by omega

theorem inactive_required (q m ordinary mass : Nat) (hq : q=2*m) (hm : 0<m)
    (ho : ordinary+q=q*q) (h : mass+3*m=q*q) (ha : ordinary≤mass) : False := by omega

#print axioms progression_decomposition
#print axioms odd_modulus_unit
#print axioms trace_defect_cleared
#print axioms mobius_reciprocal
#print axioms even_size_obstruction
#print axioms inactive_required
end ModelIIHigherZero30
