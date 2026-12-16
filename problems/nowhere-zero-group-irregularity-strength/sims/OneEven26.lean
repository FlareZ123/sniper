import Std
namespace OneEven26

-- The arithmetic in the low-involution exception.
theorem exceptional (n m a p : Nat) (h : n=4+3*a+2*p)
    (hm : m=3*a+2) (hn : 2*m<=n) : 3*a<=2*p := by omega

theorem two_capacity (a c d p : Nat) (ha : 4<=a)
    (hp : 3*a<=2*p) (hmax : p<=c+a*d) : 2<=c+d := by
  by_cases h : 2<=c+d
  · exact h
  · have h1 : c+d<=1 := by omega
    have h2 : c=0 ∨ d=0 := by omega
    rcases h2 with h2 | h2
    · have hd : d<=1 := by omega
      have hb : a*d<=a := by simpa using Nat.mul_le_mul_left a hd
      omega
    · simp [h2] at hmax
      omega

theorem initial_core (a c d : Nat) (ha : 2<=a) (hcd : c+d=2) :
    4+2*c+3*(a-2)+2*d=3*a+2 := by omega

theorem tiny_exception (n p c d e : Nat) (hp : 3<=p)
    (h : p=c+d+e) (hc:c<=1) (hd:d<=1) (he:e<=1) (hn:n=10+2*p) :
    n=16 ∧ c=1 ∧ d=1 ∧ e=1 := by omega

-- An odd number of vertices in one copy forces at least one cross edge.
theorem matching_cross (v inner cross : Nat) (hv:v=2*inner+cross)
    (hodd:v%2=1) : 1<=cross := by omega

-- Exact model of the final small C4 x C2 x C2 exception.
def digit (k i : Nat) : Nat := if i=0 then k/4 else if i=1 then k/2%2 else k%2

def moduli (i : Nat) := if i=0 then 4 else 2

def packet (c : Nat) (leaves : List Nat) : Bool :=
  leaves.all (fun x => x != 0 && x<16) && c<16 &&
  (List.range 3).all (fun i => (leaves.map (fun x => digit x i)).sum % moduli i == digit c i)

def p0 : List Nat := [1,2,3,4,12]
def p1 : List Nat := [5,6,7,13]
def p2 : List Nat := [10,11,14,15]

theorem tiny_cover : packet 0 p0 = true ∧ packet 9 p1 = true ∧ packet 8 p2 = true ∧
  (0::p0 ++ 9::p1 ++ 8::p2).length = 16 ∧
  (List.range 16).all (fun i => (0::p0 ++ 9::p1 ++ 8::p2).count i == 1) = true := by decide

#print axioms exceptional
#print axioms two_capacity
#print axioms initial_core
#print axioms tiny_exception
#print axioms matching_cross
#print axioms tiny_cover
end OneEven26
