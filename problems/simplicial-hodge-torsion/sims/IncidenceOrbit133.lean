import Std

namespace IncidenceOrbit133

theorem point_image_iff (n t u w a b c x y : Int)
    (ht : t*a + n*b = 1) (hw : w = n*c) :
    (∃ s z r1 r2 : Int, x = t*s + u*z + n*r1 ∧ y = w*z + n*r2) ↔
    ∃ r : Int, y = n*r := by
  constructor
  · intro h
    obtain ⟨s, z, r1, r2, _, hy⟩ := h
    refine ⟨c*z+r2, ?_⟩
    rw [hy, hw, Int.mul_add, Int.mul_assoc]
  · intro h
    obtain ⟨r, hr⟩ := h
    refine ⟨a*x, 0, b*x, r, ?_, ?_⟩
    · calc
        x = (t*a+n*b)*x := by rw [ht, Int.one_mul]
        _ = t*(a*x)+u*0+n*(b*x) := by simp [Int.add_mul, Int.mul_assoc]
    · simpa using hr

theorem hyperplane_surjective (n t a b x y : Int) (ht : t*a+n*b=1) :
    ∃ s z r1 r2 : Int, x = s+n*r1 ∧ y = (t-1)*s+t*z+n*r2 := by
  let v := y-(t-1)*x
  refine ⟨x, a*v, 0, b*v, by simp, ?_⟩
  calc
    y = (t-1)*x+v := by dsimp [v]; omega
    _ = (t-1)*x+(t*a+n*b)*v := by rw [ht, Int.one_mul]
    _ = (t-1)*x+t*(a*v)+n*(b*v) := by simp [Int.add_mul, Int.mul_assoc, Int.add_assoc]

theorem common_row (a : Int) (xs : List Int) :
    (xs.map (fun x => a*x)).sum = a*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.mul_add]

theorem common_row_zero (a : Int) (xs : List Int) (h : xs.sum = 0) :
    (xs.map (fun x => a*x)).sum = 0 := by rw [common_row, h, Int.mul_zero]

theorem scalar_point_zero (n q w x : Int) (h : q = n*w) : ∃ z : Int, q*x = n*z := by
  exact ⟨w*x, by rw [h, Int.mul_assoc]⟩

theorem scalar_hyperplane_surj (x : Int) : ∃ y : Int, 1*y=x := ⟨x, Int.one_mul x⟩

theorem projective_eigenvalue (q w : Int) : q*w-(q-1)*w=w := by
  rw [Int.sub_mul, Int.one_mul]
  omega

theorem constant_eigenvalue (q w n : Int) : q*w+w*(n-(q-1))=w*(n+1) := by
  simp [Int.mul_sub, Int.mul_add, Int.mul_comm]
  omega

end IncidenceOrbit133

#print axioms IncidenceOrbit133.point_image_iff
#print axioms IncidenceOrbit133.hyperplane_surjective
#print axioms IncidenceOrbit133.common_row
#print axioms IncidenceOrbit133.common_row_zero
#print axioms IncidenceOrbit133.scalar_point_zero
#print axioms IncidenceOrbit133.scalar_hyperplane_surj
#print axioms IncidenceOrbit133.projective_eigenvalue
#print axioms IncidenceOrbit133.constant_eigenvalue
