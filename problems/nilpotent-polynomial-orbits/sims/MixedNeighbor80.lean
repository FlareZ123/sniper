import Std

set_option maxHeartbeats 1500000

namespace MixedNeighbor80

def iter (f : Int → Int) : Nat → Int → Int
  | 0, x => x
  | n+1, x => f (iter f n x)

def f2 (r x : Int) : Int := -(r+1)*x+(r+1)^2

def f3 (r k x : Int) : Int := x+1-k*(x-r)*(x-r-1)

def f4 (D x : Int) : Int := -2*x+16*D

theorem hit_two (r : Int) (hr : r > 0) :
    iter (f2 r) 0 r = r ∧ iter (f2 r) 1 r = r+1 ∧ iter (f2 r) 2 r = 0 ∧
    iter (f2 r) 0 r > 0 ∧ iter (f2 r) 1 r > 0 := by
  simp [iter, f2]
  grind

theorem hit_three (r k : Int) (hr : r > 0) (hk : 2*k = r+3) :
    iter (f3 r k) 0 r = r ∧ iter (f3 r k) 1 r = r+1 ∧
    iter (f3 r k) 2 r = r+2 ∧ iter (f3 r k) 3 r = 0 ∧
    iter (f3 r k) 0 r > 0 ∧ iter (f3 r k) 1 r > 0 ∧ iter (f3 r k) 2 r > 0 := by
  simp [iter, f3]
  grind

theorem hit_four (D : Int) (hD : D > 0) :
    iter (f4 D) 0 (5*D) = 5*D ∧ iter (f4 D) 1 (5*D) = 6*D ∧
    iter (f4 D) 2 (5*D) = 4*D ∧ iter (f4 D) 3 (5*D) = 8*D ∧
    iter (f4 D) 4 (5*D) = 0 ∧
    iter (f4 D) 0 (5*D) > 0 ∧ iter (f4 D) 1 (5*D) > 0 ∧
    iter (f4 D) 2 (5*D) > 0 ∧ iter (f4 D) 3 (5*D) > 0 := by
  simp [iter, f4]
  grind

theorem neighbor_congruence (A U B p : Int) (hA : p ∣ A) (hU : p ∣ U-1)
    (hB : B*(A+1) = A-U) : p ∣ B+1 := by
  obtain ⟨a,ha⟩ := hA
  obtain ⟨u,hu⟩ := hU
  exact ⟨a-u-B*a, by grind⟩

theorem cancel_coprime_factor (A B R x y k : Int)
    (hcop : A*x+B*y=1) (hprod : A*R=B*k) : B ∣ R := by
  exact ⟨k*x+y*R, by grind⟩

theorem neighbor_repunits (A B R U r j x y : Int) (hA : A+1 ≠ 0)
    (hB : A-U=B*(A+1)) (hdiv : r+A=j*(A-U))
    (hrep : r+A=A*(A+1)*R) (hcop : A*x+B*y=1) : B ∣ R := by
  have h : (A+1)*(A*R)=(A+1)*(B*j) := by grind
  have h2 := Int.eq_of_mul_eq_mul_left hA h
  exact cancel_coprime_factor A B R x y j hcop h2

theorem residue_bits_mul (X a b j k : Int) (hX : X%2=0)
    (ha : a=1+j*X) (hb : b=1+k*X) : ∃ t : Int,
    a*b = 1+(j+k)*X+2*X*t := by
  have h : X=2*(X/2) := by omega
  refine ⟨j*k*(X/2), ?_⟩
  grind

theorem negative_sign_guard (B : Int) (hB : B%4=1)
    (habs : (B.natAbs : Int)%4=1) : B>0 := by omega

theorem positive_sign_guard (B : Int) (hB : B%4=3)
    (habs : (B.natAbs : Int)%4=1) : B<0 := by omega

#print axioms hit_two
#print axioms hit_three
#print axioms hit_four
#print axioms neighbor_congruence
#print axioms cancel_coprime_factor
#print axioms neighbor_repunits
#print axioms residue_bits_mul
#print axioms negative_sign_guard
#print axioms positive_sign_guard
end MixedNeighbor80
