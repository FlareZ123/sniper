import Std
open Lean.Grind

namespace YuS430
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Literal degree-two squarefree basis on eight variables, as increasing masks.
def masks : List Nat := (List.range 256).filter fun m =>
  ((List.range 8).filter fun i => m.testBit i).length == 2

def cf (m : Nat) : Nat := if m == 15 || m == 51 || m == 195 then 6 else 1

-- Rows and columns indexed by two-subsets. Trace after multiplication by f,
-- respectively Df. Complement of a valid mask m in 8 variables is 255-m.
def mf (s t : Nat) : Nat := if s &&& t == 0 then cf (255-(s ||| t)) else 0
def md (s t : Nat) : Nat := if s &&& t == 0 then cf (s ||| t) else 0

-- g=(x3-x4)*(4*(x1+x2)-(x5+x6+x7+x8)).
def cg (m : Nat) : Int :=
  if m &&& 12 == 4 then (if m &&& 3 != 0 then 4 else -1)
  else if m &&& 12 == 8 then (if m &&& 3 != 0 then -4 else 1)
  else 0

def ixs := List.range 28
def mask (i : Nat) := masks[i]?.getD 0

theorem basis_size : masks.length = 28 := by decide
theorem basis_no_duplicates : masks.Nodup := by decide
theorem basis_explicit : masks = [3,5,6,9,10,12,17,18,20,24,33,34,36,40,48,65,66,68,72,80,96,129,130,132,136,144,160,192] := by decide

theorem g_nonzero : cg 5 = 4 := by decide

theorem kernel_check : (masks.all fun s =>
    ((masks.map fun t => (mf s t : Int)*cg t).sum == 0)) = true := by decide

-- Exact inverse modulo 7. The j-th digit in base 7 of row i is B[i,j].
-- This is a certificate, not an assumed correctness of Gaussian elimination.
def rows : List Nat := [
  394265237370736619552430,
  66768023020755264393973,
  66754617806069007107479,
  66439595260941960927013,
  66426190046255703638503,
  273582558010218634191978,
  116689042487822519571637,
  116675637273141348245155,
  88975995338675925355700,
  89140209218582611672442,
  100596082264891065568237,
  100582677050208200096155,
  97022475450150828979400,
  97186689330140528430542,
  263072869700834228913120,
  186170876818960423713397,
  186167525486798403652087,
  21726036350936297954846,
  21890251626626033606024,
  12530070246400359577994,
  20576618751232539918152,
  164275506510190358630533,
  164268803931329207924839,
  32691874091608288153358,
  33020300455555425379352,
  24809596693131562375034,
  40902488522576419881176,
  197146023903215086642458]

def b (i j : Nat) : Nat := (rows[i]?.getD 0 / 7^j)%7

def entry (i j : Nat) : Nat := (ixs.map fun k => md (mask i) (mask k)*b k j).sum % 7

theorem inverse_row_count : rows.length = 28 := by decide

theorem inverse_certificate : (ixs.all fun i => ixs.all fun j =>
    entry i j == (if i==j then 1 else 0)) = true := by decide

-- Four variables: complement swaps the three pairs of opposite entries.
-- The determinant of the zero-diagonal symmetric matrix is invariant.
def det4 {R : Type u} [CommRing R] (p q r s t w : R) : R :=
  p*p*w*w+q*q*t*t+r*r*s*s-2*(p*w*q*t+p*w*r*s+q*t*r*s)

theorem complement_invariance_k1 {R : Type u} [CommRing R] (p q r s t w : R) :
    det4 p q r s t w = det4 w t s r q p := by
  unfold det4
  grind

-- Small independent analytic block determinants, from the C2^4 and S3
-- decompositions. Exact determinant expansion of a three-by-three matrix.
def det3 (a b c d e f g h i : Int) : Int := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

theorem singleton_center : det3 6 2 2 2 6 2 2 2 6 = 160 := by decide
theorem singleton_outer : det3 6 2 2 2 1 2 2 2 1 = -10 := by decide
theorem standard_block : det3 (-1) (-4) 4 (-4) 16 8 4 8 (-4) = -320 := by decide

-- Trivial S3 block, first-row Laplace expansion with the zero entries skipped.
theorem trivial_block : -18*det3 18 24 12 0 120 96 12 96 60
    -12*det3 18 6 24 0 24 120 12 12 96 = 259200 := by decide

#print axioms basis_size
#print axioms basis_no_duplicates
#print axioms basis_explicit
#print axioms g_nonzero
#print axioms kernel_check
#print axioms inverse_row_count
#print axioms inverse_certificate
#print axioms complement_invariance_k1
#print axioms singleton_center
#print axioms singleton_outer
#print axioms standard_block
#print axioms trivial_block
end YuS430
