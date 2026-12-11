import Lean

/-! Independent uniform arithmetic certificate for rank-four RF counterexamples.
The family is the subfamily a=4, b=4t+7 of the general handwritten theorem.
No external libraries or native evaluation are used. -/
namespace EtoFamily15

def g2 (t : Nat) := 8*t+14
def g3 (t : Nat) := 16*t+23
def g4 (t : Nat) := 16*t+27
def F (t : Nat) := 24*t+34

def value (t x y z w : Nat) := 8*x + g2 t*y + g3 t*z + g4 t*w
def mem (t n : Nat) : Prop := ∃ x y z w : Nat, value t x y z w = n

-- Bound a coefficient by a fixed small integer without nonlinear automation.
private theorem coeff_bound {a b k n : Nat} (h : a*b ≤ n) (hk : a*k > n) : b < k := by
  by_cases hb : b < k
  · exact hb
  · have hh : a*k ≤ a*b := Nat.mul_le_mul_left a (Nat.le_of_not_gt hb)
    omega

private theorem odd_bound {t z w n : Nat}
    (h : g3 t*z + g4 t*w ≤ n) (hn : 2*g3 t > n) : z+w ≤ 1 := by
  have hw : g3 t*w ≤ g4 t*w := Nat.mul_le_mul_right w (by unfold g3 g4; omega)
  have he : g3 t*(z+w) ≤ n := by rw [Nat.mul_add]; omega
  have hb := coeff_bound (k:=2) he (by rw [Nat.mul_comm]; exact hn)
  omega

-- If the sum of two coefficients is at most 1, there are exactly three cases.
private theorem pair_small {z w : Nat} (h : z+w ≤ 1) :
    (z=0 ∧ w=0) ∨ (z=1 ∧ w=0) ∨ (z=0 ∧ w=1) := by omega

-- Parity without assuming a symbolic product is handled by omega.
private theorem evenPart (t x y : Nat) : (8*x + g2 t*y) % 2 = 0 := by
  unfold g2
  rw [Nat.add_mul, Nat.mul_assoc]
  -- 8*t*y = 8*(t*y)
  omega

theorem gap (t : Nat) : ¬ mem t (F t) := by
  rintro ⟨x,y,z,w,h⟩
  unfold value at h
  have hzw := odd_bound (t:=t) (z:=z) (w:=w) (n:=F t) (by omega) (by unfold F g3; omega)
  have he := evenPart t x y
  rcases pair_small hzw with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · simp only [Nat.mul_zero, Nat.add_zero] at h
    have hy : y < 3 := coeff_bound (by omega : g2 t*y ≤ F t) (by unfold g2 F; omega)
    have hy' : y=0 ∨ y=1 ∨ y=2 := by omega
    rcases hy' with rfl | rfl | rfl <;> simp [g2, F, Nat.mul_succ] at h <;> omega
  · simp [g3, F] at h; omega
  · simp [g4, F] at h; omega

private theorem block (t r : Nat) (hr : r < 8) : mem t (F t+1+r) := by
  have hh : r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 ∨ r=6 ∨ r=7 := by omega
  rcases hh with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨t+1,0,0,1,by simp [value,g2,g3,g4,F]; omega⟩
  · exact ⟨t+1,2,0,0,by simp [value,g2,g3,g4,F,Nat.mul_succ]; omega⟩
  · exact ⟨0,1,1,0,by simp [value,g2,g3,g4,F]; omega⟩
  · exact ⟨2*t+3,1,0,0,by simp [value,g2,g3,g4,F]; omega⟩
  · exact ⟨t+2,0,1,0,by simp [value,g2,g3,g4,F]; omega⟩
  · exact ⟨3*t+5,0,0,0,by simp [value,g2,g3,g4,F]; omega⟩
  · exact ⟨0,1,0,1,by simp [value,g2,g3,g4,F]; omega⟩
  · exact ⟨0,3,0,0,by simp [value,g2,g3,g4,F,Nat.mul_succ]; omega⟩

