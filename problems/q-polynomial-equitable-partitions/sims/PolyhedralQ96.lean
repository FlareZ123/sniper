import Std

namespace PolyhedralQ96

-- A pair (u,v) denotes u + v*sqrt(5).  We only use integer coefficients;
-- `scale` is the positive common denominator of an entry form.
def bit (b : Bool) : Int := if b then 1 else 0

def binary (scale : Int) (z : Int × Int) : Prop :=
  z.2 = 0 ∧ (z.1 = 0 ∨ z.1 = scale)

instance (scale : Int) (z : Int × Int) : Decidable (binary scale z) :=
  inferInstanceAs (Decidable (z.2 = 0 ∧ (z.1 = 0 ∨ z.1 = scale)))

-- Nonpivot entry in the cuboctahedral case.
def cuboExtra (a b : Bool) : Int × Int := (-bit a + 2*bit b, 0)
def cuboTheta1 (a b c : Bool) : Int × Int := (4*bit a-4*bit b-bit c,0)
def cuboTheta3 (a b c : Bool) : Int × Int := (-4*bit a+4*bit b-bit c,0)

theorem cubo_collision (a b c : Bool) :
    binary 1 (cuboExtra a b) → cuboTheta1 a b c = cuboTheta3 a b c := by
  cases a <;> cases b <;> cases c <;> decide

-- Dodecahedron: the only nonpivot entry is a + sqrt(5)*(c-b).
def dodecaExtra (a b c : Bool) : Int × Int := (bit a, bit c-bit b)
def dodecaTheta1 (b c d : Bool) : Int × Int := (7*bit b-7*bit c-bit d,0)
def dodecaTheta3 (b c d : Bool) : Int × Int := (-3*bit b+3*bit c-bit d,0)

theorem dodeca_collision (a b c d : Bool) :
    binary 1 (dodecaExtra a b c) → dodecaTheta1 b c d = dodecaTheta3 b c d := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

-- Icosidodecahedron: the three nonpivot entry forms, the latter two doubled.
def iddExtra1 (a b c : Bool) : Int × Int := (bit a,bit c-bit b)
def iddExtra2 (a b c d : Bool) : Int × Int :=
  (5*bit a-15*bit b+5*bit c+7*bit d,3*bit a-7*bit b+bit c+3*bit d)
def iddExtra3 (a b c d : Bool) : Int × Int :=
  (3*bit a-7*bit b+3*bit c+3*bit d,bit a-3*bit b+bit c+bit d)
def iddTheta1 (a b c d e : Bool) : Int × Int :=
  (-11*bit a+39*bit b-13*bit c-15*bit d-bit e,
   -5*bit a+13*bit b-3*bit c-5*bit d)
def iddTheta3 (a b c e : Bool) : Int × Int :=
  (4*bit a-6*bit b+2*bit c-bit e,-2*bit b+2*bit c)

theorem idd_equal_bits (a b c d : Bool) :
    binary 1 (iddExtra1 a b c) → binary 2 (iddExtra2 a b c d) →
    binary 2 (iddExtra3 a b c d) → a = b ∧ b = c ∧ c = d := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem idd_collision (a b c d e : Bool) :
    binary 1 (iddExtra1 a b c) → binary 2 (iddExtra2 a b c d) →
    binary 2 (iddExtra3 a b c d) → iddTheta1 a b c d e = iddTheta3 a b c e := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

-- Exact count of binary choices used by the seven pivot enumerations.
theorem pattern_count : (2^1+2^2+2^3+2^3+2^3+2^4+2^5 : Nat) = 78 := by decide

theorem survivor_count : (1+1+2+0+4+0+0 : Nat) = 8 := by decide

#print axioms cubo_collision
#print axioms dodeca_collision
#print axioms idd_equal_bits
#print axioms idd_collision
#print axioms pattern_count
#print axioms survivor_count
end PolyhedralQ96
