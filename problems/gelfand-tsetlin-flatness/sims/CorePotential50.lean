import Std

namespace CorePotential50

def height (a : Int) : Nat := if 0 < a then (a - 1).toNat else (-a).toNat

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fact n

def sf : Nat → Nat
  | 0 => 1
  | n+1 => sf n * fact (n+1)

def pairPotential (a : Int) : Nat := sf (height a)

theorem height_complement (a : Int) : height (1-a) = height a := by
  unfold height
  split <;> split <;> omega

theorem pair_complement (a : Int) : pairPotential (1-a) = pairPotential a := by
  unfold pairPotential
  rw [height_complement]

theorem height_positive {d : Int} (hd : 0 < d) : height d = (d-1).toNat := by
  simp [height, hd]

theorem height_negative {d : Int} (hd : 0 < d) : height (-d) = d.toNat := by
  have h : ¬ 0 < -d := by omega
  unfold height
  rw [ite_eq_right h, Int.neg_neg]

theorem height_neg_step {d : Int} (hd : 0 < d) : height (-d) = height d + 1 := by
  rw [height_negative hd, height_positive hd]
  omega

theorem pair_adjacent_ratio {d : Int} (hd : 0 < d) :
    pairPotential (-d) = pairPotential d * fact d.toNat := by
  unfold pairPotential
  rw [height_neg_step hd]
  rw [sf]
  have hh : height d + 1 = d.toNat := by
    rw [height_positive hd]
    omega
  rw [hh]

theorem pair_wrap_ratio {d : Int} (hd : 0 < d) :
    pairPotential (d+1) = pairPotential (1-d) * fact d.toNat := by
  have h₁ : d+1 = 1-(-d) := by omega
  rw [h₁, pair_complement, pair_complement, pair_adjacent_ratio hd]

-- Integral doubled quadratic contribution of a single runner pair.
theorem pair_quadratic (a : Int) :
    (height a : Int) * ((height a : Int)+1) = a*(a-1) := by
  unfold height
  split
  next h =>
    have he : (((a-1).toNat : Nat) : Int) = a-1 := by omega
    rw [he]
    rw [show a-1+1 = a by omega]
    exact Int.mul_comm _ _
  next h =>
    have he : (((-a).toNat : Nat) : Int) = -a := by omega
    rw [he]
    rw [show -a + 1 = -(a-1) by omega]
    exact Int.neg_mul_neg _ _

-- The non-wrap pair difference changes from d to -d.
theorem adjacent_size_increment (d : Int) :
    (-d)*(-d-1) - d*(d-1) = 2*d := by
  rw [show -d-1 = -(d+1) by omega]
  rw [Int.neg_mul_neg, Int.mul_add, Int.mul_sub, Int.mul_one]
  omega

-- The wrap pair difference changes from 1-d to 1+d.
theorem wrap_size_increment (d : Int) :
    (1+d)*d - (1-d)*(-d) = 2*d := by
  rw [Int.add_mul, Int.sub_mul, Int.one_mul, Int.one_mul, Int.mul_neg]
  omega

-- In a wrap reflection the two differences involving an intermediate
-- runner become complements of the two old differences, interchanged.
theorem wrap_middle_pair (a b : Int) :
    pairPotential (1-b) * pairPotential (1-a) = pairPotential a * pairPotential b := by
  rw [pair_complement, pair_complement, Nat.mul_comm]

end CorePotential50

#print axioms CorePotential50.height_complement
#print axioms CorePotential50.pair_adjacent_ratio
#print axioms CorePotential50.pair_wrap_ratio
#print axioms CorePotential50.pair_quadratic
#print axioms CorePotential50.adjacent_size_increment
#print axioms CorePotential50.wrap_size_increment
#print axioms CorePotential50.wrap_middle_pair
