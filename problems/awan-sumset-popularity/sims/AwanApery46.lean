import Lean

namespace AwanApery46

-- A reflection in the midpoint of two coordinatewise opposite points stays
-- in their bounding box; its affine costs are reflected too.
theorem reflection_box (i₀ i i₁ j₀ j j₁ : Int)
    (hi₀ : i₀ ≤ i) (hi₁ : i ≤ i₁) (hj₀ : j₀ ≤ j) (hj₁ : j ≤ j₁) :
    i₀ ≤ i₀+i₁-i ∧ i₀+i₁-i ≤ i₁ ∧ j₀ ≤ j₀+j₁-j ∧ j₀+j₁-j ≤ j₁ := by omega

theorem reflection_cost (a b i₀ i i₁ j₀ j j₁ : Int) :
    a*(i₀+i₁-i)+b*(j₀+j₁-j) =
    (a*i₀+b*j₀)+(a*i₁+b*j₁)-(a*i+b*j) := by
  simp [Int.mul_add, Int.mul_sub]
  omega

theorem flip_det (l H p y k : Int) :
    p*(k*H-y)-(k*p-l)*H = l*H-p*y := by
  simp [Int.mul_sub, Int.sub_mul, Int.mul_assoc]
  have he : p*(k*H) = k*(p*H) := by ac_rfl
  omega

theorem flip_ratio (l H p y k : Int) :
    (k*H-y)*p-H*(k*p-l) = l*H-p*y := by
  simp [Int.mul_sub, Int.sub_mul, Int.mul_assoc]
  have he : k*(H*p) = H*(k*p) := by ac_rfl
  have hy : y*p = p*y := Int.mul_comm ..
  have hl : H*l = l*H := Int.mul_comm ..
  omega

theorem run_det (l H p y d e J : Int) (hd : d=l-p) (he : e=H-y) :
    (l-J*d)*(H+J*e)-(p-J*d)*(y+J*e) = l*H-p*y := by
  rw [hd,he]
  simp only [Int.mul_add,Int.mul_sub,Int.sub_mul,Int.mul_assoc]
  grind

-- Ordered endpoints make consecutive overlap the only correction, even
-- when either interval is empty. This is the pointwise membership identity.
def mem (a b x : Int) : Prop := a ≤ x ∧ x ≤ b

theorem consecutive_union (a b c d e f x : Int)
    (_hac : a ≤ c) (hce : c ≤ e) (hbd : b ≤ d) (_hdf : d ≤ f) :
    ((mem a b x ∨ mem c d x) ∧ mem e f x) ↔ (mem c d x ∧ mem e f x) := by
  simp [mem]
  omega

theorem overlap_len (a b c d : Int) (hac : a ≤ c) (hbd : b ≤ d) :
    max 0 (min b d - max a c + 1) = max 0 (b-c+1) := by
  omega

theorem rectangle_new (h p H t α β : Int) :
    h+1-(t*p+α)-β-t*(H-p)=h-t*H+1-α-β := by
  simp [Int.mul_sub]
  omega

theorem rectangle_overlap (h p H θ r t α β : Int) (hr : r=p-H+θ) :
    h+1-(t*p+α)-β+(t-1)*r-t*θ=h-t*H-r+1-α-β := by
  rw [hr]
  simp only [Int.mul_add,Int.mul_sub,Int.sub_mul,Int.one_mul]
  omega

theorem run_overlap (h H r e s j : Int) :
    h-(H+j*e)-(r-j*s)=h-H-r+j*(s-e) := by
  simp [Int.mul_sub]
  omega

#print axioms reflection_box
#print axioms reflection_cost
#print axioms flip_det
#print axioms flip_ratio
#print axioms run_det
#print axioms consecutive_union
#print axioms overlap_len
#print axioms rectangle_new
#print axioms rectangle_overlap
#print axioms run_overlap
end AwanApery46
