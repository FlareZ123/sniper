import Std

namespace ImaginaryFiber30

-- The p-fold packing estimate, as a scalar consequence of the incidence bound.
theorem weight_half (p m w : Nat) (hp : 3 ≤ p)
    (hm : 2*m ≤ p*(p+1)) (hw : p*p+w ≤ w*p+m) : p ≤ 2*w := by
  by_cases h : p ≤ 2*w
  · exact h
  · exfalso
    have hlt : 2*w < p := by omega
    have hh : (2*w+1)*(p-1) ≤ p*(p-1) :=
      Nat.mul_le_mul_right (p-1) (by omega)
    have heq : p*(p-1) + p = p*p := by
      have he : p-1+1 = p := by omega
      calc
        p*(p-1)+p = p*(p-1+1) := by rw [Nat.mul_add, Nat.mul_one]
        _ = p*p := by rw [he]
    have heq2 : (2*w+1)*(p-1) + (2*w+1) = (2*w+1)*p := by
      have he : p-1+1 = p := by omega
      calc
        (2*w+1)*(p-1)+(2*w+1) = (2*w+1)*(p-1+1) := by rw [Nat.mul_add, Nat.mul_one]
        _ = (2*w+1)*p := by rw [he]
    have hprod : (2*w+1)*p = 2*(w*p)+p := by
      rw [Nat.add_mul, Nat.one_mul, Nat.mul_assoc]
    have hmp : p*(p+1) = p*p+p := by rw [Nat.mul_add, Nat.mul_one]
    omega

theorem weight_strict (p m w : Nat) (hp : 3 ≤ p) (hodd : p%2 = 1)
    (hm : 2*m ≤ p*(p+1)) (hw : p*p+w ≤ w*p+m) : p < 2*w := by
  have h := weight_half p m w hp hm hw
  omega

theorem two_heavy_conflict (p w v : Nat) (h1 : p < 2*w) (h2 : p < 2*v) : p < w+v := by
  omega

theorem class_total (p a b k : Nat) (hp : 3 ≤ p)
    (ha : a < p) (hb : b < p) (hpos : 0 < k) (h : a+b = k*p) : k = 1 := by
  by_cases hk : k = 1
  · exact hk
  · exfalso
    have hk2 : 2 ≤ k := by omega
    have hh := Nat.mul_le_mul_right p hk2
    omega

-- Count square-valued nonzero residues of lambda^2-C for a few odd primes.
-- This is diagnostic only; the general proof uses the elementary factorization
-- (lambda-z)(lambda+z)=C, which gives exactly p-1 pairs.
def squareNonzero (p x : Nat) : Bool :=
  x % p != 0 && (List.range p).any (fun a => a*a%p == x%p)
def charCount (p c : Nat) : Nat :=
  ((List.range p).filter (fun a => squareNonzero p ((a*a+p-c)%p))).length

def allChar (p : Nat) : Bool :=
  (List.range p).all (fun c => c==0 || 2*charCount p c ≤ p-1)
theorem p3_char : allChar 3 = true := by decide
theorem p5_char : allChar 5 = true := by decide
theorem p7_char : allChar 7 = true := by decide
theorem p11_char : allChar 11 = true := by decide

#print axioms weight_half
#print axioms weight_strict
#print axioms two_heavy_conflict
#print axioms class_total
#print axioms p3_char
#print axioms p5_char
#print axioms p7_char
#print axioms p11_char

end ImaginaryFiber30
