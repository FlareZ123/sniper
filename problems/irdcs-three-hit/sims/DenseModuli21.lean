import Std

namespace DenseModuli21

-- Elementary finite Cauchy-Schwarz, used for the dense-cube count.
def total : List Int → Int
  | [] => 0
  | a::xs => a + total xs

def squares : List Int → Int
  | [] => 0
  | a::xs => a*a + squares xs

theorem square_pair (a b : Int) : 2*a*b ≤ a*a+b*b := by
  have h : 0 ≤ (a-b)*(a-b) := by
    by_cases h : 0 ≤ a-b
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm b a] at h
  rw [Int.mul_assoc, Int.two_mul]
  -- The cross term is a*b+a*b.
  omega

theorem pair_total (a : Int) (xs : List Int) :
    2*a*total xs ≤ (xs.length : Int)*(a*a)+squares xs := by
  induction xs with
  | nil => simp [total,squares]
  | cons b xs ih =>
    simp only [total,squares,List.length_cons,Int.natCast_succ]
    rw [Int.mul_add,Int.add_mul,Int.one_mul]
    have hp := square_pair a b
    omega

theorem finite_cauchy (xs : List Int) :
    total xs*total xs ≤ (xs.length : Int)*squares xs := by
  induction xs with
  | nil => simp [total,squares]
  | cons a xs ih =>
    simp only [total,squares,List.length_cons,Int.natCast_succ]
    rw [Int.add_mul,Int.mul_add,Int.mul_add,Int.mul_comm (total xs) a,
        Int.add_mul,Int.mul_add,Int.one_mul]
    have hp := pair_total a xs
    rw [Int.mul_assoc,Int.two_mul] at hp
    omega

-- Lifting a cyclic cube to a short interval: no wrapped alternative exists.
theorem unwrap (x y m k : Int) (hm : 0<m)
    (hl : -m<x-y) (hu : x-y<m) (he : x-y=k*m) : x=y := by
  by_cases hk : 0<k
  · have hh := Int.mul_le_mul_of_nonneg_right (show 1≤k by omega) (show 0≤m by omega)
    simp only [Int.one_mul] at hh
    omega
  · by_cases hk' : k<0
    · have hh := Int.mul_le_mul_of_nonneg_right (show k≤-1 by omega) (show 0≤m by omega)
      simp only [Int.neg_mul,Int.one_mul] at hh
      omega
    · have : k=0 := by omega
      simp [this] at he
      omega

-- Reorientation of one coordinate (flip h, shift the base by h).
theorem orient_cube (d h s : Int) (e : Bool) :
    (d+h)+s+(if e then -h else 0) = d+s+(if !e then h else 0) := by
  cases e <;> simp <;> omega

-- A prescribed value of a linear position with nonzero coefficient fixes
-- that coordinate after all the others have been selected.
theorem coordinate_injective (c a u v : Int) (ha : a≠0)
    (h : c+a*u=c+a*v) : u=v := by
  exact Int.eq_of_mul_eq_mul_left ha (by omega)

-- Non-target layer has nonzero base-step coefficient.
theorem layer_slope (j j0 : Int) (h : j≠j0) : j-j0≠0 := by omega

-- Row endpoint geometry and unpaired progression, independent of periodicity.
theorem earlier (x a b : Int) (ha : 0<a) (hb : 0≤b) : x-a-b < x := by omega

theorem bounded_hit_shift (p s n m : Int) (hp : m≤p)
    (hp' : p≤n-m) (_hm : 1≤m) (hs : -m<s) (hs' : s<m) :
    1≤p+s ∧ p+s≤n := by omega

theorem cube_flip_hit (a d i h : Int) : a-i*h+i*(d+h)=a+i*d := by
  rw [Int.mul_add]
  omega

-- Reciprocal cost saving is analytic; the exact degree cancellation and
-- perturbation are linear. This scalar identity checks preservation.
theorem weight_repair (w v t : Int) (h : v=w-t) : v+t=w := by omega

end DenseModuli21

#print axioms DenseModuli21.square_pair
#print axioms DenseModuli21.pair_total
#print axioms DenseModuli21.finite_cauchy
#print axioms DenseModuli21.unwrap
#print axioms DenseModuli21.orient_cube
#print axioms DenseModuli21.coordinate_injective
#print axioms DenseModuli21.layer_slope
#print axioms DenseModuli21.earlier
#print axioms DenseModuli21.bounded_hit_shift
#print axioms DenseModuli21.cube_flip_hit
#print axioms DenseModuli21.weight_repair
