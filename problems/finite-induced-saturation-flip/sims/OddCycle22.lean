import Std
namespace OddCycle22
abbrev F := Fin 3
abbrev Mat := F × F × F × F
abbrev M3 := Fin 3 → Fin 3 → F

def mul (A B : Mat) : Mat :=
  (A.1*B.1 + A.2.1*B.2.2.1,
   A.1*B.2.1 + A.2.1*B.2.2.2,
   A.2.2.1*B.1 + A.2.2.2*B.2.2.1,
   A.2.2.1*B.2.1 + A.2.2.2*B.2.2.2)
def one : Mat := (1,0,0,1)
def negOne : Mat := (2,0,0,2)
def T (a : F) : Mat := (-a,2,1,0)
def act (A : Mat) (v : F × F) : F × F :=
  (A.1*v.1+A.2.1*v.2,A.2.2.1*v.1+A.2.2.2*v.2)
def smul (h : F) (v : F × F) : F × F := (h*v.1,h*v.2)

def mat3 (h : F) : M3 := fun i j =>
  if i == j then 0 else if (i==0 && j==2) || (i==2 && j==0) then h else 1

def inv3 (h : F) : M3 := fun i j =>
  if i == j then h else if (i==0 && j==2) || (i==2 && j==0) then -h else 2
-- For h=±1, inverse entry 0,1 is 1/2 = -1; likewise 1,2.
def mul3 (A B : M3) (i j : Fin 3) : F :=
  A i 0*B 0 j + A i 1*B 1 j + A i 2*B 2 j

theorem triangle_inverse (h : F) (hh : h != 0) :
  ∀ i j, mul3 (mat3 h) (inv3 h) i j = (if i==j then 1 else 0) := by
  revert h; decide

theorem triangle_schur_entries (h w : F) (hh : h != 0) (hw : w != 0) :
  (- inv3 h 2 2, -(w*w*inv3 h 0 0), -(w*inv3 h 2 0)) = (-h,-h,w*h) := by
  revert h w; decide

theorem zero_transfer_square : mul (T 0) (T 0) = negOne := by decide

theorem zero_transfer_no_eigen (s : F) (hs : s != 0) (v : F × F) :
    act (T 0) v = smul s v ↔ v = (0,0) := by
  obtain ⟨x,y⟩ := v
  revert s x y; decide

theorem chord_square_eigenspace (h : F) (hh : h != 0) (v : F × F) :
    act (mul (T (-h)) (T (-h))) v = v ↔ v.1 = -h*v.2 := by
  obtain ⟨x,y⟩ := v
  revert h x y; decide

theorem chord_square_other_sign (h : F) (hh : h != 0) (v : F × F) :
    act (mul (T (-h)) (T (-h))) v = smul 2 v ↔ v = (0,0) := by
  obtain ⟨x,y⟩ := v
  revert h x y; decide

theorem residual_two_vertex (h : F) (hh : h != 0) (v : F × F) :
    act (-h,2,2,-h) v = (0,0) ↔ v.1 = -h*v.2 := by
  obtain ⟨x,y⟩ := v
  revert h x y; decide

theorem same_discriminant (h s : F) (hh : h != 0) : (-h)*((-h)*s) = s := by
  revert h s; decide

theorem nonzero_bridge_schur (a b w : F) (ha : a != 0) (hb : b != 0) (hw : w != 0) :
    2*a*b*w != 0 := by
  revert a b w; decide

#print axioms triangle_inverse
#print axioms triangle_schur_entries
#print axioms zero_transfer_square
#print axioms zero_transfer_no_eigen
#print axioms chord_square_eigenspace
#print axioms chord_square_other_sign
#print axioms residual_two_vertex
#print axioms same_discriminant
#print axioms nonzero_bridge_schur
end OddCycle22
