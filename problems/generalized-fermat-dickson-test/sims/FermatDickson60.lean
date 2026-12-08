import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

/-! Exact finite arithmetic for MathOverflow 311457, Agent 60.
The manuscript proves the Dickson and Jacobi bridges analytically.
No external libraries, axioms, native_decide or sorry. -/

def dicksonMod (k : Nat) (a N : Int) : Int :=
  (Nat.rec (motive := fun _ => Int × Int) (2, a % N) (fun _ (u, v) => (v, (a*v-u) % N)) k).1

def squareResidue (a q : Nat) : Bool :=
  (List.range q).any (fun x => x*x % q == a % q)

def trialPrime (q : Nat) : Bool :=
  q > 1 && (List.range q).all (fun d => d < 2 || q % d != 0)

abbrev N : Nat := 104977
abbrev a : Nat := 7579

theorem composite_factorization : 18^4 + 1 = N ∧ N = 113 * 929 := by decide

theorem factors_prime : trialPrime 113 = true ∧ trialPrime 929 = true := by decide

theorem jacobi_signs_minus :
    squareResidue (a-2) 113 = false ∧ squareResidue (a-2) 929 = true := by decide

theorem jacobi_signs_plus :
    squareResidue (a+2) 113 = false ∧ squareResidue (a+2) 929 = true := by decide

theorem jacobi_nonzero :
    (a-2)%113 ≠ 0 ∧ (a-2)%929 ≠ 0 ∧ (a+2)%113 ≠ 0 ∧ (a+2)%929 ≠ 0 := by decide

def S0 : Int := dicksonMod 9 (dicksonMod 9 a N) N
def S1 : Int := dicksonMod 18 S0 N
def S2 : Int := dicksonMod 18 S1 N

theorem recurrence_counterexample : a > 2 ∧ S0 = 7579 ∧ S1 = 18820 ∧ S2 = 0 := by decide

#print axioms composite_factorization
#print axioms factors_prime
#print axioms jacobi_signs_minus
#print axioms jacobi_signs_plus
#print axioms jacobi_nonzero
#print axioms recurrence_counterexample
