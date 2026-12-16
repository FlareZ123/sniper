import Std

/-! Discrete and scalar core of the pendant/disjoint cap comparison.
The graph-to-gap count, analytic error estimates, and global rigidity are in
its companion manuscript; they are not claimed as Lean theorems here. -/
namespace PendantCap46

-- A separated list of edge positions in a path on v vertices.
def Sep (v j : Nat) (f : Fin j → Nat) : Prop :=
  (∀ i, f i + 1 < v) ∧
  (∀ i k, i.val < k.val → f i + 2 * (k.val - i.val) ≤ f k)

-- Ordered j-subset of the (v-j)-element set of compressed positions.
def Ord (v j : Nat) (g : Fin j → Nat) : Prop :=
  (∀ i, g i + j < v) ∧
  (∀ i k, i.val < k.val → g i + (k.val - i.val) ≤ g k)

def compress {j : Nat} (f : Fin j → Nat) : Fin j → Nat := fun i => f i - i.val
def expand {j : Nat} (g : Fin j → Nat) : Fin j → Nat := fun i => g i + i.val

 theorem sep_ge_index {v j : Nat} {f : Fin j → Nat} (hf : Sep v j f) (i : Fin j) :
    2 * i.val ≤ f i := by
  by_cases hi : i.val = 0
  · omega
  · let z : Fin j := ⟨0, by have := i.isLt; omega⟩
    have hh := hf.2 z i (by change 0 < i.val; omega)
    change f z + 2 * (i.val - 0) ≤ f i at hh
    omega

 theorem compress_ord {v j : Nat} {f : Fin j → Nat} (hf : Sep v j f) : Ord v j (compress f) := by
  constructor
  · intro i
    let k : Fin j := ⟨j-1, by have := i.isLt; omega⟩
    have ik : i.val ≤ k.val := by change i.val ≤ j-1; have := i.isLt; omega
    have hb := hf.1 k
    have hi := sep_ge_index hf i
    have hk : f i + 2 * (k.val-i.val) ≤ f k := by
      by_cases hlt : i.val < k.val
      · exact hf.2 i k hlt
      · have heq : i = k := Fin.ext (by omega)
        rw [heq]
        simp
    change f i - i.val + j < v
    change f i + 2 * (j-1-i.val) ≤ f k at hk
    omega
  · intro i k hik
    have hi := sep_ge_index hf i
    have hk := sep_ge_index hf k
    have hd := hf.2 i k hik
    change f i - i.val + (k.val - i.val) ≤ f k - k.val
    omega

 theorem expand_sep {v j : Nat} {g : Fin j → Nat} (hg : Ord v j g) : Sep v j (expand g) := by
  constructor
  · intro i
    have hh := hg.1 i
    have hi := i.isLt
    change g i + i.val + 1 < v
    omega
  · intro i k hik
    have hh := hg.2 i k hik
    change g i + i.val + 2*(k.val-i.val) ≤ g k + k.val
    omega

 theorem expand_compress {v j : Nat} {f : Fin j → Nat} (hf : Sep v j f) : expand (compress f) = f := by
  funext i
  have hi := sep_ge_index hf i
  change f i - i.val + i.val = f i
  omega

 theorem compress_expand {j : Nat} (g : Fin j → Nat) : compress (expand g) = g := by
  funext i
  change g i + i.val - i.val = g i
  omega

