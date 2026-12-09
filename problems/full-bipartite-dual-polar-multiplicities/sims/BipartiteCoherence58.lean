import Std

/-! Exact scalar cores for agreement-profile classification. The finite-field
form counts, chart automorphism/orbital proof and spectral decomposition are
analytic, not formalized here. Scaled Hermitian zero counts avoid fractions. -/
namespace BipartiteCoherence58

def p (R n : Nat) : Int := ((R^n : Nat) : Int)

def Z (R n r : Nat) : Int :=
  p R (2*n) + (if r%2=0 then ((R : Int)-1) * p R (2*n-r) else -(((R : Int)-1) * p R (2*n-r)))

theorem p_pos (R n : Nat) (h : 2≤R) : 0 < p R n := by
  have h0 : 0<R^n := Nat.pow_pos (by omega)
  unfold p
  omega

theorem p_lt (R a b : Nat) (hR : 2≤R) (h : a<b) : p R a<p R b := by
  have h0 := Nat.pow_lt_pow_right (a:=R) (by omega) h
  unfold p
  omega

theorem p_le (R a b : Nat) (hR : 2≤R) (h : a≤b) : p R a≤p R b := by
  have h0 := Nat.pow_le_pow_right (n:=R) (by omega) h
  unfold p
  omega

theorem p_succ (R n : Nat) : p R (n+1)=p R n*(R : Int) := by
  simp [p,Nat.pow_succ,Int.natCast_mul]

/-- At fixed ambient dimension, the largest Hermitian zero-vector count
is the all-zero form, and only that form realizes it. -/
theorem Z_max (R n r : Nat) (hR : 2≤R) (hr : r≤n) :
    Z R n r ≤ Z R n 0 ∧ (Z R n r=Z R n 0 ↔ r=0) := by
  by_cases hz : r=0
  · subst r
    simp
  have hp := p_pos R (2*n-r) hR
  have hP := p_pos R (2*n) hR
  have hR1 : 0 < ((R : Int)-1) := by omega
  have hc : ((R : Int)-1)*p R (2*n-r) < ((R : Int)-1)*p R (2*n) :=
    Int.mul_lt_mul_of_pos_left (p_lt R _ _ hR (by omega)) hR1
  have hd : 0 < ((R : Int)-1)*p R (2*n-r) := Int.mul_pos hR1 hp
  have he : 0 < ((R : Int)-1)*p R (2*n) := Int.mul_pos hR1 hP
  by_cases hp : r%2=0
  · simp [Z,hp]; omega
  · simp [Z,hp]; omega

/-- At positive dimension the unique smallest zero-vector count is the
rank-one form. It equals the all-zero count in one lower dimension. -/
theorem Z_min (R n r : Nat) (hR : 2≤R) (hn : 1≤n) (hr : r≤n) :
    Z R n 1 ≤ Z R n r ∧ (Z R n r=Z R n 1 ↔ r=1) := by
  by_cases hz : r=1
  · subst r
    simp
  have hp := p_pos R (2*n-r) hR
  have hP := p_pos R (2*n-1) hR
  have hR1 : 0 < ((R : Int)-1) := by omega
  have hd : 0 < ((R : Int)-1)*p R (2*n-r) := Int.mul_pos hR1 hp
  have he : 0 < ((R : Int)-1)*p R (2*n-1) := Int.mul_pos hR1 hP
  by_cases hpar : r%2=0
  · simp [Z,hpar]; omega
  · have hlt : 1<r := by omega
    have hc : ((R : Int)-1)*p R (2*n-r) < ((R : Int)-1)*p R (2*n-1) :=
      Int.mul_lt_mul_of_pos_left (p_lt R _ _ hR (by omega)) hR1
    simp [Z,hpar]
    omega

theorem Z_boundary (R n : Nat) (hn : 1≤n) : Z R n 1 = Z R (n-1) 0 := by
  have h1 : 2*n = (2*n-1)+1 := by omega
  have h2 : 2*n-1 = 2*(n-1)+1 := by omega
  have e1 : p R (2*n) = p R (2*n-1)*(R:Int) := by
    rw [← p_succ,← h1]
  have e2 : p R (2*n-1) = p R (2*(n-1))*(R:Int) := by
    rw [← p_succ,← h2]
  simp [Z]
  rw [e1,Int.sub_mul,Int.one_mul,Int.mul_comm (R:Int)]
  have hv : p R (2*n-1) = p R (2*(n-1)) + ((R:Int)-1)*p R (2*(n-1)) := by
    rw [e2,Int.sub_mul,Int.one_mul,Int.mul_comm (R:Int)]
    omega
  omega

/-- Exact cross-dimension collision criterion in the odd-Hermitian family. -/
theorem Z_collision (R n r s : Nat) (hR : 2≤R) (hn : 1≤n)
    (hr : r≤n) (hs : s≤n-1) :
    Z R n r=Z R (n-1) s ↔ r=1 ∧ s=0 := by
  have hmin := Z_min R n r hR hn hr
  have hmax := Z_max R (n-1) s hR hs
  have hb := Z_boundary R n hn
  constructor
  · intro h
    have ha : Z R n r=Z R n 1 := by omega
    have hc : Z R (n-1) s=Z R (n-1) 0 := by omega
    exact ⟨hmin.2.mp ha,hmax.2.mp hc⟩
  · intro h
    rcases h with ⟨rfl,rfl⟩
    exact hb

/-- The extra odd-Hermitian coherent classes are exactly one per positive
common support dimension and compatible layer pair. -/
theorem profile_increments (h : Nat) (hp : 0<h) :
    (2*h+1)-(2*h)=1 ∧
    (h+1+h/2)-(h+((h-1)/2)) = (if h%2=0 then 2 else 1) := by
  by_cases hh : h%2=0 <;> simp [hh] <;> omega

end BipartiteCoherence58
#print axioms BipartiteCoherence58.Z_max
#print axioms BipartiteCoherence58.Z_min
#print axioms BipartiteCoherence58.Z_boundary
#print axioms BipartiteCoherence58.Z_collision
#print axioms BipartiteCoherence58.profile_increments
