import Std

/-! Small exact certificates supplement the compact Wang encoding. The graph
classification and polynomial reduction are proved in the manuscript. -/
namespace ZhaoCompact41

abbrev Mat2 := Nat × Nat × Nat × Nat

def mul (a b : Mat2) : Mat2 :=
  (a.1*b.1 + a.2.1*b.2.2.1,
   a.1*b.2.1 + a.2.1*b.2.2.2,
   a.2.2.1*b.1 + a.2.2.2*b.2.2.1,
   a.2.2.1*b.2.1 + a.2.2.2*b.2.2.2)

def B : Mat2 := (99,99,67,0)
def C : Mat2 := (28,28,19,0)
def D : Mat2 := mul B C

def tr (a : Mat2) := a.1+a.2.2.2

def det (a : Mat2) := a.1*a.2.2.2-a.2.1*a.2.2.1

theorem transfer : D = (4653,2772,1876,1876) ∧
    tr D = 6529 ∧ det D = 3528756 := by decide

theorem discriminant : tr D ^ 2 - 4 * det D = 28512817 ∧
    5339^2 < 28512817 ∧ 28512817 < 5340^2 := by decide

/- mu+ is between 5934 and 5935, mu- is positive and less than 595.
For m>=8, trace(D^m)^(1/m) is greater than 5900 and less than
6000*(1+1/8^8) < 6001. Here are the relevant exact integer comparisons. -/
theorem gap_arithmetic : 2*5934 = 6529+5339 ∧
    6529+5340 < 2*5935 ∧ 0 < 6529-5340 ∧
    6529-5339 = 2*595 ∧ 8*595 < 5900 ∧
    6000*(8^8+1) < 6001*8^8 ∧
    77^20 < 5900*50^20 ∧ 6001*20^20 < 31^20 := by decide

/- Direction anchor gaps. The four cyclic gaps distinguish an oriented
cycle in the ordinary graph. The last gap has 2*k+6 internal ports, the first
2*k are matched by an arbitrary permutation between parity classes. -/
theorem gap_shape (k : Nat) : 1 < 3 ∧ 3 < 5 ∧ 5 < 2*k+7 ∧
    1+3+5+(2*k+7) = 2*k+16 ∧
    1+3+5+(2*k+9) = 2*k+18 := by omega

theorem code_ports (k i j : Nat) (hi : i<k) (hj : j<k) :
    10+2*i < 2*k+10 ∧ 11+2*j < 2*k+10 ∧
    (10+2*i)%2 = 0 ∧ (11+2*j)%2 = 1 ∧
    10+2*i ≠ 11+2*j := by omega

theorem even_index_injective (i j : Nat) (h : 10+2*i=10+2*j) : i=j := by omega

theorem odd_index_injective (i j : Nat) (h : 11+2*i=11+2*j) : i=j := by omega

theorem external_directions : (0:Nat)%2 = 4%2 ∧ 1%2 = 9%2 := by decide

theorem vertex_count (p pairs : Nat) (h : p=2*pairs) : p+18*pairs=10*p := by omega

/- Graph oracle transcript bound: the first complete neighborhood query discovers
at most 3 fresh vertices, every later discovered vertex query at most 2. -/
theorem transcript_bound (q n : Nat) (h : n≤1+3+2*q) : n≤2*(q+1)+2 := by omega

theorem decoder_query_bound (q : Nat) :
    10+7*(580*q+10) ≤ 5000*(q+1) := by omega

#print axioms transfer
#print axioms discriminant
#print axioms gap_arithmetic
#print axioms gap_shape
#print axioms code_ports
#print axioms even_index_injective
#print axioms odd_index_injective
#print axioms external_directions
#print axioms vertex_count
#print axioms transcript_bound
#print axioms decoder_query_bound
end ZhaoCompact41
