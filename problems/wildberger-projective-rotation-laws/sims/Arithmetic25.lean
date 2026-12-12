import Std
namespace ProjectiveArithmetic
variable {R : Type} [Lean.Grind.CommRing R]
structure M (R : Type) where
  a : R
  b : R
  c : R
  d : R
@[ext] theorem M.ext' (X Y : M R) (ha : X.a=Y.a) (hb : X.b=Y.b) (hc : X.c=Y.c) (hd : X.d=Y.d) : X=Y := by
  cases X; cases Y; simp_all
def mul (X Y : M R) : M R := ⟨X.a*Y.a+X.b*Y.c,X.a*Y.b+X.b*Y.d,X.c*Y.a+X.d*Y.c,X.c*Y.b+X.d*Y.d⟩
def det (X : M R) := X.a*X.d-X.b*X.c
def adj (X : M R) : M R := ⟨X.d,-X.b,-X.c,X.a⟩
def scale (s : R) (X : M R) : M R := ⟨s*X.a,s*X.b,s*X.c,s*X.d⟩
def dihedron (x t r s : R) : M R := ⟨x+s,r-t,r+t,x-s⟩
def I : M R := ⟨1,0,0,1⟩
def S : M R := ⟨1,0,0,-1⟩
def T : M R := ⟨0,-1,1,0⟩
def B : M R := ⟨0,1,1,0⟩

theorem det_mul (X Y : M R) : det (mul X Y) = det X * det Y := by simp [det,mul]; grind
theorem left_adj (X : M R) : mul (adj X) X = scale (det X) I := by apply M.ext' <;> simp [mul,adj,scale,det,I] <;> grind
theorem right_adj (X : M R) : mul X (adj X) = scale (det X) I := by apply M.ext' <;> simp [mul,adj,scale,det,I] <;> grind
theorem dihedron_norm (x t r s : R) : det (dihedron x t r s) = x*x+t*t-r*r-s*s := by simp [det,dihedron]; grind
theorem twice_matrix (X : M R) : dihedron (X.a+X.d) (X.c-X.b) (X.c+X.b) (X.a-X.d) = scale 2 X := by apply M.ext' <;> simp [dihedron,scale] <;> grind
theorem conjugate_S (X : M R) : mul (mul X S) (adj X) = ⟨X.a*X.d+X.b*X.c,-2*X.a*X.b,2*X.c*X.d,-X.a*X.d-X.b*X.c⟩ := by apply M.ext' <;> simp [mul,S,adj] <;> grind
theorem conjugate_B (X : M R) : mul (mul X B) (adj X) = ⟨X.b*X.d-X.a*X.c,X.a*X.a-X.b*X.b,X.d*X.d-X.c*X.c,X.a*X.c-X.b*X.d⟩ := by apply M.ext' <;> simp [mul,B,adj] <;> grind
theorem conjugate_T (X : M R) : mul (mul X T) (adj X) = ⟨X.b*X.d+X.a*X.c,-X.a*X.a-X.b*X.b,X.c*X.c+X.d*X.d,-X.b*X.d-X.a*X.c⟩ := by apply M.ext' <;> simp [mul,T,adj] <;> grind

theorem square_recover (a b c d : R) :
  ((a*a-b*b+d*d-c*c)-(d*d-c*c-a*a+b*b)) + ((c*c+d*d+a*a+b*b)-(c*c+d*d-a*a-b*b)) = 4*a*a := by grind
theorem smith_middle (u v x y a b : R) : mul (mul (⟨1,0,0,a⟩ : M R) ⟨u,v,x,y⟩) ⟨1,0,0,b⟩ = ⟨u,b*v,a*x,a*b*y⟩ := by apply M.ext' <;> simp [mul] <;> grind
theorem all_cancel_values (g d e : R) : mul (⟨1,0,0,d⟩ : M R) (mul ⟨g,-1,1,0⟩ ⟨1,0,0,e⟩) = ⟨g,-e,d,0⟩ := by apply M.ext' <;> simp [mul] <;> grind
theorem det_orient (g : R) : det (⟨g,-1,1,0⟩ : M R) = 1 := by simp [det]; grind

-- Finite parity classification at the prime 2. Use ordinary kernel reduction.
def d2 (a b c d : Fin 2) : Nat := (a.val*d.val+b.val*c.val)%2
def evenEntries (a b c d : Fin 2) : Prop := (a.val+b.val+c.val+d.val)%2=0
instance (a b c d : Fin 2) : Decidable (evenEntries a b c d) := by unfold evenEntries; infer_instance

theorem odd_det_even_count_iff_perm : ∀ a b c d : Fin 2,
  d2 a b c d = 1 → (evenEntries a b c d ↔ ((a.val=1 ∧ d.val=1 ∧ b.val=0 ∧ c.val=0) ∨ (a.val=0 ∧ d.val=0 ∧ b.val=1 ∧ c.val=1))) := by decide

theorem primitive_sum_squares_four : ∀ a b c d : Fin 4,
  (a.val%2=1 ∨ b.val%2=1 ∨ c.val%2=1 ∨ d.val%2=1) →
  (a.val^2+b.val^2+c.val^2+d.val^2)%4=0 →
  (a.val%2=1 ∧ b.val%2=1 ∧ c.val%2=1 ∧ d.val%2=1) := by decide

theorem primitive_norm_not_eight : ∀ a b c d : Fin 8,
  (a.val%2=1 ∨ b.val%2=1 ∨ c.val%2=1 ∨ d.val%2=1) →
  (a.val^2+b.val^2+c.val^2+d.val^2)%8≠0 := by decide

#print axioms det_mul
#print axioms left_adj
#print axioms right_adj
#print axioms dihedron_norm
#print axioms twice_matrix
#print axioms conjugate_S
#print axioms conjugate_B
#print axioms conjugate_T
#print axioms square_recover
#print axioms smith_middle
#print axioms all_cancel_values
#print axioms det_orient
#print axioms odd_det_even_count_iff_perm
#print axioms primitive_sum_squares_four
#print axioms primitive_norm_not_eight
end ProjectiveArithmetic