theorem conductor (t n : Nat) (hn : F t < n) : mem t n := by
  let r := (n-F t-1)%8
  let q := (n-F t-1)/8
  have hr : r < 8 := Nat.mod_lt _ (by decide)
  have hn' : n=F t+1+r+8*q := by dsimp [r,q]; omega
  obtain ⟨x,y,z,w,h⟩ := block t r hr
  exact ⟨x+q,y,z,w,by unfold value at *; omega⟩

-- The four generators are individually indecomposable into the other three.
theorem minimal1 (t y z w : Nat) : value t 0 y z w ≠ 8 := by
  intro h; unfold value at h
  have h1 : y < 1 := coeff_bound (by omega : g2 t*y ≤ 8) (by unfold g2; omega)
  have h2 : z < 1 := coeff_bound (by omega : g3 t*z ≤ 8) (by unfold g3; omega)
  have h3 : w < 1 := coeff_bound (by omega : g4 t*w ≤ 8) (by unfold g4; omega)
  have : y=0 ∧ z=0 ∧ w=0 := by omega
  rcases this with ⟨rfl,rfl,rfl⟩; simp at h

theorem minimal2 (t x z w : Nat) : value t x 0 z w ≠ g2 t := by
  intro h; unfold value at h
  have h1 : z < 1 := coeff_bound (by omega : g3 t*z ≤ g2 t) (by unfold g2 g3; omega)
  have h2 : w < 1 := coeff_bound (by omega : g4 t*w ≤ g2 t) (by unfold g2 g4; omega)
  have : z=0 ∧ w=0 := by omega
  rcases this with ⟨rfl,rfl⟩; simp [g2] at h; omega

theorem minimal3 (t x y w : Nat) : value t x y 0 w ≠ g3 t := by
  intro h; unfold value at h
  have hw : w < 1 := coeff_bound (by omega : g4 t*w ≤ g3 t) (by unfold g3 g4; omega)
  have : w=0 := by omega
  subst w; simp at h
  have he := evenPart t x y; unfold g3 at h; omega

theorem minimal4 (t x y z : Nat) : value t x y z 0 ≠ g4 t := by
  intro h; unfold value at h
  have hz : z < 2 := coeff_bound (by omega : g3 t*z ≤ g4 t) (by unfold g3 g4; omega)
  have hh : z=0 ∨ z=1 := by omega
  have he := evenPart t x y
  rcases hh with rfl | rfl
  · simp [g4] at h; omega
  · simp [g3,g4] at h
    have hy : y < 1 := coeff_bound (by omega : g2 t*y ≤ 4) (by unfold g2; omega)
    have : y=0 := by omega
    subst y; simp at h; omega

-- All four factorization sets at F+g_i are singletons.
theorem row1 (t y z w : Nat) (h : value t 0 y z w = F t+8) :
    y=3 ∧ z=0 ∧ w=0 := by
  unfold value at h
  have hzw := odd_bound (t:=t) (z:=z) (w:=w) (n:=F t+8) (by omega) (by unfold F g3; omega)
  have he := evenPart t 0 y
  simp at he
  rcases pair_small hzw with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · simp at h
    have hy : y < 4 := coeff_bound (by omega : g2 t*y ≤ F t+8) (by unfold g2 F; omega)
    have hh : y=0 ∨ y=1 ∨ y=2 ∨ y=3 := by omega
    rcases hh with rfl | rfl | rfl | rfl <;> simp [F,g2,Nat.mul_succ] at h <;> omega
  · simp [F,g3] at h; omega
  · simp [F,g4] at h; omega

theorem row2 (t x z w : Nat) (h : value t x 0 z w = F t+g2 t) :
    x=4*t+6 ∧ z=0 ∧ w=0 := by
  unfold value at h; simp at h
  have hww : w < 2 := coeff_bound (by omega : g4 t*w ≤ F t+g2 t) (by unfold F g2 g4; omega)
  have hzz : z < 3 := coeff_bound (by omega : g3 t*z ≤ F t+g2 t) (by unfold F g2 g3; omega)
  have hh : w=0 ∨ w=1 := by omega
  have hh' : z=0 ∨ z=1 ∨ z=2 := by omega
  rcases hh with rfl | rfl <;> rcases hh' with rfl | rfl | rfl <;>
    simp [F,g2,g3,g4,Nat.mul_succ] at h <;> omega

