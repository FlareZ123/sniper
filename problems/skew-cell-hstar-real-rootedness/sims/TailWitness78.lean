import Std
namespace TailWitness78
set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- Multiplicative exact binomial coefficient, with zero outside range.
def C (n k : Nat) : Nat :=
  if k > n then 0 else
    (List.range k).foldl (fun x i => x * (n-i) / (i+1)) 1

-- (s+c,b,1)/(c) with s=46, b=45, c=6. Coefficients of the
-- two-row part, and first moment of its leading-A count.
def H (k : Nat) : Int :=
  (C 46 k : Int) * C 45 k -
    (if k=0 then 0 else (C 51 (k-1) : Int) * C 40 (k+1))
def A (k : Nat) : Int :=
  (C 46 (k+1) : Int) * C 45 k -
    (if k=0 then 0 else (C 51 (k-1) : Int) * C 40 (k+2))

-- Exact insertion formula from the proof; degree bound 46 follows
-- from the 46-cell top row chain in the 92-cell poset.
def T (d : Nat) : Int := (d+1 : Nat) * H d +
  (if d=0 then 0 else (91-d : Nat) * H (d-1) - A (d-1))

def R (k : Nat) : Int := T (46-k)
def V : Int := ((List.range 47).map fun i => R i * (-1 : Int)^i * 39^(46-i)).sum
def U : Int := ((List.range 46).map fun j =>
  (j+1 : Nat) * R (j+1) * (-1 : Int)^j * 39^(45-j)).sum
def W : Int := ((List.range 45).map fun j =>
  (j+2 : Nat) * (j+1 : Nat) * R (j+2) * (-1 : Int)^j * 39^(44-j)).sum

theorem constant : T 0 = 1 := by decide
theorem leading : T 46 = 2069 := by decide
-- V, U, W scale derivatives by 39^46, 39^45, 39^44 respectively.
theorem values : V = -15405945836716177833459704919256688943736209753962796568420976849720883320 ∧
  U = -928330993531785813507142462578506010334367728680876951229977849979893292660 ∧
  W = -116713199424164975378428709711995529944035365191717837860611412283398474980880 := by decide

theorem nonrealCertificate : U*U < V*W := by decide
#print axioms constant
#print axioms leading
#print axioms values
#print axioms nonrealCertificate
end TailWitness78
