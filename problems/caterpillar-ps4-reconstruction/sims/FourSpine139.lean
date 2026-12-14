import Std

/-- Integer obstruction remaining after the second- and fourth-moment reductions.
The real parameter z is j/d, H=(g+k)/d, m=d(x+y), X=dx.
Bounds: H<=7, j<=2, m<=51, 1<=X<m/2. -/
def BadFourSpine (h j m x : Nat) : Prop :=
  3 <= h ∧ 1 <= j ∧ 3 <= m ∧ 1 <= x ∧ 2*x < m ∧ j < m ∧
  10*h*m + 336*h*j < 2559 ∧
  x*(m-x)*(2559-10*h*m-336*h*j) = 3258*j*(m-j)

instance (h j m x : Nat) : Decidable (BadFourSpine h j m x) := by
  unfold BadFourSpine
  infer_instance

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_small_obstruction : ∀ (h : Fin 8) (j : Fin 3) (m : Fin 52) (x : Fin 26),
    ¬ BadFourSpine h.val j.val m.val x.val := by decide

/-- Every positive integer tuple satisfying the necessary identity is impossible.
No bound on any original caterpillar leaf count is assumed. -/
theorem no_obstruction (h j m x : Nat) (hb : 3 <= h) (jb : 1 <= j)
    (mb : 3 <= m) (xb : 1 <= x) (xlt : 2*x < m) (jlt : j < m)
    (pos : 10*h*m + 336*h*j < 2559) :
    x*(m-x)*(2559-10*h*m-336*h*j) ≠ 3258*j*(m-j) := by
  have hm : 30*h <= 10*h*m := by
    have := Nat.mul_le_mul_left (10*h) mb
    omega
  have hj : 336*h <= 336*h*j := by
    have := Nat.mul_le_mul_left (336*h) jb
    omega
  have h8 : h < 8 := by omega
  have hm' : 30*m <= 10*h*m := by
    have h' : 30 <= 10*h := by omega
    exact Nat.mul_le_mul_right m h'
  have hj' : 1008*j <= 336*h*j := by
    have h' : 1008 <= 336*h := by omega
    exact Nat.mul_le_mul_right j h'
  have j3 : j < 3 := by omega
  have m52 : m < 52 := by omega
  have x26 : x < 26 := by omega
  exact fun eq => no_small_obstruction ⟨h,h8⟩ ⟨j,j3⟩ ⟨m,m52⟩ ⟨x,x26⟩
    ⟨hb,jb,mb,xb,xlt,jlt,pos,eq⟩

#print axioms no_small_obstruction
#print axioms no_obstruction
