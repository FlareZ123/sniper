import Std

theorem crossPivotIdentity (a b c d x y : Int) :
  x*(a*d-b*c) = a*(x*d-y*c)-c*(x*b-y*a) := by grind

theorem linePadding (n x r M : Int) (hx : x=1+M*r) :
  (n*x+M*r)%M=n%M := by
  have h : n*x+M*r=n+M*(n*r+r) := by rw [hx]; grind
  rw [h,Int.add_emod,Int.mul_emod]
  simp

theorem exactDivision (N D M a : Nat) (hd : D>0)
    (hN : N=D*a) (hm : M*D ∣ N) : M ∣ a := by
  obtain ⟨k,hk⟩:=hm
  have h : D*a=D*(M*k) := by rw [← hN,hk]; simp [Nat.mul_comm,Nat.mul_left_comm]
  exact ⟨k,Nat.eq_of_mul_eq_mul_left hd h⟩

theorem powerDifference (p d : Nat) : p-1 ∣ p^d-1 := by
  by_cases hp : p=0
  · subst p; cases d <;> simp
  have hpp : 1≤p := by omega
  induction d with
  | zero => simp
  | succ d ih =>
    obtain ⟨k,hk⟩:=ih
    refine ⟨p*k+1,?_⟩
    have hpow : 1≤p^d := Nat.one_le_pow _ _ hpp
    have h1 : p=p-1+1 := by omega
    have h2 : p^d=p^d-1+1 := by omega
    have h3 : p*p^d=(p-1)*(p*k+1)+1 := by
      calc
        p*p^d = p*((p-1)*k+1) := by rw [← hk,← h2]
        _ = (p-1)*(p*k+1)+1 := by
          rw [Nat.mul_add,Nat.mul_one,Nat.mul_add,Nat.mul_one]
          rw [← Nat.mul_assoc p (p-1) k, Nat.mul_comm p (p-1), Nat.mul_assoc]
          omega
    rw [Nat.pow_succ,Nat.mul_comm (p^d) p,h3]
    omega

#print axioms crossPivotIdentity
#print axioms linePadding
#print axioms exactDivision
#print axioms powerDifference
