import Std

namespace UniformReal96

-- Polynomial identities for the two scalar inequalities on q=4+x.
-- Horner form makes positivity on x>=0 immediate.
def ratNumerator (q : Int) := 20*(q-1)*q^3-13*((q+1)*q^3-2*q*q+1)
def positiveShift (x : Int) := 7*x^4+79*x^3+302*x^2+416*x+83

def boundNumerator (q : Int) := 400*q*q-1780*q+757

theorem boundE : 3*49*49-4*89*20 = (83 : Int) := by decide
-- Exact coefficient certificate by a polynomial type with integer lists.
structure P where
  cs : List Int
  deriving DecidableEq

def addL : List Int → List Int → List Int
  | [], b => b
  | a, [] => a
  | a::as, b::bs => (a+b) :: addL as bs

def mulL : List Int → List Int → List Int
  | [], _ => []
  | a::as, b => addL (b.map (a*·)) (0::mulL as b)

def trim : List Int → List Int
  | [] => []
  | a::as => let z := trim as; if a == 0 && z.isEmpty then [] else a::z

instance : Add P := ⟨fun a b => ⟨trim (addL a.cs b.cs)⟩⟩
instance : Sub P := ⟨fun a b => ⟨trim (addL a.cs (b.cs.map (-·)))⟩⟩
instance : Mul P := ⟨fun a b => ⟨trim (mulL a.cs b.cs)⟩⟩
instance (n : Nat) : OfNat P n := ⟨⟨[Int.ofNat n]⟩⟩
def powP (p : P) : Nat → P | 0 => 1 | n+1 => p * powP p n
instance : Pow P Nat := ⟨powP⟩
def q : P := ⟨[4,1]⟩

theorem ratioShift : 20*(q-1)*q^3-13*((q+1)*q^3-2*q*q+1) =
    ⟨[83,416,302,79,7]⟩ := by decide

theorem gapShift : 400*q*q-1780*q+757 = ⟨[37,1420,400]⟩ := by decide

-- Numerical fraction used in the gap inequality.
theorem scalarIdentity : 13*89-400 = (757 : Int) := by decide

def a : P := ⟨[0,1]⟩
def b := a^2+4*a+8
def h : P := ⟨[-1024,-1024,-512,640,800,528,176,48,6,1]⟩

theorem crossingIdentity : (a^3+a-2)*b^3+(3*a-3*a^2-2)*(b^2*a^2+b*a^4)+(5*a-2)*a^6 = h := by decide

def hom (n d : Int) : Int := (List.range 10).foldl (fun s i => s+(h.cs[i]?.getD 0)*n^i*d^(9-i)) 0

theorem crossBracket : hom 104573 100000 < 0 ∧ 0 < hom 104574 100000 := by decide

#print axioms crossingIdentity
#print axioms crossBracket
#print axioms boundE
#print axioms ratioShift
#print axioms gapShift
#print axioms scalarIdentity
end UniformReal96