-- A bijection of the exact ordered matching and subset representations.
def pathMatchingCompress (v j : Nat) (f : {f : Fin j → Nat // Sep v j f}) :
    {g : Fin j → Nat // Ord v j g} := ⟨compress f.val, compress_ord f.property⟩
def pathMatchingExpand (v j : Nat) (g : {g : Fin j → Nat // Ord v j g}) :
    {f : Fin j → Nat // Sep v j f} := ⟨expand g.val, expand_sep g.property⟩
theorem pathMatching_left (v j : Nat) (f : {f : Fin j → Nat // Sep v j f}) :
    pathMatchingExpand v j (pathMatchingCompress v j f) = f :=
  Subtype.ext (expand_compress f.property)
theorem pathMatching_right (v j : Nat) (g : {g : Fin j → Nat // Ord v j g}) :
    pathMatchingCompress v j (pathMatchingExpand v j g) = g :=
  Subtype.ext (compress_expand g.val)

-- Weighted recurrence: each step removes exactly one available vertex.
def remaining (i c o u v w z : Nat) := 2*i+c+o+u+v+w+z
 theorem take_intact_core (i c o u v w z : Nat) (hi : 0 < i) :
    remaining (i-1) c (o+1) u v w z + 1 = remaining i c o u v w z := by
  simp [remaining]; omega
 theorem take_intact_outside (i c o u v w z : Nat) (hi : 0 < i) :
    remaining (i-1) (c+1) o u v w z + 1 = remaining i c o u v w z := by
  simp [remaining]; omega
 theorem take_open_core (i c o u v w z : Nat) (hc : 0 < c) :
    remaining i (c-1) o u v w z + 1 = remaining i c o u v w z := by
  simp [remaining]; omega
 theorem take_open_outside (i c o u v w z : Nat) (ho : 0 < o) :
    remaining i c (o-1) u v w z + 1 = remaining i c o u v w z := by
  simp [remaining]; omega

-- Algebra of the logarithm. Coefficients of z^3,z^4 are scaled by 6,
-- and only terms above the specified total degree are needed analytically.
def p1 (M : Int) := -2*M-2
def p2 (M : Int) := 2*M*M+5*M+1
def p3six (M h : Int) := -8*M*M*M-30*M*M+12*M*h
def p4six (M : Int) := 4*M*M*M*M

def d1 (L : Int) := -2*L-1
def d2 (L h : Int) := 2*L*L+2*L*h+2*L+h
def d3six (L h : Int) := -8*L*L*L-24*h*L*L-24*h*L
def d4six (L h : Int) := 12*h*h*L*L+24*h*L*L*L+4*L*L*L*L

 theorem pendant_log2 (M : Int) : 2*p2 M-p1 M*p1 M=2*(M-1) := by
  simp [p1,p2]; grind
 theorem pendant_log3 (M h : Int) :
    p3six M h-6*p1 M*p2 M+2*p1 M*p1 M*p1 M = 6*M*M+12*M*h+24*M-4 := by
  simp [p1,p2,p3six]; grind
 theorem pendant_log4 (M h : Int) :
    2*p4six M-2*p1 M*p3six M h-6*p2 M*p2 M+12*p1 M*p1 M*p2 M-3*p1 M*p1 M*p1 M*p1 M =
    -32*M*M*M+48*M*M*h+42*M*M+48*M*h+84*M-6 := by
  simp [p1,p2,p3six,p4six]; grind
 theorem disjoint_log2 (L h : Int) : 2*d2 L h-d1 L*d1 L=2*(2*L+1)*h-1 := by
  simp [d1,d2]; grind
 theorem disjoint_log3 (L h : Int) :
    d3six L h-6*d1 L*d2 L h+2*d1 L*d1 L*d1 L = 12*L*L+6*h-2 := by
  simp [d1,d2,d3six]; grind
 theorem disjoint_log4 (L h : Int) :
    2*d4six L h-2*d1 L*d3six L h-6*d2 L h*d2 L h+12*d1 L*d1 L*d2 L h-3*d1 L*d1 L*d1 L*d1 L =
    32*L*L*L-72*L*L*h+24*L*L-24*L*h*h-6*h*h+12*h-3 := by
  simp [d1,d2,d3six,d4six]; grind

-- In the critical window the limiting root is 15/4, never an integer.
 theorem rounding_lower (k : Int) (hk : k ≤ 3) : 4*k-15 ≤ -3 := by omega
 theorem rounding_upper (k : Int) (hk : 4 ≤ k) : 1 ≤ 4*k-15 := by omega
 theorem integer_split (n m h : Int) :
    n ≤ (2*h-1)*m+3 ∨ (2*h-1)*m+4 ≤ n := by omega

#print axioms sep_ge_index
#print axioms compress_ord
#print axioms expand_sep
#print axioms expand_compress
#print axioms compress_expand
#print axioms pathMatching_left
#print axioms pathMatching_right
#print axioms take_intact_core
#print axioms take_intact_outside
#print axioms take_open_core
#print axioms take_open_outside
#print axioms pendant_log2
#print axioms pendant_log3
#print axioms pendant_log4
#print axioms disjoint_log2
#print axioms disjoint_log3
#print axioms disjoint_log4
#print axioms rounding_lower
#print axioms rounding_upper
#print axioms integer_split
end PendantCap46
