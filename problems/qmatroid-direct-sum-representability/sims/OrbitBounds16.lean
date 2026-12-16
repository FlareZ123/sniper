import Std

/- Arithmetic companion for the block-scaling/symplectic orbit bound.
The geometric facts behind the integer parameters are proved in the manuscript. -/
namespace OrbitBounds16
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def prod (xs : List Nat) : Nat := xs.foldl (· * ·) 1
def sum (xs : List Nat) : Nat := xs.foldl (· + ·) 0
def gauss (n k q : Nat) : Nat :=
  prod ((List.range k).map (fun i => q^(n-i)-1)) /
  prod ((List.range k).map (fun i => q^(k-i)-1))
def lag (s q : Nat) : Nat := prod ((List.range s).map (fun i => q^(i+1)+1))
def choose (n k : Nat) : Nat :=
  prod ((List.range k).map (fun i => n-i)) / prod ((List.range k).map (· + 1))
def orbitBound (s q : Nat) : Nat :=
  if s == 1 then q else if s == 2 then q*(q*q-1) else
  let n := gauss (2*s) s q / (q-1)^(s-1)
  min n ((n+lag s q)/2)
def forbidden (t q : Nat) : Nat :=
  sum ((List.range t).map (fun i => choose (t-1) i * orbitBound (i+1) q))

-- If fixed-point orbits f and two-element orbits p exhaust n scalar orbits,
-- this is the exact relation used for counting their quotient by the involution.
theorem involution_bound (f p n b l : Nat)
    (hn : f+2*p=n) (hb : b=f+p) (hl : f<=l) : 2*b<=n+l := by omega

-- A proper block cut is preserved by symplectic complement at half dimension.
-- Here z is the original intersection dimension with the complementary cut.
theorem dual_strict (s a z w : Nat) (hproper : a<s) (hz : z<s-a)
    (hw : w+s=2*a+z) : w<a := by omega

-- Dimension of two s-subspaces in a 2s-space; if one is Lagrangian,
-- its intersection with X and with X^perp has the same dimension.
theorem equal_intersection (s a b d : Nat) (h1 : a+d=2*s)
    (h2 : b+d=2*s) : a=b := by omega

-- Strict block bounds exclude a decomposition into at least two blocks.
theorem no_split (k1 k2 x1 x2 : Nat) (h1 : x1<k1) (h2 : x2<k2) :
    x1+x2<k1+k2 := by omega

-- Numerical upper degrees from the exact orbit counting formula.
def table (q : Nat) (ms : List Nat) : Bool :=
  (ms.zipIdx).all (fun (m,i) => forbidden (i+4) q < q^m)
theorem binary_table : table 2 [17,26,37,50,65,82,101] = true := by decide
theorem ternary_table : table 3 [15,23,33,46,60,76,95] = true := by decide
theorem quaternary_table : table 4 [14,22,32,45,59,75,93] = true := by decide
theorem quinary_table : table 5 [14,22,32,44,58,74,92] = true := by decide
theorem q7_table : table 7 [13,22,32,44,58,74,92] = true := by decide
theorem q11_table : table 11 [13,21,31,43,58,74,92] = true := by decide

-- Exact rational comparisons used in the analytic estimates.
theorem gauss3_constant : 22048*9 > 39366*5 := by decide
theorem main3_constant : (9:Nat)*28*15 <= 10*27*14 := by decide
theorem tail3_constant : (14:Nat)*5*80*531441 + 15*9*(531441+80) < 15*5*80*531441 := by decide
-- For binary: 455/256 + (7/2)*(3/128+9/928) < 2.
theorem binary_constant : (455:Nat)*2*128*928 + 7*256*(3*928+9*128) < 2*256*2*128*928 := by decide
-- For q>=2t>=8: (7/12)*(513/512) + 7/(6*10000) < 3/5.
theorem large_q_constant : (7:Nat)*513*5*6*10000 + 7*5*12*512 < 3*12*512*6*10000 := by decide
#print axioms involution_bound
#print axioms dual_strict
#print axioms equal_intersection
#print axioms no_split
#print axioms binary_table
#print axioms ternary_table
#print axioms quaternary_table
#print axioms quinary_table
#print axioms q7_table
#print axioms q11_table
#print axioms gauss3_constant
#print axioms main3_constant
#print axioms tail3_constant
#print axioms binary_constant
#print axioms large_q_constant
end OrbitBounds16