theorem row3 (t x y w : Nat) (h : value t x y 0 w = F t+g3 t) :
    x=2*t+2 ∧ y=1 ∧ w=1 := by
  unfold value at h; simp at h
  have hw : w < 3 := coeff_bound (by omega : g4 t*w ≤ F t+g3 t) (by unfold F g3 g4; omega)
  have hh : w=0 ∨ w=1 ∨ w=2 := by omega
  have he := evenPart t x y
  rcases hh with rfl | rfl | rfl
  · simp [F,g3] at h; omega
  · simp [g3,g4,F] at h
    have hy : y < 3 := coeff_bound (by omega : g2 t*y ≤ 24*t+30) (by unfold g2; omega)
    have hh' : y=0 ∨ y=1 ∨ y=2 := by omega
    rcases hh' with rfl | rfl | rfl <;> simp [g2,Nat.mul_succ] at h <;> omega
  · simp [F,g3,g4,Nat.mul_succ] at h; omega

theorem row4 (t x y z : Nat) (h : value t x y z 0 = F t+g4 t) :
    x=2*t+3 ∧ y=1 ∧ z=1 := by
  unfold value at h; simp at h
  have hz : z < 3 := coeff_bound (by omega : g3 t*z ≤ F t+g4 t) (by unfold F g3 g4; omega)
  have hh : z=0 ∨ z=1 ∨ z=2 := by omega
  have he := evenPart t x y
  rcases hh with rfl | rfl | rfl
  · simp [F,g4] at h; omega
  · simp [F,g3,g4] at h
    have hy : y < 3 := coeff_bound (by omega : g2 t*y ≤ 24*t+38) (by unfold g2; omega)
    have hh' : y=0 ∨ y=1 ∨ y=2 := by omega
    rcases hh' with rfl | rfl | rfl <;> simp [g2,Nat.mul_succ] at h <;> omega
  · simp [F,g3,g4,Nat.mul_succ] at h; omega

-- Explicit witness rows; RF row arithmetic is integer arithmetic with diagonal -1.
theorem rowWitness (t : Nat) :
    value t 0 3 0 0 = F t+8 ∧
    value t (4*t+6) 0 0 0 = F t+g2 t ∧
    value t (2*t+2) 1 0 1 = F t+g3 t ∧
    value t (2*t+3) 1 1 0 = F t+g4 t := by
  simp [value,F,g2,g3,g4,Nat.mul_succ]; omega

def rowA : Fin 4 → Int := fun i => if i.val=0 then -1 else if i.val=1 then 3 else 0
def rowB (t : Nat) : Fin 4 → Int := fun i => if i.val=0 then 4*(t:Int)+6 else if i.val=1 then -1 else 0
def rowC (t : Nat) : Fin 4 → Int := fun i => if i.val=0 then 2*(t:Int)+2 else if i.val=2 then -1 else 1
def rowD (t : Nat) : Fin 4 → Int := fun i => if i.val=0 then 2*(t:Int)+3 else if i.val=3 then -1 else 1

theorem dependency (t : Nat) (i : Fin 4) :
    rowA i + rowB t i = rowC t i + rowD t i := by
  have hh : i.val=0 ∨ i.val=1 ∨ i.val=2 ∨ i.val=3 := by omega
  rcases i with ⟨i,hi⟩
  simp at hh
  rcases hh with rfl | rfl | rfl | rfl <;> simp [rowA,rowB,rowC,rowD] <;> omega

#print axioms gap
#print axioms conductor
#print axioms minimal1
#print axioms minimal2
#print axioms minimal3
#print axioms minimal4
#print axioms row1
#print axioms row2
#print axioms row3
#print axioms row4
#print axioms rowWitness
#print axioms dependency
end EtoFamily15
