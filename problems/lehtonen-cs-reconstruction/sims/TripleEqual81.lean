import Std
namespace TripleEqual81

def L (a b i j k : Int) := i+a*j+b*k
def R (a b i j k : Int) := a*i+b*j+k
def T (a i j k : Int) := a*i+a*a*j+k

theorem carryK (a b i j k : Int) : R a b (i+1) j (k-a) = R a b i j k ∧
    T a (i+1) j (k-a) = T a i j k := by
  simp [R,T,Int.mul_add]; omega

theorem carryI (a b i j k : Int) : L a b (i-a) (j+1) k = L a b i j k ∧
    T a (i-a) (j+1) k = T a i j k := by
  simp [L,T,Int.mul_add,Int.mul_sub]; omega

theorem leftResidue (a b i j k : Int) : a*L a b i j k = T a i j k+(a*b-1)*k := by
  simp [L,T,Int.mul_add,Int.sub_mul,Int.mul_assoc]; omega

theorem rightResidue (a b i j k : Int) : R a b i j k = T a i j k+(b-a*a)*j := by
  simp [R,T,Int.sub_mul]; omega

theorem completeBSteps (a b s : Int) : a*((a+1)*s-b)+s = (a*a+a+1)*s-(a*b-1)-1 := by
  simp [Int.mul_add,Int.add_mul,Int.mul_sub,Int.mul_assoc]; omega

theorem boundaryQ (a q r : Int) : (a+1)*(a-1+q)-((a+1)*q+r) = a*a-1-r := by
  simp [Int.mul_add,Int.add_mul,Int.mul_sub,Int.sub_mul]; omega

theorem markedReflection (a b i j k : Int) :
    L a b i j k = i+a*(j+k)+(b-a)*k ∧
    L a b i k j = i+a*(j+k)+(b-a)*j := by
  simp [L,Int.mul_add,Int.sub_mul]; omega

theorem adjacentReflections (q t x : Int) :
    2*q+(t+1)-(2*q+t-x)=x+1 := by omega

theorem adjacentReflectionsBack (q t x : Int) :
    2*q+t-(2*q+(t+1)-x)=x-1 := by omega

theorem carryCapacity (a s i t : Nat) (hs : 2*a-1≤s) (ha : 1≤a)
    (hi : i≤s) (ht : 1≤t) (ht' : t<2*s) :
    (a≤i ∧ t+1≤2*s) ∨ (i+a≤s ∧ 1≤t) := by omega

#print axioms carryK
#print axioms carryI
#print axioms leftResidue
#print axioms rightResidue
#print axioms completeBSteps
#print axioms boundaryQ
#print axioms markedReflection
#print axioms adjacentReflections
#print axioms adjacentReflectionsBack
#print axioms carryCapacity
end TripleEqual81
